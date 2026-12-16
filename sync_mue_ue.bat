@echo off
setlocal EnableExtensions DisableDelayedExpansion

pushd "%~dp0" || exit /b 1

if not exist ".git" (
    echo Error: Run this script from a Git checkout of mue. 1>&2
    goto :fail
)

git symbolic-ref --quiet HEAD >nul 2>&1
if errorlevel 1 (
    echo Error: Check out a branch before syncing MUE_UE. 1>&2
    goto :fail
)

git cat-file -e HEAD:unreal/MUE_UE/MUE_UE.uplugin 2>nul
if errorlevel 1 (
    echo Error: The MUE_UE subtree is not present on this branch. 1>&2
    goto :fail
)

set "DIRTY="
for /f "delims=" %%I in ('git status --porcelain -unormal 2^>^&1 ^|^| echo STATUS_FAILED') do set "DIRTY=1"
if defined DIRTY (
    echo Error: The working tree is not clean or Git status failed. 1>&2
    echo Commit or stash your changes before syncing MUE_UE. 1>&2
    goto :fail
)

echo Syncing MUE_UE from main...
git subtree pull --prefix=unreal/MUE_UE --squash https://github.com/wata-ma/MUE_UE.git main
set "RESULT=%ERRORLEVEL%"
if not "%RESULT%"=="0" (
    echo Error: MUE_UE sync failed. Check the Git output and status. 1>&2
    goto :done
)

echo MUE_UE sync complete. No changes have been pushed.
goto :done

:fail
set "RESULT=1"

:done
popd
endlocal & exit /b %RESULT%
