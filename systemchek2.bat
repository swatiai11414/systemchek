@echo off
:: ==========================================
:: Auto Run as Administrator
:: ==========================================
net session >nul 2>&1
if %errorlevel% neq 0 (
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
    exit
)

title Advanced Forensic ^& Security Check
color 0C

:: ==========================================
:: FIXED: Saving file in the SAME FOLDER where this script is located
:: ==========================================
set ADV_FILE="%~dp0Laptop_Advanced_Forensic.txt"

:: Delete old file if exists to start fresh
if exist %ADV_FILE% del %ADV_FILE%

echo ==================================================
echo   Running Deep Forensic ^& Security Scan...
echo   Please wait 10-20 seconds...
echo ==================================================

echo ================================================== >> %ADV_FILE%
echo        LAPTOP ADVANCED FORENSIC ^& SECURITY REPORT >> %ADV_FILE%
echo ================================================== >> %ADV_FILE%
echo DATE: %date% >> %ADV_FILE%
echo TIME: %time% >> %ADV_FILE%
echo. >> %ADV_FILE%

echo ================= 1. SYSTEM UPTIME ^& INSTALL DATE ================= >> %ADV_FILE%
systeminfo | findstr /B /C:"Original Install Date" /C:"System Boot Time" >> %ADV_FILE%
echo. >> %ADV_FILE%

echo ================= 2. SYSTEM CRASH ^& BSOD HISTORY ================= >> %ADV_FILE%
wevtutil qe System /q:"*[System[(Level=1 or Level=2)]]" /c:10 /f:text >> %ADV_FILE%
echo. >> %ADV_FILE%

echo ================= 3. USB CONNECTION HISTORY ================= >> %ADV_FILE%
reg query HKLM\SYSTEM\CurrentControlSet\Enum\USBSTOR >> %ADV_FILE%
echo. >> %ADV_FILE%

echo ================= 4. ACTIVE NETWORK CONNECTIONS (SPYWARE CHECK) ================= >> %ADV_FILE%
netstat -ano | findstr ESTABLISHED >> %ADV_FILE%
echo. >> %ADV_FILE%

echo ================= 5. ANTIVIRUS ^& FIREWALL STATUS ================= >> %ADV_FILE%
netsh advfirewall show allprofiles state >> %ADV_FILE%
wmic /namespace:\\root\SecurityCenter2 path AntiVirusProduct get displayName,productState >> %ADV_FILE%
echo. >> %ADV_FILE%

echo ================= 6. ADVANCED WI-FI STABILITY ================= >> %ADV_FILE%
netsh wlan show interfaces >> %ADV_FILE%
echo. >> %ADV_FILE%

echo ================= 7. HIDDEN STARTUP PROGRAMS ================= >> %ADV_FILE%
wmic startup get Caption, Command, Location >> %ADV_FILE%
echo. >> %ADV_FILE%

echo ================= 8. THERMAL / TEMPERATURE CHECK ================= >> %ADV_FILE%
wmic /namespace:\\root\wmi PATH MSAcpi_ThermalZoneTemperature get CurrentTemperature, InstanceName 2>nul >> %ADV_FILE%
echo. >> %ADV_FILE%

echo ================= END OF FORENSIC REPORT ================= >> %ADV_FILE%

echo ==================================================
echo ADVANCED REPORT SAVED SUCCESSFULLY!
echo Location: The file is saved exactly where this script is placed.
echo ==================================================
pause