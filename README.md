# Cloud Resume Challenge

[![AWS](https://img.shields.io/badge/AWS-Cloud-orange?logo=amazon-aws)](https://aws.amazon.com/)
[![Terraform](https://img.shields.io/badge/IaC-Terraform-623CE4?logo=terraform)](https://www.terraform.io/)
[![CI/CD](https://img.shields.io/badge/CI/CD-GitHub_Actions-2088FF?logo=github-actions)](https://github.com/features/actions)

A fully serverless, highly available resume website built on AWS, deployed entirely with Infrastructure as Code (Terraform) and automated via GitHub Actions.

**Live Demo:** [https://d13elh2clf1qrs.cloudfront.net/](https://d13elh2clf1qrs.cloudfront.net/)

---

## 🏗️ Architecture Overview

This project follows the principles of the [Cloud Resume Challenge](https://cloudresumechallenge.dev/). The infrastructure is divided into a static frontend and a serverless backend.

- **Frontend:** A static HTML/CSS/JS website hosted on Amazon S3, served globally via Amazon CloudFront (HTTPS).
- **Backend:** A visitor counter API using Amazon API Gateway (HTTP API) triggering an AWS Lambda function (Python) that reads/writes to an Amazon DynamoDB table.
- **Infrastructure:** All AWS resources (S3, CloudFront, Lambda, API Gateway, DynamoDB, IAM) are defined and managed using Terraform.
- **CI/CD:** GitHub Actions automatically deploys updates on every `git push` to the `main` branch.

<!-- ![Architecture Diagram](screenshots/architecture.png) *() add a diagram later)* -->

---

## 📦 Tech Stack

| Layer | Technology |
| :--- | :--- |
| **Infrastructure as Code** | Terraform (v1.5+) |
| **Cloud Platform** | Amazon Web Services (AWS) |
| **Frontend Hosting** | S3 + CloudFront |
| **Backend Compute** | AWS Lambda (Python 3.12) |
| **API Layer** | AWS API Gateway (HTTP API) |
| **Database** | Amazon DynamoDB (Pay-per-request) |
| **CI/CD** | GitHub Actions |
| **State Management** | Terraform Remote State (S3 + DynamoDB Lock) |

---

## 📂 Project Structure
.
├── .github/
│ └── workflows/
│ └── deploy.yml # CI/CD pipeline
├── frontend/ # Static website files
│ ├── index.html
│ ├── css/
│ ├── js/
│ └── assets/
├── lambda/ # Python source code for the Lambda
│ └── handler.py
├── api_gateway.tf # API Gateway resources
├── backend.tf # Terraform remote state config
├── dynamodb.tf # DynamoDB table (visitor counter)
├── iam.tf # IAM roles & policies
├── lambda.tf # Lambda function & archive
├── providers.tf # AWS provider config
├── s3_cloudfront.tf # S3 bucket & CloudFront distribution
└── README.md