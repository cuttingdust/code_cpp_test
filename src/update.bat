@echo off
setlocal EnableExtensions DisableDelayedExpansion
set "SRC_DIR=%~dp0"

if /I "%~1"=="--configure-only" goto :configure
if not "%~1"=="" (
    echo Usage: update.bat [--configure-only]
    exit /b 2
)

git -C "%SRC_DIR%." submodule update --remote --recursive
if errorlevel 1 exit /b %errorlevel%

:configure
cmake -S "%SRC_DIR%." -B "%SRC_DIR%build"
if errorlevel 1 exit /b %errorlevel%
call "%SRC_DIR%sync_dotsettings.bat"
exit /b %errorlevel%
