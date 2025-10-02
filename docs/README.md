# Guia — Servidor + Controladora UniFi (Ubuntu 22.04)

## 1) Verificação e atualização do sistema
```bash
lsb_release -a
sudo apt-get update && sudo apt-get upgrade -y
sudo apt update && sudo apt upgrade -y
```

## 2) Ajustes de SSH
Edite `/etc/ssh/sshd_config` e adicione:
```
TCPKeepAlive yes
ClientAliveInterval 300
ClientAliveCountMax 99999
MaxSessions 200
MaxStartups 100:30:200
```
Reinicie o serviço:
```bash
sudo systemctl restart sshd || sudo systemctl restart ssh
```

## 3) Desabilitar IPv6 (opcional)
Edite `/etc/sysctl.conf`:
```
net.ipv6.conf.all.disable_ipv6 = 1
net.ipv6.conf.default.disable_ipv6 = 1
net.ipv6.conf.lo.disable_ipv6 = 1
```
Aplique:
```bash
sudo sysctl -p
```

## 4) Instalação da Controladora UniFi
```bash
sudo apt-get install ca-certificates curl -y
curl -sO https://get.glennr.nl/unifi/install/install_latest/unifi-latest.sh && bash unifi-latest.sh
```

## 5) Acesso e serviços
- Web: `https://IP_DO_SERVIDOR:8443`
- Serviços comuns:
```bash
sudo systemctl enable unifi && sudo systemctl restart unifi
sudo service unifi stop
sudo service unifi restart
sudo service unifi status
```
