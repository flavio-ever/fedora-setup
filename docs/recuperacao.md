# Recuperação

## Tela preta após atualização

1. No GRUB, inicie o kernel anterior.
2. Entre no sistema e execute:

```bash
sudo akmods --force --rebuild
sudo dracut --force
modinfo -F signer nvidia
```

`akmods --status` não existe aqui; depois do rebuild, confirme a assinatura com `modinfo -F signer nvidia` e, se quiser, o estado do módulo com `find /usr/lib/modules -path '*/extra/nvidia*' -o -path '*/extra/*nvidia*'`.

## Secure Boot bloqueou a NVIDIA

```bash
mokutil --sb-state
mokutil --list-enrolled | less
modinfo -F signer nvidia
journalctl -b -k | grep -iE 'verification|secure|nvidia|lockdown'
```

## Docker sem permissão

Se o usuário já estiver no grupo `docker`, mas a sessão ainda não reconhecer, faça logout/login novamente ou use `newgrp docker`.

## mise não aparece no terminal

```bash
~/.local/bin/mise --version
grep -n 'mise activate' ~/.bashrc
```
