# DevOps Internship & Projects

Welcome to my **DevOps Internship & Projects Repository!**

This repository showcases my hands-on learning, technical assignments, and practical implementations in DevOps Engineering, Linux Administration, Containerization, CI/CD Automation, Infrastructure as Code (IaC), and Configuration Management.

It documents my practical experience with tools and technologies such as Linux, Git, GitHub, Docker, Docker Compose, Jenkins, Terraform, Ansible, Python, and Nginx.

The primary objective of this repository is to demonstrate my technical skills, problem-solving abilities, automation practices, and continuous learning through real-world projects.

---

## 📁 Repository Structure

```text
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
│   ├── .gitignore
│   └── README.md
│
├── Linux-DevOps-Assignment/
│   ├── backup.sh
│   ├── scripts/
│   └── Linux practice files
│
├── Week5-Jenkins-CICD/
│   ├── tests/
│   │   └── test_app.py
│   ├── .gitignore
│   ├── README.md
│   ├── app.py
│   └── requirements.txt
│
├── Week-6-Terraform-Ansible/
│   ├── ansible/
│   │   ├── inventory/
│   │   │   └── hosts.ini
│   │   └── playbooks/
│   │       └── setup-server.yml
│   │
│   ├── docs/
│   │   └── terraform-vs-ansible.md
│   │
│   ├── screenshots/
│   │
│   ├── terraform/
│   │   ├── modules/
│   │   │   └── docker-server/
│   │   │       ├── main.tf
│   │   │       ├── outputs.tf
│   │   │       ├── variables.tf
│   │   │       └── versions.tf
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   │
│   └── README.md
│
├── .gitignore
└── README.md
```

*Note: Terraform state files, state backups, and sensitive credentials are intentionally excluded from this documented public repository structure.*

---

## 🚀 Projects Overview

### 1. Davine-GitHub – DevOps Practice Project

A practical project repository focused on application development, Git version control, Linux fundamentals, scripting, and documentation.

**Technologies:**
- Python
- HTML
- Git and GitHub
- Linux
- Shell Scripting

**Key Activities:**
- Application development and testing
- Git version control and repository management
- Working with project documentation
- Linux command-line operations
- Shell scripting and automation

**Project:** [Davine-GitHub](./Davine-GitHub/)

---

### 2. Docker-Compose-Davine – Multi-Container Application

A containerization project demonstrating how to build and deploy a multi-container web application using Docker Compose.

**Technologies:**
- Docker
- Docker Compose
- Python Flask
- MySQL 8.0
- Nginx
- Docker Networking
- Docker Volumes
- Docker Hub

**Application Architecture:**

```text
             User / Browser
                   |
                   v
             Nginx Frontend
                   |
                   v
              Flask Backend
                   |
                   v
               MySQL DB
```

**Key Features:**
- Frontend using HTML and Nginx
- Backend application using Python Flask
- MySQL database integration
- Dockerfiles for application services
- Custom Docker network
- Persistent database storage using Docker volumes
- Environment variable configuration
- Multi-container deployment using Docker Compose
- Docker image building and registry integration
- Container health checks

**Run the Project:**

```bash
cd Docker-Compose-Davine

docker compose up -d --build

docker compose ps
```

Open the application:

```text
http://localhost:8082
```

Stop the application:

```bash
docker compose down
```

**Project:** [Docker-Compose-Davine](./Docker-Compose-Davine/)

---

### 3. Linux-DevOps-Assignment – Linux Administration

A hands-on assignment focused on Linux system administration, command-line operations, permissions, and automation using Bash scripts.

**Technologies:**
- Ubuntu Linux
- Bash Shell Scripting
- Git and GitHub
- Linux Command Line

**Key Activities:**
- Linux file and directory management
- User and group management
- File permissions and ownership
- Automated backup scripting
- Process and system management
- Linux command-line practice
- Git branches and version control

**Run the Backup Script:**

```bash
cd Linux-DevOps-Assignment

chmod +x backup.sh

./backup.sh
```

**Project:** [Linux-DevOps-Assignment](./Linux-DevOps-Assignment/)

---

### 4. Week5-Jenkins-CICD – Jenkins CI/CD Pipeline

A practical Continuous Integration and Continuous Delivery (CI/CD) project demonstrating GitHub integration with Jenkins and automated application build and testing.

**Technologies:**
- Jenkins
- Git and GitHub
- GitHub Webhooks
- Python 3
- Pytest
- Linux
- Docker
- Cloudflare Tunnel

**Project Structure:**

```text
Week5-Jenkins-CICD/
│
├── tests/
│   └── test_app.py
│
├── .gitignore
├── README.md
├── app.py
└── requirements.txt
```

**Key Features:**
- GitHub repository integration with Jenkins
- Jenkins job configuration
- Automated build triggering using GitHub Webhooks
- Poll SCM configuration for periodic source-code checks
- Python application execution
- Application testing using Pytest
- Jenkins Execute Shell build steps
- Jenkins Console Output monitoring
- Build failure troubleshooting
- Cloudflare Tunnel integration for webhook connectivity

**Implementation Highlights:**
- Configured Jenkins inside a Docker container.
- Connected the GitHub repository using Jenkins credentials.
- Configured GitHub Webhooks to trigger Jenkins builds on push events.
- Configured Poll SCM using the schedule `H/5 * * * *`.
- Installed Python 3.13.5 inside the Jenkins container.
- Verified Python availability for the Jenkins user.
- Executed and monitored Jenkins builds.

**Final Result:**
- GitHub push successfully triggered an automatic Jenkins build.
- Python application execution was verified.
- Latest reported Jenkins build completed successfully.

