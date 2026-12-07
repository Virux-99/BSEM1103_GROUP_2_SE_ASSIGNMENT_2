@echo off
set FLUTTER=C:\src\flutter\bin\flutter.bat
cd /d "%~dp0"
call "%FLUTTER%" pub get
if errorlevel 1 exit /b 1
call "%FLUTTER%" run -d chrome
pause
