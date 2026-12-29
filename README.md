# Cloud Infrastructure Monitoring and Alerting System Using AWS

A hands-on cloud infrastructure project demonstrating AWS EC2 administration, Linux system monitoring, automated health checks, CloudWatch metrics and alarms, and incident response.

## Project Overview

This project demonstrates how to deploy, monitor, troubleshoot, and maintain a Linux-based cloud server using Amazon Web Services (AWS).

It combines Bash scripting, Linux administration, scheduled monitoring, AWS CloudWatch, and incident response practices.

## Architecture

```text
                         AWS Cloud
                             |
                        Amazon EC2
                        Ubuntu Linux
                             |
             +---------------+---------------+
             |               |               |
         Bash Script      Cron Job          Nginx
             |               |               |
             +------- System Health --------+
                             |
                      Health Check Logs
                             |
                     CloudWatch Agent
                             |
                     Amazon CloudWatch
                             |
                  +----------+----------+
                  |                     |
             Memory Metric         Disk Metric
                  |
           Memory Alarm (>80%)

                  GitHub Repository
              Scripts and Documentation
```

## Technologies Used

| Technology | Purpose |
|---|---|
| AWS EC2 | Cloud Linux server |
| AWS CloudWatch | Metrics and alerting |
| CloudWatch Agent | Collecting system metrics |
| Ubuntu Linux | Server operating system |
| Bash | System monitoring automation |
| Cron | Scheduled health checks |
| Nginx | Web server and incident simulation |
| Git & GitHub | Version control and documentation |
| SSH | Secure remote server access |

## Project Implementation

### Phase 1: Cloud Infrastructure Setup

- Created an AWS EC2 Ubuntu Linux instance.
- Configured SSH connectivity.
- Configured security group access.
- Attached an IAM role for CloudWatch monitoring.

### Phase 2: Linux System Monitoring

- Developed a Bash monitoring script.
- Monitored CPU utilization.
- Monitored memory utilization.
- Monitored disk utilization.
- Implemented an 80% warning threshold.

### Phase 3: Monitoring Automation

- Configured Cron for scheduled execution.
- Generated timestamped system health logs.
- Recorded overall system health status.
- Scheduled automated health checks every 5 minutes.

### Phase 4: AWS CloudWatch Monitoring

- Installed and configured CloudWatch Agent.
- Collected memory and disk utilization metrics.
- Created a high-memory-usage CloudWatch alarm.
- Configured an 80% memory threshold.
- Verified the alarm in the OK state during testing.

### Phase 5: Incident Response and Recovery

- Installed and configured Nginx.
- Simulated a web server outage.
- Investigated service status using `systemctl`.
- Analysed service logs using `journalctl`.
- Restarted the stopped service.
- Verified successful recovery using HTTP 200 OK.

### Phase 6: Documentation

- Created an incident report.
- Prepared an Nginx troubleshooting runbook.
- Maintained scripts and project documentation in GitHub.
- Captured and uploaded nine project implementation screenshots.

## Monitoring Results

The Bash monitoring script successfully recorded:

- CPU utilization
- Memory utilization
- Disk utilization
- Overall system health

The following values are illustrative examples of the monitoring script output. Actual readings vary depending on system usage.

```text
CPU Usage: 0%
Memory Usage: 25%
Disk Usage: 1%
Overall Status: HEALTHY
```

The CloudWatch memory alarm was also verified in the OK state during project testing.

## Incident Response Result

A simulated Nginx outage was successfully investigated and recovered.

Final HTTP verification:

```text
HTTP/1.1 200 OK
```

## Project Screenshots

The following screenshots provide evidence of the project implementation and testing.

| Screenshot | Description |
|---|---|
| [GitHub Repository](screenshots/github-repository.jpg) | Project repository |
| [System Health Monitoring](screenshots/system-health-monitoring.jpg) | Monitoring output |
| [Linux Monitoring Script](screenshots/linux-monitoring-script.jpg) | Bash script and terminal output |
| [CloudWatch Metrics](screenshots/cloudwatch-metrics.jpg) | Memory and disk metrics |
| [CloudWatch Memory Alarm](screenshots/cloudwatch-memory-alarm.jpg) | Memory alarm state |
| [EC2 Instance Details](screenshots/ec2-instance-details.jpg) | AWS EC2 configuration |
| [Project Architecture](screenshots/project-architecture.jpg) | Project architecture |
| [Nginx Incident Report](screenshots/nginx-incident-report.jpg) | Incident investigation |
| [Nginx Troubleshooting Runbook](screenshots/nginx-troubleshooting-runbook.jpg) | Troubleshooting and recovery steps |

## Repository Structure

```text
cloud-infrastructure-monitoring/
│
├── monitoring/
│   ├── scripts/
│   │   └── system_health.sh
│   └── logs/
│
├── documentation/
│   ├── incident-report.md
│   └── nginx-troubleshooting-runbook.md
│
├── screenshots/
│   ├── cloudwatch-memory-alarm.jpg
│   ├── cloudwatch-metrics.jpg
│   ├── ec2-instance-details.jpg
│   ├── github-repository.jpg
│   ├── linux-monitoring-script.jpg
│   ├── nginx-incident-report.jpg
│   ├── nginx-troubleshooting-runbook.jpg
│   ├── project-architecture.jpg
│   └── system-health-monitoring.jpg
│
├── README.md
└── .gitignore
```

## Skills Demonstrated

- AWS EC2 administration
- Linux server management
- Cloud infrastructure monitoring
- Bash scripting
- Cron automation
- AWS CloudWatch
- Basic networking and SSH
- Log analysis
- Incident troubleshooting
- Service recovery
- Git and GitHub

## Project Status

Core implementation, testing, documentation, and portfolio screenshots completed.

- AWS EC2 infrastructure configured.
- CPU, memory, and disk monitoring implemented.
- Automated monitoring configured using Cron.
- CloudWatch memory and disk metrics verified.
- Memory alarm created and verified in OK state.
- Nginx incident simulation and recovery completed.
- Incident report and troubleshooting runbook documented.
- Nine project screenshots uploaded to GitHub.

## Author

**Adithya K**

GitHub: [AK-coder7](https://github.com/AK-coder7)

Project Repository: [Cloud Infrastructure Monitoring and Alerting System Using AWS](https://github.com/AK-coder7/cloud-infrastructure-monitoring)