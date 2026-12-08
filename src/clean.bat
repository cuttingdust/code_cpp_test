@echo off
setlocal EnableExtensions DisableDelayedExpansion
set "SRC_DIR=%~dp0"
for %%I in ("%SRC_DIR%build") do (
    set "BUILD_DIR=%%~fI"
    set "BUILD_ATTRIBUTES=%%~aI"
)

where cmake >nul 2>&1 || exit /b 1
rem Refuse to clean through a symbolic link or junction.
if not "%BUILD_ATTRIBUTES:l=%"=="%BUILD_ATTRIBUTES%" (
    echo [clean] Build path is a reparse point: "%BUILD_DIR%" >&2
    exit /b 1
)
if exist "%BUILD_DIR%\." (
    rmdir /s /q "%BUILD_DIR%"
    if exist "%BUILD_DIR%\." exit /b 1
)

call "%SRC_DIR%update.bat" --configure-only
exit /b %errorlevel%
