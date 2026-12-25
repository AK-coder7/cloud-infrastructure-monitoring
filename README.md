# Cloud Infrastructure Operations & Incident Response Lab

## Project Overview

This project demonstrates the deployment, monitoring, and troubleshooting of a Linux cloud server using AWS.

It focuses on infrastructure health monitoring, automated logging, CloudWatch alerts, incident investigation, and service recovery.

## Objectives

- Deploy and manage an AWS EC2 Linux server.
- Configure secure SSH access.
- Monitor CPU, memory, and disk usage.
- Automate system health monitoring using Bash and Cron.
- Configure AWS CloudWatch metrics and alarms.
- Simulate infrastructure incidents.
- Investigate service failures using Linux logs.
- Perform service recovery and document troubleshooting procedures.

## Technologies Used

- AWS EC2
- AWS CloudWatch
- Ubuntu Linux
- Nginx
- Bash Scripting
- Cron
- Linux Networking
- Git and GitHub

## Project Structure

```text
cloud-infrastructure-monitoring/
├── monitoring/
│   ├── scripts/
│   │   └── system_health.sh
│   └── logs/
├── scripts/
├── documentation/
│   ├── incident-report.md
│   └── nginx-troubleshooting-runbook.md
├── screenshots/
├── README.md
└── .gitignore
```

## Completed Phases

### Phase 1: Environment Setup
- Configured Ubuntu WSL.
- Installed and configured Git.
- Created GitHub repository.

### Phase 2: Linux System Monitoring
- Developed a Bash system health monitoring script.
- Monitored CPU, memory, and disk usage.

### Phase 3: Automation
- Configured automated health monitoring using Cron.
- Implemented timestamped log generation.

### Phase 4: AWS Infrastructure and Monitoring
- Deployed an Ubuntu EC2 instance.
- Configured secure SSH access.
- Installed and configured CloudWatch Agent.
- Created a CloudWatch memory usage alarm.

### Phase 5: Incident Response
- Installed and configured Nginx.
- Simulated a web server outage.
- Detected service unavailability.
- Investigated service logs.
- Restored the Nginx service.
- Verified successful recovery using HTTP 200 OK.

### Phase 6: Documentation
- Created an incident report.
- Created an Nginx troubleshooting runbook.
- Updated project documentation.

## Key Learning Outcomes

- Linux server administration.
- Cloud infrastructure monitoring.
- Basic AWS operations.
- Service troubleshooting and recovery.
- Log analysis and incident documentation.
- Git and GitHub version control.

## Project Status

Core implementation and incident response completed. Documentation and final GitHub verification in progress.