# PowerShell script to generate a random-named .ps1 file with current user info code

# Generate random filename
$randomName = "user-info-" + (Get-Random -Maximum 10000) + ".ps1"

# Define the content to get current user information
$content = @'
# Get current user information
Write-Host "Getting current user information..."

# Get current user details
try {
    $user = [System.Security.Principal.WindowsIdentity]::GetCurrent()
    $currentUser = New-Object System.Security.Principal.WindowsPrincipal($user)

    Write-Host "Username: $($user.Name)"
    Write-Host "Is Administrator: $($currentUser.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator))"
    Write-Host "Current Directory: $(Get-Location)"

    # Alternative method using environment variables
    Write-Host "`nAlternative method using environment variables:"
    Write-Host "Username: $env:USERNAME"
    Write-Host "User Domain: $env:USERDOMAIN"
    Write-Host "Computer Name: $env:COMPUTERNAME"
    Write-Host "User Profile Path: $env:USERPROFILE"
    Write-Host "All Users Profile: $env:ALLUSERSPROFILE"
    Write-Host "App Data: $env:APPDATA"
    Write-Host "Local App Data: $env:LOCALAPPDATA"
}
catch {
    Write-Host "Error getting user information: $_"
}
'@

# Write the content to the random-named file
$content | Out-File -FilePath $randomName -Encoding UTF8

Write-Host "Created random-named PowerShell script: $randomName"
Write-Host "File content saved successfully."