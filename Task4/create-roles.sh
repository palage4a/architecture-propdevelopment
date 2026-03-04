#!/bin/bash

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
YAML_DIR="${SCRIPT_DIR}/yaml/roles"

echo "Creating ClusterRole for security..."
kubectl apply -f "${YAML_DIR}/security.yaml"

echo "Creating ClusterRole for devops (namespace read and write)..."
kubectl apply -f "${YAML_DIR}/devops.yaml"

echo "Creating ClusterRole for developer (namespace read)..."
kubectl apply -f "${YAML_DIR}/developer.yaml"

echo "Creating ClusterRole for support..."
kubectl apply -f "${YAML_DIR}/support.yaml"

echo "Creating ClusterRole for banalyst..."
kubectl apply -f "${YAML_DIR}/banalyst.yaml"

echo "Creating ClusterRole for product..."
kubectl apply -f "${YAML_DIR}/product.yaml"

echo ""
echo "All ClusterRoles created successfully!"
kubectl get clusterroles
