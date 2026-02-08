#!/usr/bin/env bash
set -euo pipefail

ENV="${1:-staging}"

cd terraform
ECR="$(terraform output -raw ecr_repository_url)"
cd ..

TAG="manual-$(date +%Y%m%d%H%M%S)"

echo "[DEPLOY] Build and push to ECR: ${ECR}:${TAG}"
aws ecr get-login-password --region eu-west-3 | docker login --username AWS --password-stdin "${ECR%/*}"
docker build -t "${ECR}:${TAG}" ./app
docker push "${ECR}:${TAG}"

echo "[DEPLOY] Apply kustomize overlay: ${ENV}"
cd "k8s/overlays/${ENV}"
kustomize edit set image REPLACEME_ECR_IMAGE="${ECR}:${TAG}"
kubectl apply -k .
kubectl -n platform rollout status deploy/api --timeout=180s
