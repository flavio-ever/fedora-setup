# PASSO 13 — Docker Engine

## Objetivo

Instalar Docker CE e Compose pelo repositório oficial da Docker.

## Comandos

```bash
sudo dnf remove docker docker-client docker-client-latest docker-common \
  docker-latest docker-latest-logrotate docker-logrotate docker-selinux \
  docker-engine-selinux docker-engine podman-docker

sudo dnf config-manager addrepo --from-repofile https://download.docker.com/linux/fedora/docker-ce.repo
sudo dnf install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
sudo systemctl enable --now docker
sudo usermod -aG docker "$USER"
```

Depois de adicionar o usuário ao grupo `docker`, encerre a sessão e faça login novamente, ou use `newgrp docker`, antes de testar `docker run`. Sem isso, o erro `permission denied` é esperado.

## Verificação

```bash
systemctl is-enabled docker
systemctl is-active docker
docker version
docker compose version
docker run --rm hello-world
```
