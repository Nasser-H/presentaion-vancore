# Serves the demo-projects site at http://localhost:8765/ (Ctrl+C to stop).
$site = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $site
Start-Process "http://localhost:8765/"
& "D:/Bledner AI/sam_env/Scripts/python.exe" -m http.server 8765 --bind 127.0.0.1
