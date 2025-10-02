#!/usr/bin/env bash
set -euo pipefail

echo "[1/3] Atualizando sistema..."
sudo apt-get update && sudo apt-get upgrade -y
sudo apt update && sudo apt upgrade -y

echo "[2/3] Ajustando SSH..."
SSHD="/etc/ssh/sshd_config"
sudo cp "$SSHD" "$SSHD.backup.$(date +%F_%H%M%S)"
sudo awk '1' "$SSHD" > /tmp/sshd_config.tmp
for line in "TCPKeepAlive yes" "ClientAliveInterval 300" "ClientAliveCountMax 99999" "MaxSessions 200" "MaxStartups 100:30:200"; do
  if ! grep -q "^${line}$" /tmp/sshd_config.tmp; then
    echo "$line" >> /tmp/sshd_config.tmp
  fi
done
sudo mv /tmp/sshd_config.tmp "$SSHD"
sudo systemctl restart sshd || sudo systemctl restart ssh

echo "[3/3] (Opcional) Desabilitar IPv6 se desejar: edite /etc/sysctl.conf e rode 'sudo sysctl -p'"
echo "Concluído."
