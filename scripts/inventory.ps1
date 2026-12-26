# Writes CPU, RAM, disk and OS of both nodes into one CSV file.
# Usage: .\inventory.ps1 [-OutFile inventory.csv]
param(
    [switch]$LocalOnly,
    [string]$OutFile = 'inventory.csv',
    [string]$LinuxHost = 'nurbolat@10.0.2.5'
)
$ErrorActionPreference = 'Stop'

function Get-LocalRow {
    $os = Get-CimInstance Win32_OperatingSystem
    $cs = Get-CimInstance Win32_ComputerSystem
    $cpu = Get-CimInstance Win32_Processor | Select-Object -First 1
    $disk = (Get-CimInstance Win32_DiskDrive | Measure-Object -Property Size -Sum).Sum
    $culture = [Globalization.CultureInfo]::InvariantCulture
    $values = @(
        $env:COMPUTERNAME,
        $os.Caption,
        $cpu.Name.Trim(),
        $cs.NumberOfLogicalProcessors,
        ($cs.TotalPhysicalMemory / 1GB).ToString('0.0', $culture),
        ($disk / 1GB).ToString('0.0', $culture)
    )
    ($values | ForEach-Object { '"' + $_ + '"' }) -join ','
}

if ($LocalOnly) {
    Get-LocalRow
    return
}

$linuxRow = ssh $LinuxHost 'bash capstone/scripts/inventory.sh --local-only'
if ($LASTEXITCODE -ne 0) { throw 'Inventory on the Linux node failed' }
$header = '"hostname","os","cpu","logical_cpus","ram_gb","disk_gb"'
Set-Content -Path $OutFile -Value @($header, (Get-LocalRow), $linuxRow) -Encoding UTF8
Write-Output "written: $OutFile"
