# Staging Environment

## 1. Overview

This directory contains the Terraform configuration for the staging environment of the Enterprise DevOps Platform.

The staging environment is designed to provide an environment for testing infrastructure and application changes before they are introduced into production.

It reuses the root Terraform configuration and the reusable VPC module.

## 2. Architecture

```text
Staging Environment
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

## 3. Directory Structure

```text
staging/
├── main.tf
├── variables.tf
├── outputs.tf
└── README.md
```

| File | Description |
|---|---|
| `main.tf` | Calls the root Terraform configuration. |
| `variables.tf` | Defines staging environment variables. |
| `outputs.tf` | Exposes important infrastructure outputs. |
| `README.md` | Documents the staging environment. |

## 4. Configuration

| Setting | Value |
|---|---|
| Environment | staging |
| AWS Region | us-east-1 |
| Project Name | enterprise-devops-platform |
| VPC CIDR | 10.0.0.0/16 |

## 5. Terraform Validation

Navigate to the staging directory:

```bash
cd terraform/environments/staging
```

Initialise Terraform:

```bash
terraform init -backend=false
```

Validate the configuration:

```bash
terraform validate
```

Check formatting from the repository root:

```bash
terraform fmt -check -recursive terraform
```

## 6. CI/CD Integration

The staging environment is included in the repository's Terraform configuration.

The GitHub Actions Terraform Validation workflow checks Terraform formatting and validates the configured Terraform environments.

## 7. Deployment Status

The staging infrastructure is defined in Terraform code for validation and portfolio demonstration.

No AWS infrastructure deployment is claimed.
