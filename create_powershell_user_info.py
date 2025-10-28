import os
import random
import string

def generate_random_filename():
    """Generate a random .ps1 filename"""
    random_part = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    return f"UserInfo_{random_part}.ps1"

def get_powershell_script_content():
    """Return the PowerShell script content to get user information"""
    return '''# PowerShell script to get current user information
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

# Save the user information to a file
$output = @"
Current User Information:
Username: $($userInfo.Username)
User Domain: $($userInfo.UserDomain)
Computer Name: $($userInfo.ComputerName)
User Principal Name: $($userInfo.UserPrincipalName)
Home Directory: $($userInfo.HomeDirectory)
User Profile: $($userInfo.UserProfile)
"@

# Generate a random filename and save the information
$randomFileName = "UserInfo_" + (Get-Random -Maximum 99999) + ".txt"
$output | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "User information saved to: $randomFileName"
'''

def main():
    # Generate random filename
    random_filename = generate_random_filename()
    
    # Get the PowerShell script content
    ps_script_content = get_powershell_script_content()
    
    # Write the PowerShell script to the randomly named file
    with open(random_filename, 'w') as f:
        f.write(ps_script_content)
    
    print(f"PowerShell script generated and saved as: {random_filename}")

if __name__ == "__main__":
    main()