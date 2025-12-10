# Fargate Node.js Application Deployment

This project demonstrates deploying a Node.js application using **Docker**, **AWS ECR**, **AWS ECS Fargate**, and **Terraform**.

---

## Table of Contents

- [Prerequisites](#prerequisites)
- [Project Structure](#project-structure)
- [Setup Instructions](#setup-instructions)
- [Terraform Deployment](#terraform-deployment)
- [Docker Build & Push](#docker-build--push)
- [Testing the Service](#testing-the-service)
- [Terraform Outputs](#terraform-outputs)
- [Cleanup](#cleanup)

---

## Prerequisites

Before starting, ensure you have:

1. An **AWS account** with permissions to create:
   - VPC, Subnet, Security Groups
   - ECS Cluster, ECS Service, IAM Role
   - ECR repository
2. Installed tools on your local machine:
   - [Terraform](https://developer.hashicorp.com/terraform/downloads)
   - [Docker](https://docs.docker.com/get-docker/)
   - [AWS CLI](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html)
   - Node.js (for local testing if needed)

---

## Project Structure

.
├── Dockerfile
├── docker-compose.yaml
├── index.js
├── package.json
├── Terraform/
│ ├── main.tf
│ ├── variables.tf
│ ├── outputs.tf
└── README.md


---

## Setup Instructions

1. **Configure AWS CLI locally**:
```bash
aws configure
# Enter your AWS Access Key, Secret Key, default region (e.g., us-east-1)

    Navigate to Terraform directory:

cd Terraform

Terraform Deployment

    Initialize Terraform:

terraform init

    Check Terraform plan:

terraform plan

    Apply Terraform configuration:

terraform apply -auto-approve

This will create:

    VPC, Public Subnet, Security Group

    ECS Cluster, ECS Service

    IAM Role for ECS tasks

    ECR Repository

    Verify Terraform outputs:

terraform output
# Example outputs:
# ecr_repository_url = "650498682533.dkr.ecr.us-east-1.amazonaws.com/fargate-node-app"
# ecs_cluster_name = "fargate-node-app-cluster"
# ecs_service_name = "fargate-node-app-service"

Docker Build & Push

    Build Docker image:

docker build -t fargate-node-app .

    Tag the image for ECR:

docker tag fargate-node-app:latest <ecr_repository_url>
# Example:
# docker tag fargate-node-app:latest 650498682533.dkr.ecr.us-east-1.amazonaws.com/fargate-node-app

    Login to ECR:

aws ecr get-login-password --region us-east-1 | docker login --username AWS --password-stdin <aws_account_id>.dkr.ecr.us-east-1.amazonaws.com

    Push image to ECR:

docker push <ecr_repository_url>

Testing the Service

    ECS Fargate service will pull the Docker image from ECR and run the container.

    Find the public IP of the ECS task using the AWS console or CLI.

    Test the service in your browser or via curl:

curl http://<ecs_task_public_ip>:3000

You should see the Node.js application response.
Terraform Outputs

Key outputs you can use:

    ecr_repository_url - URL of the ECR repository.

    ecs_cluster_name - ECS Cluster name.

    ecs_service_name - ECS Service name.

    vpc_id - VPC ID.

    subnet_id - Public Subnet ID.

    security_group_id - Security Group ID.

Cleanup

To remove all created resources:

cd Terraform
terraform destroy -auto-approve

    Note: This will delete the VPC, ECS Cluster, ECS Service, IAM Role, ECR repository, and any other associated resources.