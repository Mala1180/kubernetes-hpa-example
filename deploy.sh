#!/bin/bash


# Helm setup and deployment of Traefik, Prometheus, and Grafana
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo add grafana https://grafana.github.io/helm-charts

helm repo update

# Install Traefik with the specified namespace
helm install prometheus prometheus-community/prometheus -f configuration-files/prometheus-values.yaml --namespace default
helm install grafana grafana/grafana -f configuration-files/grafana-values.yaml --namespace default

kubectl apply -f k8s
