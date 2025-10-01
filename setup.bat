@echo off
echo ====================================================
echo CSC Image Processing Desktop Application Setup
echo ====================================================
echo.

echo 📦 Setting up the backend (FastAPI)...
echo.
cd activity\Back-end

echo Installing Python dependencies...
pip install -r requirements.txt
if %errorlevel% neq 0 (
    echo ❌ Error installing Python dependencies
    pause
    exit /b 1
)

echo ✅ Backend setup complete!
echo.

echo 📱 Setting up the frontend (Electron)...
echo.
cd ..\CSC-Activity

echo Installing Node.js dependencies...
npm install
if %errorlevel% neq 0 (
    echo ❌ Error installing Node.js dependencies
    pause
    exit /b 1
)

echo ✅ Frontend setup complete!
echo.

echo 🎉 Setup completed successfully!
echo.
echo 🚀 To start the application:
echo.
echo 1. Start the backend server:
echo    cd activity\Back-end
echo    python -m uvicorn main:app --reload
echo.
echo 2. Start the desktop app (in a new terminal):
echo    cd activity\CSC-Activity
echo    npm start
echo.
echo 📚 For detailed instructions, see README.md
echo.

pause