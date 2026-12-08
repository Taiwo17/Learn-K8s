#!/usr/bin/env bash
set -Eeuo pipefail

# Confirm the intended Kind cluster
EXPECTED_CONTEXT="kind-network-policy-lab"
CURRENT_CONTEXT="$(kubectl config current-context)"

if [[ "$CURRENT_CONTEXT" != "$EXPECTED_CONTEXT" ]]; then
    echo "ERROR: Wrong Kubernetes context."
    echo "Expected: $EXPECTED_CONTEXT"
    echo "Current:  $CURRENT_CONTEXT"
    exit 1
fi

echo "Using cluster: $CURRENT_CONTEXT"
echo
echo "This script will scale selected inactive workloads to zero."
echo "It will NOT delete deployments, PVCs, stored data, or the cluster."
echo
read -r -p "Type SCALE-DOWN to continue: " CONFIRM

if [[ "$CONFIRM" != "SCALE-DOWN" ]]; then
    echo "Cancelled. Nothing was changed."
    exit 0
fi

# Scale down inactive application and learning labs
for namespace in \
    app-config-lab \
    config-lab \
    development \
    fleetrify \
    helm-lab \
    helm-lifecycle \
    helm-security-lab \
    resource-internals-lab \
    resource-management-lab \
    security-capstone \
    web-demo-dev \
    web-demo-helm-dev \
    web-demo-helm-staging
do
    if kubectl get namespace "$namespace" >/dev/null 2>&1; then
        echo "Scaling deployments in $namespace..."
        kubectl scale deployment --all --replicas=0 -n "$namespace"
    fi
done

# Scale down the storage demonstration without deleting its data
if kubectl get statefulset storage-demo -n stateful-lab >/dev/null 2>&1; then
    echo "Scaling down stateful-lab..."
    kubectl scale statefulset storage-demo --replicas=0 -n stateful-lab
fi

# Scale down optional VPA components
for deployment in \
    vpa-admission-controller \
    vpa-recommender \
    vpa-updater
do
    if kubectl get deployment "$deployment" -n kube-system >/dev/null 2>&1; then
        kubectl scale deployment "$deployment" --replicas=0 -n kube-system
    fi
done

echo
echo "========== REMAINING POD COUNT =========="
kubectl get pods -A --no-headers | wc -l

echo
echo "========== NODE STATUS =========="
kubectl get nodes

echo
echo "========== KUBE-SYSTEM =========="
kubectl get pods -n kube-system

echo
echo "========== CALICO =========="
kubectl get pods -n calico-system

echo
echo "========== STORAGE PROVISIONER =========="
kubectl get pods -n local-path-storage

echo
echo "========== NODE RESOURCE ALLOCATION =========="
kubectl describe node network-policy-lab-control-plane | tail -25

echo
echo "========== WSL MEMORY AND SWAP =========="
free -h

echo
echo "========== DOCKER RESOURCE USAGE =========="
docker stats --no-stream

echo
echo "Cleanup completed."
echo "Your scaled workloads can be restored later."
