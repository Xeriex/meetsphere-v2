@echo off
cd /d "%~dp0"
where node >nul 2>nul || (echo Install Node.js LTS first & pause & exit /b 1)
call npm install || (pause & exit /b 1)
call npm run build || (pause & exit /b 1)
start "" http://localhost:3000
call npm start
pause
