<#
.SYNOPSIS
    Ships selected Windows Security & Sysmon events to Splunk HTTP Event Collector (HEC) as JSON.
    Built as a lightweight workaround for Windows 11 ARM64 VMs on Apple Silicon Macs where
    Splunk Universal Forwarder WinEventLog:// collection is not natively supported.

.NOTES
    - Run strictly inside your isolated home lab.
    - Pass real values at runtime (never hardcode HEC tokens or commit them to Git).
    - Replace <MAC_HOST_IP> with your VMware Fusion host-only/NAT gateway IP.
#>

param(
    [Parameter(Mandatory = $true)]
    [string]$SplunkHost,              # e.g., 192.168.x.1

    [Parameter(Mandatory = $true)]
    [string]$HecToken,                # Supply at runtime; do NOT hardcode

    [int]$HecPort = 8088,
    [int]$LookbackMinutes = 15,
    [switch]$UseHttp                  # Use only if HEC SSL is disabled inside isolated host-only lab
)

$scheme = if ($UseHttp) { "http" } else { "https" }
$uri = "${scheme}://${SplunkHost}:${HecPort}/services/collector/event"
$headers = @{ Authorization = "Splunk $HecToken" }
$startTime = (Get-Date).AddMinutes(-$LookbackMinutes)

function Send-LogBatch {
    param(
        [string]$LogName,
        [int[]]$EventIds,
        [string]$IndexName,
        [string]$SourceType
    )

    try {
        $events = Get-WinEvent -FilterHashtable @{
            LogName   = $LogName
            Id        = $EventIds
            StartTime = $startTime
        } -ErrorAction Stop
    } catch {
        Write-Host "[INFO] No matching events in $LogName for last $LookbackMinutes min."
        return
    }

    $sent = 0
    foreach ($ev in $events) {
        $payload = @{
            time       = [DateTimeOffset]::new($ev.TimeCreated.ToUniversalTime()).ToUnixTimeSeconds()
            host       = $env:COMPUTERNAME
            source     = $LogName
            sourcetype = $SourceType
            index      = $IndexName
            event      = @{
                EventCode   = $ev.Id
                TimeCreated = $ev.TimeCreated.ToString("o")
                Level       = $ev.LevelDisplayName
                Message     = $ev.Message
                RawXml      = $ev.ToXml()
            }
        } | ConvertTo-Json -Depth 5 -Compress

        Invoke-RestMethod -Uri $uri -Method Post -Headers $headers -Body $payload -ContentType "application/json" | Out-Null
        $sent++
    }
    Write-Host "[OK] Sent $sent events from $LogName -> index=$IndexName"
}

# Security events: failed logon (4625), account created (4720), scheduled task (4698), service installed (7045)
Send-LogBatch -LogName "Security" `
    -EventIds @(4624, 4625, 4698, 4720) `
    -IndexName "windows" `
    -SourceType "lab:win:security"

# Sysmon events: process create (1), network conn (3), process access (10), file create (11), DNS query (22)
Send-LogBatch -LogName "Microsoft-Windows-Sysmon/Operational" `
    -EventIds @(1, 3, 10, 11, 22) `
    -IndexName "sysmon" `
    -SourceType "lab:win:sysmon"
