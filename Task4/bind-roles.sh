#!/bin/bash

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
YAML_DIR="${SCRIPT_DIR}/yaml/bindings"

NAMESPACE="${NAMESPACE:-default}"

echo "Creating ClusterRoleBinding for security..."
kubectl apply -f "${YAML_DIR}/security-binding.yaml"

echo "Creating ClusterRoleBinding for devops..."
kubectl apply -f "${YAML_DIR}/devops-binding.yaml"

echo "Creating ClusterRoleBinding for developer..."
export NAMESPACE
envsubst < "${YAML_DIR}/developer-binding.yaml" | kubectl apply -f -

echo "Creating ClusterRoleBinding for support..."
envsubst < "${YAML_DIR}/support-binding.yaml" | kubectl apply -f -

echo "Creating ClusterRoleBinding for banalyst..."
envsubst < "${YAML_DIR}/banalyst-binding.yaml" | kubectl apply -f -

echo "Creating ClusterRoleBinding for product..."
envsubst < "${YAML_DIR}/product-binding.yaml" | kubectl apply -f -

echo ""
echo "All RoleBindings created successfully!"
echo ""
echo "ClusterRoleBindings:"
kubectl get clusterrolebindings | grep -E "(security|devops)"
echo ""
echo "RoleBindings in namespace ${NAMESPACE}:"
kubectl get rolebindings -n "${NAMESPACE}"
