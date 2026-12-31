@echo off
cd /d "%~dp0"

echo Initializing submodules...
git submodule update --init --recursive
if errorlevel 1 goto failed

echo Setting up Python environment...
call PythonMediapipe\SetupApi.bat
if errorlevel 1 goto failed

cd /d "%~dp0"

echo Restoring Web dependencies...
dotnet restore "UserManagementWeb\UserManagementWeb.sln"
if errorlevel 1 goto failed

echo Demo setup completed.
pause
exit /b 0

:failed
echo Demo setup failed.
pause
exit /b 1