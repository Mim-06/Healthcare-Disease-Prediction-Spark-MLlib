@echo off
cd /d "%~dp0"
echo Download diabetes.csv first and place it inside the data folder.
scala-cli run src/main/scala/DiabetesPrediction.scala --server=false --java-opt=--add-opens=java.base/java.nio=ALL-UNNAMED --java-opt=--add-opens=java.base/java.lang.invoke=ALL-UNNAMED --java-opt=--add-opens=java.base/java.util=ALL-UNNAMED --java-opt=--add-opens=java.base/sun.util.calendar=ALL-UNNAMED
pause
