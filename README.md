# kubernetes-hpa-example

A simple hit counter application using Python and Redis.
Each time the page is visited, a counter will increase.

This example shows how to deploy with a simple web application with Kubernetes and how to set up a Horizontal Pod
Autoscaler.

## Prerequisites

### For Docker Compose

- Docker
- Docker Compose

### For Kubernetes

- Minikube
- kubectl

## Project Structure

- `app.py` - Flask application with hit counter logic
- `pyproject.toml` - Python project configuration using Poetry
- `requirements.txt` - Python dependencies
- `Dockerfile` - Docker image definition for the Flask app
- `docker-compose.yml` - Docker Compose configuration
- `k8s/` - Kubernetes manifest files
    - `redis-deployment.yaml` - Redis deployment configuration
    - `redis-service.yaml` - Redis service configuration
    - `backend-deployment.yaml` - Flask app deployment with resource limits
    - `backend-service.yaml` - Flask app service (NodePort)
    - `backend-hpa.yaml` - Horizontal Pod Autoscaler configuration
- `configuration-files/` - Configuration files for different environments
    - `grafana-values.yaml` - Grafana Helm chart values for dashboard configuration
    - `prometheus-values.yaml` - Prometheus Helm chart values
- `stress-test.sh` - Script to generate load and demonstrate autoscaling
- `deploy.sh` - Script to deploy the application to Kubernetes
- `undeploy.sh` - Script to clean up the Kubernetes deployment

## Running the Application

### Docker Compose

1. Build and start the application:
    ```bash
    docker compose up --build -d
    ```

2. Access the application in your browser at `http://localhost:3000`

3. Each time you refresh the page, the counter will increment

4. To stop the application:
    ```bash
    docker compose down
    ```

### Kubernetes with Minikube

1. Build and push the Docker image in Minikube's Docker environment:

    ```bash
    docker build -t <your-docker-username>/kubernetes-example-backend:latest .
    docker push <your-docker-username>/kubernetes-example-backend:latest
    ```

2. Start Minikube:

    ```bash
    minikube start
    ```

3. Enable metrics server (required for HPA), and optionally the dashboard:

    ```bash
    minikube addons enable metrics-server
    minikube dashboard
    ```

4. Deploy to Kubernetes using the script

    ```bash
    ./deploy.sh
    ```

5. Access the application:

    ```bash
    minikube service backend
    ```
   This will open the application in your default browser.
   However, if you are using Docker Desktop, you also should need to forward the port manually:

    ```bash
    kubectl port-forward svc/backend 8080:3000
    ```
   Then access the application at `http://localhost:8080`.
   This address will also be used in the stress test script.

6. Test autoscaling with the load script:

    ```bash
    ./stress-test.sh
    ```
   This script will generate load and show how the HPA automatically scales up the number of replicas.

7. If you want to manually scale the deployment:

    ```bash
    kubectl scale deployment backend --replicas=5
    ```
8. Monitor the system metrics with Prometheus and Grafana:

    ```bash
    minikube service grafana
    ```
    - Access Grafana web (address provided by the command above)
    - Login with default credentials
        - Username: admin
        - Password: Get the password by running
          `kubectl get secret --namespace default grafana -o jsonpath="{.data.admin-password}" | base64 --decode ; echo`

9. To stop and clean up:

   ```bash
   ./undeploy.sh
   minikube stop
   ```

