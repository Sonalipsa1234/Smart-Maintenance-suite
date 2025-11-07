#!/bin/bash

# 🎨 Colors
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
RED='\033[1;31m'
BLUE='\033[1;34m'
NC='\033[0m' # No color

# ⚙️ Fancy Loader
function loading_animation() {
  echo -ne "${YELLOW}"
  for i in {1..30}; do
    echo -ne "▓"
    sleep 0.03
  done
  echo -e "${NC}"
}

# 🧠 Typewriter Text
function typewrite() {
  text="$1"
  for (( i=0; i<${#text}; i++ )); do
    echo -n "${text:$i:1}"
    sleep 0.02
  done
  echo
}

# 🖥️ Desktop Notification Function
function notify_user() {
  title="$1"
  message="$2"
  notify-send "$title" "$message"
}

# 📦 Backup Function
function backup_system() {
  clear
  typewrite "${BLUE}🔹 Starting System Backup...${NC}"
  loading_animation
  BACKUP_DIR="$HOME/backup_$(date +%F_%H-%M-%S)"
  mkdir -p "$BACKUP_DIR"
  rsync -av --progress /etc /home "$BACKUP_DIR" &>/dev/null
  echo -e "${GREEN}✅ Backup completed! Saved in $BACKUP_DIR${NC}"
  notify_user "System Backup Completed" "Your system backup has been saved to $BACKUP_DIR"
  sleep 2
}

# 🧹 System Cleanup
function clean_system() {
  clear
  typewrite "${BLUE}🔹 Cleaning Unused Packages and Cache...${NC}"
  loading_animation
  sudo apt autoremove -y &>/dev/null
  sudo apt clean -y &>/dev/null
  echo -e "${GREEN}✅ Cleanup done!${NC}"
  notify_user "System Cleanup Completed" "Unused packages and cache have been cleaned successfully."
  sleep 2
}

# 🔄 System Update
function update_system() {
  clear
  typewrite "${BLUE}🔹 Checking for Updates...${NC}"
  loading_animation
  sudo apt update -y &>/dev/null
  sudo apt upgrade -y &>/dev/null
  echo -e "${GREEN}✅ System updated successfully!${NC}"
  notify_user "System Update Completed" "Your system has been successfully updated."
  sleep 2
}

# 📋 Log Monitor
function monitor_logs() {
  clear
  typewrite "${BLUE}🔹 Monitoring System Logs (Press Ctrl+C to stop)...${NC}"
  echo -e "${YELLOW}"
  sudo journalctl -f | grep --color=auto -E "error|fail|warn"
}

# 📊 System Health Report
function generate_report() {
  clear
  typewrite "${BLUE}🔹 Generating System Health Report...${NC}"
  loading_animation
  REPORT_FILE="$HOME/system_health_report_$(date +%F_%H-%M-%S).txt"

  echo "==============================" > "$REPORT_FILE"
  echo " 🖥️ SYSTEM HEALTH REPORT" >> "$REPORT_FILE"
  echo "==============================" >> "$REPORT_FILE"
  echo >> "$REPORT_FILE"
  echo "📅 Date: $(date)" >> "$REPORT_FILE"
  echo >> "$REPORT_FILE"

  echo "🔸 CPU Usage:" >> "$REPORT_FILE"
  top -bn1 | grep "Cpu(s)" >> "$REPORT_FILE"
  echo >> "$REPORT_FILE"

  echo "🔸 Memory Usage:" >> "$REPORT_FILE"
  free -h >> "$REPORT_FILE"
  echo >> "$REPORT_FILE"

  echo "🔸 Disk Usage:" >> "$REPORT_FILE"
  df -h >> "$REPORT_FILE"

  echo -e "${GREEN}✅ Report generated successfully at:${NC} $REPORT_FILE"
  notify_user "System Health Report Generated" "Report saved at: $REPORT_FILE"
  sleep 2
}

# 🎭 Menu Interface
while true; do
  clear
  echo -e "${YELLOW}=============================="
  echo -e "  ⚙️  SMART MAINTENANCE SUITE"
  echo -e "==============================${NC}"
  echo -e "${GREEN}1.${NC} Backup System"
  echo -e "${GREEN}2.${NC} Update System"
  echo -e "${GREEN}3.${NC} Clean System"
  echo -e "${GREEN}4.${NC} Monitor Logs"
  echo -e "${GREEN}5.${NC} Generate System Health Report"
  echo -e "${GREEN}6.${NC} Exit"
  echo -e "${YELLOW}------------------------------${NC}"
  read -p "👉 Enter your choice: " choice

  case $choice in
    1) backup_system ;;
    2) update_system ;;
    3) clean_system ;;
    4) monitor_logs ;;
    5) generate_report ;;
    6) typewrite "${RED}👋 Exiting... Stay Secure!${NC}"; notify_user "Goodbye!" "Smart Maintenance Suite closed."; break ;;
    *) echo -e "${RED}❌ Invalid option! Try again.${NC}"; sleep 1 ;;
  esac
done

