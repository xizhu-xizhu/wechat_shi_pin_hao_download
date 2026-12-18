@echo off
cd /d "%~dp0"
if not exist "wx_video_download.exe" (
  echo [ERROR] wx_video_download.exe is missing.
  pause
  exit /b 1
)
if not exist "ffmpeg.exe" (
  echo [WARN] ffmpeg.exe not found - audio/mp3 export will fail.
  echo         Run setup.bat first to extract it.
  echo         Video download still works.
  echo.
)
echo Requesting administrator privileges...
powershell -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '.\wx_video_download.exe' -WorkingDirectory '.' -Verb RunAs"
echo.
echo Started in a new window. Keep that window open while downloading.
echo When finished, press Ctrl+C in THAT window to restore the system proxy.
timeout /t 3 >nul
