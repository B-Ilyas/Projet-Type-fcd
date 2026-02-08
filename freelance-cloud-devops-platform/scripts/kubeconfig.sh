#!/usr/bin/env bash
set -euo pipefail

cd terraform
CLUSTER_NAME="$(terraform output -raw eks_cluster_name)"

echo "[KUBECONFIG] Updating kubeconfig for cluster ${CLUSTER_NAME}..."
aws eks update-kubeconfig --name "${CLUSTER_NAME}" --region "eu-west-3"
