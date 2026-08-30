@echo off
setlocal
cd /d "%~dp0"

echo ============================================================
echo BF3VR R1 - PHYSICAL EYE ORIGIN RECOVERY - COLD RUN-FIRST
echo ============================================================
echo.
echo This does NOT launch BF3/VU, inject, build, patch, capture, or write game memory.
echo It reads the preserved Bloodhound static RUN first, then the exact 033428 archive as fallback.
echo.

set "PS1=%~dp0BF3VR_R1_RECOVER_033428_ORIGIN.ps1"
if not exist "%PS1%" (
  echo ERROR: missing %PS1%
  pause
  exit /b 2
)

if "%~1"=="" (
  powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%PS1%"
) else (
  powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%PS1%" "%~1"
)

set "RC=%ERRORLEVEL%"
echo.
echo PowerShell exit code: %RC%
echo Results are under: %~dp0RESULTS
pause
exit /b %RC%