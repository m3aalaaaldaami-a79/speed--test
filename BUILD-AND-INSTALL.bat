@echo off
chcp 65001 >nul
echo ===================================================
echo   HTML2APK Studio Pro - Local Build & USB Install
echo   App: alaa speedtest | قياس سرعة الإ (com.html2apk.mytasks)
echo ===================================================
call npm install
if not exist android call npx cap add android
call npx cap sync android
cd android
call gradlew.bat assembleDebug
set APK_PATH=app\build\outputs\apk\debug\app-debug.apk
if exist "%APK_PATH%" (
  echo.
  echo [OK] APK Built Successfully: %APK_PATH%
  where adb >nul 2>nul
  if %errorlevel%==0 (
    echo Installing on connected Android phone via USB...
    adb install -r "%APK_PATH%"
  ) else (
    echo Copy %APK_PATH% to your phone to install.
  )
) else (
  echo [ERROR] Build failed. Check JDK 17 and Android SDK 34 setup.
)
pause