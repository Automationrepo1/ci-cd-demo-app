
# CI/CD Demo Application – AWS Deployment

## Project Overview

This project demonstrates an end-to-end CI/CD pipeline using GitHub Actions, Java, Maven, Docker and AWS.

The Spring Boot application is automatically built and tested through GitHub Actions. Docker images are built and pushed to Docker Hub and Amazon Elastic Container Registry (ECR). The application is deployed as a Docker container on an AWS EC2 instance.

## Architecture

```text
Developer Pushes Code to GitHub
              |
              v
       GitHub Actions
              |
       Maven Build & Test
              |
              v
        Docker Build
              |
       +------+------+
       |             |
       v             v
   Docker Hub     AWS ECR
                      |
                      v
                  AWS EC2
                      |
                 Docker Container
                      |
                      v
                Spring Boot API
```

## Technologies Used

- Java 17
- Spring Boot 3.5.4
- Maven
- Docker
- Docker Hub
- GitHub Actions
- AWS EC2
- AWS ECR
- AWS IAM and OIDC
- Linux (Amazon Linux 2023)

## Application Details

The application exposes a REST API for product information.

### API Endpoint

```http
GET /api/products
```

### Sample Response

```json
[
  "Laptop",
  "Mobile",
  "Keyboard",
  "Mouse"
]
```

## CI/CD Pipeline

The GitHub Actions workflow performs the following activities:

1. Checks out the source code.
2. Configures Java 17.
3. Builds the application using Maven.
4. Executes automated tests.
5. Builds the Docker image.
6. Pushes the image to Docker Hub.
7. Authenticates with AWS using GitHub OIDC.
8. Logs in to Amazon ECR.
9. Pushes the Docker image to ECR.
10. Triggers the API automation repository.

## AWS Deployment

The Docker image is stored in Amazon ECR.

**ECR Repository:**
```text
974352290892.dkr.ecr.eu-north-1.amazonaws.com/cicd-demo-app
```

The image was pulled from ECR and deployed on an AWS EC2 instance using Docker.

**Deployment configuration:**
- Operating System: Amazon Linux 2023
- Container Runtime: Docker
- Application Port: 8080
- Deployment Platform: AWS EC2

## Live API

The application was successfully deployed and tested.

API endpoint:

http://16.171.165.106:8080/api/products

Note: The EC2 instance is currently stopped to avoid ongoing compute charges. The endpoint will not be accessible until the instance is started again.

## Security

- GitHub Actions authenticates with AWS using OpenID Connect (OIDC).
- EC2 accesses ECR through an IAM instance role.
- ECR access uses read-only permissions on EC2.
- No permanent AWS access keys are stored in the repository.

## Project Learning Outcomes

Through this project, I gained hands-on experience with:

- Building CI/CD pipelines using GitHub Actions.
- Automating Java application builds and tests.
- Creating and managing Docker images.
- Publishing images to Docker Hub and Amazon ECR.
- Configuring AWS IAM roles and OIDC authentication.
- Deploying containerised applications on AWS EC2.
- Managing Linux servers and Docker containers.
- Testing deployed REST APIs.

## Repositories

- Application: https://github.com/Automationrepo1/ci-cd-demo-app
- API Automation: https://github.com/Automationrepo1/ci-cd-automation
