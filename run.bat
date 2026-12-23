@echo off
setlocal
cd /d "%~dp0"

:: --- Elevate to administrator (needed to install cert and set system proxy) ---
net session >nul 2>&1
if errorlevel 1 (
  echo Requesting administrator privileges...
  powershell -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
  exit /b
)

if not exist "wx_video_download.exe" (
  echo [ERROR] wx_video_download.exe is missing.
  goto :end
)

:: --- Auto-prepare ffmpeg.exe (required for audio/mp3 export) ---
if not exist "ffmpeg.exe" (
  if not exist "assets\ffmpeg.zip" (
    echo [WARN] assets\ffmpeg.zip is missing - audio/mp3 export will fail.
    goto :start
  )
  echo ffmpeg.exe not found. Extracting from assets\ffmpeg.zip ...
  powershell -NoProfile -ExecutionPolicy Bypass -Command "Expand-Archive -Path 'assets\ffmpeg.zip' -DestinationPath '.' -Force"
)

:: Put this folder on PATH so the program can find ffmpeg via exec.LookPath.
:: Doing it here (after elevation) guarantees the started process inherits it.
if exist "ffmpeg.exe" (
  set "PATH=%~dp0;%PATH%"
) else (
  echo [WARN] ffmpeg.exe still not available - audio/mp3 export will fail.
)

:start
echo.
echo Starting wx_video_download.exe ...
echo Keep THIS window open while downloading.
echo When finished, press Ctrl+C in THIS window to restore the system proxy.
echo.
wx_video_download.exe

:end
echo.
pause
