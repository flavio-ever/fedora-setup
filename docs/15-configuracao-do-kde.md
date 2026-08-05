# PASSO 15 — Configuração do KDE

## Objetivo

Configurar uma sessão consistente para trabalho e jogos.

## Recomendações

- Use Plasma (Wayland).
- Verifique `echo "$XDG_SESSION_TYPE"`.
- Ajuste resolução, taxa de atualização e escala por monitor.
- Evite suspensão automática durante downloads e jogos.

## Utilidades

```bash
kscreen-doctor -o
powerprofilesctl list
powerprofilesctl get
sudo dnf install kde-connect
rpm -q kde-connect
```
