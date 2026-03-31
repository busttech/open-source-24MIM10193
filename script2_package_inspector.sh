#!/bin/bash
# ============================================================
# Script 2: FOSS Package Inspector
# Author: Mayank Jaiswal | Reg No: 24MIM10247
# Course: Open Source Software (OSS NGMC)
# Description: Checks if a FOSS package is installed, shows
#              its version and license, and prints a philosophy
#              note about it using a case statement.
# Usage: ./script2_package_inspector.sh [package_name]
# ============================================================

PACKAGE=${1:-git}

echo "================================================================"
echo "         FOSS PACKAGE INSPECTOR"
echo "================================================================"
echo ""
echo "  Inspecting package: $PACKAGE"
echo ""
echo "----------------------------------------------------------------"
echo "  INSTALLATION CHECK"
echo "----------------------------------------------------------------"
echo ""

# Detect package manager: brew (macOS), dpkg (Ubuntu), rpm (Fedora)
if command -v brew &>/dev/null; then
    if brew list "$PACKAGE" &>/dev/null; then
        echo "  [INSTALLED] $PACKAGE is installed via Homebrew."
        echo ""
        echo "  Package details:"
        brew info "$PACKAGE" | head -10 | sed 's/^/    /'
    else
        echo "  [NOT FOUND] $PACKAGE is NOT installed."
        echo "  To install: brew install $PACKAGE"
    fi
elif command -v dpkg &>/dev/null; then
    if dpkg -l "$PACKAGE" 2>/dev/null | grep -q "^ii"; then
        echo "  [INSTALLED] $PACKAGE is installed."
        dpkg -s "$PACKAGE" 2>/dev/null | grep -E 'Version|Maintainer|Description' | sed 's/^/    /'
    else
        echo "  [NOT FOUND] $PACKAGE is NOT installed."
        echo "  To install: sudo apt install $PACKAGE"
    fi
elif command -v rpm &>/dev/null; then
    if rpm -q "$PACKAGE" &>/dev/null; then
        echo "  [INSTALLED] $PACKAGE is installed."
        rpm -qi "$PACKAGE" | grep -E 'Version|License|Summary' | sed 's/^/    /'
    else
        echo "  [NOT FOUND] $PACKAGE is NOT installed."
    fi
else
    echo "  Could not detect a supported package manager."
fi

echo ""
echo "----------------------------------------------------------------"
echo "  OPEN SOURCE PHILOSOPHY NOTE"
echo "----------------------------------------------------------------"
echo ""

# Case statement: philosophy note based on package name
case "$PACKAGE" in
    git)
        echo "  Git: Born when Linus Torvalds lost access to a proprietary tool"
        echo "  and refused to be held hostage by it again. GPL v2 ensures it"
        echo "  will never be locked away. The tool that keeps open source alive."
        ;;
    apache2 | httpd)
        echo "  Apache HTTP Server: The engine that powered the early open web."
        echo "  Licensed under Apache 2.0 — community-built, enterprise-proven."
        ;;
    mysql | mariadb)
        echo "  MySQL/MariaDB: A story of forks and freedom. When Oracle acquired"
        echo "  MySQL, the community forked it — the GPL guarantee in action."
        ;;
    firefox)
        echo "  Firefox: A nonprofit fighting to keep the web open for everyone."
        ;;
    vlc)
        echo "  VLC: Created by students in Paris. Plays everything, owned by no one."
        ;;
    python3 | python)
        echo "  Python: A language shaped entirely by community, free for any use."
        ;;
    *)
        echo "  '$PACKAGE': Every package here was built openly and shared freely."
        ;;
esac

echo ""
echo "================================================================"
