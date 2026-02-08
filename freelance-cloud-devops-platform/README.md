# Freelance Cloud/DevOps Platform (AWS + EKS + CI/CD)

This repository is an end-to-end example of a typical long freelance mission:
- AWS Infrastructure as Code (Terraform): VPC, EKS, ECR, IAM (OIDC for GitHub Actions)
- Containerized Node.js API
- CI pipeline (tests, build, security scan placeholder)
- CD pipeline (push image to ECR, deploy to EKS via Kustomize)
- K8s manifests: HPA, PDB, NetworkPolicy, Ingress
- Observability: example Helm chart with rules/agent placeholders
- Runbooks & architecture docs

## Architecture
- VPC with public/private subnets
- EKS in private subnets
- ECR for images
- GitHub Actions uses AWS OIDC (no static keys) to deploy

## Quick start
### Prereqs
- Terraform >= 1.5
- AWS CLI, kubectl, docker, kustomize

### 1) Bootstrap
```bash
./scripts/bootstrap.sh
```

### 2) Plan/Apply infrastructure
```bash
./scripts/plan.sh
./scripts/apply.sh
```

### 3) Configure kubectl
```bash
./scripts/kubeconfig.sh
```

### 4) Deploy app
```bash
./scripts/deploy.sh staging
```

## Environments
- staging overlay: lighter resources, separate Ingress
- prod overlay: stricter policies, separate Ingress

## GitHub Secrets for CD
- AWS_ROLE_ARN: Terraform output `oidc_role_arn_github_actions`
- ECR_REPOSITORY_URL: Terraform output `ecr_repository_url`
- EKS_CLUSTER_NAME: Terraform output `eks_cluster_name`

## Notes
This is a reference repo; adapt domains, TLS, monitoring stack, and security policies for real production.
