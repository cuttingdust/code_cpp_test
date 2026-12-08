@echo off
setlocal EnableExtensions DisableDelayedExpansion
set "SETTINGS=%~dp0..\code_cpp_test.sln.DotSettings"
set "BUILD_DIR=%~dp0build"

if not exist "%BUILD_DIR%\." exit /b 0
if not exist "%SETTINGS%" (
    echo [dotsettings] Missing shared settings: "%SETTINGS%" >&2
    exit /b 1
)

rem CMake names the top-level solution after the checkout directory.
for %%D in ("%~dp0..") do set "PROJECT_NAME=%%~nxD"
for %%S in ("%BUILD_DIR%\%PROJECT_NAME%.sln" "%BUILD_DIR%\%PROJECT_NAME%.slnx") do (
    if exist "%%~fS" (
        copy /y "%SETTINGS%" "%%~fS.DotSettings" >nul
        if errorlevel 1 exit /b 1
    )
)
exit /b 0
