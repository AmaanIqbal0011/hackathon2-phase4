#!/bin/bash
# Script to build Docker images for the AI-Powered Todo Chatbot

echo "Building Docker images for AI-Powered Todo Chatbot..."

echo "Building frontend image..."
cd frontend
docker build -t frontend-app . || { echo "Frontend build failed"; exit 1; }
cd ..

echo "Building backend image..."
cd backend
docker build -t backend-app . || { echo "Backend build failed"; exit 1; }
cd ..

echo "Build completed successfully!"
echo ""
echo "To run the application, use:"
echo "docker-compose up -d"