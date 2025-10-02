# 🌐 Configuração de Servidor + Controladora UniFi (Ubuntu 22.04)

Repositório com guia e scripts para configurar um **servidor Ubuntu 22.04.2 LTS** e instalar a **controladora UniFi** (Ubiquiti). Focado em **laboratório** e **documentação técnica** — ajuste conforme sua política de segurança.

## 📂 O que tem aqui
- **`docs/`**: guia passo a passo em Markdown.
- **`scripts/`**: automações para preparar o servidor e instalar a UniFi Controller.
- **`LICENSE`**: MIT — uso livre.
- **`Makefile`**: atalhos úteis.
- **`setup_github.sh`**: inicializa e aponta o repositório remoto.

## 🚀 Uso rápido
> Execute em **Ubuntu 22.04** com usuário com `sudo`.

```bash
# Preparação do host (ajustes SSH e IPv6 opcional)
sudo ./scripts/01_prepare_server.sh

# Instalação da Controladora UniFi (script GlennR)
sudo ./scripts/02_install_unifi.sh

# Serviços
sudo ./scripts/90_services.sh status
```

Acesse a interface Web:
```
https://IP_DO_SERVIDOR:8443
```

## ⚙️ Especificações mínimas sugeridas
- **Sistema**: Ubuntu 22.04.2 LTS Server (64 bits)
- **CPU**: 2 vCPU
- **Memória**: 4 GB
- **Disco**: 50 GB

## 🧰 Makefile (atalhos)
```bash
sudo make prepare
sudo make install
make status
```

## 🔐 Observações
- Ajustes em `/etc/ssh/sshd_config` otimizam sessões (veja `docs/`).
- Desabilitar IPv6 é **opcional** — verifique impacto no seu ambiente.
- Para produção, considere **hardening adicional** (firewall, backups, monitoração, TLS/vHost no NGINX/Apache, etc.).

---

📄 **Licença**: MIT  
👤 **Autor**: Samuel Barbelli
