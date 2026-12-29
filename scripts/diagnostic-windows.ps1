<#
.SYNOPSIS
  Diagnostic réseau PcNETWORK (Windows 10/11). Ne modifie pas la configuration ; écrit seulement son rapport dans rapports/.
.EXAMPLE
  .\diagnostic-windows.ps1 -Hosts PC-BUREAU,NAS-MAISON
#>
param(
    [string]$Gateway,
    [string[]]$Hosts = @(),
    [string]$DnsTestName = "example.com",
    [string]$InternetIP = "1.1.1.1",
    [string]$ReportDir = (Join-Path $PSScriptRoot "rapports")
)

$null = New-Item -ItemType Directory -Force -Path $ReportDir
$ReportFile = Join-Path $ReportDir ("diagnostic-windows-{0:yyyyMMdd-HHmmss}.txt" -f (Get-Date))
$script:Report = New-Object System.Collections.Generic.List[string]
$script:Fail = 0
$script:Warn = 0

function Out-Line([string]$Text, [string]$Color = "White") {
    Write-Host $Text -ForegroundColor $Color
    $script:Report.Add($Text)
}
function Ok($m)   { Out-Line "[OK]    $m" "Green" }
function Warn($m) { $script:Warn++; Out-Line "[WARN]  $m" "Yellow" }
function Ko($m)   { $script:Fail++; Out-Line "[ECHEC] $m" "Red" }
function Title($m){ Out-Line "" ; Out-Line "=== $m ===" "Cyan" }

Out-Line "PcNETWORK - Diagnostic Windows"
Out-Line ("Date : {0}" -f (Get-Date -Format "yyyy-MM-dd HH:mm:ss"))
Out-Line ("Machine : {0}" -f $env:COMPUTERNAME)
Out-Line ("Système : {0}" -f (Get-CimInstance Win32_OperatingSystem).Caption)

Title "1. Cartes réseau et vitesse négociée"
$adapters = Get-NetAdapter | Where-Object Status -eq "Up"
if (-not $adapters) { Ko "Aucune carte réseau active" }
foreach ($a in $adapters) {
    $mbps = if ($a.TransmitLinkSpeed) { [math]::Round($a.TransmitLinkSpeed / 1e6) } else { 0 }
    $line = "{0} ({1}) : {2} Mb/s" -f $a.Name, $a.InterfaceDescription, $mbps
    $isWifi = $a.PhysicalMediaType -match "802.11|Native 802.11"
    if ($isWifi)          { Ok "$line [Wi-Fi]" }
    elseif ($mbps -le 0)  { Warn "$line : vitesse négociée non disponible" }
    elseif ($mbps -le 100) { Warn "$line : vitesse faible (câble Cat5 ou port 100 Mb/s ?)" }
    else                   { Ok $line }
}

Title "2. Adresses IP"
$ips = Get-NetIPAddress -AddressFamily IPv4 -ErrorAction SilentlyContinue |
       Where-Object { $_.IPAddress -ne "127.0.0.1" }
foreach ($ip in $ips) {
    $addr = $ip.IPAddress
    if ($addr -like "169.254.*") {
        Ko "$addr sur $($ip.InterfaceAlias) : adresse APIPA, DHCP défaillant (câble, port du switch, DHCP du routeur)"
    } elseif ($addr -like "192.168.10.*") {
        Ok "$addr sur $($ip.InterfaceAlias) (réseau PcNETWORK)"
    } else {
        Warn "$addr sur $($ip.InterfaceAlias) : hors du plan 192.168.10.x"
    }
}

Title "3. Passerelle"
$defRoute = Get-NetRoute -DestinationPrefix "0.0.0.0/0" -ErrorAction SilentlyContinue |
            Sort-Object RouteMetric, InterfaceMetric | Select-Object -First 1
if ($defRoute) { Out-Line "Passerelle détectée : $($defRoute.NextHop)" }
if (-not $Gateway -and $defRoute) { $Gateway = $defRoute.NextHop }
if (-not $Gateway) { $Gateway = "192.168.10.1" }
if (Test-Connection -ComputerName $Gateway -Count 2 -Quiet) { Ok "Passerelle $Gateway répond au ping" }
else { Ko "Passerelle $Gateway injoignable (mauvais sous-réseau ou câble défectueux)" }

Title "4. DNS"
$dns = Get-DnsClientServerAddress -AddressFamily IPv4 | Where-Object ServerAddresses
foreach ($d in $dns) { Out-Line ("Serveurs DNS {0} : {1}" -f $d.InterfaceAlias, ($d.ServerAddresses -join ", ")) }
try {
    $null = Resolve-DnsName $DnsTestName -Type A -ErrorAction Stop
    Ok "Résolution DNS de $DnsTestName réussie"
} catch { Ko "Résolution DNS de $DnsTestName impossible" }

Title "5. Internet"
if (Test-Connection -ComputerName $InternetIP -Count 2 -Quiet) { Ok "Internet joignable ($InternetIP)" }
else { Ko "Internet injoignable ($InternetIP)" }

if ($Hosts.Count -gt 0) {
    Title "6. Machines du réseau"
    foreach ($h in $Hosts) {
        if (Test-Connection -ComputerName $h -Count 2 -Quiet) { Ok "$h répond" }
        else { Ko "$h injoignable (réseau Privé ? découverte ? pare-feu ?)" }
    }
}

Title "7. Profil réseau"
Get-NetConnectionProfile | ForEach-Object {
    if ($_.NetworkCategory -eq "Public") { Warn "$($_.Name) est en réseau Public : passez en Privé pour le partage" }
    else { Ok "$($_.Name) : $($_.NetworkCategory)" }
}

Title "Résumé"
Out-Line ("Échecs : {0} | Avertissements : {1}" -f $script:Fail, $script:Warn)
$script:Report | Out-File -FilePath $ReportFile -Encoding utf8
Write-Host "`nRapport enregistré : $ReportFile" -ForegroundColor Cyan
exit ([int]($script:Fail -gt 0))
