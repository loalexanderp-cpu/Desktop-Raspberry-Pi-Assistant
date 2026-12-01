@echo off
cd /d "%~dp0"
set "PYTHON=%USERPROFILE%\FlowRuntime\Scripts\python.exe"
if not exist "%PYTHON%" (
 echo FlowRuntime missing. Set up the shared runtime first.
 pause
 exit /b 1
)
"%PYTHON%" main.py
pause
