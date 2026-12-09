# Shares the demo-projects site with teammates on the same office network / Wi-Fi.
# They open the address printed below. Close this window (or Ctrl+C) to stop sharing.
# First run: Windows may ask to allow Python through the firewall: tick "Private networks" only.
$site = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $site
$ip = (Get-NetIPAddress -AddressFamily IPv4 | Where-Object { $_.PrefixOrigin -ne 'WellKnown' -and $_.IPAddress -notlike '169.254*' } | Select-Object -First 1).IPAddress
Write-Host ""
Write-Host "Teammates open:  http://$($ip):8765/" -ForegroundColor Green
Write-Host "Only people on this network can reach it, and only while this window is open."
Write-Host ""
& "D:/Bledner AI/sam_env/Scripts/python.exe" -m http.server 8765 --bind 0.0.0.0
