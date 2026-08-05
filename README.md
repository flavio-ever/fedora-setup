# Fedora Workstation Setup

Guia de referência para instalar, configurar, verificar e manter uma máquina Fedora Workstation com GNOME voltada a desenvolvimento e jogos.

## Máquina-alvo

- CPU: Intel Core i9-9900K
- GPU: NVIDIA GeForce RTX 2080 Super
- Placa-mãe: Gigabyte Z390 Aorus
- Firmware: UEFI, CSM desativado, TPM/PTT e Secure Boot ativados
- Sessão gráfica: GNOME em Wayland
- Distribuição: Fedora Workstation 44 ou versão estável atualmente suportada

> Este guia usa verificações entre etapas. Não avance quando a verificação de uma etapa falhar.

## Princípios do guia

- Pacotes de sistema, drivers, Docker, Chrome e VS Code: RPM.
- Aplicativos gráficos isolados: Flatpak, quando fizer sentido.
- Node.js, Bun e versões adicionais do Python: `mise`.
- Não instalar Node.js, npm, pnpm, Yarn ou Bun pelo DNF quando o `mise` for o gerenciador de versões.
- Secure Boot permanece ativado.
- O módulo NVIDIA precisa ser assinado por uma chave MOK cadastrada na UEFI.
- Após atualizações de kernel, aguarde o `akmods` terminar antes de reiniciar.

## Índice

1. [BIOS e preparação](docs/01-bios-e-preparacao.md)
2. [Instalação do Fedora Workstation](docs/02-instalacao-do-fedora-workstation.md)
3. [Primeira atualização](docs/03-primeira-atualizacao.md)
4. [RPM Fusion](docs/04-rpm-fusion.md)
5. [NVIDIA com Secure Boot e MOK](docs/05-nvidia.md)
6. [Codecs e aceleração multimídia](docs/06-codecs.md)
7. [Flatpak e Flathub](docs/07-flatpak-e-flathub.md)
8. [Ferramentas básicas](docs/08-ferramentas-basicas.md)
9. [Git e SSH para GitHub](docs/09-git-e-ssh-para-github.md)
10. [Chrome oficial](docs/10-chrome-oficial.md)
11. [VS Code oficial](docs/11-vs-code-oficial.md)
12. [mise, Node, Bun e Python](docs/12-mise.md)
13. [Docker Engine](docs/13-docker.md)
14. [Steam, Proton e jogos](docs/14-steam-proton-e-jogos.md)
15. [Configuração do GNOME](docs/15-configuracao-do-gnome.md)
16. [Aliases](docs/16-aliases.md)
17. [Atualização e manutenção](docs/17-atualizacao-e-manutencao.md)
18. [Checklist final](docs/checklist-final.md)
19. [Recuperação](docs/recuperacao.md)
20. [Matriz de instalação](docs/matriz-de-instalacao.md)
21. [Fontes oficiais](docs/fontes-oficiais.md)

## Personalização reproduzível

Os presets, cores, ícones, extensões e arquivos do Conky usados no desktop estão em [customization/gnome](customization/gnome/README.md).

Os passos detalhados agora ficam em arquivos separados dentro de `docs/` para facilitar manutenção.

<!--
---

# PASSO 1 — BIOS e preparação

## Objetivo

Garantir que o Fedora seja instalado em UEFI e que Secure Boot, TPM e a configuração PCIe estejam corretos antes de alterar o disco.

## Por que esse passo existe

Uma instalação iniciada em modo Legacy/CSM não deve ser convertida depois para UEFI. Além disso, o Secure Boot precisa estar ligado desde o começo para validarmos corretamente o fluxo de assinatura da NVIDIA.

## Configuração recomendada na Gigabyte Z390 Aorus

- CSM Support: `Disabled`
- Secure Boot: `Enabled`
- Secure Boot Mode: `Standard`, quando disponível
- Intel Platform Trust Technology / PTT: `Enabled`
- Storage/SATA: não alterar sem necessidade
- GPU no primeiro slot PCIe x16 físico
- Boot do pendrive: escolher a entrada iniciada por `UEFI:`

Se o Secure Boot estiver em `Custom` devido a tentativas anteriores, restaure as chaves de fábrica e selecione `Standard`. Não apague chaves do Windows sem necessidade.

