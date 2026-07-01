@echo off
setlocal enabledelayedexpansion

echo.
echo ========================================
echo   Solana Checker - EXE Builder
echo ========================================
echo.

:: Check if Python is installed
python --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Python is not installed or not in PATH
    echo Please install Python 3.8+ from https://www.python.org
    pause
    exit /b 1
)

echo [OK] Python found
python --version

echo.
echo [STEP 1] Installing dependencies from requirements.txt...
pip install -r requirements.txt
if errorlevel 1 (
    echo [ERROR] Failed to install dependencies
    pause
    exit /b 1
)
echo [OK] Dependencies installed

echo.
echo [STEP 2] Installing PyInstaller...
pip install pyinstaller
if errorlevel 1 (
    echo [ERROR] Failed to install PyInstaller
    pause
    exit /b 1
)
echo [OK] PyInstaller installed

echo.
echo [STEP 3] Cleaning previous builds...
if exist build rmdir /s /q build >nul 2>&1
if exist dist rmdir /s /q dist >nul 2>&1
if exist main.spec del main.spec >nul 2>&1
echo [OK] Previous builds cleaned

echo.
echo [STEP 4] Building EXE...
pyinstaller --onefile --windowed --name "Solana-Checker" --icon=app.ico main.py 2>nul
if errorlevel 1 (
    echo [WARNING] Building with icon failed, trying without icon...
    pyinstaller --onefile --windowed --name "Solana-Checker" main.py
    if errorlevel 1 (
        echo [ERROR] Failed to build EXE
        pause
        exit /b 1
    )
)
echo [OK] EXE built successfully

echo.
echo [STEP 5] Copying .env to dist folder...
if exist .env (
    copy .env dist\.env >nul 2>&1
    echo [OK] .env copied to dist folder
) else (
    echo [WARNING] .env not found. Creating from .env.example...
    copy .env.example dist\.env >nul 2>&1
    echo [INFO] .env.example copied as .env. Update it with your credentials!
)

echo.
echo ========================================
echo   Build Complete!
echo ========================================
echo.
echo Output: dist\Solana-Checker.exe
echo.
echo Next steps:
echo   1. Update dist\.env with your email credentials
echo   2. Run: dist\Solana-Checker.exe
echo   3. Or run with arguments:
echo      - dist\Solana-Checker.exe --log-console
echo      - dist\Solana-Checker.exe --log-file-path "C:/logs"
echo.
pause
