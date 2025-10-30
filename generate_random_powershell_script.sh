#!/bin/bash

# Script to generate a random-named .ps1 file containing PowerShell code to get current user information

# Generate a random number for the filename
random_number=$((RANDOM % 10000))

# Create the random filename
random_filename="user-info-${random_number}.ps1"

# Create the PowerShell script content
cat > "$random_filename" << 'EOF'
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
EOF

echo "Created random-named PowerShell script: $random_filename"
echo "File content saved successfully."