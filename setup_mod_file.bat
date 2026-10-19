@echo off
setlocal EnableDelayedExpansion

set "MUE_ROOT=%~dp0"
if "%MUE_ROOT:~-1%"=="\" set "MUE_ROOT=%MUE_ROOT:~0,-1%"

for /f "delims=" %%I in ('powershell -NoProfile -Command "[Environment]::GetFolderPath('MyDocuments')"') do (
    set "DOCUMENTS_DIR=%%I"
)

set "MODULE_DIR=%DOCUMENTS_DIR%\maya\modules"
set "MODULE_FILE=%MODULE_DIR%\mue.mod"
set "PLUGINS_DIR=%MUE_ROOT%\maya\plugins\plug-ins"

if not exist "%MODULE_DIR%" mkdir "%MODULE_DIR%"

> "%MODULE_FILE%" echo # MUE Maya Module

for /d %%D in ("%PLUGINS_DIR%\*") do (
    set "MAYA_VERSION=%%~nxD"

    >> "%MODULE_FILE%" echo.
    >> "%MODULE_FILE%" echo + MAYAVERSION:!MAYA_VERSION! PLATFORM:win64 MUE 1.0 %MUE_ROOT%
    >> "%MODULE_FILE%" echo scripts: maya\scripts
    >> "%MODULE_FILE%" echo plug-ins: maya\plugins\plug-ins\!MAYA_VERSION!
    >> "%MODULE_FILE%" echo MAYA_PLUG_IN_PATH +:= maya\plugins
)

echo.
echo MUE has been registered with Maya.
echo.
echo %MODULE_FILE%
echo.
pause