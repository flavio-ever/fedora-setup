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

Execute estes comandos em um terminal aberto diretamente na sessão GNOME, não dentro de container, sandbox, toolbox ou ambiente remoto com acesso limitado ao hardware:

```bash
nvidia-smi
lsmod | grep '^nvidia'
modinfo -F signer nvidia
mokutil --sb-state
lspci -nnk | grep -A3 -E 'VGA|3D'
ls -l /dev/nvidia* /dev/dri/*
vulkaninfo --summary
```

Para jogos, confirme também as bibliotecas NVIDIA de 64 e 32 bits:

```bash
rpm -q \
  akmod-nvidia \
  xorg-x11-drv-nvidia \
  xorg-x11-drv-nvidia-libs.x86_64 \
  xorg-x11-drv-nvidia-libs.i686
```

GNOME e KDE usam o mesmo kernel e o mesmo driver NVIDIA. Trocar o ambiente gráfico não exige reinstalar o driver e não deve remover Steam, Vulkan ou as bibliotecas de 32 bits. Antes de remover um ambiente, simule a transação e confirme que os pacotes acima não aparecem na lista de remoção.

## Problemas comuns

- Se `nvidia-smi` falhar, confirme se a chave está cadastrada e se o módulo está assinado.
- Se o módulo estiver sem assinante, refaça a geração/importação da chave e reconstrua o módulo.
- Um `nvidia-smi` que falha apenas dentro de sandbox/container não confirma defeito no host. Esses ambientes podem esconder `/dev/nvidia*`, `/dev/dri`, D-Bus e a sessão gráfica. Repita a verificação no terminal normal antes de alterar o driver.
- Se `lspci` mostrar `Kernel driver in use: nvidia`, `lsmod` listar os módulos e o desktop estiver renderizando normalmente, mas o ambiente isolado não enxergar `/dev/nvidia*`, trate o resultado como limitação do isolamento até confirmar no host.
