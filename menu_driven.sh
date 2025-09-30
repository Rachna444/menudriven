#!/bin/bash

# Function 1: System Health Check
system_health() {
  { df -h; lscpu; free -h; } > system_report.txt
  head system_report.txt
}

# Function 2: Active Processes
active_processes() {
  read -p "Keyword: " k
  ps aux | grep -i $k | grep -v grep
  echo "Matched: $(ps aux | grep -i $k | grep -v grep | wc -l)"
}


# Function 3: User & Group Management
user_group_mgmt() {
  read -p "Username: " u
  read -p "Group: " g
  sudo groupadd -f $g
  sudo useradd -m -g $g $u
  echo "$u:1234" | sudo chpasswd
  sudo chown $u:$g testfile.txt
  echo "User $u created in group $g with pass 1234"
}


# Function 4: File Organizer
file_organizer() {
  read -p "Dir path: " d
  [ -d $d ] || { echo "No dir"; return; }
  mkdir -p $d/{images,docs,scripts}
  mv $d/*.{jpg,png} $d/images/ 2>/dev/null
  mv $d/*.{txt,md} $d/docs/ 2>/dev/null
  mv $d/*.sh $d/scripts/ 2>/dev/null
  tree $d
}

# Function 5: Network Diagnostics
network_diag() {
  { ping -c3 google.com; dig google.com; curl -I https://example.com; } > network_report.txt
  head network_report.txt
}

# Function 6: Scheduled Task Setup (cron)
schedule_task() {
  read -p "Script path: " s
  read -p "Min: " m
  read -p "Hour: " h
  (crontab -l; echo "$m $h * * * $s") | crontab -
  echo "Scheduled $s at $m:$h"
}


# Function 7: SSH Key Setup
ssh_key_setup() {
  ssh-keygen -t rsa -b 2048 -N "" -f ~/.ssh/id_rsa <<< y
  cat ~/.ssh/id_rsa.pub
}

# ---- Menu Loop ----
while true; do
  echo -e "\n1.System Health 2.Processes 3.User Mgmt 4.File Org 5.Network 6.Cron 7.SSH Key 8.Exit"
  read -p "Choice: " c
  case $c in
    1) system_health ;;
    2) active_processes ;;
    3) user_group_mgmt ;;
    4) file_organizer ;;
    5) network_diag ;;
    6) schedule_task ;;
    7) ssh_key_setup ;;
    8) echo "exited!"; exit ;;
    *) echo "Invalid choice" ;;
  esac
done
