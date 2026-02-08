# Terraform

## What it creates
- VPC with public/private subnets (minimal routing)
- ECR repository
- EKS cluster + node group
- IAM role for GitHub Actions via OIDC (no static keys)

## Usage
```bash
terraform init
terraform plan
terraform apply
```

## Outputs
- ecr_repository_url
- eks_cluster_name
- oidc_role_arn_github_actions
