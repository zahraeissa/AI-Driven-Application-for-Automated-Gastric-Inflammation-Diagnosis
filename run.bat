@echo off
cd /d "%~dp0"
set PYTHON=C:\Users\CM\AppData\Local\Programs\Orange\python.exe

echo ========================================
echo   Endoscopy Diagnostic System
echo ========================================
echo.

"%PYTHON%" --version
if errorlevel 1 (
    echo Python not found!
    pause
    exit /b 1
)

if not exist "models\res_18_model_layers(4,fc).pth" (
    echo.
    echo WARNING: Model file missing!
    echo Put res_18_model_layers(4,fc).pth in the models folder.
    echo The app will open but analysis will fail until you add it.
    echo.
)

echo.
echo Opening http://localhost:8501
echo Press Ctrl+C to stop.
echo.
start http://localhost:8501
"%PYTHON%" -m streamlit run app.py --server.headless true --server.port 8501
