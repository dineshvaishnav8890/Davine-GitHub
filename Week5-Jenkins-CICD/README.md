# Week 5 – Jenkins CI/CD Pipeline

## Project Overview
This project demonstrates Jenkins CI/CD pipeline automation with GitHub integration. It uses a simple Python application and Pytest for automated testing.

## Technologies Used
- Jenkins
- Git & GitHub
- Python
- Pytest
- Linux (Ubuntu WSL)

## Project Structure
```text
Week5-Jenkins-CICD/
├── app.py
├── requirements.txt
├── tests/
│   └── test_app.py
├── .gitignore
└── README.md
```

## Application
The Python application displays:

`Week 5 Jenkins CI/CD Pipeline Working Successfully!`

## Run Locally

```bash
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
python app.py
```

## Run Tests

```bash
python -m pytest -v
```

## Project Objectives
- Create a GitHub repository.
- Integrate Jenkins with GitHub.
- Configure Jenkins credentials.
- Create Freestyle and Pipeline jobs.
- Automate application builds and tests.
- Configure GitHub Webhooks.
- Troubleshoot pipeline failures.

## Author
Dinesh Chand Vaishnav

## Project
DevOps Internship – Week 5

**Topic:** Jenkins, CI/CD & GitHub Integration
# Automated Build Trigger Test

## GitHub Webhook Integration

- CI/CD Tool: Jenkins
- Source Control: GitHub
- Webhook: Enabled
- Trigger Event: Push
- Cloudflare Tunnel: Connected
- Automatic Build: Testing