## Verificação no sistema existente

No Windows, execute `msinfo32` e confirme:

- Modo da BIOS: UEFI
- Estado da Inicialização Segura: Ativado

No Fedora Live, execute:

```bash
[ -d /sys/firmware/efi ] && echo "OK: boot UEFI" || echo "ERRO: boot Legacy/CSM"
mokutil --sb-state
```

## Saída esperada

```text
OK: boot UEFI
SecureBoot enabled
```

## Problemas comuns

Use uma imagem oficial do Fedora Workstation. Não desative permanentemente o Secure Boot para contornar uma imagem modificada.

---

# PASSO 2 — Instalação do Fedora Workstation
A instalação deve compartilhar com segurança a máquina com outros sistemas e preservar a ESP quando já existir um Windows instalado.

## Procedimento

1. Baixe a imagem oficial Fedora Workstation em <https://fedoraproject.org/workstation/download/>.
2. Grave a imagem com Fedora Media Writer.
3. Inicie o pendrive pela entrada UEFI.
4. Escolha idioma e teclado.
5. Selecione o SSD de destino com atenção.
6. Use particionamento automático quando todo o disco for dedicado ao Fedora.
7. Em dual boot, use espaço não alocado criado previamente no Windows ou no GParted.
8. Não formate a partição EFI existente do Windows.
9. Use Btrfs, padrão do Fedora, salvo necessidade específica.

## Verificação após o primeiro boot

```bash
cat /etc/fedora-release
findmnt /
findmnt /boot/efi
[ -d /sys/firmware/efi ] && echo "OK: UEFI" || echo "ERRO: Legacy"
mokutil --sb-state
```

## Saída esperada

- Fedora Linux 44 ou versão estável atual.
- `/` em Btrfs.
- `/boot/efi` montado como FAT.
- UEFI detectado.
- Secure Boot ativado.

Não avance se `/boot/efi` não estiver montado ou se o sistema estiver em Legacy.

---

# PASSO 3 — Primeira atualização

## Objetivo

Atualizar kernel, firmware, bibliotecas e KDE antes de adicionar repositórios externos.

## Por que esse passo existe

O módulo NVIDIA será compilado especificamente para o kernel instalado. Começar por um sistema parcialmente atualizado aumenta a chance de compilar para um kernel e iniciar outro.

## Comandos

```bash
sudo dnf upgrade --refresh
sudo fwupdmgr refresh --force
sudo fwupdmgr get-updates
```

Instale firmware somente quando houver atualização compatível:

```bash
sudo fwupdmgr update
```

Reinicie:

```bash
systemctl reboot
```

## Verificação

```bash
cat /etc/fedora-release
uname -r
sudo dnf check-upgrade
systemctl --failed
```

## Saída esperada

- Fedora e kernel atualizados.
- `dnf check-upgrade` sem atualizações importantes pendentes.
- Nenhuma unidade essencial em estado `failed`.

O `dnf check-upgrade` pode retornar código 100 quando há atualizações; isso não é erro.

---

# PASSO 4 — RPM Fusion

## Objetivo

Habilitar os repositórios Free e Nonfree do RPM Fusion.

## Por que esse passo existe

O Fedora não distribui diretamente alguns codecs e o driver proprietário NVIDIA. O RPM Fusion fornece esses pacotes de forma integrada ao DNF e ao ciclo de atualização do Fedora.

## Comandos

```bash
sudo dnf install \
  https://download1.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm \
  https://download1.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm

sudo dnf upgrade --refresh
```

## Verificação

```bash
dnf repolist --enabled | grep -E 'rpmfusion-(free|nonfree)'
rpm -q rpmfusion-free-release rpmfusion-nonfree-release
```

## Saída esperada

Os repositórios `rpmfusion-free` e `rpmfusion-nonfree` devem aparecer habilitados, e ambos os pacotes devem ter versão instalada.

---

# PASSO 5 — NVIDIA com Secure Boot e MOK

## Objetivo

Instalar o driver proprietário NVIDIA, gerar uma chave de assinatura, cadastrá-la via MOK e garantir que os módulos sejam assinados após futuras atualizações de kernel.

