@echo off
setlocal
cd /d "%~dp0"

if not exist "venv\Scripts\pythonw.exe" (
    echo cfclient virtualenv not found at "%~dp0venv".
    echo Create it and install first with:
    echo   pip install -e .
    pause
    exit /b 1
)

rem pythonw has no console std handles; point stdout/stderr at NUL before
rem starting cfclient, otherwise its startup crashes on os.dup(1).
start "" "%~dp0venv\Scripts\pythonw.exe" -c "import os,sys; fd=os.open(os.devnull,os.O_WRONLY); os.dup2(fd,1); os.dup2(fd,2); sys.stdout=open(os.devnull,'w'); sys.stderr=sys.stdout; from cfclient.gui import main; main()"
