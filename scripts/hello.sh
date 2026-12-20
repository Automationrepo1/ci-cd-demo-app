
#!/bin/bash

echo "================================"
echo "Starting CI/CD Pipeline"
echo "================================"

echo "Repository: $GITHUB_REPOSITORY"
echo "Branch: $GITHUB_REF_NAME"

echo "Checking project files..."
ls -la

echo "Shell script executed successfully!"
