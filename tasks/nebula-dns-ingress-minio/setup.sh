#!/bin/bash
set -e

echo "Setting up broken environment..."

# Applying Kubernetes manifests
kubectl apply -f k8s/

#BREAK-1: Ingress routes UI to Wrong Service
kubectl patch ingress ui-ingress -n app \
  --type=json \
  -p='[{"op":"replace","path":"/spec/rules/0/http/paths/0/backend/service/name","value":"minio-wrong"}]'

# Break 2: MiniO bucket made private access
sleep 5
mc alias set local http://minio:9000 minioadmin minioadmin || true
mc anonymous set none local/ui-assets || true

echo "Environment is now broken (UI will fail)"