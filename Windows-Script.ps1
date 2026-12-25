#Windows-Script checks the current windows settings in relation to what might have to be changed for proper security windows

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

#This report file contains the output of the script 
$report = "report.txt"
"---Windows-Script Security-check---" | Out-File $report




#----How the script works------#
#Each number represents a check of a settings current state throught the IF conditional statement
#Depending on the current state, the output is going to differ
#The variables hold the information of the current state while the commands imports information about the current state
#------------------------------#












#1 Check Firewall 
$firewall = Get-NetFireWallProfile

if ($firewall.Enabled -contains $false) {
    "[WARNING] Firewall is OFF in one or more of the profiles [FIX] > Turn it/them on" | Out-File $report -Append 
    }
    else {
      "[CORRECT] All Firewall profiles are configured correct > no need to change anything"| Out-File $report -Append
        }
    

#2 Check UAC
$uac = (Get-ItemProperty "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System").EnableLUA
if ($uac -eq 1) {
    "[CORRECT] UAC is enabled > no need to change anything" | Out-File $report -Append

}
else {
    "[WARNING] UAC is turned OFF [FIX] > Turn it on" | Out-File $report -Append
}

#3 Check Windows Defender
$defender = (Get-MpComputerStatus).RealTimeProtectionEnabled

if ($defender -eq $true) {
    "[CORRECT] Your Windows-Defender real-time protection is ON > no need to change anything" | Out-File $report -Append
}
else {
    "[WARNING] Windows-Defender real-time protection is OFF [FIX] > Turn it on" | Out-File $report -Append
}


#4 Check Guest account
$guest = Get-localUser | Where-Object {$_.Name -eq "Guest"}
if ($guest.Enabled -eq $true) {
    "[WARNING] Guest account is enabled [FIX] > Disable Guest account" | Out-File $report -Append
}

else {
    "[CORRECT] Guest account is disabled > no need to change anything" | Out-File $report -Append
}




#5 Check Remote Desktop 

$remotedesktop = (Get-ItemProperty "HKLM:\SYSTEM\CurrentControlSet\Control\Terminal Server").fDenyTSConnections

if ($remotedesktop -eq 1) 
{
"[CORRECT] Remote Desktop is disabled > no need to change anything" | Out-File $report -Append
}
else {
    "[THIS IS A WARNING ] Remote Desktop is ENABLED [FIX] > Disable it if it's not being used" | Out-File $report -Append
}


#6 Check hidden file extensions

$ext = (Get-ItemProperty "HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced").HideFileExt
if ($ext -eq 0) {
    "[CORRECT] File extensions are being shown > no need to change anything" | Out-File $report -Append
}
else {
    "[WARNING] File extensions are not being shown, they are currently HIDDEN [FIX] > Show them (Helps to spot possible fake files)" | Out-File $report -Append
}

