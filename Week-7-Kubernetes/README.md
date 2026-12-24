☸️ Week 7: Kubernetes Administration & Nginx Deployment

A hands-on DevOps project demonstrating Kubernetes application deployment, networking, configuration management, and scaling using Minikube.

https://img.shields.io/badge/Minikube-Local_Cluster-blue https://img.shields.io/badge/Nginx-Web_Server-009639?logo=nginx&logoColor=white https://img.shields.io/badge/Status-Completed-brightgreen

📌 Project Overview

This project focuses on deploying and managing an Nginx web server in Kubernetes using Minikube.

It covers essential Kubernetes concepts, including:

Pods, Deployments, and ReplicaSets
Namespaces and Services
ConfigMaps and Secrets
NodePort networking
Application scaling and troubleshooting
🛠️ Technologies Used
Technology	Purpose
Kubernetes	Container orchestration
Minikube	Local Kubernetes cluster
Docker	Container runtime
kubectl	Cluster management
Nginx	Web server
YAML	Resource configuration
Ubuntu / WSL	Development environment
Git & GitHub	Version control
📁 Project Structure
Week-7-Kubernetes/
├── namespaces/
│   └── namespace.yaml
├── pods/
│   └── nginx-pod.yaml
├── deployments/
│   └── nginx-deployment.yaml
├── services/
│   └── nginx-service.yaml
├── configmaps/
│   └── nginx-config.yaml
├── secrets/
│   └── app-secret.yaml
├── screenshots/
└── README.md
🚀 Implementation Steps
1. Start Kubernetes Cluster
minikube start --driver=docker
minikube status
kubectl get nodes
2. Create Namespace
kubectl apply -f namespaces/namespace.yaml
kubectl get namespaces

Namespace: week7-dev

3. Deploy Nginx Pod
kubectl apply -f pods/nginx-pod.yaml
kubectl get pods -n week7-dev

Image: nginx:alpine

4. Create Nginx Deployment
kubectl apply -f deployments/nginx-deployment.yaml
kubectl get deployments -n week7-dev
kubectl get replicasets -n week7-dev

Configuration:

Deployment: week7-nginx-deployment
Image: nginx:1.26-alpine
Initial replicas: 1
5. Expose Nginx Using NodePort
kubectl apply -f services/nginx-service.yaml
kubectl get svc -n week7-dev

Service Configuration:

Parameter	Value
Service	week7-nginx-service
Type	NodePort
Port	80
NodePort	30080

Access the application:

minikube service week7-nginx-service -n week7-dev --url

Open the generated URL to view the Nginx welcome page.

6. Configure ConfigMap & Secret
kubectl apply -f configmaps/nginx-config.yaml
kubectl apply -f secrets/app-secret.yaml

Verify:

kubectl get configmaps -n week7-dev
kubectl get secrets -n week7-dev

🔐 Never store real passwords or credentials in a public GitHub repository.

7. Scale Nginx Deployment

Scale from 1 to 3 replicas:

kubectl scale deployment week7-nginx-deployment \
  --replicas=3 -n week7-dev

Verify:

kubectl get deployments -n week7-dev
kubectl get pods -n week7-dev
8. Verify Kubernetes Resources
kubectl get all -n week7-dev
kubectl get pods -o wide -n week7-dev
kubectl describe deployment week7-nginx-deployment -n week7-dev
📊 Project Results
Resource	Status
Namespace	✅ Created
Nginx Pod	✅ Running
Deployment	✅ 3/3 Replicas
NodePort Service	✅ Configured
ConfigMap	✅ Created
Secret	✅ Created
Nginx Web Server	✅ Accessible
💡 Key Learnings
Kubernetes cluster administration using Minikube
Managing Pods, Deployments, and Services
Exposing applications using NodePort
Managing ConfigMaps and Secrets
Scaling application replicas
Troubleshooting Kubernetes resources using kubectl
🔮 Future Enhancements
Helm Charts for application deployment
Ingress Controller for HTTP/HTTPS routing
Horizontal Pod Autoscaler (HPA)
Prometheus and Grafana monitoring
Jenkins CI/CD integration
👨‍💻 Author

Dinesh Vaishnav
DevOps & Cloud Computing Enthusiast

GitHub: dineshvaishnav8890
LinkedIn: Dinesh Chand Vaishnav
