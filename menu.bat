@echo off
:menu
cls
echo ==============================
echo Windows Options Menu
echo ==============================
echo 1. Device Manager
echo 2. Task Manager
echo 3. Control Panel
echo 4. Advanced Network Settings
echo 5. Minimize All Applications
echo 6. Close All Applications
echo 79. Shutdown (10 seconds delay)
echo 8. Exit
echo ==============================
set /p choice=Enter your choice (1-8):

if "%choice%"=="1" goto devicemgr
if "%choice%"=="2" goto taskmgr
if "%choice%"=="3" goto controlpanel
if "%choice%"=="4" goto advnetwork
if "%choice%"=="5" goto minimizeall
if "%choice%"=="6" goto closeall
if "%choice%"=="79" goto shutdown
if "%choice%"=="8" goto exit
echo Invalid choice. Please try again.
timeout /t 2 >nul
goto menu

:devicemgr
devmgmt.msc
goto menu

:taskmgr
taskmgr
goto menu

:controlpanel
control
goto menu

:advnetwork
start ms-settings:network-advancedsettings
goto menu

:minimizeall
powershell -Command "(New-Object -ComObject Shell.Application).ToggleDesktop()"
goto menu

:closeall
echo Closing all open applications...
powershell -Command "Get-Process | Where-Object {$_.MainWindowTitle -ne ''} | Stop-Process -Force"
echo All applications closed.
timeout /t 2 >nul
goto menu

:shutdown
shutdown /s /t 10
echo Shutdown scheduled in 10 seconds. To cancel, run 'shutdown /a' in CMD.
timeout /t 3 >nul
goto menu

:exit
exit /b
