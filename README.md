# Multi-Environment-Terraform-Setup

# Multi-Environment Terraform Infrastructure (Dev / Stage / Prod)

## Project Overview

This project demonstrates how to manage **multi-environment infrastructure using Terraform** by separating infrastructure configurations for **Development, Staging, and Production** environments.

Each environment uses the same reusable **Terraform modules** but maintains independent configuration, variables, and state files. This approach mirrors real-world DevOps infrastructure management practices used in cloud environments.

Infrastructure is provisioned on **AWS** using **Terraform Infrastructure as Code (IaC)**.

---

## Prerequisites

Before running this project, install the following tools:

1. **Terraform**
2. **AWS CLI**

Install and configure AWS CLI:

```
aws configure
```

Provide:

```
AWS Access Key
AWS Secret Key
Region
Output format
```

Terraform will use these credentials to provision infrastructure.

---

## Project Architecture

```
Multi-Environment-Terraform-Setup
│
├── modules
│   ├── vpc
│   ├── ec2
│   └── security-group
│
├── environments
│   ├── dev
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── backend.tf
│   │
│   ├── stage
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── backend.tf
│   │
│   └── prod
│       ├── main.tf
│       ├── variables.tf
│       └── backend.tf
│
├── .gitignore
└── README.md
```

---

## Environments Explained

### Development Environment (Dev)

Used for:

* Testing infrastructure changes
* Development experimentation
* Frequent updates

Typically uses **smaller instance types** and lower-cost resources.

---

### Staging Environment (Stage)

Used for:

* Pre-production testing
* Integration testing
* Simulating production conditions

Infrastructure is similar to production but often scaled down.

---

### Production Environment (Prod)

Used for:

* Live applications
* Stable infrastructure
* Highly controlled deployments

Usually configured with stronger instance types and stricter security settings.

---

## Terraform Modules

Modules allow reusable infrastructure components.

Example modules in this project:

### VPC Module

Creates:

* VPC
* Subnets
* Internet Gateway
* Route Tables

---

### Security Group Module

Creates:

* Security groups
* Inbound/outbound rules

---

### EC2 Module

Creates:

* EC2 instance
* attaches security groups
* places instance inside VPC subnet

---

## Where to Modify Infrastructure Configuration

To customize the infrastructure, update the following parameters:

### 1. Instance Type

File location:

```
modules/ec2/main.tf
```

Look for:

```
instance_type = var.instance_type
```

Update the value inside environment variable files.

Example:

```
environments/dev/variables.tf
```

```
instance_type = "t2.micro"
```

---

### 2. AMI ID

File location:

```
modules/ec2/main.tf
```

Example:

```
ami = var.ami_id
```

Update in environment variables:

```
environments/dev/variables.tf
```

Example:

```
ami_id = "ami-xxxxxxxx"
```

---

### 3. AWS Region

File location:

```
provider.tf
```

Example:

```
region = "ap-south-1"
```

---

### 4. Environment-Specific Variables

Each environment has its own configuration:

```
environments/dev/variables.tf
environments/stage/variables.tf
environments/prod/variables.tf
```

You can change:

* instance type
* AMI
* tags
* environment name

---

## Running Terraform

Navigate to a specific environment folder.

Example for development environment:

```
cd environments/dev
```

Initialize Terraform:

```
terraform init
```

Preview infrastructure changes:

```
terraform plan
```

Apply infrastructure:

```
terraform apply
```

Destroy infrastructure:

```
terraform destroy
```

---

## Terraform State Management

Each environment maintains its own state to avoid conflicts between dev, stage, and production deployments.

State files track infrastructure resources and ensure consistent infrastructure updates.

---

## Git Ignore

Terraform generated files are excluded from version control using `.gitignore`.

Ignored files include:

```
.terraform/
*.tfstate
*.tfstate.*
*.tfplan
*.zip
```

This prevents large binaries such as `awscliv2.zip` from being stored in the repository.

---

## Key Features of This Project

* Multi-environment Terraform setup
* Reusable Terraform modules
* Environment-specific configuration
* Infrastructure automation on AWS
* Clean project structure suitable for production DevOps workflows

---

## Learning Outcomes

Through this project, you will understand:

* Terraform modules
* Environment-based infrastructure deployment
* Infrastructure as Code best practices
* Terraform project structuring used in real DevOps teams

---

## Author

Vineet Pawar

Cloud / DevOps Infrastructure Projects
