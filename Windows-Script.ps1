#Windows-Script checks the current windows settings in relation to what might have to be changed for proper security

param (
    [switch]$Help,
    [switch]$Version
)

if ($Help)
{
    "Windows-Script - Creates a report regarding Windows security settings"
    "The script scans the current windows settings and afterwards creates the report.txt file"
    "In the report.txt file the user will be able to see which settings might need to be changed to optimize security"
    "Usage:"
    ".\Windows-Script.ps1          Runs the script"
    ".\Windows-Script.ps1 -Help    Shows the help output"
    ".\Windows-Script.ps1 -Version Shows the current version"

    exit 0
}

if ($Version)
{
    "Windows-Script v1.0"
    exit 0
}

$report = "report.txt"
Write-Host "---Windows-Script Security-check---"
"---Windows-Script Security-check---" | Out-File $report -Encoding UTF8

#1 Check Firewall
$firewall = Get-NetFireWallProfile
if ($firewall.Enabled -contains $false) {
	Write-Host "[WARNING] Firewall is OFF in one or more of the profiles [FIX] > Turn it/them on"
    "[WARNING] Firewall is OFF in one or more of the profiles [FIX] > Turn it/them on" | Out-File $report -Append -Encoding UTF8
}
else {
	Write-Host "[CORRECT] All Firewall profiles are configured correct > no need to change anything"   
"[CORRECT] All Firewall profiles are configured correct > no need to change anything" | Out-File $report -Append -Encoding UTF8
}

#2 Check UAC
$uac = (Get-ItemProperty "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System").EnableLUA
if ($uac -eq 1) {
	Write-Host "[CORRECT] UAC is enabled > no need to change anything"
   "[CORRECT] UAC is enabled > no need to change anything" | Out-File $report -Append -Encoding UTF8
}
else {
	Write-Host "[WARNING] UAC is turned OFF [FIX] > Turn it on"
  "[WARNING] UAC is turned OFF [FIX] > Turn it on" | Out-File $report -Append -Encoding UTF8
}

#3 Check Windows Defender
$defender = (Get-MpComputerStatus).RealTimeProtectionEnabled
if ($defender -eq $true) {
	Write-Host "[CORRECT] Your Windows-Defender real-time protection is ON > no need to change anything"
    "[CORRECT] Your Windows-Defender real-time protection is ON > no need to change anything" | Out-File $report -Append -Encoding UTF8
}
else {
	Write-Host "[WARNING] Windows-Defender real-time protection is OFF [FIX] > Turn it on"
    "[WARNING] Windows-Defender real-time protection is OFF [FIX] > Turn it on" | Out-File $report -Append -Encoding UTF8
}

#4 Check Guest account
$guest = Get-localUser | Where-Object {$_.Name -eq "Guest"}
if ($guest.Enabled -eq $true) {
	Write-Host "[WARNING] Guest account is enabled [FIX] > Disable Guest account"
    "[WARNING] Guest account is enabled [FIX] > Disable Guest account" | Out-File $report -Append -Encoding UTF8
}
else {
	Write-Host "[CORRECT] Guest account is disabled > no need to change anything"
    "[CORRECT] Guest account is disabled > no need to change anything" | Out-File $report -Append -Encoding UTF8
}

#5 Check Remote Desktop
$remotedesktop = (Get-ItemProperty "HKLM:\SYSTEM\CurrentControlSet\Control\Terminal Server").fDenyTSConnections
if ($remotedesktop -eq 1) {
	Write-Host "[CORRECT] Remote Desktop is disabled > no need to change anything"
    "[CORRECT] Remote Desktop is disabled > no need to change anything" | Out-File $report -Append -Encoding UTF8
}
else {
	Write-Host "[WARNING] Remote Desktop is ENABLED [FIX] > Disable it if it's not being used"
    "[WARNING] Remote Desktop is ENABLED [FIX] > Disable it if it's not being used" | Out-File $report -Append -Encoding UTF8
}

#6 Check hidden file extensions
$ext = (Get-ItemProperty "HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced").HideFileExt
if ($ext -eq 0) {
	Write-Host  "[CORRECT] File extensions are being shown > no need to change anything"
    "[CORRECT] File extensions are being shown > no need to change anything" | Out-File $report -Append -Encoding UTF8
}
else {
	Write-Host "[WARNING] File extensions are not being shown, they are currently HIDDEN [FIX] > Show them (Helps to spot possible fake files)"
    "[WARNING] File extensions are not being shown, they are currently HIDDEN [FIX] > Show them (Helps to spot possible fake files)" | Out-File $report -Append -Encoding UTF8
}

""
"The script has been executed. Check the report.txt file"