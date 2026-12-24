@echo off
chcp 65001 >nul 2>&1
setlocal EnableDelayedExpansion
title TeyvatSim 7.3 One-Click Server

cd /d "%~dp0"
set "ROOT=%~dp0"
if "%ROOT:~-1%"=="\" set "ROOT=%ROOT:~0,-1%"

echo.
echo  ============================================================
echo            TeyvatSim (提瓦特模拟) - One Click Start
echo  ============================================================
echo.

if not exist "%ROOT%\runtime\java\bin\java.exe"    goto :e1
if not exist "%ROOT%\runtime\mongo\bin\mongod.exe" goto :e2
if not exist "%ROOT%\server\TeyvatSim.jar"         goto :e3
if not exist "%ROOT%\runtime\mongo\data"  mkdir "%ROOT%\runtime\mongo\data"
if not exist "%ROOT%\runtime\mongo\log"   mkdir "%ROOT%\runtime\mongo\log"

echo  [clean] stopping leftover processes...
taskkill /F /IM mongod.exe >nul 2>&1
taskkill /F /IM java.exe   >nul 2>&1
timeout /t 2 /nobreak >nul

echo.
echo  [1/2] starting database...
start "TeyvatSim-Database" /MIN "%ROOT%\runtime\mongo\bin\mongod.exe" --dbpath "%ROOT%\runtime\mongo\data" --logpath "%ROOT%\runtime\mongo\log\mongod.log" --port 27017 --bind_ip 127.0.0.1

set "OK=0"
for /L %%i in (1,1,30) do (
    if !OK!==0 (
        timeout /t 1 /nobreak >nul
        netstat -ano 2>nul | findstr "127.0.0.1:27017" | findstr "LISTENING" >nul
        if not errorlevel 1 set "OK=1"
    )
)
if "!OK!"=="0" (
    echo        [WARN] database not ready after 30s
    echo               check: runtime\mongo\log\mongod.log
    pause
) else (
    echo        database ready on port 27017
)

echo.
echo  [2/2] starting game server...
echo  ------------------------------------------------------------
echo    waiting 40-60 seconds for full load
echo    you will see a success message when ready
echo    close this window to stop the server
echo  ------------------------------------------------------------
echo.

cd /d "%ROOT%\server"
"%ROOT%\runtime\java\bin\java.exe" -Xms1G -Xmx3G -XX:+UseG1GC -XX:MaxGCPauseMillis=100 -jar TeyvatSim.jar

echo.
echo  [exit] stopping database...
taskkill /F /IM mongod.exe >nul 2>&1
timeout /t 2 /nobreak >nul
echo  [done] player data saved in runtime\mongo\data
echo.
pause
exit /b 0

:e1
echo  [ERROR] missing runtime\java\bin\java.exe
pause & exit /b 1
:e2
echo  [ERROR] missing runtime\mongo\bin\mongod.exe
pause & exit /b 1
:e3
echo  [ERROR] missing server\TeyvatSim.jar
pause & exit /b 1