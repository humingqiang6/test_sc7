# PowerShell script to get current user information
Write-Host "Getting current user information..."

# Get current user details
$currentUserInfo = Get-ComputerInfo
$user = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$currentUser = New-Object System.Security.Principal.WindowsPrincipal($user)

Write-Host "Username: $($user.Name)"
Write-Host "User Type: $($currentUser.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator))"
Write-Host "Current Directory: $(Get-Location)"

# Alternative method using environment variables
Write-Host "Alternative method using environment variables:"
Write-Host "Username: $env:USERNAME"
Write-Host "User Domain: $env:USERDOMAIN"
Write-Host "Computer Name: $env:COMPUTERNAME"
Write-Host "User Profile Path: $env:USERPROFILE"