
#!/bin/bash

echo "================================"
echo "Starting DevOps Deployment"
echo "================================"

APP_NAME="cicd-demo-app"
IMAGE="jyotikukreja1986/cicd-demo-app:latest"

echo "Application: $APP_NAME"
echo "Docker Image: $IMAGE"

# Check Docker image configuration
if [ -n "$IMAGE" ]; then
    echo "SUCCESS: Docker image is configured."
else
    echo "ERROR: Docker image is missing."
    exit 1
fi

# Loop through deployment environments
echo "Checking deployment environments..."

for ENV in dev test prod
do
    echo "Environment: $ENV"
done

echo "================================"
echo "Deployment preparation completed!"
echo "================================"
