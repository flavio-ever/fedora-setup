# PASSO 9 — Git e SSH para GitHub

## Objetivo

Configurar identidade do Git e autenticação SSH segura.

## Git

```bash
git config --global user.name "SEU NOME"
git config --global user.email "SEU_EMAIL_DO_GITHUB"
git config --global init.defaultBranch main
git config --global pull.rebase false
git config --global fetch.prune true
git config --global core.autocrlf input
git lfs install
```

## SSH

```bash
mkdir -p ~/.ssh
chmod 700 ~/.ssh
ssh-keygen -t ed25519 -C "SEU_EMAIL_DO_GITHUB"
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519
wl-copy < ~/.ssh/id_ed25519.pub
```

## Verificação

```bash
git config --global --list
ssh-add -l
ssh -T git@github.com
```
