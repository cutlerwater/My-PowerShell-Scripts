#Do until Loop
CLS
$i = 5
Do
{
Write-Host $i
$i = $i + 3
}
Until ($i -lt 21)
Write-Host('The loop ended')