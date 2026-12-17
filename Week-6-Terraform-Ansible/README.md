# 🚀 Infrastructure as Code & Configuration Management

### Week 6 – DevOps Internship Project

![Terraform](https://img.shields.io/badge/Terraform-IaC-7B42BC?logo=terraform&logoColor=white)
![Ansible](https://img.shields.io/badge/Ansible-Automation-EE0000?logo=ansible&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-Containers-2496ED?logo=docker&logoColor=white)
![Ubuntu](https://img.shields.io/badge/Ubuntu-24.04-E95420?logo=ubuntu&logoColor=white)
![Nginx](https://img.shields.io/badge/Nginx-Web_Server-009639?logo=nginx&logoColor=white)

## 📌 Project Overview

This project demonstrates **Infrastructure as Code (IaC)** and **Configuration Management** using Terraform and Ansible.

Terraform is used to provision an Ubuntu Docker container, while Ansible automates server configuration, package installation, user management, Nginx setup, and website deployment.

The project demonstrates how infrastructure provisioning and configuration management can work together to create a repeatable DevOps workflow.

## 🎯 Project Objectives

- Understand Infrastructure as Code (IaC).
- Install and configure Terraform.
- Provision Docker infrastructure using Terraform.
- Understand Terraform providers, variables, outputs, state, and modules.
- Configure remote server access using SSH.
- Automate server configuration using Ansible.
- Install and manage Linux packages and services.
- Deploy a website using Nginx.
- Test configuration changes through Ansible.
- Understand Terraform and Ansible differences.

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| Terraform | Infrastructure provisioning |
| Ansible | Configuration management |
| Docker | Containerization |
| Ubuntu 24.04 | Server operating system |
| Nginx | Web server |
| OpenSSH | Remote server connectivity |
| HCL | Terraform configuration language |
| YAML | Ansible playbooks |
| Git & GitHub | Version control and project hosting |
| WSL Ubuntu | Development environment |

## 🏗️ Project Architecture

```text
                 Developer / WSL Ubuntu
                           |
                           |
                    Terraform (HCL)
                           |
                           |
                   Docker Provider
                           |
                           |
                  Ubuntu Docker Container
                     /             \
                    /               \
              SSH :2222          HTTP :8080
                  |                  |
                  |                  |
             Ansible             Nginx
                  |                  |
          Configuration        Website
             Management             |
                  |                  |
          +-------+-------+          |
          |       |       |          |
       Packages  User  Services     |
                                     |
                         Browser / curl
                                     |
                           Website Response
```

## 📁 Project Structure

```text
Week-6-Terraform-Ansible/
│
├── terraform/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── versions.tf
│   │
│   └── modules/
│       └── docker-server/
│           ├── main.tf
│           ├── variables.tf
│           ├── outputs.tf
│           └── versions.tf
│
├── ansible/
│   ├── inventory/
│   │   └── hosts.ini
│   │
│   └── playbooks/
│       └── setup-server.yml
│
├── docs/
│   └── terraform-vs-ansible.md
│
├── screenshots/
│
├── README.md
└── .gitignore
```

*Terraform-generated files such as `.terraform/`, state files, and local secrets should not be committed.*

## ⚙️ Prerequisites

Make sure the following tools are installed:

- Ubuntu / WSL Ubuntu
- Docker Engine
- Terraform
- Ansible
- Git
- SSH client
- sshpass (for the lab's password-based SSH connection)

Verify installations:

```bash
docker --version
terraform --version
ansible --version
git --version
```

## 🚀 Implementation Steps

### 1. Terraform Infrastructure Provisioning

Navigate to the Terraform directory:

```bash
cd terraform
```

Initialize Terraform:

```bash
terraform init
```

Format configuration files:

```bash
terraform fmt -recursive
```

Validate configuration:

```bash
terraform validate
```

Preview infrastructure changes:

```bash
terraform plan
```

Provision infrastructure:

```bash
terraform apply
```

Terraform creates an Ubuntu 24.04 Docker container.

### 2. Terraform Variables and Outputs

The project uses variables to configure:

- Docker container name
- Ubuntu image
- External web server port

View outputs:

```bash
terraform output
```

### 3. Terraform State Management

List managed resources:

```bash
terraform state list
```

Inspect infrastructure:

```bash
terraform show
```

Terraform State tracks the resources managed by the configuration.

### 4. Terraform Modules

A reusable Docker server module is implemented under:

```text
terraform/modules/docker-server/
```

The root Terraform configuration calls this module to provision the Ubuntu container.

### 5. Ansible Server Configuration

Navigate to the project directory:

```bash
cd ..
```

Test SSH connectivity:

```bash
ansible -i ansible/inventory/hosts.ini webservers -m ping
```

Run the Ansible playbook:

```bash
ansible-playbook -i ansible/inventory/hosts.ini ansible/playbooks/setup-server.yml
```

The playbook automates:

- Ubuntu package cache update
- Nginx installation
- Git installation
- curl installation
- Python installation
- Application user creation
- Website directory configuration
- HTML homepage deployment
- Nginx service management
- Website HTTP verification

### 6. Website Verification

Open the website:

```text
http://localhost:8080
```

Or verify through the terminal:

```bash
curl http://localhost:8080
```

Expected website message:

**Terraform + Ansible Working Successfully!**

**Configuration updated through Ansible!**

### 7. Configuration Change Using Ansible

Update the HTML content in:

```text
ansible/playbooks/setup-server.yml
```

Run the playbook again:

```bash
ansible-playbook -i ansible/inventory/hosts.ini ansible/playbooks/setup-server.yml
```

Verify the updated website:

```bash
curl http://localhost:8080
```

This demonstrates automated configuration updates without manually editing files inside the server.

### 8. Terraform Lifecycle Commands

| Command | Description |
|---|---|
| `terraform init` | Initialize Terraform |
| `terraform fmt` | Format Terraform files |
| `terraform validate` | Validate configuration |
| `terraform plan` | Preview infrastructure changes |
| `terraform apply` | Apply infrastructure configuration |
| `terraform output` | Display Terraform outputs |
| `terraform state list` | List managed resources |
| `terraform show` | Display current state |
| `terraform destroy` | Destroy managed infrastructure |

**Warning:** `terraform destroy` removes the managed Docker container. Use it only when you are ready to clean up the lab.

## 🌐 Project Configuration

| Component | Configuration |
|---|---|
| Docker Image | Ubuntu 24.04 |
| Container Name | week6-ubuntu-server |
| Web Server | Nginx |
| Web Port | 8080 |
| SSH Port | 2222 |
| Ansible Target | ubuntu-server |
| Application User | appuser |
| Web Root | /var/www/html |

## 🔍 Troubleshooting and Lessons Learned

During implementation, the following issues were encountered and resolved:

| Issue | Resolution |
|---|---|
| Terraform provider source error | Declared `kreuzwerker/docker` in the child module |
| Terraform module resource replacement | Migrated existing state using `terraform state mv` |
| Docker container stopped | Restarted the existing container |
| Website connection reset | Started Nginx inside the container |
| SSH connectivity issue after restart | Started the SSH service |
| systemctl verification failure | Used process and HTTP checks because the container does not run systemd as PID 1 |
| Ansible connectivity verification | Tested using the Ansible ping module |

## 📸 Screenshots

Add your actual project screenshots to the `screenshots/` folder.

Recommended screenshots:

1. Terraform initialization
2. Terraform plan and apply
3. Docker container running
4. Terraform state list
5. Terraform module structure
6. Ansible ping success
7. Ansible playbook execution
8. Nginx service verification
9. Website running in browser
10. Website configuration updated through Ansible

Example Markdown:

```markdown
![Terraform Apply](screenshots/terraform-apply.png)

![Ansible Playbook](screenshots/ansible-playbook.png)

![Website](screenshots/website.png)
```

## 🔐 Security Best Practices

- Never commit Terraform state files to a public repository.
- Never commit passwords, API keys, or SSH private keys.
- Use Ansible Vault or SSH keys instead of plaintext passwords.
- Keep `.gitignore` configured properly.
- Use remote state with locking for collaborative Terraform projects.
- Use least-privilege access for server users.

## 📚 Learning Outcomes

After completing this project, I gained practical experience in:

- Infrastructure as Code using Terraform.
- Docker infrastructure provisioning.
- Terraform providers, variables, outputs, state, and modules.
- Linux server configuration using Ansible.
- SSH-based automation.
- Nginx installation and management.
- Automated website deployment.
- Configuration changes and repeatable playbook execution.
- Troubleshooting infrastructure and automation issues.

## 🆚 Terraform vs Ansible

| Terraform | Ansible |
|---|---|
| Provisions infrastructure | Configures infrastructure |
| Uses HCL | Uses YAML |
| Manages resources through state | Executes automation playbooks |
| Creates Docker containers and cloud resources | Installs packages and manages services |

Both tools complement each other in a DevOps workflow.

## 👨‍💻 Author

**Dinesh Chand Vaishnav**

- GitHub: [@dineshvaishnav8890](https://github.com/dineshvaishnav8890)
- LinkedIn: [Dinesh Chand Vaishnav](https://www.linkedin.com/in/dinesh-chand-vaishnav-2008b7265/)

---

⭐ If you find this project useful, feel free to explore the repository.

**Project:** Week 6 – Infrastructure as Code & Configuration Management  
**Category:** DevOps Internship  
**Status:** Completed
