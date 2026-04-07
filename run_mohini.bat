@echo off
setlocal

REM Prefer an already-correct JAVA_HOME. Otherwise, try to detect a JDK from javac/java on PATH.
if exist "%JAVA_HOME%\bin\javac.exe" if exist "%JAVA_HOME%\bin\java.exe" goto :JAVA_OK

for /f "delims=" %%J in ('where javac 2^>NUL') do (
  set "JAVAC_PATH=%%~fJ"
  goto :GOT_JAVAC
)

:GOT_JAVAC
if not defined JAVAC_PATH goto :TRY_JAVAHOME
for %%D in ("%JAVAC_PATH%") do set "JAVA_BIN=%%~dpD"
REM JAVA_BIN ends with \bin\ ; go up one folder to get JDK home
for %%H in ("%JAVA_BIN%..") do set "JAVA_HOME=%%~fH"

:JAVA_OK
if exist "%JAVA_HOME%\bin\javac.exe" if exist "%JAVA_HOME%\bin\java.exe" goto :START

:TRY_JAVAHOME
REM Oracle "javapath" shims break detection; ask JVM for java.home (should be JDK root)
for /f "tokens=3,*" %%A in ('java -XshowSettings:properties -version 2^>^&1 ^| findstr /i "java.home"') do (
  set "JAVA_HOME=%%A %%B"
)
if exist "%JAVA_HOME%\bin\javac.exe" if exist "%JAVA_HOME%\bin\java.exe" goto :START

:NO_JDK
echo.
echo [ERROR] JDK not found.
echo - Install a JDK 11+ (e.g., Temurin / Oracle JDK)
echo - Set JAVA_HOME to the JDK folder (must contain bin\javac.exe)
echo.
pause
exit /b 1

:START
echo.
echo ========================================================
echo    MOHINI AI - Building And Running                 
echo ========================================================
echo.

:: Call the PowerShell build script which handles Maven and dependencies
powershell.exe -ExecutionPolicy Bypass -File build.ps1
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo [ERROR] Build failed!
    pause
    exit /b %ERRORLEVEL%
)

echo.
echo Launching MOHINI AI...
java -jar target\MohiniAI-1.0.jar

pause
