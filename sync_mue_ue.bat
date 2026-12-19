@echo off
setlocal EnableExtensions DisableDelayedExpansion

pushd "%~dp0" || exit /b 1

git -c "alias.mue-sync=!sh ./sync_mue_ue.sh" mue-sync
set "RESULT=%ERRORLEVEL%"

popd
endlocal & exit /b %RESULT%
