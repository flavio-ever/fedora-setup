# PASSO 6 — Codecs e aceleração multimídia

## Objetivo

Adicionar codecs e suporte multimídia alinhados ao Fedora e à GPU NVIDIA.

## Comandos

```bash
sudo dnf swap ffmpeg-free ffmpeg --allowerasing
sudo dnf group install multimedia
sudo dnf install libva-utils vdpauinfo
```

`ffmpeg-free -> ffmpeg` é a troca correta no Fedora para obter a pilha completa.

## Verificação obrigatória

```bash
ffmpeg -version
nvidia-smi
vulkaninfo --summary
vdpauinfo
```

## Verificação opcional para Firefox/VA-API

`libva-nvidia-driver` é um pacote, não um comando.

```bash
sudo dnf install libva-nvidia-driver
LIBVA_DRIVER_NAME=nvidia NVD_BACKEND=direct vainfo
sudo cat /sys/module/nvidia_drm/parameters/modeset
```

O valor esperado de `modeset` é `Y`.

`vainfo` continua útil para validar VA-API, mas não é a verificação obrigatória deste passo.
