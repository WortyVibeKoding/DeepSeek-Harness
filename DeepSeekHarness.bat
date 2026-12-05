@echo off
setlocal EnableExtensions
title DeepSeek Harness
set "MODEL=deepseek-coder:6.7b"

echo =====================================
echo          DEEPSEEK HARNESS
echo =====================================
echo.

where winget >nul 2>nul || (
 echo ERROR: Install App Installer from Microsoft Store.
 goto fail
)

where node >nul 2>nul
if errorlevel 1 (
 echo [1/4] Installing Node.js...
 winget install --id OpenJS.NodeJS.LTS -e --accept-package-agreements --accept-source-agreements
 if errorlevel 1 goto fail
)

where ollama >nul 2>nul
if errorlevel 1 (
 echo [2/4] Installing Ollama...
 winget install --id Ollama.Ollama -e --accept-package-agreements --accept-source-agreements
 if errorlevel 1 goto fail
)

for /f "usebackq delims=" %%P in (`powershell -NoProfile -Command "[Environment]::GetEnvironmentVariable('Path','Machine')+';'+[Environment]::GetEnvironmentVariable('Path','User')"`) do set "PATH=%%P;%ProgramFiles%\nodejs;%LOCALAPPDATA%\Programs\Ollama;%APPDATA%\npm"

where npm >nul 2>nul || (
 echo ERROR: npm is not available. Restart Windows and run this file again.
 goto fail
)

echo [3/4] Installing OpenCode CLI...
where opencode >nul 2>nul
if errorlevel 1 (
 call npm install --global opencode-ai
 if errorlevel 1 goto fail
)

set "PATH=%APPDATA%\npm;%PATH%"
where opencode >nul 2>nul || (
 echo ERROR: OpenCode command was not found after installation.
 goto fail
)

echo.
echo Checking Ollama server...
ollama list >nul 2>nul
if errorlevel 1 (
 echo Starting Ollama server...
 start "Ollama Server" /min cmd /c "ollama serve"
 timeout /t 8 /nobreak >nul
)

echo.
echo [4/4] Downloading/checking %MODEL%...
ollama pull %MODEL%
if errorlevel 1 goto fail

echo.
echo Launching OpenCode with local DeepSeek model...
echo Model: %MODEL%
echo.
ollama launch opencode --model %MODEL%
set "RC=%ERRORLEVEL%"

echo.
echo OpenCode exited with code %RC%.
pause
exit /b %RC%

:fail
echo.
echo Setup failed. Read the error above.
pause
exit /b 1
