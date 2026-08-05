# PASSO 14 — Steam, Proton e jogos

## Objetivo

Instalar Steam, bibliotecas gráficas de 32 bits e ferramentas de diagnóstico para jogos.

## Comandos

```bash
sudo dnf install steam gamemode mangohud goverlay
sudo dnf install xorg-x11-drv-nvidia-libs.i686
```

## Verificação gráfica

```bash
nvidia-smi
vulkaninfo --summary
gamemoded -t
mangohud --dlsym glxgears
```

No Fedora 44, `gamemoded -t` pode falhar mesmo com a instalação correta. Não trate esse teste como bloqueador da instalação. Valide NVIDIA, Vulkan, MangoHud e Steam primeiro; investigue o GameMode separadamente se necessário.

## Steam Play

Steam → Settings → Compatibility:

- Enable Steam Play for supported titles
- Enable Steam Play for all other titles
- Comece com Proton Experimental ou a versão estável sugerida pela Steam

## Opções úteis

```text
gamemoderun %command%
mangohud gamemoderun %command%
```
