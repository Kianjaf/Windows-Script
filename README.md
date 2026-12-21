 ## Windows-Script
A PowerShell script that checks Windows security settings and reports what should be changed
# What does it do?
It reads several windows settings regarding security and then compares them to what should be changed 
# The result is written in a report.txt file


 ## Requirements (script)
Windows 10/11
Powershell 5.1 or a later version
Needs to be ran as an administrator for the wanted results

 ## How to run the script
1: Open Windows PowerShell > in the folder that belongs to the script
2. Run `.\Windows-Script.ps1` in the terminal
3. Open the report `report.txt` for the results


 ## Features that are being worked on
- More Security checks 
- Ability to detect proccesess from questionable locations
- A function that monitors processes (port+process+CPU) in correlation to eatchother
