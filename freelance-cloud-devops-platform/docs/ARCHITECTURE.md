# Architecture

## Components
- AWS VPC: isolated network, public + private subnets
- EKS: managed Kubernetes cluster (nodes in private subnets)
- ECR: container registry for application images
- GitHub Actions: CI/CD using AWS OIDC (no long-lived keys)

## Non-functional requirements
- Availability: >= 2 replicas, readiness/liveness probes, PDB, rolling updates
- Scalability: HPA on CPU
- Security: network policies baseline, least-privilege CI role
- Observability: placeholder Helm chart for agents/rules + runbooks

## Dataflow (high level)
Client -> Ingress -> Service -> Pods (API)
CI/CD -> ECR -> EKS deploy
