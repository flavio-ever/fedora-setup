# PASSO 2 — Instalação do Fedora KDE

## Objetivo

Instalar o Fedora KDE em modo UEFI usando o particionamento correto.

## Procedimento

1. Baixe a imagem oficial Fedora KDE.
2. Grave a imagem com Fedora Media Writer.
3. Inicie o pendrive pela entrada UEFI.
4. Escolha idioma e teclado.
5. Selecione o SSD de destino com atenção.
6. Use particionamento automático quando todo o disco for dedicado ao Fedora.
7. Em dual boot, use espaço não alocado criado previamente no Windows ou no GParted.
8. Não formate a partição EFI existente do Windows.
9. Use Btrfs, salvo necessidade específica.

## Verificação após o primeiro boot

```bash
cat /etc/fedora-release
findmnt /
findmnt /boot/efi
[ -d /sys/firmware/efi ] && echo "OK: UEFI" || echo "ERRO: Legacy"
mokutil --sb-state
```
