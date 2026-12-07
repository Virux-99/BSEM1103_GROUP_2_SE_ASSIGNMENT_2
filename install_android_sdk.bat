@echo off
set SDK_MANAGER=C:\Users\Administrator\AppData\Local\Android\sdk\cmdline-tools\latest-new\bin\sdkmanager.bat
call "%SDK_MANAGER%" "platform-tools" "platforms;android-36" "build-tools;28.0.3"
