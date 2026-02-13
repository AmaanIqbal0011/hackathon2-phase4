# AI-Powered Todo Chatbot Helm Chart

This Helm chart deploys the AI-Powered Todo Chatbot application to Kubernetes. The application consists of:
- A Next.js frontend
- A FastAPI backend
- A PostgreSQL database

## Prerequisites

- Kubernetes 1.19+
- Helm 3.0+
- Minikube (for local deployment)

## Dependencies

This chart has the following dependencies:
- PostgreSQL (provided by the Bitnami PostgreSQL chart)

## Quick Start

To install the chart with the release name `todo-chat-bot`:

```bash
# Add the Bitnami repository
helm repo add bitnami https://charts.bitnami.com/bitnami

# Update your local Helm chart repository cache
helm repo update

# Install the chart
helm install todo-chat-bot ./todo-chat-bot --values values.yaml
```

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| global.imageRegistry | string | `""` | Global image registry |
| global.imagePullSecrets | list | `[]` | Global image pull secrets |
| frontend.enabled | bool | `true` | Enable frontend deployment |
| frontend.replicaCount | int | `1` | Number of frontend replicas |
| frontend.image.repository | string | `"phase4-frontend"` | Frontend image repository |
| frontend.image.pullPolicy | string | `"IfNotPresent"` | Frontend image pull policy |
| frontend.service.type | string | `"ClusterIP"` | Frontend service type |
| frontend.service.port | int | `3000` | Frontend service port |
| backend.enabled | bool | `true` | Enable backend deployment |
| backend.replicaCount | int | `1` | Number of backend replicas |
| backend.image.repository | string | `"phase4-backend"` | Backend image repository |
| backend.image.pullPolicy | string | `"IfNotPresent"` | Backend image pull policy |
| backend.service.type | string | `"ClusterIP"` | Backend service type |
| backend.service.port | int | `8000` | Backend service port |
| postgresql.enabled | bool | `true` | Enable PostgreSQL deployment |
| postgresql.auth.database | string | `"todo_app"` | PostgreSQL database name |
| postgresql.auth.postgresPassword | string | `"postgres"` | PostgreSQL password |

## Configuration

### Frontend Configuration

The frontend is configured with the following environment variables:
- `NEXT_PUBLIC_FASTAPI_URL`: The URL of the backend API

### Backend Configuration

The backend is configured with the following environment variables:
- `DATABASE_URL`: The PostgreSQL connection string
- `SECRET_KEY`: The secret key for JWT tokens
- `ALGORITHM`: The algorithm for JWT encoding
- `ACCESS_TOKEN_EXPIRE_MINUTES`: Token expiration time

## Accessing the Application

Once deployed, you can access the application using port forwarding:

```bash
# Access the frontend
kubectl port-forward svc/todo-chat-bot-frontend 3000:3000

# Access the backend
kubectl port-forward svc/todo-chat-bot-backend 8000:8000
```

Then visit `http://localhost:3000` in your browser to access the application.

## Scaling

To scale the frontend or backend deployments:

```bash
# Scale frontend
kubectl scale deployment todo-chat-bot-frontend --replicas=3

# Scale backend
kubectl scale deployment todo-chat-bot-backend --replicas=2
```

## Uninstalling the Chart

To uninstall/delete the `todo-chat-bot` release:

```bash
helm delete todo-chat-bot
```

This will remove all the Kubernetes components associated with the chart and delete the release.