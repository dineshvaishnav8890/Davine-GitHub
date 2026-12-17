# Terraform vs Ansible

## 1. Introduction

Terraform and Ansible are popular DevOps automation tools used to manage infrastructure and configure servers.

## 2. Terraform

Terraform is an Infrastructure as Code (IaC) tool developed by HashiCorp.

It is used to:
- Provision infrastructure.
- Create Docker containers and cloud resources.
- Manage infrastructure using declarative configuration.
- Track infrastructure using Terraform State.
- Reuse configurations through modules.

## 3. Ansible

Ansible is an automation and configuration management tool.

It is used to:
- Install software packages.
- Configure servers.
- Create Linux users.
- Manage services such as Nginx.
- Deploy website files.
- Automate repetitive administrative tasks.

## 4. Key Differences

| Feature | Terraform | Ansible |
|---|---|---|
| Main purpose | Infrastructure provisioning | Configuration management |
| Language | HCL | YAML |
| State management | Terraform State | Generally agentless; no Terraform-style state |
| Execution | Plan and Apply | Playbooks |
| Infrastructure | Creates and manages resources | Configures existing resources |
| Architecture | Provider-based | Agentless by default |
| Modules | Terraform modules | Ansible roles and collections |

## 5. Practical Project Implementation

In this Week 6 project:

### Terraform Tasks
- Downloaded Ubuntu Docker image.
- Created an Ubuntu Docker container.
- Configured port mapping.
- Used variables and outputs.
- Managed resources through Terraform State.
- Created and used a reusable Terraform module.

### Ansible Tasks
- Connected to the Ubuntu container using SSH.
- Installed Nginx, Git, curl and Python.
- Created an application user.
- Deployed an HTML website.
- Started and verified Nginx.
- Updated website configuration using an Ansible playbook.

## 6. Combined Workflow

1. Terraform provisions the Ubuntu Docker container.
2. SSH is configured on the container.
3. Ansible connects to the container.
4. Ansible installs and configures required packages.
5. Ansible deploys the website.
6. The website is verified using HTTP.

## 7. Conclusion

Terraform and Ansible solve different but complementary problems.

Terraform provisions infrastructure, while Ansible configures the infrastructure and deploys applications.

Using both tools together creates a repeatable and automated DevOps workflow.
