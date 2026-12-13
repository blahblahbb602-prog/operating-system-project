#!/usr/bin/env bash
# 04_system_info_report.sh  (Section 4.4)
# System information report: whoami, date, hostname, pwd, df, free, ps ...
# Saves the report to system_report.txt and also prints it to the terminal.
# Usage: ./04_system_info_report.sh [REPORT_FILE]

REPORT="${1:-./system_report.txt}"

{
    echo "=================================================================="
    echo " SYSTEM INFORMATION REPORT"
    echo "=================================================================="
    echo

    echo "--- date: current date and time"
    date

    echo;
    echo "--- whoami: username of the current user"
    whoami

    echo;
    echo "--- hostname: name of this machine"
    hostname

    echo;
    echo "--- pwd: current (present) working directory"
    pwd

    echo;
    echo "--- uname -a: kernel / OS information"
    uname -a

    echo;
    echo "--- uptime: how long the machine has been running + load average"
    uptime

    echo;
    echo "--- df -h: disk space on all filesystems (-h = human readable)"
    df -h

    echo;
    echo "--- free -h: RAM and swap memory usage"
    free -h

    echo;
    echo "--- ps aux: snapshot of running processes (aux = all users, full format)"
    ps aux

    echo;
    echo "--- id: user / group IDs of the current user"
    id
} | tee "$REPORT"

if [ -s "$REPORT" ]; then
    echo
    echo "Report saved to: $REPORT ($(wc -l < "$REPORT") lines)"
    exit 0
else
    echo "ERROR: report file was not created" >&2
    exit 1
fi
