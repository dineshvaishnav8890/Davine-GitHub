📌 About This Repository

Welcome to my DevOps Internship & Projects Portfolio!

This repository serves as a centralized collection of my technical assignments, hands-on implementations, and practical projects developed throughout my DevOps learning journey.

It demonstrates my practical understanding of modern DevOps practices, infrastructure automation, application deployment, container orchestration, and system administration.

Core Technical Areas

🐧 Linux Administration: System management, shell scripting, permissions, and troubleshooting.

🐳 Containerization: Docker, Docker Compose, image management, and container networking.

⚙️ CI/CD Automation: Jenkins, GitHub integration, webhooks, and automated testing.

🏗️ Infrastructure as Code: Terraform, infrastructure provisioning, and reusable modules.

🤖 Configuration Management: Ansible, inventory management, and automated server configuration.

☸️ Container Orchestration: Kubernetes, Minikube, Pods, Deployments, and Services.

🌐 Web Infrastructure: Nginx, reverse proxy, and application hosting.

🔐 Security & Troubleshooting: Configuration management, access control, and infrastructure troubleshooting.

🎯 Repository Objective

To strengthen practical DevOps engineering skills by designing, implementing, automating, and documenting real-world infrastructure and application deployment workflows.

📊 Portfolio Overview

Area

Projects / Implementations

Linux Administration

Linux commands, Bash scripting, automation

Containerization

Docker and Docker Compose

CI/CD

Jenkins and GitHub Webhooks

Infrastructure as Code

Terraform

Configuration Management

Ansible

Container Orchestration

Kubernetes and Minikube

Web Server

Nginx

Monitoring & Observability

Prometheus, Grafana, Node Exporter

Application Development

Python and Flask

Database

MySQL

Version Control

Git and GitHub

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

├── Week-8-Monitoring-Observability/
│   ├── prometheus/
│   ├── docs/
│   ├── screenshots/
│   ├── docker-compose.yml
│   └── README.md
│
├── .gitignore

└── README.md

🚀 Featured Projects

01\. 🐧 Linux & DevOps Fundamentals

Project Repository: Explore Linux & DevOps Fundamentals

Overview

A foundational project focused on Linux-based development, application management, version control, and automation.

Technology Stack

Linux Python HTML Bash Git GitHub

Key Implementations

Linux command-line operations and system navigation.

File and directory management.

Git repository initialization and version control.

Python application development.

Shell scripting and basic automation.

Project organization and technical documentation.

Key Learning Outcome

Developed foundational knowledge of Linux environments, Git workflows, and application development practices.

02\. 🐳 Docker Compose – Multi-Container Application

Project Repository: Explore Docker Compose Project

Overview

Designed and deployed a multi-container web application using Docker Compose, integrating a frontend, Flask backend, and MySQL database.

Technology Stack

Docker Docker Compose Python Flask MySQL 8.0 Nginx

Application Architecture

            User / Browser

                  |

                  v

            Nginx Frontend

                  |

                  v

             Flask API

                  |

                  v

             MySQL 8.0

                  |

                  v

            Persistent Volume

Key Implementations

Created Dockerfiles for application components.

Orchestrated multiple containers using Docker Compose.

Configured custom Docker bridge networking.

Established frontend-to-backend communication.

Integrated Flask backend with MySQL.

Implemented persistent database storage using volumes.

Configured environment variables and container health checks.

Managed container lifecycle and service dependencies.

Deployment

cd Docker-Compose-Davine

docker compose up -d --build

docker compose ps

