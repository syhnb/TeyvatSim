@echo off
chcp 65001 >nul 2>&1
setlocal EnableDelayedExpansion
title TeyvatSim - Data Manager

cd /d "%~dp0"
set "ROOT=%~dp0"
if "%ROOT:~-1%"=="\" set "ROOT=%ROOT:~0,-1%"

set "DATA=%ROOT%\runtime\mongo\data"
set "SNAP=%ROOT%\data\backup"
if not exist "%SNAP%" mkdir "%SNAP%"

echo.
echo  ============================================================
echo            TeyvatSim (提瓦特模拟) - Player Data Manager
echo  ============================================================
echo.
echo   Data location : runtime\mongo\data
echo   Backup folder : data\backup
echo.
echo    [1] Backup player data  (create zip snapshot)
echo    [2] Restore from backup (overwrite current data)
echo    [3] List existing backups
echo    [0] Exit
echo.
set /p "CH=  Choose: "
if "%CH%"=="1" goto :backup
if "%CH%"=="2" goto :restore
if "%CH%"=="3" goto :list
if "%CH%"=="0" goto :end
echo  Invalid input.
goto :end

REM ============================================================
:checkdb
tasklist /FI "IMAGENAME eq mongod.exe" 2>nul | find /i "mongod.exe" >nul
if not errorlevel 1 (
    echo.
    echo  [NOTE] Database is running.
    echo         It must be stopped for a safe backup/restore.
    set /p "K=  Stop it now? (Y/N): "
    if /i not "!K!"=="Y" (
        echo  Cancelled.
        goto :end
    )
    taskkill /F /IM mongod.exe >nul 2>&1
    timeout /t 3 /nobreak >nul
    echo  Database stopped.
)
goto :eof

REM ============================================================
:backup
call :checkdb
if errorlevel 1 goto :end

for /f "tokens=2 delims==" %%a in ('wmic os get localdatetime /value 2^>nul ^| findstr "="') do set "DT=%%a"
set "NAME=backup_%DT:~0,8%_%DT:~8,6%"
set "ZIP=%SNAP%\%NAME%.zip"

echo.
echo  [BACKUP] compressing player data...
echo           this may take 1-3 minutes, please wait
powershell -NoProfile -ExecutionPolicy Bypass -Command "Compress-Archive -Path '%DATA%\*' -DestinationPath '%ZIP%' -CompressionLevel Optimal -Force"

if exist "%ZIP%" (
    for %%s in ("%ZIP%") do set "SZ=%%~zs"
    set /a SMB=!SZ!/1048576
    echo.
    echo  [DONE] backup created
    echo         file: %ZIP%
    echo         size: !SMB! MB
) else (
    echo.
    echo  [FAIL] compression failed, check disk space
)
echo.
pause
goto :end

REM ============================================================
:list
echo.
echo  Existing backups (%SNAP%):
echo  ------------------------------------------------------------
set "FOUND=0"
for /f "delims=" %%f in ('dir /b /o-d "%SNAP%\*.zip" 2^>nul') do (
    set "FOUND=1"
    for %%s in ("%SNAP%\%%f") do set "SZ=%%~zs"
    set /a MB=!SZ!/1048576
    echo    %%f    ^(!MB! MB^)
)
if "!FOUND!"=="0" echo    (none)
echo  ------------------------------------------------------------
echo.
pause
goto :end

REM ============================================================
:restore
echo.
echo  Existing backups:
dir /b /o-d "%SNAP%\*.zip" 2>nul
echo.
set /p "SEL=  Enter backup filename (with .zip): "
if "%SEL%"=="" goto :end
if not exist "%SNAP%\%SEL%" (
    echo  [ERROR] not found: %SNAP%\%SEL%
    pause
    goto :end
)

echo.
echo  [WARNING] Restore will OVERWRITE current player data!
echo            Current data will be backed up automatically first.
set /p "CFM=  Type YES to confirm: "
if /i not "%CFM%"=="YES" (
    echo  Cancelled.
    pause
    goto :end
)

call :checkdb
if errorlevel 1 goto :end

echo.
echo  [1/3] backing up current data first...
for /f "tokens=2 delims==" %%a in ('wmic os get localdatetime /value 2^>nul ^| findstr "="') do set "DT2=%%a"
set "AUTO=%SNAP%\before_restore_%DT2:~0,8%_%DT2:~8,6%.zip"
powershell -NoProfile -ExecutionPolicy Bypass -Command "Compress-Archive -Path '%DATA%\*' -DestinationPath '%AUTO%' -CompressionLevel Optimal -Force" >nul 2>&1
if exist "%AUTO%" (echo        saved: %AUTO%) else (echo        [WARN] auto-backup failed, continuing)

echo  [2/3] clearing current data...
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-ChildItem -Path '%DATA%' -Force | Remove-Item -Recurse -Force -ErrorAction SilentlyContinue"

echo  [3/3] extracting backup...
powershell -NoProfile -ExecutionPolicy Bypass -Command "Expand-Archive -Path '%SNAP%\%SEL%' -DestinationPath '%DATA%' -Force"

if errorlevel 1 (
    echo.
    echo  [FAIL] extraction error
    echo         you can recover from: %AUTO%
) else (
    echo.
    echo  [DONE] data restored. You can start the server now.
)
echo.
pause
goto :end

:end
endlocal
exit /b 0
