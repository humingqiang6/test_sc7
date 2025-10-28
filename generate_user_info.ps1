# PowerShell script to get current user information and save to a randomly named .ps1 file

# Get current user information
$userInfo = @{
    Username = $env:USERNAME
    UserDomain = $env:USERDOMAIN
    ComputerName = $env:COMPUTERNAME
    UserPrincipalName = $env:USERDNSDOMAIN
    HomeDirectory = $env:HOMEDRIVE + $env:HOMEPATH
    UserProfile = $env:USERPROFILE
    FullName = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$env:USERNAME'").FullName
}

# Convert user info to a PowerShell data string
$userInfoString = "`$userInfo = @{`n"
foreach ($key in $userInfo.Keys) {
    if ($userInfo[$key]) {
        $userInfoString += "    $key = '$($userInfo[$key])'`n"
    } else {
        $userInfoString += "    $key = ''`n"
    }
}
$userInfoString += "}\n\n# Display the user information\n$userInfoString"

# Generate a random filename with .ps1 extension
$randomFileName = "UserInfo_" + (Get-Random -Maximum 99999) + ".ps1"

# Write the user information to the randomly named file
$userInfoString | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "User information saved to: $randomFileName"
Write-Host "User Information:"
$userInfo | Format-List