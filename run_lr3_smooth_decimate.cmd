@echo off
setlocal
cd /d "%~dp0" || exit /b 1
set "PYTHONUTF8=1"
set "PYTHONUNBUFFERED=1"
set "MPLBACKEND=Agg"
set "PYTHON="
if exist ".venv\Scripts\python.exe" set "PYTHON=%CD%\.venv\Scripts\python.exe"
if not defined PYTHON (
    where python >nul 2>nul
    if not errorlevel 1 set "PYTHON=python"
)
if not defined PYTHON (
    where py >nul 2>nul
    if not errorlevel 1 set "PYTHON=py"
)
if not defined PYTHON (
    echo [ERROR] Python 3.10+ is required.
    pause
    exit /b 1
)
"%PYTHON%" -c "import sys; assert sys.version_info >= (3, 10); import numpy, scipy, vtk, matplotlib"
if errorlevel 1 (
    echo [INFO] Installing missing dependencies...
    "%PYTHON%" -m pip install -r "%~dp0requirements_lr3.txt"
    if errorlevel 1 goto :failed
)
"%PYTHON%" "%~dp0lr3_smooth_decimate.py" %*
if errorlevel 1 goto :failed
echo [OK] LR3 processing finished.
pause
exit /b 0

:failed
echo [ERROR] LR3 processing did not finish. See the messages above.
pause
exit /b 1
