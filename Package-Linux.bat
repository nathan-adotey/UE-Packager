echo 0 >> LinuxBuildCount.txt

@echo off
setlocal enabledelayedexpansion

:: Search for the .uproject file
FOR /F "delims=" %%i IN ('dir /s /b "*.uproject"') DO set "project=%%i"

:: Terminates if no project can be found
if "%project%"=="" (
    echo ERROR: No .uproject file found!
    popd
    pause
    exit /b
)

:: Run RunUAT with the selected platform
cls
echo Starting BuildCookRun for Linux (64-bit)...
echo.

call RunUAT.bat BuildCookRun ^
    -project="%project%" ^
    -platform=Linux ^
    -clientconfig=shipping ^
    -stage ^
    -pak ^
    -build ^
    -cook ^
    -package ^
    -verbose

popd
PAUSE