param([Parameter(Mandatory = $true)][ValidateSet('install', 'remove', 'status')][string]$Action, [string]$Program = '')

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

$roots = @('HKCU:\Software\Classes\*\shell\BloodType', 'HKCU:\Software\Classes\Directory\shell\BloodType')

function Remove-Menu {
    foreach ($root in $roots) {
        if (Test-Path -LiteralPath $root) { Remove-Item -LiteralPath $root -Recurse -Force }
    }
}

function Set-Value([string]$Key, [string]$Name, [string]$Value) {
    $part = $Key -replace '^HKCU:\\', ''
    $open = [Microsoft.Win32.Registry]::CurrentUser.CreateSubKey($part)
    try { $open.SetValue($Name, $Value) } finally { $open.Close() }
}

function Add-Entry([string]$Root, [int]$Number, [string]$Label, [string]$Command) {
    $key = '{0}\shell\{1:d3}' -f $Root, $Number
    Set-Value $key 'MUIVerb' $Label
    Set-Value "$key\command" '' $Command
}

if ($Action -eq 'status') {
    if (Test-Path -LiteralPath $roots[0]) { 'installed' } else { 'not installed' }
    exit 0
}

if ($Action -eq 'remove') {
    Remove-Menu
    'Removed "Send via BloodType" from Explorer.'
    exit 0
}

if (-not $Program) {
    $found = Get-Command 'blood-type.exe' -ErrorAction SilentlyContinue
    if ($found) { $Program = $found.Source }
}
if (-not $Program -or -not (Test-Path -LiteralPath $Program -PathType Leaf)) {
    [Console]::Error.WriteLine('BloodType is not installed here. Give its program with -Program PATH.')
    exit 1
}
$Program = (Resolve-Path -LiteralPath $Program).Path

$places = @()
$said = & $Program places 2>$null
if ($LASTEXITCODE -eq 0 -and $said) { $places = @((ConvertFrom-Json ($said -join '')).places) }

Remove-Menu
foreach ($root in $roots) {
    Set-Value $root 'MUIVerb' 'Send via BloodType'
    Set-Value $root 'SubCommands' ''
    Set-Value $root 'Icon' $Program
    $number = 0
    foreach ($place in $places) {
        if ($place.id -match '["%]') { continue }
        if ($root -like '*Directory*' -and -not $place.folders) { continue }
        $number += 1
        Add-Entry $root $number ($place.label -replace '&', '&&') ('"{0}" send --to "{1}" "%1"' -f $Program, $place.id)
    }
    Add-Entry $root 999 'Choose in BloodType...' ('"{0}" load "%1"' -f $Program)
}
'Installed "Send via BloodType" in the right-click menu of Explorer. On Windows 11 it is under "Show more options".'
'Run this again after your places change. Explorer keeps the list from now.'
