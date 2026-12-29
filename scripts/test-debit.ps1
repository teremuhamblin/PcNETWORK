<#
.SYNOPSIS
  Test de débit iperf3 (Windows). Prérequis : iperf3 dans le PATH.
.EXAMPLE
  .\test-debit.ps1 -Mode server
  .\test-debit.ps1 -Mode client -Server 192.168.10.20
#>
param(
    [Parameter(Mandatory)][ValidateSet("server", "client")][string]$Mode,
    [string]$Server,
    [ValidateRange(1, 300)][int]$Duration = 10,
    [ValidateRange(1, 16)][int]$Parallel = 1,
    [string]$ReportDir = (Join-Path $PSScriptRoot "rapports")
)

if (-not (Get-Command iperf3 -ErrorAction SilentlyContinue)) {
    Write-Host "iperf3 introuvable. Cherchez le paquet avec : winget search iperf3" -ForegroundColor Red
    exit 1
}

if ($Mode -eq "server") {
    Write-Host "Serveur iperf3 en écoute (port 5201). Ctrl+C pour arrêter." -ForegroundColor Cyan
    iperf3 -s
    exit $LASTEXITCODE
}

if (-not $Server) {
    Write-Host "Indiquez -Server <adresse IP>" -ForegroundColor Red
    exit 2
}

$null = New-Item -ItemType Directory -Force -Path $ReportDir
$file = Join-Path $ReportDir ("debit-windows-{0:yyyyMMdd-HHmmss}.txt" -f (Get-Date))

# Une seule mesure, en JSON, dont on affiche et enregistre le résumé.
$raw = iperf3 -c $Server -t $Duration -P $Parallel -J 2>$null
if ($LASTEXITCODE -ne 0 -or -not $raw) {
    Write-Host "[ECHEC] Le test iperf3 a échoué (serveur lancé sur $Server ? pare-feu ?)." -ForegroundColor Red
    exit 1
}

try {
    $json = $raw | ConvertFrom-Json -ErrorAction Stop
} catch {
    Write-Host "[ECHEC] Réponse iperf3 illisible." -ForegroundColor Red
    exit 1
}

$received = $json.end.sum_received.bits_per_second
if (-not $received) {
    Write-Host "[ECHEC] Aucun débit reçu dans le résultat iperf3." -ForegroundColor Red
    exit 1
}

$mbps = [math]::Round($received / 1e6)
$verdict = if ($mbps -ge 2000) { "2,5 GbE OK" }
           elseif ($mbps -ge 800) { "Gigabit OK" }
           elseif ($mbps -ge 90)  { "Faible : lien probablement négocié à 100 Mb/s ou Wi-Fi" }
           else { "Très faible : vérifiez câble, port, Wi-Fi" }

$lines = @(
    "PcNETWORK - Test de débit iperf3 (Windows)"
    "Serveur : $Server | Durée : $Duration s | Flux parallèles : $Parallel"
    "Débit mesuré : $mbps Mb/s -> $verdict"
)
$lines | Tee-Object -FilePath $file
Write-Host "Rapport enregistré : $file" -ForegroundColor Cyan
exit 0
