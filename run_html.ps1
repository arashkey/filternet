$go = "$env:LOCALAPPDATA\FilterNet\filternet-go.exe"
$report = "$env:USERPROFILE\Temp\filternet-report.html"
& $go -region ir -o $report
Start-Process $report