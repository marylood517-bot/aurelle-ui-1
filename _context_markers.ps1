$s = Get-Content -Raw -Path 'index_fixed.html' -Encoding UTF8
$patterns=@('Рџ','РЎ','Р°','СЂ','С‚','Сѓ','С€','С„')
foreach($p in $patterns){
  $i=$s.IndexOf($p)
  if($i -ge 0){
    $start=[Math]::Max(0,$i-30)
    $len=[Math]::Min(90,$s.Length-$start)
    Write-Output ('['+$p+'] ' + $s.Substring($start,$len).Replace("`r",' ').Replace("`n",' '))
  }
}
