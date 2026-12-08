@echo off
setlocal EnableExtensions DisableDelayedExpansion
rem Apply Windows sparse-checkout rules to the repository containing this file.
rem This replaces existing sparse-checkout rules.

if not "%~2"=="" goto :usage
if /I "%~1"=="--disable" goto :disable
if not "%~1"=="" goto :usage

git -C "%~dp0." sparse-checkout set --no-cone "/*" "!*.[sS][hH]"
if errorlevel 1 exit /b %errorlevel%
echo Tracked .sh files are hidden. This setting persists across pulls.
exit /b 0

:disable
git -C "%~dp0." sparse-checkout disable
if errorlevel 1 exit /b %errorlevel%
echo Restored the full checkout.
exit /b 0

:usage
echo Usage: sparse-checkout.bat [--disable]
exit /b 2
