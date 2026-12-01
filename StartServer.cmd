@echo off
setlocal
title Mystic Star Arcane Server
pushd "%~dp0"
set "SERVER_JAVA=java.exe"
if defined JAVA_HOME set "SERVER_JAVA=%JAVA_HOME%\bin\java.exe"
"%SERVER_JAVA%" -Djava.net.useSystemProxies=true --source 25 ServerLauncher.java %*
set "SERVER_EXIT=%ERRORLEVEL%"
if "%SERVER_EXIT%"=="9009" echo Java was not found. Install a 64-bit JDK 25 or set JAVA_HOME.
popd
if "%~1"=="" pause
exit /b %SERVER_EXIT%
