# PASSO 5 — NVIDIA com Secure Boot e MOK

## Objetivo

Instalar o driver proprietário NVIDIA, gerar uma chave de assinatura, cadastrá-la via MOK e garantir que os módulos sejam assinados após futuras atualizações de kernel.

## 5.1 Confirmar pré-requisitos

```bash
mokutil --sb-state
lspci -nnk | grep -A3 -E 'VGA|3D'
uname -r
```

## 5.2 Instalar ferramentas

```bash
sudo dnf install akmods mokutil openssl kernel-devel kernel-headers
```

## 5.3 Gerar a chave do akmods

```bash
sudo kmodgenca -a
```

## 5.4 Importar a chave no MOK

```bash
sudo mokutil --import /etc/pki/akmods/certs/public_key.der
```

## 5.5 Concluir o cadastro na UEFI

Reinicie, siga o MOK Manager e confirme a senha temporária.

## 5.6 Instalar o driver NVIDIA

```bash
sudo dnf install akmod-nvidia xorg-x11-drv-nvidia-cuda
sudo akmods --force
sudo dracut --force
```

## 5.7 Verificação definitiva

```bash
nvidia-smi
lsmod | grep '^nvidia'
modinfo -F signer nvidia
mokutil --sb-state
lspci -nnk | grep -A3 -E 'VGA|3D'
```

## Problemas comuns

- Se `nvidia-smi` falhar, confirme se a chave está cadastrada e se o módulo está assinado.
- Se o módulo estiver sem assinante, refaça a geração/importação da chave e reconstrua o módulo.
