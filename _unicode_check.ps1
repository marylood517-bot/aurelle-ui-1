$s = Get-Content -Raw -Path 'index_fixed.html' -Encoding UTF8
$m = [regex]::Match($s, 'href="#catalog">([^<]+)</a>')
if($m.Success){
  $t = $m.Groups[1].Value
  Write-Output "TEXT=$t"
  $codes = $t.ToCharArray() | ForEach-Object { 'U+' + ([int]$_).ToString('X4') }
  Write-Output ($codes -join ' ')
}
