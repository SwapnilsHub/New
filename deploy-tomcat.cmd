@echo off
setlocal

set TOMCAT_HOME=C:\Program Files\Apache Software Foundation\Tomcat 9.0
set WEBAPPS=%TOMCAT_HOME%\webapps

if not exist "%TOMCAT_HOME%" (
    echo [ERROR] Tomcat not found at: %TOMCAT_HOME%
    echo Please update TOMCAT_HOME variable in this script to point to your Tomcat installation.
    exit /b 1
)

if not exist target\food-order-webapp.war (
    echo [ERROR] WAR file not found! Please run build-webapp.cmd first.
    exit /b 1
)

echo Deploying to Tomcat...
echo.

REM Remove old deployment
if exist "%WEBAPPS%\food-order-webapp" (
    echo Removing old deployment...
    rmdir /s /q "%WEBAPPS%\food-order-webapp"
)

if exist "%WEBAPPS%\food-order-webapp.war" (
    del /q "%WEBAPPS%\food-order-webapp.war"
)

REM Copy new WAR file
echo Copying WAR file to Tomcat webapps...
copy /y target\food-order-webapp.war "%WEBAPPS%\" >nul

echo.
echo ============================================
echo DEPLOYMENT SUCCESSFUL!
echo ============================================
echo.
echo Application deployed to Tomcat!
echo.
echo To start the application:
echo 1. Start Tomcat (if not running)
echo 2. Wait a few seconds for auto-deployment
echo 3. Open browser: http://localhost:8080/food-order-webapp/
echo.
echo Tomcat will automatically extract and deploy the WAR file.
echo ============================================
