@echo off
set SDK_ROOT=C:\Users\Administrator\AppData\Local\Android\sdk
set AVDMANAGER=%SDK_ROOT%\cmdline-tools\latest-new\bin\avdmanager.bat
set EMULATOR=%SDK_ROOT%\emulator\emulator.exe
echo no | call "%AVDMANAGER%" create avd -n CrisisMonitor -k "system-images;android-36;google_apis;x86_64" --device "pixel_7" --force
start "" "%EMULATOR%" -avd CrisisMonitor
