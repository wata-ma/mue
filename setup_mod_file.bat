@echo off
setlocal EnableExtensions DisableDelayedExpansion

set "MUE_ROOT=%~dp0"
if "%MUE_ROOT:~-1%"=="\" set "MUE_ROOT=%MUE_ROOT:~0,-1%"

set "DOCUMENTS_DIR="
for /f "delims=" %%I in ('powershell -NoProfile -Command "[Environment]::GetFolderPath('MyDocuments')"') do (
    set "DOCUMENTS_DIR=%%I"
)

setlocal EnableDelayedExpansion
set "ERROR_MESSAGE=Could not locate the Documents folder."
if not defined DOCUMENTS_DIR goto :error
if not exist "!DOCUMENTS_DIR!\." goto :error

set "MODULE_DIR=!DOCUMENTS_DIR!\maya\modules"
set "MODULE_FILE=!MODULE_DIR!\mue.mod"
set "PLUGINS_DIR=!MUE_ROOT!\maya\plugins\plug-ins"

set "ERROR_MESSAGE=Could not locate the MUE plug-ins directory."
if not exist "!PLUGINS_DIR!\." goto :error

set "ERROR_MESSAGE=Could not create the Maya modules directory."
if not exist "!MODULE_DIR!\." mkdir "!MODULE_DIR!" || goto :error
if not exist "!MODULE_DIR!\." goto :error

set "TEMP_FILE=!MODULE_DIR!\mue.mod.!RANDOM!.!RANDOM!.tmp"
set "ERROR_MESSAGE=Temporary module file already exists."
if exist "!TEMP_FILE!" goto :error
set "ERROR_MESSAGE=Could not write the Maya module file."
> "!TEMP_FILE!" echo # MUE Maya Module || goto :write_error

set "MAYA_VERSION="
for /d %%D in ("!PLUGINS_DIR!\*") do (
    set "MAYA_VERSION=%%~nxD"

    >> "!TEMP_FILE!" echo. || goto :write_error
    >> "!TEMP_FILE!" echo + MAYAVERSION:!MAYA_VERSION! PLATFORM:win64 MUE 1.0 !MUE_ROOT! || goto :write_error
    >> "!TEMP_FILE!" echo scripts: maya\scripts || goto :write_error
    >> "!TEMP_FILE!" echo plug-ins: maya\plugins\plug-ins\!MAYA_VERSION! || goto :write_error
    >> "!TEMP_FILE!" echo MAYA_PLUG_IN_PATH +:= maya\plugins || goto :write_error
)

set "ERROR_MESSAGE=No Maya plug-in version directories were found."
if not defined MAYA_VERSION goto :write_error

set "ERROR_MESSAGE=Could not replace mue.mod."
move /y "!TEMP_FILE!" "!MODULE_FILE!" >nul || goto :write_error

echo.
echo MUE has been registered with Maya.
echo.
echo !MODULE_FILE!
echo.
pause
exit /b 0

:write_error
if exist "!TEMP_FILE!" del /q "!TEMP_FILE!" >nul 2>&1

:error
echo.
echo Error: !ERROR_MESSAGE! 1>&2
echo.
pause
exit /b 1
