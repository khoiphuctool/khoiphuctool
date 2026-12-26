@echo off
cd /d "%~dp0"

echo Checking if server is running...
powershell -Command "try { $response = Invoke-WebRequest -Uri 'http://localhost:8080' -TimeoutSec 2; exit 0 } catch { exit 1 }"
if %errorlevel% neq 0 (
    echo Server not running, starting...
    start /B python -m http.server 8080
    timeout /t 3 >nul
)

echo Opening Admin Panel...
start http://localhost:8080/admin.html
echo Done!