Application Endpoint: [http://localhost:8082](http://localhost:8082)

Key Learning Outcome

Gained practical experience in multi-container orchestration, service communication, container networking, and persistent application infrastructure.

03\. 💻 Linux Administration & Automation

Project Repository: Explore Linux DevOps Assignment

Overview

A practical Linux administration assignment covering essential system operations, user management, file permissions, process management, and Bash automation.

Technology Stack

Ubuntu Linux CLI Bash Git

Key Implementations

Linux filesystem navigation and management.

User and group administration.

File ownership and permission management.

Process and service management.

Bash scripting for repetitive administrative tasks.

Automated backup script implementation.

Git-based source code management.

Execute Backup Script

cd Linux-DevOps-Assignment

chmod +x backup.sh

./backup.sh

Key Learning Outcome

Developed practical Linux administration, command-line troubleshooting, and shell scripting skills.

04\. ⚙️ Jenkins – CI/CD Pipeline Automation

Project Repository: Explore Jenkins CI/CD Project

Overview

Implemented a Jenkins-based Continuous Integration workflow integrated with GitHub to automate source code retrieval, application execution, and testing.

Technology Stack

Jenkins Docker GitHub GitHub Webhooks Python Pytest Cloudflare Tunnel

CI/CD Pipeline Architecture

       Developer

           |

           v

     Git Push Event

           |

           v

     GitHub Repository

           |

           v

     GitHub Webhook
           |

           v

        Jenkins

           |

           v

     Source Code Checkout

           |

           v

      Build & Testing

           |

           v

     Pipeline Verification

Key Implementations

Deployed Jenkins using Docker.

Integrated Jenkins with GitHub repository.

Configured GitHub Webhooks for automated build triggers.

Configured source code checkout using Git credentials.

Implemented Python application execution.

Integrated automated testing using Pytest.

Monitored pipeline execution through Jenkins Console Output.

Configured Cloudflare Tunnel for webhook connectivity.

Project Result

Successfully configured GitHub push-triggered Jenkins builds and automated application testing.

Key Learning Outcome

Gained practical experience in CI workflows, webhook integration, build automation, source code management, and automated testing.

05\. 🏗️ Terraform & Ansible – Infrastructure Automation

Project Repository: Explore Terraform & Ansible Project

Overview

Implemented an Infrastructure as Code workflow using Terraform for infrastructure provisioning and Ansible for automated server configuration and application deployment.

Technology Stack

Terraform Ansible Docker Ubuntu 24.04 Nginx SSH YAML HCL

Infrastructure Automation Architecture

            Terraform

                |

                v

         Docker Provider

                |
                v


               |

                v

          SSH Connectivity

                |

                v

           Ansible

                |

                v

        Configuration Tasks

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

Configured Terraform Docker provider.

Provisioned Ubuntu infrastructure using Docker.

Implemented reusable Terraform modules.

Managed infrastructure through variables and outputs.

Executed Terraform initialization, validation, planning, and deployment.

Verified infrastructure configuration and state.

Important Commands

cd terraform

terraform init

terraform fmt -recursive

terraform validate

terraform plan

terraform apply

Ansible Implementation

Configured Ansible inventory.

Established SSH connectivity with the target container.

Automated package installation and configuration.

Managed Nginx service configuration.

Deployed website homepage through Ansible playbooks.

Verified server configuration and web application accessibility.

Execute Ansible Playbook

ansible-playbook \\

&#x20; -i ansible/inventory/hosts.ini \\

&#x20; ansible/playbooks/setup-server.yml

Project Results

Terraform infrastructure provisioning successfully verified.

Reusable Terraform module implemented.

Ansible connectivity verified.

Nginx configuration automated.

Website deployment verified through HTTP access.

Key Learning Outcome

Developed practical knowledge of Infrastructure as Code, reusable modules, configuration management, SSH connectivity, and automated server provisioning.

06\. ☸️ Kubernetes – Container Orchestration & Nginx Deployment

Project Repository: Explore Week 7 Kubernetes Project

Overview

A hands-on Kubernetes administration project demonstrating container orchestration, application deployment, networking, configuration management, and workload scaling using Minikube.

Technology Stack

Kubernetes Minikube Docker kubectl Nginx YAML Ubuntu

Kubernetes Deployment Architecture

&#x20;            User / Browser

&#x20;                  |

&#x20;                  v

&#x20;           Minikube Cluster

&#x20;                  |

&#x20;                  v

&#x20;            NodePort Service

&#x20;               Port 30080

&#x20;                  |

&#x20;                  v

&#x20;          Nginx Deployment

&#x20;                  |

&#x20;                  v

&#x20;              ReplicaSet

&#x20;                  |

&#x20;            +-----+-----+

&#x20;            \|     |     |

&#x20;            v     v     v

&#x20;           Pod1  Pod2  Pod3

Key Implementations

Local Kubernetes cluster setup using Minikube.

Namespace creation and resource isolation.

Nginx Pod deployment.

Kubernetes Deployment and ReplicaSet management.

NodePort Service configuration.

ConfigMap and Secret resource management.

Application scaling from one to three replicas.

Kubernetes resource monitoring and troubleshooting.

Implementation Commands

Start Kubernetes Cluster

minikube start --driver=docker

kubectl get nodes

Create Namespace

kubectl apply -f namespaces/namespace.yaml

kubectl get namespaces

Deploy Nginx Application

kubectl apply -f pods/nginx-pod.yaml

kubectl apply -f deployments/nginx-deployment.yaml

kubectl get pods -n week7-dev

Expose Application

kubectl apply -f services/nginx-service.yaml

kubectl get services -n week7-dev

minikube service week7-nginx-service -n week7-dev --url

Configure ConfigMap & Secret

kubectl apply -f configmaps/nginx-config.yaml

kubectl apply -f secrets/app-secret.yaml

Scale Deployment

kubectl scale deployment week7-nginx-deployment \\

&#x20; \--replicas=3 -n week7-dev

Verify Kubernetes Resources

kubectl get all -n week7-dev

kubectl get pods -o wide -n week7-dev

kubectl get deployments -n week7-dev

Project Results

Kubernetes Resource

Implementation

Minikube Cluster

Cluster setup and verification

Namespace

Resource isolation

Nginx Pod

Application deployment

Deployment

Replica management

ReplicaSet

Workload management

NodePort Service

Application exposure

ConfigMap

Configuration management

Secret

Sensitive configuration resource

Key Learning Outcome

Developed practical understanding of Kubernetes architecture, workload management, application networking, configuration resources, scaling, and cluster troubleshooting.

07\. 📊 Monitoring, Logging & Observability

Project Repository: Explore Week 8 Monitoring & Observability Project

Overview

Implemented an infrastructure monitoring environment using Prometheus, Grafana, and Node Exporter to observe system performance and resource utilization.

Technology Stack

Prometheus Grafana Node Exporter Docker Docker Compose PromQL Linux stress-ng

Key Implementations

Configured Prometheus metrics collection using Node Exporter.

Created Grafana dashboards for CPU, memory, disk, and system uptime.

Configured a High CPU Usage Alert and performed controlled CPU load testing.

Explored Linux system logs and ELK Stack architecture.

Key Learning Outcome

Gained practical experience in infrastructure monitoring, metrics visualization, alerting, log analysis, and performance troubleshooting.

🛠️ Technical Skills & Tools

Category

Technologies

Operating Systems

Ubuntu Linux, Windows

Version Control

Git, GitHub

Containerization

Docker, Docker Compose

Orchestration

Kubernetes, Minikube, kubectl

CI/CD

Jenkins, GitHub Webhooks

Infrastructure as Code

Terraform

Configuration Management

Ansible

Programming

Python, Flask

Scripting

Bash

Testing

Pytest

Web Server

Nginx

Database

MySQL

Container Registry

Docker Hub

Monitoring & Observability

Prometheus, Grafana, Node Exporter, PromQL, Netdata

Networking

Docker Networking, Kubernetes Services

Cloud & Hosting

AWS, Cloudflare, Hostinger

🔐 Security & Best Practices

Security and maintainability are important considerations throughout these projects.

Avoid committing passwords, API tokens, and private keys.

Exclude sensitive .env files from Git repositories.

Protect Terraform state files and backups.

Use secure SSH authentication.

Apply least-privilege access wherever possible.

Avoid exposing Kubernetes Secret values.

Use appropriate configuration and access controls.

Validate configurations before deploying services.

📈 Skills & Learning Outcomes

Through these practical implementations, I have developed experience in:

Linux system administration and troubleshooting.

Git and GitHub version control workflows.

Docker image building and container lifecycle management.

Multi-container application deployment.

Jenkins CI/CD pipeline automation.

GitHub Webhook integration.

Python application execution and automated testing.

Terraform-based infrastructure provisioning.

Ansible configuration management.

Kubernetes cluster administration.

Kubernetes Pods, Deployments, ReplicaSets, and Services.

ConfigMaps and Secrets management.

Application scaling and workload verification.

Infrastructure automation and troubleshooting.

Infrastructure monitoring, metrics visualization, alerting, and log analysis.

🔮 Future Learning Roadmap

Continuously expanding my DevOps knowledge through advanced tools and practical implementations.

Technology

Learning Objective

Helm

Kubernetes package management

Ingress / Gateway API

Application traffic routing

HPA

Kubernetes autoscaling

Prometheus

Infrastructure monitoring

Grafana

Monitoring and visualization

Argo CD

GitOps-based deployments

AWS

Cloud infrastructure automation

Jenkins + Kubernetes

Automated application deployments

Ansible Advanced

Advanced configuration automation

👨‍💻 About Me

Dinesh Chand Vaishnav

DevOps & Cloud Computing Enthusiast

I am passionate about DevOps engineering, Linux administration, cloud technologies, containerization, infrastructure automation, and CI/CD practices.

I enjoy building practical projects, solving technical challenges, automating repetitive tasks, and continuously improving my knowledge of modern infrastructure technologies.

My goal is to develop strong practical expertise in DevOps engineering and cloud infrastructure.

🔗 Professional Profiles

GitHub: github.com/dineshvaishnav8890

LinkedIn: https://www.linkedin.com/in/dinesh-chand-vaishnav-2008b7265/