## Por que esse passo existe

Com Secure Boot ativado, o kernel se recusa a carregar módulos não confiáveis. O `akmod-nvidia` compila o módulo para cada kernel; a chave MOK faz com que o módulo compilado localmente seja reconhecido pela UEFI e pelo kernel.

## 5.1 Confirmar pré-requisitos

```bash
mokutil --sb-state
lspci -nnk | grep -A3 -E 'VGA|3D'
uname -r
```

### Saída esperada

- `SecureBoot enabled`
- RTX 2080 Super detectada
- Kernel atual exibido

## 5.2 Instalar ferramentas de compilação e assinatura

```bash
sudo dnf install akmods mokutil openssl kernel-devel kernel-headers
```

### Verificação

```bash
rpm -q akmods mokutil openssl kernel-devel kernel-headers
rpm -q kernel-devel-$(uname -r)
```

O segundo comando precisa encontrar exatamente o pacote correspondente ao kernel em execução. Caso não encontre, atualize, reinicie no kernel novo e verifique novamente.

## 5.3 Gerar a chave do akmods

```bash
sudo kmodgenca -a
```

### Verificação

```bash
sudo test -f /etc/pki/akmods/certs/public_key.der \
  && echo "OK: certificado MOK encontrado" \
  || echo "ERRO: certificado ausente"

sudo openssl x509 -inform DER \
  -in /etc/pki/akmods/certs/public_key.der \
  -noout -subject -issuer -fingerprint
```

## 5.4 Importar a chave no MOK

```bash
sudo mokutil --import /etc/pki/akmods/certs/public_key.der
```

Defina uma senha temporária. Ela será usada apenas na tela azul MOK Manager durante o próximo boot.

### Verificação antes de reiniciar

```bash
mokutil --list-new
```

A chave deve aparecer como pendente.

## 5.5 Concluir o cadastro na UEFI

Reinicie:

```bash
systemctl reboot
```

Na tela azul:

1. `Enroll MOK`
2. `Continue`
3. `Yes`
4. Digite a senha temporária
5. Reinicie

### Verificação após voltar ao Fedora

```bash
mokutil --sb-state
mokutil --list-enrolled | grep -i -A2 -B2 akmods
```

Se o texto `akmods` não aparecer, examine toda a lista:

```bash
mokutil --list-enrolled | less
```

## 5.6 Instalar o driver NVIDIA

```bash
sudo dnf install akmod-nvidia xorg-x11-drv-nvidia-cuda
```

Não reinicie imediatamente. Aguarde a compilação.

```bash
sudo akmods --force
sudo dracut --force
```

### Verificação antes de reiniciar

```bash
modinfo -F version nvidia
modinfo -F signer nvidia
sudo akmods --status
```

### Saída esperada

- Uma versão NVIDIA válida.
- O campo `signer` com a identidade da chave local.
- O módulo do kernel atual concluído pelo akmods.

Somente agora reinicie:

```bash
systemctl reboot
```

## 5.7 Verificação definitiva

```bash
nvidia-smi
lsmod | grep '^nvidia'
modinfo -F signer nvidia
mokutil --sb-state
lspci -nnk | grep -A3 -E 'VGA|3D'
```

### Saída esperada

- `nvidia-smi` mostra a RTX 2080 Super e a versão do driver.
- Módulos `nvidia`, `nvidia_modeset`, `nvidia_drm` e possivelmente `nvidia_uvm` carregados.
- Assinante do módulo preenchido.
- Secure Boot continua ativado.
- `Kernel driver in use: nvidia`.

## Problemas comuns

### `nvidia-smi` diz que não consegue se comunicar com o driver

```bash
journalctl -b -k | grep -iE 'nvidia|secure|module|verification'
modinfo -F signer nvidia
sudo akmods --force
sudo dracut --force
```

Não desative o Secure Boot como primeira solução. Confirme primeiro se a chave está cadastrada e se o módulo está assinado.

### O módulo está sem assinante

```bash
sudo kmodgenca -a
sudo mokutil --import /etc/pki/akmods/certs/public_key.der
```

Cadastre a chave, reinicie e reconstrua:

```bash
sudo akmods --force --rebuild
sudo dracut --force
```

