📌 About This Repository

Welcome to my DevOps Internship & Projects Portfolio!

This repository documents my hands-on learning, technical assignments, and practical implementations across DevOps engineering and infrastructure automation.

It demonstrates experience in:

🐧 Linux Administration & Shell Scripting
🐳 Docker & Multi-Container Applications
⚙️ Jenkins CI/CD Automation
🏗️ Infrastructure as Code with Terraform
🤖 Configuration Management with Ansible
☸️ Kubernetes Administration & Container Orchestration
🌐 Nginx Web Server Deployment
🔐 DevOps Security & Troubleshooting

Objective: Develop practical DevOps skills by implementing real-world workflows, automating infrastructure, and managing containerized applications.

📁 Repository Structure
Davine-GitHub/
│
├── Davine-GitHub/
│   ├── app.py
│   ├── index.html
│   ├── requirements.txt
│   ├── docs/
│   └── scripts/
│
├── Docker-Compose-Davine/
│   ├── backend/
│   ├── frontend/
│   ├── docker-compose.yml
│   └── README.md
│
├── Linux-DevOps-Assignment/
│   ├── backup.sh
│   └── scripts/
│
├── Week5-Jenkins-CICD/
│   ├── tests/
│   ├── app.py
│   ├── requirements.txt
│   └── README.md
│
├── Week-6-Terraform-Ansible/
│   ├── terraform/
│   │   ├── modules/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── ansible/
│   │   ├── inventory/
│   │   └── playbooks/
│   ├── docs/
│   ├── screenshots/
│   └── README.md
│
├── Week-7-Kubernetes/
│   ├── namespaces/
│   ├── pods/
│   ├── deployments/
│   ├── services/
│   ├── configmaps/
│   ├── secrets/
│   ├── screenshots/
│   └── README.md
│
├── .gitignore
└── README.md
🚀 Projects Overview
1. 🐧 Linux & DevOps Fundamentals

Project: https://github.com/dineshvaishnav8890/Davine-GitHub/tree/main/Davine-GitHub

A foundational DevOps project focused on Linux administration, application development, version control, and automation.

Technologies: Linux, Python, HTML, Git, GitHub, Bash

Key Implementations
Linux command-line operations
File and directory management
Git branching and repository management
Python application development
Shell scripting and automation
Project documentation
2. 🐳 Docker Compose: Multi-Container Application

Project: https://github.com/dineshvaishnav8890/Davine-GitHub/tree/main/Docker-Compose-Davine

Developed a multi-container web application using Docker Compose, integrating Nginx, Flask, and MySQL.

Technologies: Docker, Docker Compose, Python Flask, MySQL 8.0, Nginx

Application Architecture
User / Browser
      |
      v
Nginx Frontend
      |
      v
Flask Backend
      |
      v
MySQL Database
Key Implementations
Multi-container application deployment
Dockerfile creation and image management
Custom Docker networking
Persistent database storage using volumes
Environment variable configuration
Container health checks
Docker Hub integration
Run Application
cd Docker-Compose-Davine
 
docker compose up -d --build
 
docker compose ps

Application URL: http://localhost:8082

3. 💻 Linux Administration & Automation

Project: https://github.com/dineshvaishnav8890/Davine-GitHub/tree/main/Linux-DevOps-Assignment

A practical Linux administration assignment covering system operations, permissions, user management, and Bash automation.

Technologies: Ubuntu, Linux CLI, Bash, Git

Key Implementations
Linux file and directory operations
User and group management
File permissions and ownership
Process management
Automated backup scripts
Git version control
Execute Backup Script
cd Linux-DevOps-Assignment
 
chmod +x backup.sh
 
./backup.sh
4. ⚙️ Jenkins CI/CD Pipeline Automation

Project: https://github.com/dineshvaishnav8890/Davine-GitHub/tree/main/Week5-Jenkins-CICD

Implemented a Jenkins-based CI/CD workflow integrated with GitHub for automated application execution and testing.

Technologies: Jenkins, Docker, GitHub Webhooks, Python, Pytest, Cloudflare Tunnel

CI/CD Workflow
Developer Push
      |
      v
GitHub Repository
      |
      v
GitHub Webhook
      |
      v
Jenkins Pipeline
      |
      v
Build & Testing
      |
      v
Build Verification
Key Implementations
Jenkins deployment using Docker
GitHub repository integration
Automated builds using GitHub Webhooks
Poll SCM configuration
Python application execution
Automated testing using Pytest
Jenkins Console Output monitoring
Cloudflare Tunnel integration

Result: Successfully configured automated Jenkins builds triggered by GitHub push events.

5. 🏗️ Terraform & Ansible: Infrastructure Automation

Project: https://github.com/dineshvaishnav8890/Davine-GitHub/tree/main/Week-6-Terraform-Ansible

Implemented an Infrastructure as Code workflow using Terraform for infrastructure provisioning and Ansible for server configuration.

Technologies: Terraform, Ansible, Docker, Ubuntu 24.04, Nginx, SSH, YAML, HCL

Infrastructure Workflow
Terraform
    |
    v
Docker Provider
    |
    v
Ubuntu Container
    |
    v
SSH Connectivity
    |
    v
Ansible Playbook
    |
    v
Nginx Installation
    |
    v
Website Deployment
    |
    v
Verification
Terraform Implementation
Docker provider configuration
Infrastructure provisioning
Terraform variables and outputs
Reusable Terraform modules
State management
Infrastructure validation

