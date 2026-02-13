#!/bin/bash

# Script to deploy the AI-Powered Todo Chatbot to Minikube

echo "Starting deployment of AI-Powered Todo Chatbot to Minikube..."

# Check if Minikube is running
if ! minikube status &> /dev/null; then
    echo "Minikube is not running. Starting Minikube..."
    minikube start
fi

# Check if Helm is available
if ! command -v helm &> /dev/null; then
    echo "Helm is not installed. Please install Helm first."
    exit 1
fi

# Add the Bitnami repository for PostgreSQL
echo "Adding Bitnami repository..."
helm repo add bitnami https://charts.bitnami.com/bitnami
helm repo update

# Navigate to the chart directory
cd "$(dirname "$0")/../todo-chat-bot"

# Package and install the chart
echo "Installing the todo-chat-bot chart..."
helm dependency update
helm install todo-chat-bot . --values values.yaml

echo ""
echo "Deployment completed!"
echo ""
echo "To access the application:"
echo "1. Frontend: Forward port 3000 to access the UI"
echo "   kubectl port-forward svc/todo-chat-bot-frontend 3000:3000"
echo ""
echo "2. Backend: Forward port 8000 to access the API"
echo "   kubectl port-forward svc/todo-chat-bot-backend 8000:8000"
echo ""
echo "To check the status of your pods:"
echo "kubectl get pods"
echo ""
echo "To view logs of the frontend:"
echo "kubectl logs -l app=frontend"
echo ""
echo "To view logs of the backend:"
echo "kubectl logs -l app=backend"