### Kernel atualizado, mas o módulo ainda não foi compilado

```bash
sudo akmods --force
sudo akmods --status
```

Aguarde terminar antes de reiniciar.

---

# PASSO 6 — Codecs e aceleração multimídia

## Objetivo

Adicionar codecs amplamente usados e suporte multimídia que não vem completo no Fedora padrão.

## Comandos

```bash
sudo dnf swap ffmpeg-free ffmpeg --allowerasing
sudo dnf group install multimedia
sudo dnf install libva-utils vdpauinfo
```

Em caso de grupo inexistente na versão atual, liste os grupos disponíveis:

```bash
dnf group list --hidden | grep -i multimedia
```

## Verificação

```bash
ffmpeg -version
vainfo
vdpauinfo
```

`vainfo` pode depender do navegador, sessão e camada de compatibilidade; a verificação indispensável para jogos continua sendo `nvidia-smi` e Vulkan.

---

# PASSO 7 — Flatpak e Flathub

## Objetivo

Instalar aplicativos gráficos isolados sem misturar runtimes de desenvolvimento ao sistema.

## Comandos

```bash
sudo dnf install flatpak
flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
```

## Verificação

```bash
flatpak --version
flatpak remotes
```

## Sugestões via Flatpak

```bash
flatpak install flathub com.discordapp.Discord
flatpak install flathub com.spotify.Client
flatpak install flathub md.obsidian.Obsidian
flatpak install flathub com.heroicgameslauncher.hgl
flatpak install flathub com.usebottles.bottles
flatpak install flathub net.davidotek.pupgui2
```

Não instale VS Code por Flatpak neste fluxo, pois a versão RPM integra melhor terminal, Docker, SSH, extensões e toolchains do host.

---

# PASSO 8 — Ferramentas básicas

## Objetivo

Instalar utilitários úteis para desenvolvimento, diagnóstico e uso diário.

## Comandos

```bash
sudo dnf install \
  git git-lfs curl wget jq ripgrep fd-find fzf bat eza \
  unzip zip tar p7zip p7zip-plugins tree htop btop fastfetch \
  make gcc gcc-c++ openssl-devel pkgconf-pkg-config \
  ShellCheck wl-clipboard xclip vulkan-tools
```

## Verificação

```bash
git --version
curl --version | head -n1
rg --version | head -n1
fzf --version
fastfetch --version
vulkaninfo --summary
```

---

# PASSO 9 — Git e SSH para GitHub

## Objetivo

Configurar identidade do Git e autenticação SSH segura.

## Configuração do Git

Substitua os valores:

```bash
git config --global user.name "SEU NOME"
git config --global user.email "SEU_EMAIL_DO_GITHUB"
git config --global init.defaultBranch main
git config --global pull.rebase false
git config --global fetch.prune true
git config --global core.autocrlf input
git lfs install
```

## Verificação

```bash
git config --global --list
git lfs env | head
```

## Criar chave SSH

```bash
mkdir -p ~/.ssh
chmod 700 ~/.ssh
ssh-keygen -t ed25519 -C "SEU_EMAIL_DO_GITHUB"
```

Aceite o caminho padrão `~/.ssh/id_ed25519` e use uma passphrase.

## Corrigir permissões

```bash
chmod 700 ~/.ssh
chmod 600 ~/.ssh/id_ed25519
chmod 644 ~/.ssh/id_ed25519.pub
```

## Iniciar agente e carregar chave

```bash
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519
```

## Copiar chave pública

```bash
wl-copy < ~/.ssh/id_ed25519.pub
```

Cadastre em GitHub → Settings → SSH and GPG keys.

## Verificação

```bash
ssh-add -l
ssh -T git@github.com
```

Na primeira conexão, confirme a fingerprint oficial exibida pelo GitHub antes de aceitar.

### Saída esperada

```text
Hi flavio-ever! You've successfully authenticated, but GitHub does not provide shell access.
```

### Recuperar uma chave copiada de outro sistema

Nunca deixe a chave privada com permissão `0644`:

```bash
chmod 700 ~/.ssh
chmod 600 ~/.ssh/id_ed25519
chmod 644 ~/.ssh/id_ed25519.pub
```