Important Commands:

cd terraform
 
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
Ansible Implementation
Inventory configuration
SSH connectivity
Automated package installation
Application user management
Nginx configuration
Website deployment

Execute Ansible Playbook:

ansible-playbook \
  -i ansible/inventory/hosts.ini \
  ansible/playbooks/setup-server.yml
Project Results

✅ Infrastructure provisioned using Terraform
✅ Reusable Terraform module implemented
✅ Ansible connectivity verified
✅ Nginx configured automatically
✅ Website deployment successfully verified

6. ☸️ Kubernetes Administration & Nginx Deployment

Project: https://github.com/dineshvaishnav8890/Davine-GitHub/tree/main/Week-7-Kubernetes

A hands-on Kubernetes project demonstrating container orchestration, application deployment, networking, configuration management, and scaling using Minikube.

Technologies: Kubernetes, Minikube, Docker, kubectl, Nginx, YAML, Ubuntu

Kubernetes Architecture
User / Browser
      |
      v
Minikube Cluster
      |
      v
NodePort Service
   (30080)
      |
      v
Nginx Deployment
      |
      v
  ReplicaSet
      |
  +---+---+
  |   |   |
  v   v   v
Pod1 Pod2 Pod3
Key Implementations
Local Kubernetes cluster setup using Minikube
Namespace creation and resource isolation
Nginx Pod and Deployment configuration
ReplicaSet management
NodePort Service configuration
ConfigMap and Secret management
Application scaling from 1 to 3 replicas
Kubernetes resource monitoring
Implementation Commands

Start Kubernetes Cluster

minikube start --driver=docker
 
kubectl get nodes

Create Namespace

kubectl apply -f namespaces/namespace.yaml

Deploy Nginx

kubectl apply -f pods/nginx-pod.yaml
 
kubectl apply -f deployments/nginx-deployment.yaml

Expose Application

kubectl apply -f services/nginx-service.yaml
 
minikube service week7-nginx-service -n week7-dev --url

Configure ConfigMap & Secret

kubectl apply -f configmaps/nginx-config.yaml
 
kubectl apply -f secrets/app-secret.yaml

Scale Deployment

kubectl scale deployment week7-nginx-deployment \
  --replicas=3 -n week7-dev

Verify Resources

kubectl get all -n week7-dev
Kubernetes Project Results
Resource	Status
Minikube Cluster	✅ Running
Namespace	✅ Created
Nginx Pod	✅ Running
Deployment	✅ 3/3 Replicas
NodePort Service	✅ Configured
ConfigMap	✅ Created
Secret	✅ Created
Nginx Application	✅ Accessible

Outcome: Successfully deployed, exposed, managed, and scaled an Nginx application within a local Kubernetes environment.

🛠️ Tools & Technologies
Category	Technologies
Operating Systems	Ubuntu Linux, Windows
Version Control	Git, GitHub
Containerization	Docker, Docker Compose
Container Orchestration	Kubernetes
Kubernetes Administration	Minikube, kubectl
CI/CD	Jenkins, GitHub Webhooks
Infrastructure as Code	Terraform
Configuration Management	Ansible
Programming	Python, Flask
Scripting	Bash
Testing	Pytest
Web Server	Nginx
Database	MySQL
Image Registry	Docker Hub
Networking	Docker Networks, Kubernetes Services
Monitoring	Netdata
Cloud & Hosting	AWS, Cloudflare, Hostinger
🎯 Skills & Learning Outcomes

Through these projects, I have developed practical knowledge of:

Linux system administration and troubleshooting
Git and GitHub version control workflows
Docker image and container management
Multi-container deployment using Docker Compose
Jenkins CI/CD automation
GitHub Webhook integration
Python application testing
Infrastructure provisioning using Terraform
Configuration automation using Ansible
Kubernetes cluster administration
Kubernetes Pods, Deployments, and Services
ConfigMaps and Secrets management
Application scaling and workload management
Infrastructure troubleshooting and automation
🔐 Security Best Practices

Security practices followed throughout these projects:

Avoid committing passwords, tokens, and private keys.
Exclude sensitive .env files from Git.
Protect Terraform state files and backups.
Use secure SSH authentication.
Avoid storing plaintext credentials in Ansible inventories.
Never expose real Kubernetes Secret values.
Apply least-privilege access wherever possible.
🔮 Future Learning Roadmap
Technology	Learning Goal
Helm	Kubernetes application packaging
Ingress / Gateway API	HTTP/HTTPS traffic routing
Kubernetes HPA	Automatic application scaling
Prometheus	Infrastructure monitoring
Grafana	Monitoring dashboards
Jenkins + Kubernetes	Automated Kubernetes deployments
AWS	Cloud infrastructure deployment
GitOps	Declarative deployment automation
👨‍💻 About Me
Dinesh Chand Vaishnav

DevOps & Cloud Computing Enthusiast

I am passionate about DevOps engineering, Linux administration, containerization, cloud infrastructure, and automation.

Through hands-on projects, I continuously improve my technical knowledge and practical problem-solving skills.

🔗 Connect With Me
GitHub: @dineshvaishnav8890
LinkedIn: Dinesh Chand Vaishnav
🚀 Learning • Building • Automating • Improving

DevOps Engineering | Cloud Computing | Infrastructure Automation

⭐ If you find this repository useful, consider giving it a star!

Thank you for visiting my DevOps portfolio!
