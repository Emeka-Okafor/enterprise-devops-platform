# Development Environment

## 1. Overview

This directory contains the Terraform configuration for the development environment of the Enterprise DevOps Platform.

It provides an organised way to manage development infrastructure using reusable Terraform modules.

The development environment currently uses the root Terraform configuration, which provisions the networking infrastructure through the reusable VPC module.

## 2. Architecture

The development environment follows this structure:

```text
Development Environment
        |
        v
Root Terraform Configuration
        |
        v
Reusable VPC Module
        |
        v
AWS Networking Resources
```

The VPC module defines the following infrastructure:

- Virtual Private Cloud (VPC)
- Public Subnets
- Private Subnets
- Internet Gateway
- Public Route Table
- NAT Gateway
- Private Route Table
- Route Table Associations

## 3. Directory Structure

```text
dev/
├── main.tf
├── variables.tf
├── outputs.tf
└── README.md
```

| File | Description |
|---|---|
| `main.tf` | Calls the root Terraform configuration. |
| `variables.tf` | Defines development environment variables. |
| `outputs.tf` | Exposes important infrastructure outputs. |
| `README.md` | Documents the development environment. |

## 4. Configuration

The development environment uses the following default configuration:

| Setting | Value |
|---|---|
| Environment | dev |
| AWS Region | us-east-1 |
| Project Name | enterprise-devops-platform |
| VPC CIDR | 10.0.0.0/16 |

These values can be customised through Terraform variables.

## 5. Terraform Validation

Terraform configuration can be validated without deploying infrastructure.

Navigate to the development environment directory:

```bash
cd terraform/environments/dev
```

Initialise Terraform without configuring a remote backend:

```bash
terraform init -backend=false
```

Validate the configuration:

```bash
terraform validate
```

Check Terraform formatting from the repository root:

```bash
terraform fmt -check -recursive terraform
```

## 6. CI/CD Integration

The development environment is included in the GitHub Actions Terraform Validation workflow.

The workflow automatically checks:

- Terraform formatting.
- Terraform initialisation.
- Terraform configuration validity.
- Development environment configuration.

This helps identify configuration errors before infrastructure deployment.

## 7. Deployment Status

The development infrastructure has been defined using Terraform.

The configuration is currently maintained for code development, validation and portfolio demonstration.

No AWS infrastructure deployment is claimed by this repository.
