@echo off
REM Script to build Docker images for the AI-Powered Todo Chatbot

echo Building Docker images for AI-Powered Todo Chatbot...

echo Building frontend image...
cd frontend
docker build -t frontend-app . || goto :error
cd ..

echo Building backend image...
cd backend
docker build -t backend-app . || goto :error
cd ..

echo Build completed successfully!
echo.
echo To run the application, use:
echo docker-compose up -d
goto :end

:error
echo Build failed with error %errorlevel%
exit /b %errorlevel%

:end