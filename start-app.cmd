@echo off
echo ============================================
echo Starting Food Order Management System
echo ============================================
echo.

echo Step 1: Building application...
call build-webapp.cmd
if errorlevel 1 (
    echo Build failed!
    pause
    exit /b 1
)

echo.
echo Step 2: Deploying to Tomcat...
call deploy-tomcat.cmd

echo.
echo Step 3: Starting Tomcat...
echo.
echo Tomcat will start in a new window.
echo Wait 10-15 seconds for deployment to complete.
echo.
echo Then open your browser to:
echo http://localhost:8080/food-order-webapp/
echo.

start "Tomcat Server" "C:\Program Files\Apache Software Foundation\Tomcat 9.0\bin\catalina.bat" run

echo.
echo ============================================
echo Application is starting!
echo ============================================
echo.
echo Press Ctrl+C in the Tomcat window to stop the server.
pause
