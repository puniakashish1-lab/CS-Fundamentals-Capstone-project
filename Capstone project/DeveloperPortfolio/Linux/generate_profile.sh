#!/bin/bash
# Author: YOUR NAME
# Fills the table in Linux/system_profile.md and creates Linux/commands_output.txt
cd "$(dirname "$0")" || exit 1
F=system_profile.md

CPU_MODEL=$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/,"",$2); print $2; exit}')
CPU_CORES=$(nproc)
RAM_TOTAL=$(free -h | awk '/^Mem:/ {print $2}')
RAM_AVAIL=$(free -h | awk '/^Mem:/ {print $7}')
DEV=$(lsblk -dno NAME,TYPE | awk '$2=="disk"{print $1; exit}')
SIZE=$(lsblk -dno SIZE /dev/"$DEV" 2>/dev/null)
ROTA=$(cat /sys/block/"$DEV"/queue/rotational 2>/dev/null)
[ "$ROTA" = "0" ] && TYPE="SSD" || TYPE="HDD"
OS_NAME=$(. /etc/os-release && echo "$PRETTY_NAME")
KERNEL=$(uname -r)

sed -i \
 -e "s|<!--CPU_MODEL-->|$CPU_MODEL|" \
 -e "s|<!--CPU_CORES-->|$CPU_CORES cores|" \
 -e "s|<!--RAM_TOTAL-->|$RAM_TOTAL|" \
 -e "s|<!--RAM_AVAIL-->|$RAM_AVAIL|" \
 -e "s|<!--DISK_SIZE_TYPE-->|$SIZE ($TYPE)|" \
 -e "s|<!--OS_NAME-->|$OS_NAME|" \
 -e "s|<!--KERNEL-->|$KERNEL|" "$F"

: > commands_output.txt
{
 echo "### ls -la ~";            ls -la ~
 echo; echo "### ps aux | head -10"; ps aux | head -10
 echo; echo "### df -h";           df -h
 echo; echo "### free -h";         free -h
} >> commands_output.txt
echo "Done: system_profile.md and commands_output.txt updated."
