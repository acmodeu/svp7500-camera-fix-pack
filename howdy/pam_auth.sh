#!/bin/bash
# ===========================================================================
# pam_auth.sh — Howdy face authentication PAM helper for Linux (Python 3)
#
# Supports both root callers (polkit, sddm, plasmalogin, su) and
# non-root callers (kscreenlocker) with NOPASSWD or root privileges.
# ===========================================================================
set -u

USER="${PAM_USER:-${1:-}}"
[ -z "$USER" ] && exit 1

HOWDY_DIR="$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")"
if [ ! -f "/etc/howdy/models/${USER}.dat" ] && [ ! -f "$HOWDY_DIR/models/${USER}.dat" ]; then
    exit 1
fi

if [ "$(id -u)" -eq 0 ]; then
    exec /usr/bin/python3 -W ignore "$HOWDY_DIR/compare.py" "$USER"
else
    exec sudo -n /usr/bin/python3 -W ignore "$HOWDY_DIR/compare.py" "$USER"
fi
