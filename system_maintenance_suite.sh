#!/bin/bash

ENV_FILE=".env"

# Load existing config
load_env() {
    if [ -f "$ENV_FILE" ]; then
        export $(grep -v '^#' "$ENV_FILE" | xargs)
    fi
}

# Save updated config
save_env() {
cat <<EOF > $ENV_FILE
USERNAME="$USERNAME"
BACKUP_DIRS="$BACKUP_DIRS"
RETENTION_DAYS="$RETENTION_DAYS"
LOG_FILES="$LOG_FILES"
SEVERITY="$SEVERITY"
REPORT_FILE="$REPORT_FILE"
EOF
}

# Initial setup check
initial_setup() {
    if [ ! -f "$ENV_FILE" ] || [ -z "$USERNAME" ]; then
        whiptail --title "Initial Setup" --msgbox "No valid configuration found. Let's set it up." 10 60
        
        USERNAME=$(whiptail --inputbox "Enter your name:" 10 60 "" --title "User Name" 3>&1 1>&2 2>&3)
        BACKUP_DIRS=$(whiptail --inputbox "Enter backup directories (comma separated):" 10 60 "/home,/etc" --title "Backup Dirs" 3>&1 1>&2 2>&3)
        RETENTION_DAYS=$(whiptail --inputbox "Enter retention days for backups:" 10 60 "14" --title "Retention Days" 3>&1 1>&2 2>&3)
        LOG_FILES=$(whiptail --inputbox "Enter log files to monitor (comma separated):" 10 60 "/var/log/syslog,/var/log/auth.log" --title "Log Files" 3>&1 1>&2 2>&3)
        SEVERITY=$(whiptail --inputbox "Enter severity to monitor (ERROR/WARNING/etc):" 10 60 "ERROR" --title "Log Severity" 3>&1 1>&2 2>&3)
        REPORT_FILE=$(whiptail --inputbox "Enter report output file path:" 10 60 "/var/log/log_monitor_report.log" --title "Report File" 3>&1 1>&2 2>&3)

        save_env
    fi
}

# Menu to modify config
config_menu() {
    CHOICE=$(whiptail --title "Configuration Menu" --menu "Select setting to modify:" 20 60 10 \
    "1" "Change Username" \
    "2" "Backup Directories" \
    "3" "Retention Days" \
    "4" "Log Files to Monitor" \
    "5" "Log Severity Level" \
    "6" "Report File Path" \
    "7" "Save & Return" 3>&1 1>&2 2>&3)

    case $CHOICE in
        1) USERNAME=$(whiptail --inputbox "Enter username:" 10 60 "$USERNAME" --title "Edit Username" 3>&1 1>&2 2>&3);;
        2) BACKUP_DIRS=$(whiptail --inputbox "Enter backup directories (comma separated):" 10 60 "$BACKUP_DIRS" --title "Backup Dirs" 3>&1 1>&2 2>&3);;
        3) RETENTION_DAYS=$(whiptail --inputbox "Enter retention days:" 10 60 "$RETENTION_DAYS" --title "Retention Days" 3>&1 1>&2 2>&3);;
        4) LOG_FILES=$(whiptail --inputbox "Enter log files:" 10 60 "$LOG_FILES" --title "Log Files" 3>&1 1>&2 2>&3);;
        5) SEVERITY=$(whiptail --inputbox "Enter severity (ERROR/WARNING/etc):" 10 60 "$SEVERITY" --title "Log Severity" 3>&1 1>&2 2>&3);;
        6) REPORT_FILE=$(whiptail --inputbox "Enter report file path:" 10 60 "$REPORT_FILE" --title "Report File" 3>&1 1>&2 2>&3);;
        7) save_env; return;;
    esac

    save_env
    config_menu
}

# Main Menu
main_menu() {
    while true; do
        CHOICE=$(whiptail --title "System Maintenance Suite" --menu "Choose an action:" 20 60 10 \
        "1" "Run Backup" \
        "2" "Run System Update & Cleanup" \
        "3" "Run Log Monitoring" \
        "4" "Edit Configuration (.env)" \
        "5" "Exit" 3>&1 1>&2 2>&3)

        case $CHOICE in
            1) ./backup.sh;;
            2) ./system_maintenance.sh;;
            3) ./log_monitor.sh;;
            4) config_menu;;
            5) exit;;
        esac
    done
}

# Execute
load_env
initial_setup
main_menu
