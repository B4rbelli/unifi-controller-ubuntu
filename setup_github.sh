#!/usr/bin/env bash
set -euo pipefail

read -rp "GitHub usuário (ex.: B4rbelli): " GH_USER
read -rp "Nome do repositório (ex.: unifi-controller-ubuntu): " GH_REPO

git init
git add .
git commit -m "Inicial: Controladora UniFi no Ubuntu 22.04"
git branch -M main
git remote remove origin 2>/dev/null || true
git remote add origin "https://github.com/${GH_USER}/${GH_REPO}.git"

echo ">>> Agora execute: git push -u origin main"
