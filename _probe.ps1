$path='index_fixed.html'
$s=Get-Content -Raw -Path $path -Encoding UTF8
$m=[regex]::Match($s,'Р[^<\s]{4,}')
if($m.Success){
  $chunk=$m.Value
  $enc1251=[Text.Encoding]::GetEncoding(1251)
  $encUtf8=[Text.Encoding]::UTF8
  $fixed=$encUtf8.GetString($enc1251.GetBytes($chunk))
  Write-Output "CHUNK=$chunk"
  Write-Output "FIXED=$fixed"
} else { Write-Output 'no match' }
