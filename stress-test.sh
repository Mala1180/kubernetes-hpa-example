#!/bin/bash

set -e

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}Kubernetes Load Testing & Scaling Demo${NC}"
echo -e "${BLUE}========================================${NC}"
echo

# Check if minikube is running
if ! minikube status &> /dev/null; then
    echo -e "${YELLOW}Warning: Minikube is not running. Please start it first with 'minikube start'${NC}"
    exit 1
fi

SERVICE_URL="localhost:8080/busy-wait"
echo -e "${GREEN}✓ Service URL: $SERVICE_URL${NC}"
echo

echo -e "${BLUE}Initial pod status:${NC}"
kubectl get pods -l app=backend
echo

echo -e "${BLUE}Current HPA status:${NC}"
kubectl get hpa backend-hpa
echo

# Generate load
echo -e "${YELLOW}Starting load generation...${NC}"
echo -e "${YELLOW}This will send continuous requests to the service to trigger autoscaling.${NC}"
echo -e "${YELLOW}Press Ctrl+C to stop.${NC}"
echo

# Run load test in background
echo -e "${BLUE}Generating load (sending 1000 requests in parallel)...${NC}"
for i in {1..1000}; do
    curl -s "$SERVICE_URL" > /dev/null &
done

sleep 5

echo
echo -e "${BLUE}Monitoring pods and HPA (updates every 5 seconds):${NC}"
echo -e "${YELLOW}Watch as the HPA scales up the number of replicas!${NC}"
echo

while true; do
    echo -e "${GREEN}=== Update ===${NC}"
    echo -e "${BLUE}Pods:${NC}"
    kubectl get pods -l app=backend
    echo
    echo -e "${BLUE}HPA Status:${NC}"
    kubectl get hpa backend-hpa
    echo
    echo "---"
    sleep 5
done
