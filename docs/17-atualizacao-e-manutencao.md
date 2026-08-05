# PASSO 17 — Atualização e manutenção

## Atualização normal

```bash
sudo dnf upgrade --refresh
flatpak update
mise upgrade
```

## Limites de inotify para desenvolvimento

Esses valores são conservadores no Fedora e vale aumentá-los para fluxos com VS Code, Docker, Bun, Node, Next.js e vários projetos abertos ao mesmo tempo.

Crie `/etc/sysctl.d/99-dev.conf` com:

```conf
fs.inotify.max_user_watches = 1048576
fs.inotify.max_user_instances = 1024
fs.inotify.max_queued_events = 32768
```

Depois aplique:

```bash
sudo sysctl --system
```

Verifique:

```bash
cat /proc/sys/fs/inotify/max_user_watches
cat /proc/sys/fs/inotify/max_user_instances
cat /proc/sys/fs/inotify/max_queued_events
```

Saída esperada:

```text
1048576
1024
32768
```

## Regra crítica para NVIDIA

Depois de atualizar kernel ou driver NVIDIA, execute:

```bash
sudo akmods --force
rpm -q kernel-core
find /usr/lib/modules -path '*/extra/nvidia*' -o -path '*/extra/*nvidia*'
```

`akmods --status` não é um subcomando válido nessa versão; a checagem útil aqui é confirmar a existência dos módulos no diretório de kernels e validar a assinatura com `modinfo` após o reboot.

## Verificação rápida após reiniciar

```bash
uname -r
mokutil --sb-state
nvidia-smi
modinfo -F signer nvidia
vulkaninfo --summary
docker run --rm hello-world
mise doctor
systemctl --failed
```
