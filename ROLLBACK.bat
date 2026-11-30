@echo off
setlocal
cd /d "%~dp0"
echo Saved versions:
dir /b versions
echo.
set /p V=Type the version to restore (example: v1): 
if not exist "versions\%V%\index.html" (
  echo That version was not found.
  pause
  exit /b
)
xcopy "versions\%V%\*" "." /E /Y /I >nul
echo Restored %V%. Refresh the page to see it.
pause
