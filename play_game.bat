@echo off
cd /d "%~dp0"
if not exist "bin" mkdir bin
if not exist "bin\App.class" (
    echo Compiling...
    javac -d bin -sourcepath src src/App.java
    if %errorlevel% neq 0 (
        echo Compilation failed!
        pause
        exit /b
    )
)
echo Starting Snake Game...
java -cp bin App
pause
