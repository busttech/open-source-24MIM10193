#!/bin/bash
# ============================================================
# Script 3: Disk and Permission Auditor
# Author: Mayank Jaiswal | Reg No: 24MIM10247
# Course: Open Source Software (OSS NGMC)
# Description: Loops through important system directories,
#              reports disk usage and permissions for each,
#              and checks the Git config directory specifically.
# ============================================================

# --- List of important system directories to audit ---
# These are standard Linux Filesystem Hierarchy Standard (FHS) locations
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/usr/lib" "/tmp" "/root")

# --- Git-specific directories to check ---
# These are where Git stores its files on a typical Ubuntu/Debian system
GIT_DIRS=("/usr/lib/git-core" "/usr/share/git-core" "/etc/gitconfig")

echo "================================================================"
echo "         DISK AND PERMISSION AUDITOR"
echo "================================================================"
echo ""
printf "  %-25s %-22s %-10s\n" "DIRECTORY" "PERMISSIONS (type user group)" "SIZE"
echo "  ---------------------------------------------------------------"

# --- For loop: iterate over each directory in the list ---
for DIR in "${DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        # ls -ld gives a long listing of the directory itself (not its contents)
        # awk extracts fields: $1=permissions, $3=owner, $4=group
        PERMS=$(ls -ld "$DIR" 2>/dev/null | awk '{print $1, $3, $4}')

        # du -sh estimates disk usage in human-readable format (K, M, G)
        # 2>/dev/null suppresses permission errors on restricted dirs like /root
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)

        # If du returned nothing (permission denied), show a placeholder
        if [ -z "$SIZE" ]; then
            SIZE="[restricted]"
        fi

        # printf for aligned column output
        printf "  %-25s %-22s %-10s\n" "$DIR" "$PERMS" "$SIZE"
    else
        # Directory does not exist on this system
        printf "  %-25s %s\n" "$DIR" "[does not exist]"
    fi
done

echo ""
echo "================================================================"
echo "  GIT CONFIGURATION DIRECTORY AUDIT"
echo "================================================================"
echo ""
echo "  Checking Git-specific paths on this system..."
echo ""

# --- Check Git-specific directories and files ---
for GIT_PATH in "${GIT_DIRS[@]}"; do
    if [ -d "$GIT_PATH" ]; then
        # It's a directory — show permissions and size
        PERMS=$(ls -ld "$GIT_PATH" 2>/dev/null | awk '{print $1, $3, $4}')
        SIZE=$(du -sh "$GIT_PATH" 2>/dev/null | cut -f1)
        echo "  [DIR]  $GIT_PATH"
        echo "         Permissions: $PERMS  |  Size: ${SIZE:-[restricted]}"
    elif [ -f "$GIT_PATH" ]; then
        # It's a file — show permissions differently
        PERMS=$(ls -l "$GIT_PATH" 2>/dev/null | awk '{print $1, $3, $4}')
        SIZE=$(du -sh "$GIT_PATH" 2>/dev/null | cut -f1)
        echo "  [FILE] $GIT_PATH"
        echo "         Permissions: $PERMS  |  Size: ${SIZE:-tiny}"
    else
        echo "  [----] $GIT_PATH — not found on this system"
    fi
    echo ""
done

# --- Check for user-level git config in home directory ---
USER_GIT_CONFIG="$HOME/.gitconfig"
echo "  Checking user-level Git configuration..."
echo ""
if [ -f "$USER_GIT_CONFIG" ]; then
    PERMS=$(ls -l "$USER_GIT_CONFIG" | awk '{print $1, $3, $4}')
    echo "  [FILE] $USER_GIT_CONFIG"
    echo "         Permissions: $PERMS"
    echo ""
    echo "  Contents of ~/.gitconfig:"
    echo "  ----------------------------"
    # cat displays the file; sed adds indentation for readability
    cat "$USER_GIT_CONFIG" | sed 's/^/    /'
else
    echo "  [----] ~/.gitconfig not found."
    echo "         Run 'git config --global user.name \"Your Name\"' to create it."
fi

echo ""
echo "================================================================"
echo "  NOTE: Permissions are shown as: [type][owner][group][other]"
echo "  e.g., drwxr-xr-x = directory, owner can rwx, others can r-x"
echo "================================================================"
