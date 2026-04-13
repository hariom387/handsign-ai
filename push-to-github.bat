@echo off
echo.
echo  ==========================================
echo   HandSign AI -- GitHub Push Script
echo  ==========================================
echo.

:: Check git is installed
where git >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Git is not installed!
    echo         Please download from: https://git-scm.com/download/win
    pause
    exit /b 1
)

echo [OK] Git found: 
git --version

echo.
echo [1/5] Initializing git repo...
git init

echo.
echo [2/5] Adding all files...
git add .

echo.
echo [3/5] Creating initial commit...
git commit -m "Initial commit: HandSign AI - Real-Time Hand Gesture Recognition"

echo.
echo [4/5] Setting branch to main...
git branch -M main

echo.
echo [5/5] Pushing to GitHub...
git remote remove origin 2>nul
git remote add origin https://github.com/hariom387/handsign-ai.git
git push -u origin main

echo.
echo  ==========================================
echo   Done! Visit your repo at:
echo   https://github.com/hariom387/handsign-ai
echo  ==========================================
echo.
pause
