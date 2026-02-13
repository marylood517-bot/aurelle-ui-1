$s = Get-Content -Raw -Path 'index_fixed.html' -Encoding UTF8
function Pair([int]$a,[int]$b){ return [string]([char]$a) + [string]([char]$b) }
$patterns = @(
  (Pair 0x0420 0x045F), (Pair 0x0420 0x040E), (Pair 0x0420 0x00B0), (Pair 0x0421 0x0402),
  (Pair 0x0421 0x201A), (Pair 0x0421 0x0453), (Pair 0x0421 0x20AC), (Pair 0x0421 0x201E)
)
foreach($p in $patterns){
  $i=$s.IndexOf($p)
  if($i -ge 0){
    $start=[Math]::Max(0,$i-40)
    $len=[Math]::Min(120,$s.Length-$start)
    $ctx = $s.Substring($start,$len).Replace("`r",' ').Replace("`n",' ')
    Write-Output ("PATTERN=" + $p)
    Write-Output $ctx
  }
}
