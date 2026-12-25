@echo off
powershell -ExecutionPolicy Bypass -File ".\Windows-Script.ps1" %*
echo.
echo The script has executed. Check the report file (report.txt) for the results
pause