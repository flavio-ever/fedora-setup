# PASSO 2 — Instalação do Fedora Workstation

## Objetivo

Instalar a edição oficial Fedora Workstation com GNOME, em modo UEFI e usando o particionamento correto.

## Fedora, Workstation, GNOME e KDE

- **Fedora Linux** é a distribuição: kernel, DNF, RPM, repositórios, políticas de segurança e integração do sistema.
- **Fedora Workstation** é a edição oficial voltada a desktops que vem com **GNOME**.
- **Fedora KDE Plasma Desktop** usa a mesma base Fedora, mas vem com **KDE Plasma** e seu conjunto de aplicativos.
- GNOME e KDE não são sistemas operacionais diferentes. São ambientes gráficos diferentes sobre a mesma base Fedora.

As edições compartilham kernel, DNF, RPM, SELinux, systemd, drivers e repositórios. O que muda principalmente é o ambiente gráfico, o gerenciador de login, os aplicativos padrão, os portais de desktop e as configurações iniciais. O Workstation não é uma edição “mais completa” ou “mais poderosa” que a KDE; ele apenas entrega a experiência GNOME integrada e testada pelo grupo Fedora Workstation.

## Download correto

Use somente a página oficial:

- <https://fedoraproject.org/workstation/download/>

Na mídia gravada, o rótulo deve mencionar **Workstation**, e não `Fedora-KDE-Live`. Se aparecer `Fedora-KDE-Live`, a imagem baixada é a edição KDE.

## Procedimento

1. Baixe a imagem oficial Fedora Workstation.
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
cat /etc/os-release
echo "$XDG_CURRENT_DESKTOP"
echo "$XDG_SESSION_TYPE"
findmnt /
findmnt /boot/efi
[ -d /sys/firmware/efi ] && echo "OK: UEFI" || echo "ERRO: Legacy"
mokutil --sb-state
```

Resultados esperados: variante Workstation, desktop GNOME, sessão Wayland, raiz Btrfs, partição EFI montada e Secure Boot habilitado.