---

# PASSO 10 — Chrome oficial

## Objetivo

Instalar o pacote RPM oficial, que adiciona o repositório do Google para atualizações futuras.

## Comandos

```bash
cd ~/Downloads
curl -LO https://dl.google.com/linux/direct/google-chrome-stable_current_x86_64.rpm
sudo dnf install ./google-chrome-stable_current_x86_64.rpm
```

## Verificação

```bash
google-chrome-stable --version
rpm -q google-chrome-stable
dnf repolist --enabled | grep -i google
```

---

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

## Extensões iniciais opcionais

```bash
code --install-extension dbaeumer.vscode-eslint
code --install-extension esbenp.prettier-vscode
code --install-extension ms-azuretools.vscode-docker
code --install-extension ms-vscode-remote.remote-containers
code --install-extension eamodio.gitlens
```

Verifique:

```bash
code --list-extensions
```

---

# PASSO 12 — mise, Node, Bun e Python

## Objetivo

Gerenciar versões de linguagens por projeto sem poluir o sistema com runtimes fixos do DNF.

## O que não instalar pelo DNF

Não instale para este fluxo:

```text
nodejs
npm
bun
pnpm
yarn
versões alternativas do Python
```

O Python do sistema pertence ao Fedora; não o remova nem tente substituí-lo.

## Instalar mise

```bash
curl https://mise.run | sh
```

Ativar no Bash:

```bash
echo 'eval "$(~/.local/bin/mise activate bash)"' >> ~/.bashrc
exec bash
```

Para Zsh, use `mise activate zsh` em `~/.zshrc`.

## Verificação

```bash
mise --version
mise doctor
```

## Instalar runtimes globais

```bash
mise use --global node@lts
mise use --global bun@latest
mise use --global python@latest
```

Habilitar Corepack fornecido pelo Node:

```bash
corepack enable
```

## Verificação

```bash
mise current
node --version
npm --version
corepack --version
bun --version
python --version
which node bun python
```

Os caminhos devem apontar para diretórios gerenciados pelo `mise`, não para `/usr/bin/node`.

## Versões por projeto

Dentro do projeto:

```bash
mise use node@22
mise use bun@latest
mise use python@3.13
```

Isso cria ou atualiza o arquivo de configuração do projeto.

---

# PASSO 13 — Docker Engine

## Objetivo

Instalar Docker CE e Compose pelo repositório oficial da Docker.

## Por que RPM e não Flatpak

Docker é serviço de sistema, integra-se ao kernel, redes, volumes, grupos e ferramentas do host. Flatpak não é o modelo adequado.

## Comandos

Remova pacotes conflitantes somente se estiverem instalados:

```bash
sudo dnf remove docker docker-client docker-client-latest docker-common \
  docker-latest docker-latest-logrotate docker-logrotate docker-selinux \
  docker-engine-selinux docker-engine podman-docker
```

Adicionar repositório:

```bash
sudo dnf config-manager addrepo --from-repofile https://download.docker.com/linux/fedora/docker-ce.repo
```

Instalar:

```bash
sudo dnf install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
```

Ativar:

```bash
sudo systemctl enable --now docker
```

Adicionar usuário ao grupo:

```bash
sudo usermod -aG docker "$USER"
```

Faça logout completo da sessão e entre novamente, ou reinicie.

## Verificação

```bash
systemctl is-enabled docker
systemctl is-active docker
docker version
docker compose version
docker run --rm hello-world
docker run --rm hello-world
```

O segundo `docker run` após novo login deve funcionar sem `sudo`.

## Observação de segurança

Participar do grupo `docker` concede privilégios equivalentes a root por meio do daemon. Não adicione usuários não confiáveis.

---

# PASSO 14 — Steam, Proton e jogos

## Objetivo

Instalar Steam, bibliotecas gráficas de 32 bits e ferramentas de diagnóstico para jogos.

## Comandos

```bash
sudo dnf install steam gamemode mangohud goverlay
```

Instale bibliotecas NVIDIA de 32 bits caso não tenham vindo como dependência:

```bash
sudo dnf install xorg-x11-drv-nvidia-libs.i686
```

## Verificação gráfica

