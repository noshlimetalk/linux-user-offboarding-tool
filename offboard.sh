#!/bin/bash

# ==========================================
# Linux User Offboarding & Incident Response Tool
# Author: Your Name
# ==========================================

if [ "$EUID" -ne 0 ]; then
echo "[!] Please run as root (use sudo)."
exit 1
fi

if [ -z "$1" ]; then
echo "Usage: $0 <username>"
exit 1
fi

USER_TO_LOCK=$1
DATE=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_DIR="/secure_backups"
REPORT_FILE="$BACKUP_DIR/${USER_TO_LOCK}_incident_$DATE.txt"

# Check if user exists
if ! id "$USER_TO_LOCK" &>/dev/null; then
echo "[!] User does not exist."
exit 1
fi

echo "[*] Starting incident response for user: $USER_TO_LOCK"

mkdir -p $BACKUP_DIR

echo "[*] Locking account..."
usermod -L $USER_TO_LOCK

echo "[*] Killing active sessions..."
pkill -u $USER_TO_LOCK

echo "[*] Backing up home directory..."
tar -czf $BACKUP_DIR/${USER_TO_LOCK}_backup_$DATE.tar.gz /home/$USER_TO_LOCK 2>/dev/null

echo "[*] Generating incident report..."

{
echo "======================================="
echo "Incident Response Report"
echo "======================================="
echo "User: $USER_TO_LOCK"
echo "Date: $DATE"
echo ""
echo "Login History:"
last $USER_TO_LOCK
echo ""
echo "Current Sessions Snapshot:"
who
echo ""
echo "Actions Taken:"
echo "- Account locked"
echo "- Processes terminated"
echo "- Home directory archived"
} | tee $REPORT_FILE

echo "[✓] Incident response complete."
echo "Report saved to: $REPORT_FILE"
