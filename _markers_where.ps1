$s = Get-Content -Raw -Path 'index_fixed.html' -Encoding UTF8
function Pair([int]$a,[int]$b){ return [string]([char]$a) + [string]([char]$b) }
$items = @(
  @{k='P_045F';v=(Pair 0x0420 0x045F)}, @{k='P_040E';v=(Pair 0x0420 0x040E)}, @{k='P_0403';v=(Pair 0x0420 0x0403)}, @{k='P_00B0';v=(Pair 0x0420 0x00B0)},
  @{k='C_0402';v=(Pair 0x0421 0x0402)}, @{k='C_045F';v=(Pair 0x0421 0x045F)}, @{k='C_201A';v=(Pair 0x0421 0x201A)}, @{k='C_0453';v=(Pair 0x0421 0x0453)},
  @{k='C_20AC';v=(Pair 0x0421 0x20AC)}, @{k='C_201E';v=(Pair 0x0421 0x201E)}, @{k='C_2022';v=(Pair 0x0421 0x2022)}, @{k='C_2013';v=(Pair 0x0421 0x2013)},
  @{k='G_2030';v=(Pair 0x0413 0x2030)}, @{k='V_00A9';v=(Pair 0x0412 0x00A9)}, @{k='v_0402';v=(Pair 0x0432 0x0402)}, @{k='v_201A';v=(Pair 0x0432 0x201A)},
  @{k='v_2020';v=(Pair 0x0432 0x2020)}, @{k='v_201E';v=(Pair 0x0432 0x201E)}, @{k='v_20AC';v=(Pair 0x0432 0x20AC)}
)
foreach($it in $items){
  $matches=[regex]::Matches($s,[regex]::Escape($it.v))
  if($matches.Count -gt 0){
    Write-Output ($it.k + '=' + $matches.Count)
    $idx=$matches[0].Index
    $start=[Math]::Max(0,$idx-30)
    $len=[Math]::Min(100,$s.Length-$start)
    Write-Output $s.Substring($start,$len).Replace("`r",' ').Replace("`n",' ')
  }
}
