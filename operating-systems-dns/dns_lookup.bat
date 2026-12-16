@echo off
setlocal enabledelayedexpansion

rem Check if too many parameters are entered
if "%~2" neq "" (
echo Too many parameters entered.
exit /b 1
)

rem Function to perform DNS lookup
:lookup
set filename=%1

rem Check if the user provided a filename as a command-line argument
if "%filename%" == "" (
rem If no filename provided, display menu
:menu
echo Please select the option you want to proceed:
echo 1) Input a domain name
echo 2) Quit from the program
set /p choice=Enter your choice:

rem Process user choice
if "%choice%" == "1" (
set /p domain=Enter the domain name:
echo.
call :get_ip !domain!
goto :menu
) elseif "%choice%" == "2" (
exit /b 0
) else (
echo Invalid choice. Please enter 1 or 2.
goto :menu
)
) else (
rem If filename provided, read domains from file
for /f "tokens=*" %%a in (%filename%) do (
call :get_ip %%a
)
)

exit /b 0

rem Function to get IP address for a domain
:get_ip
set domain=%1
echo Domain: !domain!
for /f "tokens=2 delims=: " %%b in ('nslookup !domain! ^| findstr /c:"Address:"') do (
echo IP Address: %%b
)
echo -----------------------------
