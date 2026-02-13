$s=Get-Content -Raw -Path 'index_fixed.html' -Encoding UTF8
$patterns=@('РљР°С‚Р°Р»РѕРі','Каталог','Р–СѓСЂРЅР°Р»','Журнал')
foreach($p in $patterns){
  $count=[regex]::Matches($s,[regex]::Escape($p)).Count
  Write-Output "$p => $count"
}
