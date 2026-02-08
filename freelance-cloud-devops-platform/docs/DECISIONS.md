# Decisions (ADR-lite)

1. Terraform modules: keep a small set (network, eks, ecr, iam-oidc) to stay readable in a portfolio.
2. Kustomize overlays for envs: staging/prod configuration differences without Helm complexity.
3. OIDC for GitHub Actions: modern best practice and a strong portfolio signal.
4. Observability: provided as Helm placeholders to avoid vendor lock-in (can swap to Prometheus/Grafana/Loki etc.).
