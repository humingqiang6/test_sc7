# PowerShell script to get current user information and save to a randomly named .ps1 file

# Get current user information
Write-Host "Getting current user information..."

# Create a hashtable to store user information
$userInfo = @{
    Username = $env:USERNAME
    UserDomain = $env:USERDOMAIN
    ComputerName = $env:COMPUTERNAME
    UserPrincipalName = "$env:USERNAME@$env:USERDNSDOMAIN"
    HomeDirectory = $env:HOMEDRIVE + $env:HOMEPATH
    UserProfile = $env:USERPROFILE
}

# Display the user information
Write-Host "Current User Information:"
Write-Host "--------------------------"
foreach ($key in $userInfo.Keys) {
    Write-Host "$key : $($userInfo[$key])"
}

# Prepare content to save
$contentToSave = @"
# User Information Script - Generated on $(Get-Date)
`$userInfo = @{
    Username = '$($userInfo.Username)'
    UserDomain = '$($userInfo.UserDomain)'
    ComputerName = '$($userInfo.ComputerName)'
    UserPrincipalName = '$($userInfo.UserPrincipalName)'
    HomeDirectory = '$($userInfo.HomeDirectory)'
    UserProfile = '$($userInfo.UserProfile)'
}

Write-Host "Saved User Information:"
foreach (`$key in `$userInfo.Keys) {
    Write-Host "`$key : `$(`$userInfo[`$key])"
}
"@

# Generate a random filename with .ps1 extension
$randomFileName = "UserInfo_" + (Get-Random -Maximum 99999) + ".ps1"

# Save the content to the randomly named file
$contentToSave | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "PowerShell script with user information saved to: $randomFileName"