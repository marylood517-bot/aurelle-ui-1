$s = Get-Content -Raw -Path 'index_fixed.html' -Encoding UTF8
foreach($pat in @('<title>([^<]+)</title>','<a href="#home" class="text-sm font-semibold tracking-\[0.35em\]">([^<]+)</a>','href="#catalog">([^<]+)</a>')){
  $m=[regex]::Match($s,$pat)
  if($m.Success){ Write-Output $m.Groups[1].Value }
}
