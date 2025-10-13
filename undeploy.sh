#!/bin/bash

echo "Deleting all Kubernetes objects..."
kubectl delete -f k8s/

# Uninstall Helm releases
echo "Uninstalling Helm charts..."
helm uninstall prometheus --namespace=default
helm uninstall grafana --namespace=default

echo "Undeployment completed."
