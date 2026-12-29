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
          +-------------+-------------+
          |             |             |
      Bash Script     Cron Job       Nginx
          |             |             |
          +------ System Health ------+
                        |
                 Health Check Logs
                        |
                 CloudWatch Agent
                        |
                 Amazon CloudWatch
                        |
              +---------+---------+
              |                   |
         Memory Metric       Disk Metric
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

### Phase 4: AWS CloudWatch Monitoring
- Installed and configured CloudWatch Agent.
- Collected memory and disk utilization metrics.
- Created a high-memory-usage CloudWatch alarm.
- Configured an 80% memory threshold.
- Verified the alarm in the OK state.

### Phase 5: Incident Response and Recovery
- Installed and configured Nginx.
- Simulated a web server outage.
- Investigated service status using systemctl.
- Analysed service logs using journalctl.
- Restarted the failed service.
- Verified successful recovery using HTTP 200 OK.

### Phase 6: Documentation
- Created an incident report.
- Prepared an Nginx troubleshooting runbook.
- Maintained scripts and project documentation in GitHub.

## Monitoring Results

The Bash monitoring script successfully recorded:

- CPU utilization
- Memory utilization
- Disk utilization
- Overall system health

Example recorded output:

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
├── scripts/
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

Core implementation completed and verified.

- AWS EC2 infrastructure configured.
- CPU, memory, and disk monitoring implemented.
- CloudWatch memory and disk metrics verified.
- Memory alarm created and verified in OK state.
- Nginx incident simulation and recovery completed.
- Documentation maintained in GitHub.

Screenshots and final portfolio presentation are pending.

## Author

Adithya K

GitHub: https://github.com/AK-coder7/cloud-infrastructure-monitoring
