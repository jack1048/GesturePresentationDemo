@echo off
cd /d "%~dp0"

echo Starting Python API...
start "Python API" "%~dp0PythonMediapipe\StartApi.bat"

call :WaitForService http://127.0.0.1:8000/
if errorlevel 1 goto failed

echo Starting Web Server...
start "Web Server" "%~dp0UserManagementWeb\StartWeb.bat"

call :WaitForService http://localhost:5291/Gesture
if errorlevel 1 goto failed

echo Demo is ready.
start "" "http://localhost:5291/Gesture"
exit /b 0

:WaitForService
for /L %%i in (1,1,60) do (
    curl -fsS --max-time 2 "%~1" >nul 2>&1
    if not errorlevel 1 exit /b 0
    timeout /t 1 /nobreak >nul
)
exit /b 1

:failed
echo Service startup timed out.
pause
exit /b 1