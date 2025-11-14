<powershell>
# Enable WinRM
winrm quickconfig -force

# Allow Basic Authentication and unencrypted connections
winrm set winrm/config/service/auth '@{Basic="true"}'
winrm set winrm/config/service '@{AllowUnencrypted="true"}'

# Enable PowerShell Remoting
Enable-PSRemoting -Force

# Set WinRM to auto-start
Set-Service -Name WinRM -StartupType Automatic

# Open WinRM HTTP port in firewall
netsh advfirewall firewall add rule name="WinRM HTTP" dir=in action=allow protocol=TCP localport=5985

# Restart WinRM service to apply settings
Restart-Service WinRM
</powershell>
