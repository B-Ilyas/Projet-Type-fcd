# Security

## Highlights
- CI/CD uses AWS OIDC (GitHub Actions -> AssumeRoleWithWebIdentity)
- No static AWS keys stored in GitHub
- Basic NetworkPolicy applied to API pods
- Container runs as non-root (baseline)

## Recommended improvements for production
- Use IRSA for pod-level AWS permissions (S3, Secrets Manager, etc.)
- Add admission controls (OPA/Gatekeeper or Kyverno)
- Enable EKS control plane logs and audit policies
- Integrate image scanning (e.g., Trivy) in CI
