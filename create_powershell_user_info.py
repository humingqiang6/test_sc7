import os
import random
import string

def generate_random_filename(extension=".ps1"):
    """生成随机文件名"""
    letters = string.ascii_letters + string.digits
    random_part = ''.join(random.choice(letters) for i in range(8))
    return f"{random_part}{extension}"

def create_powershell_script():
    """创建获取当前用户信息的PowerShell脚本"""
    powershell_content = '''# PowerShell脚本：获取当前用户信息
Write-Host "当前用户信息："

# 获取当前用户名
$username = $env:USERNAME
Write-Host "用户名: $username"

# 获取当前用户域
$domain = $env:USERDOMAIN
Write-Host "用户域: $domain"

# 获取用户全名
$userFullName = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$username'").FullName
Write-Host "用户全名: $userFullName"

# 获取用户SID
$userSID = (New-Object System.Security.Principal.NTAccount($env:USERDOMAIN, $username)).Translate([System.Security.Principal.SecurityIdentifier]).Value
Write-Host "用户SID: $userSID"

# 获取用户主目录
$userHome = $env:USERPROFILE
Write-Host "用户主目录: $userHome"

# 获取当前登录时间
$loginTime = (Get-WmiObject -Class Win32_LogonSession -Filter "LogonId=(Get-Process -PID $PID).SessionId" | Where-Object {$_.LogonType -eq 2}).StartTime
Write-Host "登录时间: $loginTime"

Write-Host "脚本执行完成！"
'''

    # 生成随机文件名
    random_filename = generate_random_filename(".ps1")
    
    # 将PowerShell脚本内容写入文件
    with open(random_filename, 'w', encoding='utf-8') as f:
        f.write(powershell_content)
    
    print(f"PowerShell脚本已保存到: {random_filename}")
    return random_filename

if __name__ == "__main__":
    create_powershell_script()