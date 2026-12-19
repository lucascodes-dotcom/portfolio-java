@echo off
setlocal enabledelayedexpansion

set MAVEN_VERSION=3.9.6
set "PROJECT_DIR=%~dp0"
set "MAVEN_HOME_DIR=%USERPROFILE%\.m2\wrapper\apache-maven-%MAVEN_VERSION%"
set "MAVEN_ZIP=%TEMP%\apache-maven-%MAVEN_VERSION%-bin.zip"
set "MAVEN_URL=https://repo.maven.apache.org/maven2/org/apache/maven/apache-maven/%MAVEN_VERSION%/apache-maven-%MAVEN_VERSION%-bin.zip"

if exist "%MAVEN_HOME_DIR%\bin\mvn.cmd" goto run

echo Maven nao encontrado. Baixando Apache Maven %MAVEN_VERSION% (apenas na primeira vez)...
mkdir "%USERPROFILE%\.m2\wrapper" 2>nul

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri '%MAVEN_URL%' -OutFile '%MAVEN_ZIP%'"

if not exist "%MAVEN_ZIP%" (
  echo Falha ao baixar o Maven. Verifique sua conexao com a internet.
  exit /b 1
)

echo Extraindo...
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "Expand-Archive -Path '%MAVEN_ZIP%' -DestinationPath '%USERPROFILE%\.m2\wrapper' -Force"

ren "%USERPROFILE%\.m2\wrapper\apache-maven-%MAVEN_VERSION%" "apache-maven-%MAVEN_VERSION%" >nul 2>nul
del "%MAVEN_ZIP%"

:run
"%MAVEN_HOME_DIR%\bin\mvn.cmd" %*
