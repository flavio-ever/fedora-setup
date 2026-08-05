# PASSO 3 — Primeira atualização

## Objetivo

Atualizar kernel, firmware, bibliotecas e KDE antes de adicionar repositórios externos.

## Comandos

```bash
sudo dnf upgrade --refresh
sudo fwupdmgr refresh --force
sudo fwupdmgr get-updates
sudo fwupdmgr update
systemctl reboot
```

## Verificação

```bash
cat /etc/fedora-release
uname -r
sudo dnf check-upgrade
systemctl --failed
```
