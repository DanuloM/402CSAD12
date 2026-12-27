@echo off

if exist package-lock.json (
  call npm ci
) else (
  call npm install
)
if not "%errorlevel%"=="0" exit /b %errorlevel%

call npm run build
if not "%errorlevel%"=="0" exit /b %errorlevel%

call npm test
if not "%errorlevel%"=="0" exit /b %errorlevel%
