@echo off
setlocal

if "%~1"=="" (
    echo Usage: run_tests.bat VERSION_OR_PATH [pytest options]
    exit /b 1
)

if /i "%~nx1"=="mayapy.exe" (
    set "MAYAPY=%~f1"
) else (
    set "MAYAPY=%ProgramFiles%\Autodesk\Maya%~1\bin\mayapy.exe"
)

if not exist "%MAYAPY%" (
    echo mayapy.exe not found: "%MAYAPY%"
    exit /b 1
)

"%MAYAPY%" "%~dp0tests\run_tests.py" %*

exit /b %ERRORLEVEL%
