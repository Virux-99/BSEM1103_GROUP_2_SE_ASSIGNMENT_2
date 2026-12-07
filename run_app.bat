@echo off
setlocal
cd /d "%~dp0"

set "FLUTTER=C:\src\flutter\bin\flutter.bat"
if not exist "%FLUTTER%" (
    set "FLUTTER="
    for /f "delims=" %%P in ('where flutter.bat 2^>nul') do if not defined FLUTTER set "FLUTTER=%%P"
)
if not defined FLUTTER (
    echo Flutter was not found. Add Flutter to PATH or update run_app.bat.
    exit /b 1
)

if exist "build" (
    icacls "build" /inheritance:e /grant:r "*S-1-5-32-544:(OI)(CI)F" "*S-1-5-18:(OI)(CI)F" "%USERNAME%:(OI)(CI)F" >nul 2>&1
    icacls "build" /remove:g Everyone >nul 2>&1
    rmdir /s /q "build" >nul 2>&1
)

call "%FLUTTER%" pub get
if errorlevel 1 exit /b 1

call "%FLUTTER%" run -d chrome
exit /b %errorlevel%
