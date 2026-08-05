# PASSO 10 — Chrome oficial

## Objetivo

Instalar o pacote RPM oficial do Google Chrome.

## Comandos

```bash
cd ~/Downloads
curl -LO https://dl.google.com/linux/direct/google-chrome-stable_current_x86_64.rpm
sudo dnf install ./google-chrome-stable_current_x86_64.rpm
```

## Verificação

```bash
google-chrome-stable --version
rpm -q google-chrome-stable
dnf repolist --enabled | grep -i google
```
