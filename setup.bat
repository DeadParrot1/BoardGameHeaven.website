@echo off
echo ====================================
echo Board Games Store - Setup Script
echo ====================================
echo.

echo [1/5] Installing PHP dependencies...
call composer install
if errorlevel 1 (
    echo ERROR: Failed to install PHP dependencies
    pause
    exit /b 1
)

echo.
echo [2/5] Installing Node.js dependencies...
call npm install
if errorlevel 1 (
    echo ERROR: Failed to install Node.js dependencies
    pause
    exit /b 1
)

echo.
echo [3/5] Copying environment file...
if not exist .env (
    copy .env.example .env
    echo Created .env file. Please configure it!
) else (
    echo .env file already exists
)

echo.
echo [4/5] Generating application key...
call php artisan key:generate
if errorlevel 1 (
    echo WARNING: Failed to generate key. You may need to run: php artisan key:generate
)

echo.
echo [5/5] Copying assets...
powershell -ExecutionPolicy Bypass -File copy-assets.ps1

echo.
echo ====================================
echo Setup completed!
echo ====================================
echo.
echo Next steps:
echo 1. Configure your database in .env file
echo 2. Run: php artisan migrate
echo 3. Run: php artisan serve (in one terminal)
echo 4. Run: npm run dev (in another terminal)
echo.
pause


