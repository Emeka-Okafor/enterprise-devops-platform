# Production Environment

## 1. Overview

This directory contains the Terraform configuration for the production environment of the Enterprise DevOps Platform.

The production environment is intended to support live application infrastructure and will require additional security, availability, monitoring and reliability controls before deployment.

It reuses the root Terraform configuration and the reusable VPC module.

## 2. Architecture

```text
Production Environment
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
prod/
├── main.tf
├── variables.tf
├── outputs.tf
└── README.md
```

| File | Description |
|---|---|
| `main.tf` | Calls the root Terraform configuration. |
| `variables.tf` | Defines production environment variables. |
| `outputs.tf` | Exposes important infrastructure outputs. |
| `README.md` | Documents the production environment. |

## 4. Configuration

| Setting | Value |
|---|---|
| Environment | prod |
| AWS Region | us-east-1 |
| Project Name | enterprise-devops-platform |
| VPC CIDR | 10.0.0.0/16 |

## 5. Terraform Validation

Navigate to the production directory:

```bash
cd terraform/environments/prod
```

Initialise Terraform without configuring a remote backend:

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

## 6. Production Readiness Considerations

Before production deployment, the infrastructure should be reviewed for:

- High availability across multiple Availability Zones.
- Network security and access controls.
- Secure secrets management.
- Remote Terraform state management and state locking.
- Monitoring, logging and alerting.
- Backup and disaster recovery.
- Infrastructure cost optimisation.

## 7. CI/CD Integration

The production environment will be included in the GitHub Actions Terraform Validation workflow.

Automated validation helps identify configuration errors before deployment.

## 8. Deployment Status

The production infrastructure is currently defined as Terraform code for development, validation and portfolio demonstration.

No AWS infrastructure deployment is claimed by this repository.