**Project:** [Week5-Jenkins-CICD](./Week5-Jenkins-CICD/)

---

### 5. Week-6-Terraform-Ansible – Infrastructure as Code

A hands-on Infrastructure as Code (IaC) project demonstrating infrastructure provisioning using Terraform and server configuration automation using Ansible.

The project uses Docker to provision an Ubuntu container and Ansible to configure the server, install packages, deploy a website, and verify the application.

**Technologies:**
- Terraform
- Ansible
- Docker
- Ubuntu 24.04
- Nginx
- SSH
- YAML
- HCL

#### Terraform – Infrastructure Provisioning

**Key Features:**
- Terraform installation and configuration
- Docker provider integration
- Docker image and container provisioning
- Terraform variables and outputs
- Terraform state management
- Terraform modules for reusable infrastructure
- Infrastructure planning and deployment
- Terraform validation and formatting

**Terraform Module:**

```text
terraform/
│
├── main.tf
├── variables.tf
├── outputs.tf
│
└── modules/
    └── docker-server/
        ├── main.tf
        ├── variables.tf
        ├── outputs.tf
        └── versions.tf
```

**Important Terraform Commands:**

```bash
cd terraform

terraform init

terraform fmt -recursive

terraform validate

terraform plan

terraform apply
```

#### Ansible – Configuration Management

**Key Features:**
- Ansible installation and configuration
- Inventory file setup
- SSH connectivity with the Ubuntu container
- YAML playbook creation
- Package installation and management
- Application user creation
- Nginx installation and configuration
- Website deployment
- Service verification
- Configuration updates through Ansible

**Ansible Project Structure:**

```text
ansible/
│
├── inventory/
│   └── hosts.ini
│
└── playbooks/
    └── setup-server.yml
```

**Important Ansible Commands:**

Check server connectivity:

```bash
ansible -i ansible/inventory/hosts.ini webservers -m ping
```

Execute the configuration playbook:

```bash
ansible-playbook \
-i ansible/inventory/hosts.ini \
ansible/playbooks/setup-server.yml
```

#### Project Architecture

```text
          Terraform
              |
              v
        Docker Provider
              |
              v
       Ubuntu Container
              |
              v
            SSH
              |
              v
           Ansible
              |
       +------+------+ 
       |      |      |
       v      v      v
     Nginx  App User Packages
       |
       v
  Website Deployment
       |
       v
    Verification
```

#### Verification

Check the Docker container:

```bash
docker ps
```

Check the Ansible connection:

```bash
ansible -i ansible/inventory/hosts.ini webservers -m ping
```

Verify the deployed website:

```bash
curl http://localhost:8080
```

**Documentation:**
- Terraform vs Ansible comparison
- Terraform configuration and modules
- Ansible inventory and playbook
- Screenshots of implementation and verification

**Final Result:**
- Ubuntu infrastructure provisioned using Terraform.
- Terraform module successfully integrated.
- Ansible connectivity verified.
- Nginx configured through an Ansible playbook.
- Website deployed and verified through the browser and curl.
- Terraform plan confirmed that infrastructure matched the configuration.

**Project:** [Week-6-Terraform-Ansible](./Week-6-Terraform-Ansible/)

---

## 🛠️ Tools & Technologies

| Category | Technologies |
|---|---|
| Operating Systems | Ubuntu Linux, Windows |
| Version Control | Git, GitHub |
| Containerization | Docker |
| Container Orchestration | Docker Compose |
| CI/CD Automation | Jenkins, GitHub Webhooks |
| Infrastructure as Code | Terraform |
| Configuration Management | Ansible |
| Programming | Python, Flask |
| Testing | Pytest |
| Web Server | Nginx |
| Database | MySQL |
| Scripting | Bash |
| Image Registry | Docker Hub |
| Tunneling | Cloudflare Tunnel |
| Cloud & Hosting | AWS, Cloudflare, Hostinger |
| Monitoring | Netdata |

---

## 🎯 Learning Objectives

Through these projects, I am developing practical skills in:

- Linux system administration and troubleshooting
- Git and GitHub version control workflows
- Docker architecture and container management
- Docker image creation and deployment
- Multi-container application deployment
- Docker networking and persistent storage
- Jenkins CI/CD pipeline configuration
- GitHub Webhook integration and automated builds
- Python application testing using Pytest
- Infrastructure provisioning using Terraform
- Terraform variables, outputs, state, and modules
- Server configuration management using Ansible
- Automated package installation and website deployment
- DevOps automation and infrastructure troubleshooting

---

## 🔐 Security Best Practices

- Never commit passwords, API tokens, or private keys.
- Keep `.env` files and sensitive configuration out of public repositories.
- Do not upload Terraform state files or state backups.
- Protect Ansible inventory files containing plaintext credentials.
- Use Ansible Vault or SSH keys for secure authentication.
- Store sensitive information using secure credential-management solutions.

---

## 👨‍💻 Author

**Dinesh Chand Vaishnav**

- GitHub: [@dineshvaishnav8890](https://github.com/dineshvaishnav8890)
- LinkedIn: [Dinesh Chand Vaishnav](https://www.linkedin.com/in/dinesh-chand-vaishnav-2008b7265/)

---

## 📌 Repository Purpose

This repository is maintained as part of my continuous learning and practical experience in:

- Linux Administration
- DevOps Engineering
- CI/CD Automation
- Containerization
- Infrastructure as Code
- Configuration Management
- Application Deployment
- Cloud and Automation Technologies

It serves as my practical DevOps portfolio, documenting project implementations, assignments, technical challenges, troubleshooting experiences, and learning outcomes.

⭐ If you find this repository useful, feel free to explore the projects and learn from them.

---

**Thank you for visiting my repository!**
