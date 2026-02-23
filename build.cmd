@echo off
setlocal

REM Ensure lib folder exists
if not exist lib (
  mkdir lib
)

REM Find MySQL connector jar
set MYSQL_JAR=
for /f "delims=" %%J in ('dir /b lib\mysql-connector-*.jar 2^>nul') do set MYSQL_JAR=lib\%%J
if not defined MYSQL_JAR (
  echo [ERROR] Missing MySQL Connector JAR in lib\
  echo Please download mysql-connector-j-*.jar from dev.mysql.com and place it in the lib folder.
  exit /b 1
)

set SRC=d:\JavaProject\src\main\java
set OUT=d:\JavaProject\target\classes
if not exist "%OUT%" mkdir "%OUT%"

javac -cp "%MYSQL_JAR%" -d "%OUT%" -encoding UTF-8 ^
  "%SRC%\com\foodorder\util\Database.java" ^
  "%SRC%\com\foodorder\model\Employee.java" ^
  "%SRC%\com\foodorder\model\FoodItem.java" ^
  "%SRC%\com\foodorder\model\OrderItem.java" ^
  "%SRC%\com\foodorder\model\Order.java" ^
  "%SRC%\com\foodorder\dao\EmployeeDao.java" ^
  "%SRC%\com\foodorder\dao\FoodItemDao.java" ^
  "%SRC%\com\foodorder\dao\OrderDao.java" ^
  "%SRC%\com\foodorder\app\Main.java"
if errorlevel 1 exit /b %errorlevel%

copy /y d:\JavaProject\src\main\resources\application.properties d:\JavaProject\target\classes\ >nul
copy /y d:\JavaProject\src\main\resources\schema.sql d:\JavaProject\target\classes\ >nul

pushd d:\JavaProject\target\classes
jar --create --file ..\food-order-console.jar --main-class com.foodorder.app.Main -C . .
popd

echo Build complete.
echo To run:
echo java -cp "%MYSQL_JAR%;d:\JavaProject\target\food-order-console.jar" com.foodorder.app.Main
