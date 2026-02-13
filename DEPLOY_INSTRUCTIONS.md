# Deployment Instructions for AI-Powered Todo Chatbot

## Current Status
- Docker images for frontend and backend are built and available locally
- Minikube is running (based on kubectl output)
- Helm chart is fully configured in the todo-chat-bot directory
- Kubernetes cluster is accessible via kubectl

## Required Action: Install Helm

Before deploying the chart, you need to install Helm. Please run one of the following installation methods:

### Option 1: Using Chocolatey (Windows)
```
choco install kubernetes-helm
```

### Option 2: Using Scoop (Windows)
```
scoop install helm
```

### Option 3: Manual Installation (Windows)
1. Download the Helm binary from: https://get.helm.sh/helm-v3.14.4-windows-amd64.zip
2. Extract the zip file
3. Add the extracted helm.exe to your PATH

## After Installing Helm

Once Helm is installed, run the following commands to deploy the application:

```
# Change to the todo-chat-bot directory
cd todo-chat-bot

# Add the Bitnami repository for PostgreSQL
helm repo add bitnami https://charts.bitnami.com/bitnami

# Update your local Helm chart repository cache
helm repo update

# Install the chart
helm dependency update
helm install todo-chat-bot . --values values.yaml
```

## Verify the Deployment

After installation, verify that all pods are running:

```
kubectl get pods
```

You should see pods for:
- todo-chat-bot-frontend-* 
- todo-chat-bot-backend-*
- todo-chat-bot-postgresql-*

## Access the Application

To access the application, you can use port forwarding:

```
# Forward frontend port
kubectl port-forward svc/todo-chat-bot-frontend 3000:3000

# In another terminal, forward backend port
kubectl port-forward svc/todo-chat-bot-backend 8000:8000
```

Then visit `http://localhost:3000` in your browser to access the application.

## Troubleshooting

If you encounter issues with the local images, you may need to load them into Minikube:

```
minikube image load phase4-frontend:latest
minikube image load phase4-backend:latest
```

Note: The images should already be available if using Docker Desktop's Kubernetes.

## Uninstalling

To remove the application:

```
helm uninstall todo-chat-bot
```