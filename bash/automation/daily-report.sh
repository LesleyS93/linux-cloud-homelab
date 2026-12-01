#!/bin/bash

REPORT_DIR="$HOME/Projects/linux-cloud-homelab/reports"
REPORT_FILE="$REPORT_DIR/system-report-$(date +%F).log"

mkdir -p "$REPORT_DIR"

{
    echo "=================================="
    echo "LINUX SYSTEM HEALTH REPORT"
    echo "=================================="

    echo "Date: $(date)"
    echo "Hostname: $(hostname)"
    echo "Kernel: $(uname -r)"

    echo
    echo "CPU INFORMATION"
    nproc

    echo
    echo "MEMORY INFORMATION"
    free -h

    echo
    echo "DISK INFORMATION"
    df -h

    echo
    echo "SYSTEM UPTIME"
    uptime

    echo
    echo "FAILED SERVICES"
    systemctl --failed

} > "$REPORT_FILE"

echo "Report created: $REPORT_FILE"

