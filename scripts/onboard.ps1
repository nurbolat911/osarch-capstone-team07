# Creates one employee on the Windows node and on the Linux node.
# Usage (PowerShell as Administrator): .\onboard.ps1 -Username aigerim -Role accountant
param(
    [Parameter(Mandatory)][string]$Username,
    [Parameter(Mandatory)][ValidateSet('accountant', 'auditor', 'manager', 'partner')][string]$Role,
    [switch]$LocalOnly,
    [string]$LinuxHost = 'nurbolat@10.0.2.5',
    [string]$StaffDir = 'C:\Staff'
)
$ErrorActionPreference = 'Stop'

if ($Username -cnotmatch '^[a-z][a-z0-9_]{1,19}$') { throw "Bad username '$Username'" }
$Role = $Role.ToLower()
$group = "${Role}s"

# Every step checks first, so running the script twice changes nothing.
if (-not (Get-LocalGroup -Name $group -ErrorAction SilentlyContinue)) {
    New-LocalGroup -Name $group | Out-Null
    Write-Output "windows: group $group created"
}

if (-not (Get-LocalUser -Name $Username -ErrorAction SilentlyContinue)) {
    $plain = 'Tmp!' + [guid]::NewGuid().ToString('N').Substring(0, 10)
    New-LocalUser -Name $Username -Password (ConvertTo-SecureString $plain -AsPlainText -Force) | Out-Null
    Write-Output "windows: user $Username created, temporary password: $plain"
} else {
    Write-Output "windows: user $Username already exists"
}

# S-1-5-32-545 is the built-in Users group, needed to log in.
foreach ($g in @((Get-LocalGroup -SID 'S-1-5-32-545').Name, $group)) {
    if (-not (Get-LocalGroupMember -Group $g -Member $Username -ErrorAction SilentlyContinue)) {
        Add-LocalGroupMember -Group $g -Member $Username
        Write-Output "windows: $Username added to $g"
    }
}

$folder = Join-Path $StaffDir $Username
if (-not (Test-Path $folder)) {
    New-Item -ItemType Directory -Path $folder | Out-Null
    # Only the employee, Administrators and SYSTEM can open the folder.
    icacls $folder /inheritance:r /grant:r "${Username}:(OI)(CI)M" '*S-1-5-32-544:(OI)(CI)F' '*S-1-5-18:(OI)(CI)F' | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "icacls failed on $folder" }
    Write-Output "windows: folder $folder created"
}

if (-not $LocalOnly) {
    # -t lets sudo on Linux ask for its password.
    ssh -t $LinuxHost "bash capstone/scripts/onboard.sh $Username $Role --local-only"
    if ($LASTEXITCODE -ne 0) { throw 'Onboarding on the Linux node failed' }
}
Write-Output "done: $Username ($Role)"
