@echo off
REM Script to deploy the AI-Powered Todo Chatbot to Minikube

echo Starting deployment of AI-Powered Todo Chatbot to Minikube...

REM Check if Minikube is running
minikube status >nul 2>&1
if %errorlevel% neq 0 (
    echo Minikube is not running. Starting Minikube...
    minikube start
)

REM Check if Helm is available
helm version >nul 2>&1
if %errorlevel% neq 0 (
    echo Helm is not installed. Please install Helm first.
    exit /b 1
)

REM Add the Bitnami repository for PostgreSQL
echo Adding Bitnami repository...
helm repo add bitnami https://charts.bitnami.com/bitnami
helm repo update

REM Navigate to the chart directory
cd /d "%~dp0\todo-chat-bot"

REM Package and install the chart
echo Installing the todo-chat-bot chart...
helm dependency update
helm install todo-chat-bot . --values values.yaml

echo.
echo Deployment completed!
echo.
echo To access the application:
echo 1. Frontend: Forward port 3000 to access the UI
echo    kubectl port-forward svc/todo-chat-bot-frontend 3000:3000
echo.
echo 2. Backend: Forward port 8000 to access the API
echo    kubectl port-forward svc/todo-chat-bot-backend 8000:8000
echo.
echo To check the status of your pods:
echo kubectl get pods
echo.
echo To view logs of the frontend:
echo kubectl logs -l app=frontend
echo.
echo To view logs of the backend:
echo kubectl logs -l app=backend
pause