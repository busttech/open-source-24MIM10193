#!/bin/bash
# ============================================================
# Script 1: System Identity Report
# Author: Mayank Jaiswal | Reg No: 24MIM10247
# Course: Open Source Software (OSS NGMC)
# Description: Displays a welcome screen with system info and
#              open-source license details about the OS.
# ============================================================

# --- Variables ---
STUDENT_NAME="Mayank Jaiswal"           # Replace with your name
REG_NUMBER="24MIM10247"       # Replace with your reg number
SOFTWARE_CHOICE="Git"                # Chosen open-source software

# --- Gather system information using command substitution ---
KERNEL=$(uname -r)                   # Linux kernel version
ARCH=$(uname -m)                     # CPU architecture (e.g., x86_64)
USER_NAME=$(whoami)                  # Currently logged-in username
HOME_DIR=$HOME                       # User's home directory path
UPTIME=$(uptime -p)                  # Human-readable system uptime
CURRENT_DATE=$(date '+%A, %d %B %Y') # Formatted current date
CURRENT_TIME=$(date '+%H:%M:%S')     # Current time (24-hour format)

# --- Detect Linux distribution name from /etc/os-release ---
# /etc/os-release is the standard file for distro identification
if [ -f /etc/os-release ]; then
    # Source the file to load PRETTY_NAME and other variables
    . /etc/os-release
    DISTRO="$PRETTY_NAME"
else
    # Fallback if /etc/os-release doesn't exist
    DISTRO="Unknown Linux Distribution"
fi

# --- Determine the OS license ---
# Linux (and most GNU/Linux distributions) are licensed under GPL v2
OS_LICENSE="GNU General Public License version 2 (GPL v2)"

# --- Display the welcome banner ---
echo "================================================================"
echo "          OPEN SOURCE AUDIT — SYSTEM IDENTITY REPORT           "
echo "================================================================"
echo ""
echo "  Student  : $STUDENT_NAME"
echo "  Reg No   : $REG_NUMBER"
echo "  Project  : Auditing '$SOFTWARE_CHOICE'"
echo ""
echo "----------------------------------------------------------------"
echo "  SYSTEM INFORMATION"
echo "----------------------------------------------------------------"
echo ""
echo "  Distribution : $DISTRO"
echo "  Kernel       : $KERNEL"
echo "  Architecture : $ARCH"
echo ""
echo "  Logged-in as : $USER_NAME"
echo "  Home Dir     : $HOME_DIR"
echo ""
echo "  Date         : $CURRENT_DATE"
echo "  Time         : $CURRENT_TIME"
echo "  Uptime       : $UPTIME"
echo ""
echo "----------------------------------------------------------------"
echo "  OPEN SOURCE LICENSE"
echo "----------------------------------------------------------------"
echo ""
echo "  This operating system is distributed under:"
echo "  $OS_LICENSE"
echo ""
echo "  This means you have the freedom to:"
echo "    - Run the OS for any purpose"
echo "    - Study and modify the source code"
echo "    - Redistribute copies freely"
echo "    - Share your modifications"
echo ""
echo "================================================================"
echo "  'Free as in freedom, not just free as in free beer.'"
echo "                                        — Richard Stallman"
echo "================================================================"
