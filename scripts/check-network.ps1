# PcNETWORK - diagnostic reseau Windows
# Usage : powershell -ExecutionPolicy Bypass -File .\check-network.ps1

Write-Host "=== Configuration IP ===" -ForegroundColor Cyan
ipconfig

Write-Host "`n=== Passerelle par defaut ===" -ForegroundColor Cyan
$gateway = (Get-NetRoute -DestinationPrefix "0.0.0.0/0" -ErrorAction SilentlyContinue |
    Sort-Object RouteMetric | Select-Object -First 1).NextHop

if ($gateway) {
    Write-Host "Passerelle : $gateway"
    Test-Connection -ComputerName $gateway -Count 4
} else {
    Write-Warning "Aucune passerelle par defaut trouvee."
}

Write-Host "`n=== Resolution DNS ===" -ForegroundColor Cyan
Resolve-DnsName example.com -ErrorAction SilentlyContinue |
    Select-Object -First 3 Name, IPAddress

Write-Host "`nDiagnostic termine."
