@echo off
:: ==========================================
:: Auto Run as Administrator (Do Not Modify)
:: ==========================================
net session >nul 2>&1
if %errorlevel% neq 0 (
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
    exit
)

title Professional Laptop Full Check
color 0A

:: Setting Output File Locations on Desktop
set FILE="%USERPROFILE%\Desktop\Laptop_Complete_Report.txt"
set BATTERY_FILE="%USERPROFILE%\Desktop\Battery_Report.html"
set DXDIAG_FILE="%USERPROFILE%\Desktop\DxDiag_Report.txt"

echo ==================================================
echo   System Check is Running... Please wait 1-2 mins
echo ==================================================

(
echo ==================================================
echo         LAPTOP COMPLETE DIAGNOSTIC REPORT
echo ==================================================
echo DATE: %date%
echo TIME: %time%
echo.

echo ================= SYSTEM =================
systeminfo | findstr /B /C:"OS Name" /C:"OS Version" /C:"System Manufacturer" /C:"System Model" /C:"System Type"

echo.
echo ================= CPU (REAL SPECS) =================
wmic cpu get Name,NumberOfCores,NumberOfLogicalProcessors,MaxClockSpeed

echo.
echo ================= RAM (FAKE RAM CHECK) =================
echo [Check if Manufacturer and Part Number match the claimed brand]
wmic MEMORYCHIP get BankLabel, Capacity, Speed, Manufacturer, PartNumber, MemoryType

echo.
echo ================= MEMORY USAGE =================
wmic OS get TotalVisibleMemorySize,FreePhysicalMemory

echo.
echo ================= DISK HEALTH ^& STORAGE (SMART CHECK) =================
echo [Status must be "OK". If "Pred Fail" or "Bad", DO NOT BUY]
wmic diskdrive get Model, Size, Status

echo.
echo ================= DRIVES ^& FREE SPACE =================
wmic logicaldisk get Caption, Size, FreeSpace

echo.
echo ================= GPU (GRAPHICS) =================
wmic path win32_videocontroller get Name, AdapterRAM, DriverVersion

echo.
echo ================= MOTHERBOARD ^& BIOS =================
wmic baseboard get Manufacturer, Product, SerialNumber
wmic bios get SerialNumber, SMBIOSBIOSVersion

echo.
echo ================= NETWORK ^& WIFI =================
wmic nic where "NetEnabled='true'" get Name, MACAddress

echo.
echo ================= BATTERY STATUS =================
wmic path Win32_Battery get EstimatedChargeRemaining, BatteryStatus

echo.
echo ================= WINDOWS LICENSE (FAKE OS CHECK) =================
echo [If it shows an Expiry Date, the Windows is CRACKED/PIRATED]
cscript /nologo %windir%\system32\slmgr.vbs /xpr
cscript /nologo %windir%\system32\slmgr.vbs /dli

echo.
echo ================= ORIGINAL PRODUCT KEY =================
wmic path softwarelicensingservice get OA3xOriginalRawProductKey

echo.
echo ================= SSD TRIM STATUS =================
echo [0 = Enabled (Good for SSD), 1 = Disabled]
fsutil behavior query DisableDeleteNotify

echo.
echo ================= END OF REPORT =================

)> %FILE%

:: ==========================================
:: SILENT BACKGROUND TASKS (No Freezing)
:: ==========================================

echo Saving Battery Health Report...
powercfg /batteryreport /output %BATTERY_FILE% >nul 2>&1

echo Saving Detailed DirectX (DxDiag) Report...
dxdiag /t %DXDIAG_FILE% >nul 2>&1

echo.
echo ==================================================
echo ALL REPORTS SAVED SUCCESSFULLY ON DESKTOP!
echo ==================================================
echo 1. Laptop_Complete_Report.txt (Main Report)
echo 2. Battery_Report.html (Real Battery Health)
echo 3. DxDiag_Report.txt (Detailed Display/Audio info)
echo ==================================================
pause