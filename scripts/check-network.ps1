<#
.SYNOPSIS
  PcNETWORK - Diagnostic rapide Windows. Lecture seule, aucun rapport écrit.
.EXAMPLE
  .\check-network.ps1
  .\check-network.ps1 -Gateway 192.168.10.1
#>
param(
    [string]$Gateway
)

$fail = 0

Write-Host "=== Configuration IP ===" -ForegroundColor Cyan
ipconfig

Write-Host "`n=== Passerelle par défaut ===" -ForegroundColor Cyan
if (-not $Gateway) {
    $Gateway = (Get-NetRoute -DestinationPrefix "0.0.0.0/0" -ErrorAction SilentlyContinue |
        Sort-Object RouteMetric, InterfaceMetric |
        Select-Object -First 1).NextHop
}

if ($Gateway) {
    Write-Host "Passerelle : $Gateway"
    if (Test-Connection -ComputerName $Gateway -Count 2 -Quiet) {
        Write-Host "[OK]    La passerelle répond au ping." -ForegroundColor Green
    } else {
        Write-Host "[ECHEC] La passerelle ne répond pas au ping." -ForegroundColor Red
        $fail = 1
    }
} else {
    Write-Warning "Aucune passerelle par défaut trouvée."
    $fail = 1
}

Write-Host "`n=== Résolution DNS ===" -ForegroundColor Cyan
try {
    Resolve-DnsName example.com -Type A -ErrorAction Stop |
        Select-Object -First 3 Name, IPAddress
    Write-Host "[OK]    Résolution DNS de example.com réussie." -ForegroundColor Green
} catch {
    Write-Host "[ECHEC] Résolution DNS de example.com impossible." -ForegroundColor Red
    $fail = 1
}

Write-Host "`nDiagnostic terminé."
exit $fail
