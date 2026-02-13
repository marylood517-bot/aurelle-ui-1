$path = "index_fixed.html"
$s = Get-Content -Raw -Path $path -Encoding UTF8

$badMarkers = @("Рџ", "РЎ", "РЃ", "Р°", "СЂ", "СЏ", "С‚", "Сѓ", "С€", "С„", "С•", "С–")
$enc1251 = [System.Text.Encoding]::GetEncoding(1251)
$encUtf8 = [System.Text.Encoding]::UTF8

function Fix-Chunk([string]$chunk){
  $needsFix = $false
  foreach($x in $badMarkers){
    if($chunk.Contains($x)) { $needsFix = $true; break }
  }
  if(-not $needsFix){ return $chunk }

  try {
    return $encUtf8.GetString($enc1251.GetBytes($chunk))
  } catch {
    return $chunk
  }
}

$s2 = [regex]::Replace($s, '>([^<]+)<', {
  param($m)
  '>' + (Fix-Chunk $m.Groups[1].Value) + '<'
})

foreach($attr in @('title','placeholder','alt','aria-label')) {
  $pattern = '(?<pfx>' + [regex]::Escape($attr) + '=")(?<val>[^"]+)(?<sfx>")'
  $s2 = [regex]::Replace($s2, $pattern, {
    param($m)
    $val = $m.Groups['val'].Value
    $fixed = Fix-Chunk $val
    return $m.Groups['pfx'].Value + $fixed + $m.Groups['sfx'].Value
  })
}

[System.IO.File]::WriteAllText($path, $s2, (New-Object System.Text.UTF8Encoding($false)))
Write-Output "OK: fixed encoding mojibake and saved as UTF-8"
