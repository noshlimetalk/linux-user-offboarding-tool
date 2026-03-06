# 🔐 Linux User Offboarding & Incident Response Tool

A Bash-based security automation tool that performs immediate containment and evidence preservation during user offboarding or suspected account compromise.

---

##  Features

- Locks user account instantly
- Terminates all active sessions
- Archives user home directory
- Generates timestamped incident report
- Validates user existence
- Requires root privilege for security control

---

##  Technologies Used

- Bash scripting
- Linux user management (usermod)
- Process control (pkill)
- Log investigation (who, last)
- Archiving (tar)

---

##  How It Works

1. Validate root execution
2. Confirm user exists
3. Lock account (usermod -L)
4. Kill all user processes (pkill -u)
5. Archive home directory
6. Generate incident report with login history

---

##  Usage

```bash
sudo ./offboard.sh <username>
