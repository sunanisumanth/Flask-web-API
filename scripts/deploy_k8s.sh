#!/usr/bin/env bash
set -euo pipefail

NAMESPACE=${1:-devops-demo}
IMAGE=${2:-"sumanthiton/devops-demo:latest"}

kubectl apply -f k8s/namespace.yaml
kubectl -n "$NAMESPACE" apply -f k8s/deployment.yaml
kubectl -n "$NAMESPACE" apply -f k8s/service.yaml

kubectl -n "$NAMESPACE" set image deployment/devops-demo devops-demo="$IMAGE" --record
kubectl -n "$NAMESPACE" rollout status deployment/devops-demo
