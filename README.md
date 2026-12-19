# MoMo API Infrastructure Automation

## Project Overview

This project demonstrates infrastructure automation using Terraform. It uses a reusable application module to configure the MoMo API across development, staging, and production environments.

## Application Module

The reusable application module is located in `modules/application`.

It contains:
- `main.tf` – Defines the application resource.
- `variables.tf` – Defines input variables.
- `outputs.tf` – Displays application details.

## Environments

The project supports three environments:

| Environment | Replica Count |
|---|---:|
| Development | 1 |
| Staging | 2 |
| Production | 4 |

Each environment uses the same reusable application module with different configuration values.

## GitHub Actions

GitHub Actions automatically runs Terraform checks for all three environments when changes are pushed to or a pull request is made against the main branch.

The workflow performs:
- Terraform formatting
- Terraform initialization
- Terraform validation
- Terraform planning

## Running Terraform Locally

Navigate to an environment directory and run:

```bash
terraform init -backend=false
terraform validate
terraform plan