```bash
nvidia-smi
vulkaninfo --summary
gamemoded -t
mangohud --dlsym glxgears
```

Feche a janela do `glxgears` após confirmar o overlay.

## Configurar Steam Play

Steam → Settings → Compatibility:

- Enable Steam Play for supported titles
- Enable Steam Play for all other titles
- Comece com Proton Experimental ou a versão estável sugerida pela Steam

Use Proton-GE somente quando um jogo exigir. Para instalar via interface:

```bash
flatpak run net.davidotek.pupgui2
```

## Opções de inicialização úteis

GameMode:

```text
gamemoderun %command%
```

MangoHud + GameMode:

```text
mangohud gamemoderun %command%
```

## Verificação dentro da Steam

- Steam abre normalmente.
- A RTX 2080 Super aparece em Help → System Information.
- Vulkan não apresenta erro.
- Um jogo nativo ou Proton inicia.
- MangoHud mostra a GPU NVIDIA.

---

# PASSO 15 — Configuração do GNOME

## Objetivo

Configurar uma sessão consistente para trabalho e jogos sem ajustes arriscados.

## Recomendações

### Wayland

Use GNOME (Wayland), padrão atual. Verifique:

```bash
echo "$XDG_SESSION_TYPE"
```

Saída esperada:

```text
wayland
```

### Tela

Configurações → Monitores:

- Resolução nativa
- Taxa de atualização máxima estável
- Escala por monitor
- VRR/Adaptive Sync: habilite apenas se o monitor suportar e não houver flicker

### Energia

Para desktop:

- Evitar suspensão automática durante downloads e jogos.
- Permitir desligar a tela após período razoável.
- Não forçar perfil de desempenho permanentemente sem necessidade.

Verifique os perfis disponíveis:

```bash
powerprofilesctl list
powerprofilesctl get
```

### Dolphin e terminal

- Mostrar arquivos ocultos: `Alt+.`
- Abrir terminal no diretório atual: `Shift+F4`
- Habilitar painel de informações e pré-visualizações conforme preferência

### KDE Connect

```bash
sudo dnf install kde-connect
```

Verificação:

```bash
rpm -q kde-connect
```

---

# PASSO 16 — Aliases

## Objetivo

Adicionar atalhos sem ocultar operações críticas.

Crie `~/.bash_aliases`:

```bash
cat > ~/.bash_aliases <<'EOF'
alias ll='eza -lah --group-directories-first'
alias la='eza -a'
alias tree='eza --tree'
alias cat='bat'
alias grep='grep --color=auto'
alias update='sudo dnf upgrade --refresh && flatpak update'
alias dps='docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"'
alias dc='docker compose'
alias gst='git status --short --branch'
alias gl='git log --oneline --graph --decorate -20'
alias ports='ss -tulpn'
alias gpu='nvidia-smi'
EOF
```

Carregue no Bash:

```bash
grep -q 'bash_aliases' ~/.bashrc || cat >> ~/.bashrc <<'EOF'

if [ -f ~/.bash_aliases ]; then
  . ~/.bash_aliases
fi
EOF

source ~/.bashrc
```

## Verificação

```bash
type ll gpu dc gst
```

---

# PASSO 17 — Atualização e manutenção

## Atualização normal

```bash
sudo dnf upgrade --refresh
flatpak update
mise upgrade
```

## Regra crítica para NVIDIA

Após uma atualização que instalar kernel ou driver NVIDIA, não reinicie às cegas. Execute:

```bash
sudo akmods --force
sudo akmods --status
```

Verifique se existe módulo para o kernel que será iniciado:

```bash
rpm -q kernel-core
find /usr/lib/modules -path '*/extra/nvidia*' -o -path '*/extra/*nvidia*'
```

Depois:

```bash
sudo dracut --force
systemctl reboot
```

## Verificação rápida após reiniciar

```bash
uname -r
mokutil --sb-state
nvidia-smi
modinfo -F signer nvidia
vulkaninfo --summary
docker run --rm hello-world
mise doctor
flatpak update --appstream
systemctl --failed
```

## Limpeza segura

```bash
sudo dnf autoremove
sudo dnf clean packages
flatpak uninstall --unused
journalctl --disk-usage
```

