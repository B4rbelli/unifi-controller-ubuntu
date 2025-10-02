#!/usr/bin/env bash
set -euo pipefail

CMD="${1:-status}"

case "$CMD" in
  status)
    systemctl status unifi --no-pager || true
    ;;
  restart)
    sudo systemctl restart unifi
    ;;
  enable)
    sudo systemctl enable unifi
    ;;
  *)
    echo "Uso: $0 {status|restart|enable}"
    exit 1
    ;;
esac
