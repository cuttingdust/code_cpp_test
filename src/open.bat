@echo off
setlocal EnableExtensions DisableDelayedExpansion
set "SRC_DIR=%~dp0"
set "BUILD_DIR=%SRC_DIR%build"

if exist "%BUILD_DIR%\CMakeCache.txt" (
    call "%SRC_DIR%sync_dotsettings.bat"
) else (
    call "%SRC_DIR%update.bat" --configure-only
)
if errorlevel 1 exit /b %errorlevel%

cmake --open "%BUILD_DIR%"
exit /b %errorlevel%
