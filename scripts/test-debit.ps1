<#
.SYNOPSIS
  Test de débit iperf3 (Windows). Prérequis : iperf3 dans le PATH.
.EXAMPLE
  .\test-debit.ps1 -Mode server
  .\test-debit.ps1 -Mode client -Server 192.168.10.20
#>
param(
    [Parameter(Mandatory)][ValidateSet("server","client")][string]$Mode,
    [string]$Server,
    [int]$Duration = 10,
    [int]$Parallel = 1,
    [string]$ReportDir = (Join-Path $PSScriptRoot "rapports")
)

if (-not (Get-Command iperf3 -ErrorAction SilentlyContinue)) {
    Write-Host "iperf3 introuvable. Installation : winget install iperf3" -ForegroundColor Red
    exit 1
}

if ($Mode -eq "server") {
    Write-Host "Serveur iperf3 en écoute (port 5201). Ctrl+C pour arrêter." -ForegroundColor Cyan
    iperf3 -s
    exit
}

if (-not $Server) { Write-Host "Indiquez -Server <adresse IP>" -ForegroundColor Red; exit 1 }
$null = New-Item -ItemType Directory -Force -Path $ReportDir
$file = Join-Path $ReportDir ("debit-windows-{0:yyyyMMdd-HHmmss}.txt" -f (Get-Date))

$out = iperf3 -c $Server -t $Duration -P $Parallel 2>&1
$out | Tee-Object -FilePath $file

$json = iperf3 -c $Server -t 3 -J 2>$null | ConvertFrom-Json
if ($json.end.sum_received.bits_per_second) {
    $mbps = [math]::Round($json.end.sum_received.bits_per_second / 1e6)
    $verdict = if ($mbps -ge 2000) { "2,5 GbE OK" }
               elseif ($mbps -ge 800) { "Gigabit OK" }
               elseif ($mbps -ge 90)  { "Faible : lien probablement négocié à 100 Mb/s ou Wi-Fi" }
               else { "Très faible : vérifiez câble, port, Wi-Fi" }
    "`nDébit mesuré : $mbps Mb/s -> $verdict" | Tee-Object -FilePath $file -Append
}
Write-Host "Rapport enregistré : $file" -ForegroundColor Cyan
