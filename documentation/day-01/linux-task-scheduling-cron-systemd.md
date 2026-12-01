# Day 1 Step 15 — Linux Task Scheduling with Cron and Systemd Timers
## Objective
Understand and implement automated Linux task scheduling using Cron and systemd timers. The 
exercise demonstrates how recurring administrative operations can be scheduled, executed, 
monitored, and maintained without requiring manual intervention.
## Environment
- Operating System: Rocky Linux - Virtualization Platform: VMware - Scheduling Services: Cron and 
systemd - Shell: Bash - Project: Linux Cloud Career Homelab
## 1. Cron Administration
Cron is a Linux scheduling mechanism used to execute commands and scripts at predefined intervals. 
The Cron package was verified using: ```bash rpm -q cronie ``` The service can be installed and 
enabled using: ```bash sudo dnf install cronie -y sudo systemctl enable --now crond ``` Service 
status can be inspected using: ```bash sudo systemctl status crond sudo systemctl is-enabled crond 
```
## 2. Cron Scheduling Syntax
Cron uses five fields to define scheduled execution: ```text * * * * * command │ │ │ │ │ │ │ │ │ 
└── Day of week │ │ │ └──── Month │ │ └────── Day of month │ └──────── Hour └────────── Minute ``` 
Common scheduling examples:
| Expression | Description | ---|---| `0 8 * * *` | Daily at 08:00 | `*/5 * * * *` | Every five 
| minutes | `0 18 * * 1-5` | Weekdays at 18:00 | `30 2 * * 0` | Sundays at 02:30 |
## 3. Automated System Health Reporting
A Bash script was developed to generate a Linux system health report. The script collects: - 
Hostname - Date and time - Kernel version - CPU information - Memory usage - Disk usage - System 
uptime - Failed systemd services The script uses commands including: ```bash hostname date uname 
-r nproc free -h df -h uptime systemctl --failed ``` Reports are stored in the homelab reports 
directory.
## 4. Cron Job Configuration
User-level scheduled tasks are managed through: ```bash crontab -e ``` Existing scheduled tasks 
can be inspected using: ```bash crontab -l ``` A temporary testing schedule can execute the system 
report every five minutes: ```cron */5 * * * * 
/home/YOUR_USERNAME/Projects/linux-cloud-homelab/bash/automation/daily-report.sh ``` The username 
must be replaced with the actual Linux account name. A daily schedule can be configured as: 
```cron 0 8 * * * /home/YOUR_USERNAME/Projects/linux-cloud-homelab/bash/automation/daily-report.sh 
```
## 5. Cron Troubleshooting
Cron service status: ```bash sudo systemctl status crond ``` Recent Cron logs: ```bash sudo 
journalctl -u crond -n 50 ``` Live Cron logs: ```bash sudo journalctl -u crond -f ``` These 
commands help identify scheduling and execution problems.
## 6. Systemd Timers
Systemd timers provide an alternative scheduling mechanism integrated with systemd service 
management. A systemd timer normally consists of two unit files: - Service unit: Defines the 
operation to execute. - Timer unit: Defines when the operation should execute.
## 7. Systemd Service Configuration
The service unit is created at: ```text /etc/systemd/system/homelab-report.service ``` Example 
configuration: ```ini [Unit] Description=Linux Cloud Homelab System Report [Service] Type=oneshot 
ExecStart=/home/YOUR_USERNAME/Projects/linux-cloud-homelab/bash/automation/daily-report.sh ``` The 
executable path must reference the correct Linux username and script location.
## 8. Systemd Timer Configuration
The timer unit is created at: ```text /etc/systemd/system/homelab-report.timer ``` Example 
configuration: ```ini [Unit] Description=Schedule Linux Cloud Homelab System Report [Timer] 
OnCalendar=*-*-* 08:00:00 Persistent=true Unit=homelab-report.service [Install] 
WantedBy=timers.target ``` The timer schedules the report daily at 08:00. `Persistent=true` allows 
systemd to catch up on a missed calendar activation after the system becomes active again.
## 9. Timer Management
Systemd configuration is reloaded using: ```bash sudo systemctl daemon-reload ``` The timer is 
enabled and started using: ```bash sudo systemctl enable --now homelab-report.timer ``` Timer 
status: ```bash systemctl status homelab-report.timer ``` List scheduled timers: ```bash systemctl 
list-timers --all ```
## 10. Service Execution and Monitoring
The scheduled service can be tested manually: ```bash sudo systemctl start homelab-report.service 
``` Execution status: ```bash sudo systemctl status homelab-report.service ``` Service logs: 
```bash sudo journalctl -u homelab-report.service -n 30 ``` This provides a way to investigate 
execution results and troubleshoot failures.
## 11. Cron vs Systemd Timers
Cron provides straightforward time-based scheduling through crontab entries. Systemd timers 
provide additional integration with systemd services, dependencies, journal logging, and 
persistent calendar scheduling. Both approaches are useful in Linux administration environments.
## 12. Infrastructure Applications
Task scheduling is commonly used for: - Automated system health reports. - Backup execution. - Log 
maintenance. - Disk capacity checks. - Routine maintenance. - Application maintenance. - 
Monitoring operations. - Scheduled infrastructure scripts.
## Skills Demonstrated
- Cron service administration. - Cron scheduling syntax. - User crontab management. - Bash script 
scheduling. - Automated system reporting. - Systemd service configuration. - Systemd timer 
configuration. - Timer activation and management. - Journal-based troubleshooting. - Scheduled 
infrastructure automation.
## Conclusion
Automated task scheduling is an important Linux administration capability. Cron and systemd timers 
allow administrators to execute recurring operational tasks consistently and reduce repetitive 
manual work. Understanding both scheduling mechanisms provides a foundation for managing Linux 
infrastructure and developing more advanced automation workflows. --- **Portfolio:** Linux Cloud 
Career Homelab **Phase:** Day 1 — Linux Administration
**Exercise:** Step 15 — Linux Task Scheduling with Cron and Systemd Timers
