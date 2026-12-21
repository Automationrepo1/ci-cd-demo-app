#!/bin/bash

echo "================================"
echo "Starting DevOps Deployment"
echo "================================"

APP_NAME="cicd-demo-app"
IMAGE="jyotikukreja1986/cicd-demo-app:latest"

echo "Application: $APP_NAME"
echo "Docker Image: $IMAGE"

if [ -n "$IMAGE" ]; then
    echo "SUCCESS: Docker image is configured."
else
    echo "ERROR: Docker image is missing."
    exit 1
fi

echo "Deployment preparation completed!"