Não apague manualmente kernels, módulos ou arquivos em `/usr/lib/modules`.

---

# Checklist final

## Firmware e sistema

- [ ] Boot em UEFI
- [ ] CSM desativado
- [ ] Secure Boot ativado
- [ ] TPM/PTT ativado
- [ ] Fedora atualizado
- [ ] `/boot/efi` montado

## NVIDIA

- [ ] RTX 2080 Super detectada
- [ ] MOK cadastrada
- [ ] `modinfo -F signer nvidia` mostra assinante
- [ ] `nvidia-smi` funciona
- [ ] Vulkan funciona
- [ ] Bibliotecas de 32 bits instaladas

## Desenvolvimento

- [ ] Git configurado
- [ ] SSH para GitHub funciona
- [ ] Chrome oficial instalado
- [ ] VS Code oficial instalado
- [ ] mise saudável
- [ ] Node LTS funciona
- [ ] Bun funciona
- [ ] Python gerenciado pelo mise funciona
- [ ] Docker e Compose funcionam sem sudo

## Jogos

- [ ] Steam abre
- [ ] Steam Play habilitado
- [ ] Proton Experimental disponível
- [ ] GameMode passa no teste
- [ ] MangoHud funciona
- [ ] Jogo Proton inicia usando a NVIDIA

## Comando de auditoria

```bash
bash scripts/verify.sh
```

---

# Recuperação

## Tela preta após atualização

1. No GRUB, inicie o kernel anterior.
2. Entre no sistema e execute:

```bash
sudo akmods --force --rebuild
sudo dracut --force
sudo akmods --status
```

3. Confirme assinatura:

```bash
modinfo -F signer nvidia
```

4. Reinicie.

## Secure Boot bloqueou a NVIDIA

```bash
mokutil --sb-state
mokutil --list-enrolled | less
modinfo -F signer nvidia
journalctl -b -k | grep -iE 'verification|secure|nvidia|lockdown'
```

Se a chave não estiver cadastrada:

```bash
sudo mokutil --import /etc/pki/akmods/certs/public_key.der
systemctl reboot
```

Conclua o cadastro no MOK Manager e reconstrua o módulo.

## Chave SSH rejeitada por permissões

```bash
chmod 700 ~/.ssh
chmod 600 ~/.ssh/id_ed25519
chmod 644 ~/.ssh/id_ed25519.pub
ssh -T git@github.com
```

## Docker sem permissão

```bash
id | grep docker
getent group docker
```

Se o usuário está no grupo mas a sessão ainda não reconhece, faça logout completo e login novamente.

## mise não aparece no terminal

```bash
~/.local/bin/mise --version
grep -n 'mise activate' ~/.bashrc
```

Adicione novamente:

```bash
echo 'eval "$(~/.local/bin/mise activate bash)"' >> ~/.bashrc
exec bash
```

---

# Matriz de instalação

| Componente | Método | Motivo |
|---|---|---|
| Driver NVIDIA | RPM Fusion / akmods | Integração com kernel e Secure Boot |
| Codecs | RPM Fusion | Integração com bibliotecas do sistema |
| Docker | RPM oficial Docker | Serviço e plugins oficiais |
| Git | Fedora RPM | Ferramenta de sistema estável |
| Chrome | RPM oficial Google | Atualizações pelo repositório oficial |
| VS Code | RPM oficial Microsoft | Integração com host e toolchains |
| Node/Bun/Python adicional | mise | Versões por projeto |
| Steam | RPM Fusion | Integração gráfica e bibliotecas de 32 bits |
| Discord/Spotify/Obsidian | Flatpak | Isolamento e atualização simples |
| Heroic/Bottles/ProtonUp-Qt | Flatpak | Aplicativos gráficos autocontidos |

# Fontes oficiais principais

- Fedora Docs
- RPM Fusion Howtos
- Docker Docs para Fedora
- Documentação oficial do Visual Studio Code para Linux
- Página oficial do Google Chrome para Linux
- Documentação do mise
- GitHub Docs para SSH

As versões e nomes de pacotes podem mudar. Antes de uma reinstalação futura, valide especialmente os capítulos de NVIDIA, Docker e codecs contra a documentação oficial atual.
-->
