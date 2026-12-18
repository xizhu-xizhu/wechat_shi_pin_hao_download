@echo off
setlocal
cd /d "%~dp0"
echo ================================================
echo  WeChat Channels Downloader - first run setup
echo ================================================
echo.
if not exist "assets\ffmpeg.zip" (
  echo [ERROR] assets\ffmpeg.zip is missing.
  goto :end
)
if exist "ffmpeg.exe" (
  echo ffmpeg.exe already present, skipping extraction.
  goto :verify
)
echo Extracting ffmpeg.exe from assets\ffmpeg.zip ...
powershell -NoProfile -ExecutionPolicy Bypass -Command "Expand-Archive -Path 'assets\ffmpeg.zip' -DestinationPath '.' -Force"
if errorlevel 1 (
  echo [ERROR] Extraction failed.
  goto :end
)
:verify
if not exist "ffmpeg.exe" (
  echo [ERROR] ffmpeg.exe was not created.
  goto :end
)
echo ffmpeg.exe OK
ffmpeg.exe -hide_banner -version 2>nul | findstr /C:"ffmpeg version"
echo.
if not exist "wx_video_download.exe" (
  echo [ERROR] wx_video_download.exe is missing.
  goto :end
)
echo wx_video_download.exe OK
echo.
echo Setup finished.
echo Next: run run.bat ^(or right-click wx_video_download.exe ^> Run as administrator^).
:end
echo.
pause
