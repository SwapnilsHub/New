@echo off
setlocal

REM Find MySQL connector jar
set MYSQL_JAR=
for /f "delims=" %%J in ('dir /b lib\mysql-connector-*.jar 2^>nul') do set MYSQL_JAR=lib\%%J
if not defined MYSQL_JAR (
  echo [ERROR] Missing MySQL Connector JAR in lib\
  echo Please download mysql-connector-j-*.jar and place it in the lib folder.
  exit /b 1
)

REM Run the application
java -cp "%MYSQL_JAR%;target\food-order-console.jar" com.foodorder.app.Main
