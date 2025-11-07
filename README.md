# SysBuddy – Bash Scripting Project



## Overview

This project is a **System Maintenance Suite** developed using **Bash shell scripting**.  
It automates essential system administration tasks such as creating backups, updating the system, and monitoring log files for errors or warnings.

All scripts share a common `.env` configuration file so the user can easily change settings **without editing the scripts**.  
A **menu-driven interface** using `whiptail` makes the tool easy to use for beginners and system administrators.

---

## Project File Structure

| File | Purpose |
|------|---------|
| `backup.sh` | Creates compressed backups of selected system directories and manages old backups. |
| `system_maintenance.sh` | Performs system updates and cleanup operations. |
| `log_monitor.sh` | Monitors selected log files and reports warnings/errors. |
| `system_maintenance_suite.sh` | Main control menu to run and configure the suite. |
| `.env` | Central configuration file used by all scripts. |

---
## Screenshots

![Main Menu](<main_menu.png>)

*Fig 1: The Main Menu.*

![System Maintenance](update.png)

*Fig 2: System Maintenance Completion*

![Log Report](<log_report.png>)

*Fig 3: Log File After Log Monitoring*

---
## ⚙️ Configuration (`.env`)

The `.env` file allows customization of script behavior:
```bash
USERNAME=""
BACKUP_DIRS="/home,/etc"
RETENTION_DAYS="14"
LOG_FILES="/var/log/syslog,/var/log/auth.log"
SEVERITY="ERROR"
REPORT_FILE="/var/log/log_monitor_report.log"
BACKUP_STORAGE="/backups"
```

| Variable | Description |
|---------|-------------|
| `USERNAME` | Identifies the user running the suite. |
| `BACKUP_DIRS` | Directories to include in backups (comma-separated). |
| `RETENTION_DAYS` | Number of days to keep old backup files. |
| `LOG_FILES` | Log files to monitor (comma-separated). |
| `SEVERITY` | Log severity to watch for (e.g., `ERROR`, `WARNING`). |
| `REPORT_FILE` | File where log results are stored. |
| `BACKUP_STORAGE` | Directory where backup files will be saved. |

---

## How to Run

### 1. Give execute permission to all scripts:
```bash
chmod +x *.sh
```

### 2. Start the System Maintenance Suite:
```bash
./system_maintenance_suite.sh
```

### 3. Select an option from the menu:
```bash
Run Backup

Run System Update & Cleanup

Run Log Monitor

Edit Configuration

Exit
```

