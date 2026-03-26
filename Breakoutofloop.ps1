#Breaking out of a loop
CLS
$i = 10
Do
{
Write-Host $i
If($i -eq 20)
{Break}
$i = $i + 2
}
While($i -gt 0)
Write-Host('The loop ended')