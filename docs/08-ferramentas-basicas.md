# PASSO 8 — Ferramentas básicas

## Objetivo

Instalar utilitários úteis para desenvolvimento, diagnóstico e uso diário.

## Comandos

```bash
sudo dnf install \
  git git-lfs curl wget jq ripgrep fd-find fzf bat eza \
  unzip zip tar p7zip p7zip-plugins tree htop btop fastfetch \
  make gcc gcc-c++ openssl-devel pkgconf-pkg-config \
  ShellCheck wl-clipboard xclip vulkan-tools
```

## Verificação

```bash
git --version
curl --version | head -n1
rg --version | head -n1
fzf --version
fastfetch --version
vulkaninfo --summary
```
