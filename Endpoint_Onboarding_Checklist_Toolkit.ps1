#requires -Version 5.1
<#
.SYNOPSIS
    Endpoint Onboarding Checklist Toolkit.
.DESCRIPTION
    Generates a markdown and HTML checklist for Windows endpoint onboarding.
#>
[CmdletBinding()]
param([string]$OutputPath)

$RunStamp = Get-Date -Format 'yyyyMMdd_HHmmss'
if ([string]::IsNullOrWhiteSpace($OutputPath)) { $OutputPath = Join-Path ([Environment]::GetFolderPath('Desktop')) 'Endpoint_Onboarding_Checklists' }
New-Item -Path $OutputPath -ItemType Directory -Force | Out-Null
$tech = Read-Host 'Technician name'
$user = Read-Host 'Assigned user'
$asset = Read-Host 'Asset tag / serial'
$dept = Read-Host 'Department'
$device = $env:COMPUTERNAME
$date = Get-Date
$items = @(
'Confirm device name matches naming standard',
'Confirm Windows activation',
'Confirm local time zone and region',
'Confirm network connectivity',
'Confirm Microsoft 365 apps installed',
'Confirm email profile configured',
'Confirm OneDrive sign-in if required',
'Confirm printer access if required',
'Confirm security software status',
'Confirm BitLocker or encryption status if required',
'Confirm required line-of-business apps',
'Confirm browser defaults and bookmarks if required',
'Confirm user can sign in successfully',
'Confirm handover notes completed'
)
$md = @()
$md += "# Endpoint Onboarding Checklist"
$md += ""
$md += "- Date: $date"
$md += "- Technician: $tech"
$md += "- Assigned User: $user"
$md += "- Department: $dept"
$md += "- Computer: $device"
$md += "- Asset: $asset"
$md += ""
$md += "## Checklist"
foreach($item in $items){ $md += "- [ ] $item" }
$md += ""
$md += "## Notes"
$md += ""
$md += "## Sign-off"
$md += "- Technician: ____________________"
$md += "- User: ____________________"
$mdPath = Join-Path $OutputPath "endpoint_onboarding_$RunStamp.md"
$htmlPath = Join-Path $OutputPath "endpoint_onboarding_$RunStamp.html"
$md -join [Environment]::NewLine | Set-Content $mdPath -Encoding UTF8
$mdText = ($md -join [Environment]::NewLine) -replace '&','&amp;' -replace '<','&lt;' -replace '>','&gt;'
"<html><body><pre>$mdText</pre></body></html>" | Set-Content $htmlPath -Encoding UTF8
Write-Host "Checklist created: $mdPath" -ForegroundColor Green
Start-Process explorer.exe -ArgumentList "`"$OutputPath`"" -ErrorAction SilentlyContinue
