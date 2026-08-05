# PASSO 4 — RPM Fusion

## Objetivo

Habilitar os repositórios Free e Nonfree do RPM Fusion.

## Comandos

```bash
sudo dnf install \
  https://download1.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm \
  https://download1.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm

sudo dnf upgrade --refresh
```

## Verificação

```bash
dnf repolist --enabled | grep -E 'rpmfusion-(free|nonfree)'
rpm -q rpmfusion-free-release rpmfusion-nonfree-release
```
