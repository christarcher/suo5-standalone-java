@echo off
setlocal

cd /d "%~dp0"

set "OUT=build\classes"
set "JARFILE=Suo5Server.jar"
set "MAIN_CLASS=Suo5Server"
set "SOURCE_FILE=Suo5Server.java"

where javac >nul 2>nul
if errorlevel 1 (
    echo javac not found. Please install a JDK and add it to PATH.
    goto fail
)

where jar >nul 2>nul
if errorlevel 1 (
    echo jar not found. Please install a JDK and add it to PATH.
    goto fail
)

if exist "%OUT%" rmdir /s /q "%OUT%"
mkdir "%OUT%"
if errorlevel 1 goto fail

javac -encoding UTF-8 -Xlint:-options --release 8 -d "%OUT%" "%SOURCE_FILE%"
if errorlevel 1 javac -encoding UTF-8 -Xlint:-options -source 8 -target 8 -d "%OUT%" "%SOURCE_FILE%"
if errorlevel 1 goto fail

if exist "%JARFILE%" del /q "%JARFILE%"
jar cfe "%JARFILE%" "%MAIN_CLASS%" -C "%OUT%" .
if errorlevel 1 goto fail

if exist "%OUT%" rmdir /s /q "%OUT%"
rmdir build 2>nul

echo Built %JARFILE%
where java >nul 2>nul
if not errorlevel 1 echo Run with: java -jar %JARFILE%
exit /b 0

:fail
echo Build failed.
exit /b 1
