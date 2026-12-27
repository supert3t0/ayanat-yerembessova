param(
    [Parameter(Mandatory = $true)]
    [ValidatePattern('^[a-z_][a-z0-9_-]{0,31}$')]
    [string]$Username,

    [Parameter(Mandatory = $true)]
    [ValidateLength(1, 80)]
    [string]$FullName,

    [string]$GroupName = 'Tenge-Flow'
)

$ErrorActionPreference = 'Stop'

$UserRoot = 'C:\TengeFlowData\Users'
$UserFolder = Join-Path $UserRoot $Username

# Ensure the local employee group exists.
$group = Get-LocalGroup -Name $GroupName -ErrorAction SilentlyContinue
if (-not $group) {
    New-LocalGroup -Name $GroupName -Description 'Tenge Flow employees' | Out-Null
    Write-Output "Created Windows group: $GroupName"
}
else {
    Write-Output "Windows group already exists: $GroupName"
}

# Ensure the local account exists. Existing account passwords are not changed.
$user = Get-LocalUser -Name $Username -ErrorAction SilentlyContinue
if (-not $user) {
    $securePassword = Read-Host "Enter a password for the new Windows user $Username" -AsSecureString
    New-LocalUser -Name $Username -FullName $FullName -Password $securePassword `
        -Description 'Created by onboarding automation' | Out-Null
    Write-Output "Created Windows user: $Username"
}
else {
    Write-Output "Windows user already exists: password was not changed: $Username"
}

# Ensure membership without adding a duplicate.
$member = Get-LocalGroupMember -Group $GroupName -ErrorAction SilentlyContinue |
    Where-Object {
        $_.Name -match "\\$([regex]::Escape($Username))$" -or $_.Name -eq $Username
    }

if (-not $member) {
    Add-LocalGroupMember -Group $GroupName -Member $Username
    Write-Output "$Username added to $GroupName"
}
else {
    Write-Output "$Username is already a member of $GroupName"
}

# Ensure the employee folder exists.
New-Item -ItemType Directory -Path $UserFolder -Force | Out-Null

Write-Output "Windows onboarding complete: user=$Username group=$GroupName folder=$UserFolder"
