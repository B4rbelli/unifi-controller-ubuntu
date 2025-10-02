#!/usr/bin/env bash
set -euo pipefail

echo "[*] Instalando dependências..."
sudo apt-get install -y ca-certificates curl

echo "[*] Baixando e executando script de instalação UniFi (GlennR)..."
curl -sO https://get.glennr.nl/unifi/install/install_latest/unifi-latest.sh
bash unifi-latest.sh

echo "[*] Habilitando e iniciando serviço..."
sudo systemctl enable unifi
sudo systemctl restart unifi

echo "[OK] UniFi instalado. Acesse https://IP_DO_SERVIDOR:8443"
