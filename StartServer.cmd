@echo off
setlocal
pushd "%~dp0"
set "SERVER_JAVA=java.exe"
if defined JAVA_HOME set "SERVER_JAVA=%JAVA_HOME%\bin\java.exe"
"%SERVER_JAVA%" -Djava.net.useSystemProxies=true --source 25 ServerLauncher.java %*
set "SERVER_EXIT=%ERRORLEVEL%"
if not "%SERVER_EXIT%"=="0" echo See the error above. This server requires a 64-bit JDK 25 or newer.
popd
if "%~1"=="" pause
exit /b %SERVER_EXIT%
