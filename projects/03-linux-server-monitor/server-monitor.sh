#!/usr/bin/env bash
set -Eeuo pipefail
REPORT="${1:-server-health-$(date +%F-%H%M%S).txt}"
{
  echo "Linux Server Health Report"
  echo "Host: $(hostname -f 2>/dev/null || hostname)"
  echo "Date: $(date --iso-8601=seconds)"
  echo
  echo "== OS =="; (cat /etc/os-release | grep -E '^(PRETTY_NAME|VERSION_ID)=' || true)
  echo; echo "== Uptime =="; uptime
  echo; echo "== Memory =="; free -h
  echo; echo "== Filesystems =="; df -hT -x tmpfs -x devtmpfs
  echo; echo "== Top CPU processes =="; ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 8
  echo; echo "== Failed systemd units =="; (systemctl --failed --no-pager || true)
  echo; echo "== Listening TCP sockets =="; (ss -lntp 2>/dev/null || ss -lnt)
} | tee "$REPORT"
echo "Report written to $REPORT"
