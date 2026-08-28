@echo off
REM Copy Kiro Conversion Guides to Another Repository
REM Usage: Copy-KiroSetup.bat "C:\path\to\target\repo" [target_folder]
REM 
REM Parameters:
REM   1. Target repository root path (required)
REM   2. Target folder inside repo (optional, default: docs\convert)
REM
REM Examples:
REM   Copy-KiroSetup.bat "C:\Users\user\code\my-project"
REM   Copy-KiroSetup.bat "C:\Users\user\code\my-project" "docs\kiro"
REM   Copy-KiroSetup.bat "C:\Users\user\code\my-project" "documentation\guides"

setlocal enabledelayedexpansion

if "%~1"=="" (
    echo.
    echo Copy Kiro Conversion Guides Script
    echo ===================================
    echo.
    echo Usage: Copy-KiroSetup.bat "C:\path\to\target\repo" [target_folder]
    echo.
    echo Parameters:
    echo   1. Target repository root path (required)
    echo   2. Target folder inside repo (optional, default: docs\convert)
    echo.
    echo Examples:
    echo   Copy-KiroSetup.bat "C:\Users\user\code\my-project"
    echo   Copy-KiroSetup.bat "C:\Users\user\code\my-project" "docs\kiro"
    echo   Copy-KiroSetup.bat "C:\Users\user\code\my-project" "documentation\guides"
    echo.
    exit /b 1
)

set "TARGET_REPO=%~1"
set "TARGET_FOLDER=%~2"
if "!TARGET_FOLDER!"=="" set "TARGET_FOLDER=docs\convert"
set "SOURCE_REPO=%~dp0.."

if not exist "%TARGET_REPO%" (
    echo Error: Target repository not found: %TARGET_REPO%
    exit /b 1
)

echo.
echo Copy Kiro Conversion Guides Script
echo ===================================
echo.
echo Source Repository: %SOURCE_REPO%
echo Target Repository: %TARGET_REPO%
echo Target Folder: %TARGET_FOLDER%
echo.

REM Copy conversion guides and templates
echo Copying conversion guides and templates...
if not exist "%SOURCE_REPO%\docs\convert" (
    echo Error: Source docs\convert directory not found
    exit /b 1
)

if not exist "%TARGET_REPO%\%TARGET_FOLDER%" (
    mkdir "%TARGET_REPO%\%TARGET_FOLDER%"
)

xcopy "%SOURCE_REPO%\docs\convert\*" "%TARGET_REPO%\%TARGET_FOLDER%\" /E /I /Y
if errorlevel 1 (
    echo Error: Failed to copy conversion guides
    exit /b 1
)

echo Conversion guides and templates copied successfully
echo.

echo Copy Complete!
echo.
echo Next Steps:
echo 1. Review the copied files in: %TARGET_REPO%\%TARGET_FOLDER%
echo 2. Reference the guides in your Kiro workflow
echo 3. Use templates from %TARGET_FOLDER%\templates\
echo.

REM Optional: Open target directory
set /p OPEN_DIR="Open target folder? (y/n): "
if /i "%OPEN_DIR%"=="y" (
    start "" "%TARGET_REPO%\%TARGET_FOLDER%"
)

echo.
echo Done!
echo.
