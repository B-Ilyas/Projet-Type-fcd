# Runbook

## Common incidents

### API returns 5xx
- Check rollout:
  - `kubectl -n platform rollout status deploy/api`
- Check pods:
  - `kubectl -n platform get pods -o wide`
- Check logs:
  - `kubectl -n platform logs deploy/api --tail=200`

### Slow responses / CPU saturation
- Inspect HPA:
  - `kubectl -n platform get hpa api -o yaml`
- Verify requests/limits in Deployment
- Consider horizontal scaling + performance profiling

### Deployment stuck
- Describe pod:
  - `kubectl -n platform describe pod <pod>`
- Check image tag exists in ECR and kustomize image is correct
