#!/bin/bash

echo "=============================="
echo "   SERVER PERFORMANCE STATS   "
echo "=============================="
echo

# ---------------- CPU USAGE ----------------
echo "🖥️  CPU Usage:"
CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}')
printf "Total CPU Usage: %.2f%%\n" "$CPU_USAGE"
echo

# ---------------- MEMORY USAGE ----------------
echo "🧠 Memory Usage:"
free -h | awk '
/Mem:/ {
  used=$3; free=$4; total=$2;
  printf "Used: %s | Free: %s | Total: %s\n", used, free, total
  printf "Usage: %.2f%%\n", (used/total)*100
}'
echo

# ---------------- DISK USAGE ----------------
echo " Disk Usage:"
df -h / | awk '
NR==2 {
  printf "Used: %s | Free: %s | Total: %s | Usage: %s\n", $3, $4, $2, $5
}'
echo

# ---------------- TOP PROCESSES BY CPU ----------------
echo " Top 5 Processes by CPU Usage:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6
echo

# ---------------- TOP PROCESSES BY MEMORY ----------------
echo " Top 5 Processes by Memory Usage:"
ps -eo pid,comm,%mem --sort=-%mem | head -n 6
echo

# ---------------- OPTIONAL STATS (STRETCH GOALS) ----------------
echo " OS Version:"
grep PRETTY_NAME /etc/os-release | cut -d= -f2 | tr -d '"'
echo

echo " Uptime:"
uptime -p
echo

echo " Load Average:"
uptime | awk -F'load average:' '{print $2}'
echo

echo " Logged-in Users:"
who | wc -l
echo

echo "=============================="
echo "        END OF REPORT         "
echo "=============================="



## Procedure Running this on an AWS EC2 instance
# ============================================================
# Script Name: servestatus.sh
#
# Description:
# This script analyzes basic Linux server performance statistics,
# including CPU usage, memory usage, disk usage, and top resource-
# consuming processes.
#
# Running on an EC2 Instance:
# - This script is designed to run on a Linux-based EC2 instance
#   (Amazon Linux, Ubuntu, or similar).
# - Connect to the EC2 instance using SSH and a private key:
#
#     ssh -i your-key.pem ec2-user@<PUBLIC_IP>
#
#   (Use 'ubuntu' instead of 'ec2-user' for Ubuntu instances.)
#
# - Once connected, ensure the script has execute permission:
#
#     chmod +x servestatus.sh
#
# - Run the script:
#
#     ./servestatus.sh
#
# Notes:
# - The script does NOT require sudo privileges.
# - It uses standard Linux utilities: top, free, df, ps, uptime, who.
# - Output reflects real-time system statistics from the EC2 instance.
#
# Author: <Joel samoita>
# ============================================================

