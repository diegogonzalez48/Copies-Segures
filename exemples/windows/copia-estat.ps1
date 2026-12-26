#Requires -RunAsAdministrator
#Requires -Version 5.1
<#
.SYNOPSIS
    Còpia de l'estat del sistema d'un controlador de domini, i comprovació que és recent.
.EXAMPLE
    .\copia-estat.ps1 -Desti E:
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)][ValidatePattern('^[A-Za-z]:$')][string]$Desti,
    [int]$HoresMaxim = 26
)
$ErrorActionPreference = 'Stop'

if (-not (Get-WindowsFeature Windows-Server-Backup).Installed) {
    Install-WindowsFeature Windows-Server-Backup | Out-Null
}
if ($Desti -eq $env:SystemDrive) { throw 'La còpia no pot anar al disc del sistema.' }

wbadmin start systemstatebackup "-backupTarget:$Desti" -quiet
if ($LASTEXITCODE -ne 0) { throw "wbadmin ha fallat amb el codi $LASTEXITCODE" }

$darrera = (Get-WBSummary).LastSuccessfulBackupTime
$hores = ((Get-Date) - $darrera).TotalHours
if ($hores -gt $HoresMaxim) { throw "L'última còpia correcta té $([int]$hores) hores" }
Write-Output "Còpia correcta: $darrera"
