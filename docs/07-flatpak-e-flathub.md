# PASSO 7 — Flatpak e Flathub

## Objetivo

Instalar aplicativos gráficos isolados sem misturar runtimes ao sistema.

## Comandos

```bash
sudo dnf install flatpak
flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
```

## Verificação

```bash
flatpak --version
flatpak remotes
```
