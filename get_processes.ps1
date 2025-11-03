# PowerShell script to get list of processes and save to a file with random name
$processes = Get-Process
$fileName = "processes_" + (Get-Date -Format FileDateTime) + ".csv"
$processes | Export-Csv -Path $fileName -NoTypeInformation
Write-Output "Processes saved to $fileName"