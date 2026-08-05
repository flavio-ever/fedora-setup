# Checklist final

## Firmware e sistema

- [ ] Boot em UEFI
- [ ] CSM desativado
- [ ] Secure Boot ativado
- [ ] TPM/PTT ativado
- [ ] Fedora atualizado
- [ ] Fedora Workstation/GNOME selecionado
- [ ] Sessão Wayland ativa
- [ ] `/boot/efi` montado

## NVIDIA

- [ ] RTX 2080 Super detectada
- [ ] MOK cadastrada
- [ ] `modinfo -F signer nvidia` mostra assinante
- [ ] `nvidia-smi` funciona
- [ ] Vulkan funciona
- [ ] Bibliotecas de 32 bits instaladas

## Multimídia

- [x] VA-API opcional configurado

## Desenvolvimento

- [ ] Git configurado
- [ ] SSH para GitHub funciona
- [ ] Chrome oficial instalado
- [ ] VS Code oficial instalado
- [ ] mise saudável
- [ ] Node 22 funciona
- [ ] Bun funciona
- [ ] Python 3.13 gerenciado pelo mise funciona
- [ ] Docker e Compose funcionam sem sudo
- [ ] Limites de inotify ajustados para desenvolvimento

## Jogos

- [ ] Steam abre
- [ ] Steam Play habilitado
- [ ] Proton Experimental disponível
- [ ] MangoHud funciona
- [ ] Jogo Proton inicia usando a NVIDIA
- [ ] ⚠️ GameMode pendência conhecida se o autoteste falhar

## Comando de auditoria

```bash
bash scripts/verify.sh
```
