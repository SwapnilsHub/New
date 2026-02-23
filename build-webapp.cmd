@echo off
setlocal

echo Building Food Order Web Application...
echo.

REM Check if lib folder and MySQL connector exist
if not exist lib\mysql-connector-*.jar (
    echo [ERROR] MySQL connector JAR not found in lib folder!
    echo Please download mysql-connector-j-*.jar and place it in the lib folder.
    exit /b 1
)

REM Find MySQL connector jar
set MYSQL_JAR=
for /f "delims=" %%J in ('dir /b lib\mysql-connector-*.jar 2^>nul') do set MYSQL_JAR=lib\%%J

REM Find Gson jar
set GSON_JAR=
for /f "delims=" %%J in ('dir /b lib\gson-*.jar 2^>nul') do set GSON_JAR=lib\%%J

if not defined GSON_JAR (
    echo [ERROR] Gson JAR not found in lib folder!
    echo Please download gson-2.10.1.jar and place it in the lib folder.
    echo Download from: https://repo1.maven.org/maven2/com/google/code/gson/gson/2.10.1/gson-2.10.1.jar
    exit /b 1
)

REM Create output directories
if not exist target\food-order-webapp\WEB-INF\classes mkdir target\food-order-webapp\WEB-INF\classes
if not exist target\food-order-webapp\WEB-INF\lib mkdir target\food-order-webapp\WEB-INF\lib

REM Find Tomcat and servlet-api.jar
set SERVLET_JAR=
if exist "C:\Program Files\Apache Software Foundation\Tomcat 9.0\lib\servlet-api.jar" (
    set SERVLET_JAR=C:\Program Files\Apache Software Foundation\Tomcat 9.0\lib\servlet-api.jar
) else if exist "C:\Program Files\Apache Tomcat\lib\servlet-api.jar" (
    set SERVLET_JAR=C:\Program Files\Apache Tomcat\lib\servlet-api.jar
) else if exist "lib\servlet-api.jar" (
    set SERVLET_JAR=lib\servlet-api.jar
)

if not defined SERVLET_JAR (
    echo [ERROR] servlet-api.jar not found!
    echo Please download servlet-api.jar and place it in the lib folder.
    echo Download from: https://mvnrepository.com/artifact/javax.servlet/javax.servlet-api/4.0.1
    exit /b 1
)

REM Compile Java sources
echo Compiling Java sources...
javac -cp "%MYSQL_JAR%;%SERVLET_JAR%;%GSON_JAR%" ^
      -d target\food-order-webapp\WEB-INF\classes -encoding UTF-8 ^
      src\main\java\com\foodorder\util\Database.java ^
      src\main\java\com\foodorder\model\*.java ^
      src\main\java\com\foodorder\dao\*.java ^
      src\main\java\com\foodorder\listener\*.java ^
      src\main\java\com\foodorder\servlet\*.java

if errorlevel 1 (
    echo [ERROR] Compilation failed!
    exit /b 1
)

REM Copy resources
echo Copying resources...
copy /y src\main\resources\*.* target\food-order-webapp\WEB-INF\classes\ >nul
copy /y src\main\webapp\WEB-INF\web.xml target\food-order-webapp\WEB-INF\ >nul
copy /y "%MYSQL_JAR%" target\food-order-webapp\WEB-INF\lib\ >nul
copy /y "%GSON_JAR%" target\food-order-webapp\WEB-INF\lib\ >nul

REM Copy web resources
xcopy /s /y src\main\webapp\*.jsp target\food-order-webapp\ >nul
xcopy /s /y src\main\webapp\css target\food-order-webapp\css\ >nul
xcopy /s /y src\main\webapp\js target\food-order-webapp\js\ >nul

REM Create WAR file
echo Creating WAR file...
pushd target\food-order-webapp
jar -cvf ..\food-order-webapp.war * >nul
popd

echo.
echo ============================================
echo BUILD SUCCESSFUL!
echo ============================================
echo.
echo WAR file created at: target\food-order-webapp.war
echo.
echo To deploy:
echo 1. Copy target\food-order-webapp.war to your Tomcat webapps folder
echo 2. Start Tomcat
echo 3. Access: http://localhost:8080/food-order-webapp/
echo.
echo Or use the deploy-tomcat.cmd script for automatic deployment
echo ============================================
