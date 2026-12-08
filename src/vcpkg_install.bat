@echo off
setlocal EnableExtensions DisableDelayedExpansion
if not "%~2"=="" goto :usage
if /I not "%~1"=="--update-submodules" if not "%~1"=="" goto :usage
pushd "%~dp0" || exit /b 1

git -C .. submodule update --init --remote --recursive -- src/third_party/json src/third_party/replxx src/third_party/indicators
set "SUBMODULE_EXIT=%ERRORLEVEL%"
set "EXIT_CODE=%SUBMODULE_EXIT%"
if /I "%~1"=="--update-submodules" goto :done

if not "%SUBMODULE_EXIT%"=="0" echo [vcpkg_install] Submodule update failed. Continuing with vcpkg install. >&2
call vcpkg install
if errorlevel 1 set "EXIT_CODE=%ERRORLEVEL%"

:done
popd
exit /b %EXIT_CODE%

:usage
echo Usage: vcpkg_install.bat [--update-submodules]
exit /b 2
