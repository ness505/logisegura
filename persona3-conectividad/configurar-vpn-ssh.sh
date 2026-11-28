#!/usr/bin/env bash 
set -euo pipefail 
for svc in telnetd inetutils-inetd vsftpd proftpd tftpd-hpa; do if systemctl list-unit-files | grep -q "^${svc}"; then sudo systemctl stop "$svc" || true; sudo systemctl disable "$svc" || true; fi; done 
sudo sshd -t 
sudo systemctl reload ssh 
if command -v ipsec >/dev/null 2>&1; then sudo ipsec restart; sudo ipsec statusall; fi
