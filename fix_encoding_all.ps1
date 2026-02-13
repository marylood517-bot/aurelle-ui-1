$path = "index_fixed.html"
$s = Get-Content -Raw -Path $path -Encoding UTF8

function Pair([int]$a,[int]$b){ return [string]([char]$a) + [string]([char]$b) }
$badMarkers = @(
  (Pair 0x0420 0x045F), (Pair 0x0420 0x040E), (Pair 0x0420 0x0403), (Pair 0x0420 0x00B0),
  (Pair 0x0421 0x0402), (Pair 0x0421 0x045F), (Pair 0x0421 0x201A), (Pair 0x0421 0x0453),
  (Pair 0x0421 0x20AC), (Pair 0x0421 0x201E), (Pair 0x0421 0x2022), (Pair 0x0421 0x2013),
  (Pair 0x0413 0x2030), (Pair 0x0412 0x00A9), (Pair 0x0432 0x0402), (Pair 0x0432 0x201A),
  (Pair 0x0432 0x2020), (Pair 0x0432 0x201E), (Pair 0x0432 0x20AC)
)

$enc1251 = [System.Text.Encoding]::GetEncoding(1251)
$encUtf8 = [System.Text.Encoding]::UTF8

function NeedsFix([string]$chunk, [string[]]$markers){
  foreach($x in $markers){ if($chunk.Contains($x)){ return $true } }
  return $false
}
function FixText([string]$chunk){
  if(-not (NeedsFix $chunk $badMarkers)){ return $chunk }
  try { return $encUtf8.GetString($enc1251.GetBytes($chunk)) } catch { return $chunk }
}

# Text nodes
$s2 = [regex]::Replace($s, '>([^<]+)<', {
  param($m)
  '>' + (FixText $m.Groups[1].Value) + '<'
})

# All double-quoted attribute values
$s2 = [regex]::Replace($s2, '(?<pfx>=")(?<val>[^"]+)(?<sfx>")', {
  param($m)
  $val = $m.Groups['val'].Value
  $fixed = FixText $val
  $m.Groups['pfx'].Value + $fixed + $m.Groups['sfx'].Value
})

[System.IO.File]::WriteAllText($path, $s2, (New-Object System.Text.UTF8Encoding($false)))
Write-Output "OK: fixed encoding mojibake and saved as UTF-8"
