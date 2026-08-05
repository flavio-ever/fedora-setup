# PASSO 11 — VS Code oficial

## Objetivo

Instalar o VS Code pelo repositório RPM oficial da Microsoft.

## Comandos

```bash
sudo rpm --import https://packages.microsoft.com/keys/microsoft.asc

printf '%s\n' \
  '[code]' \
  'name=Visual Studio Code' \
  'baseurl=https://packages.microsoft.com/yumrepos/vscode' \
  'enabled=1' \
  'autorefresh=1' \
  'type=rpm-md' \
  'gpgcheck=1' \
  'gpgkey=https://packages.microsoft.com/keys/microsoft.asc' \
  | sudo tee /etc/yum.repos.d/vscode.repo >/dev/null

sudo dnf check-update || true
sudo dnf install code
```

## Verificação

```bash
code --version
rpm -q code
dnf repolist --enabled | grep -i code
```
