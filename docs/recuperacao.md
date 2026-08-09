# Recuperação

## Recuperar estrutura de diretórios de um ext4 corrompido

Quando nomes e pastas são mais importantes que recuperar apenas o conteúdo, não
comece pelo PhotoRec: ele normalmente perde a estrutura. Preserve o disco
original e trabalhe em uma imagem.

### 1. Identifique o disco e verifique a saúde

```bash
lsblk -o NAME,PATH,SIZE,TYPE,FSTYPE,MOUNTPOINTS,MODEL,SERIAL
sudo smartctl --all /dev/sdX
```

Substitua `/dev/sdX` somente depois de conferir modelo, serial e tamanho. Não
monte o disco com escrita e não salve a imagem nele.

### 2. Crie uma imagem reiniciável com ddrescue

Reserve outro disco com espaço igual ou maior que o disco de origem:

```bash
mkdir -m 700 -p ~/recovery
sudo ddrescue --force --no-scrape \
  /dev/sdX ~/recovery/disco.img ~/recovery/disco.map
```

O arquivo `.map` permite interromper e retomar a cópia. Nunca inverta origem e
destino: um erro de dispositivo pode destruir os dados.

### 3. Procure a partição com TestDisk (somente na imagem)

```bash
testdisk /log ~/recovery/disco.img
```

Use `Analyse`/`Quick Search`, depois `P`/`List` para tentar listar os arquivos.
Não escolha opções que escrevam uma nova tabela no disco original.

### 4. Tente superblocos de backup do ext4

Se o TestDisk reconhecer ext4, mas não listar a raiz, `e2fsck -n` pode indicar
que uma cópia de superbloco existe. Faça apenas verificações sem escrita:

```bash
e2fsck -fn ~/recovery/disco.img
```

Com a imagem confirmada como ext4 e um número de superbloco de backup (por
exemplo, `32768`), liste a raiz ignorando checksums corrompidos:

```bash
debugfs -c -s 32768 -b 4096 \
  -R 'ls -l /' ~/recovery/disco.img
```

Se os nomes aparecerem, extraia a árvore para outro diretório:

```bash
mkdir -m 700 -p ~/recovery/ext4_recovered
debugfs -c -s 32768 -b 4096 \
  -R 'rdump / /home/$USER/recovery/ext4_recovered' \
  ~/recovery/disco.img
```

O modo `-c` é importante neste caso: ele permite leitura mesmo quando os
checksums dos bitmaps estão inconsistentes. A extração pode produzir avisos de
permissão/ownership; isso não altera a imagem e os arquivos ainda podem ser
copiados. Valide os arquivos recuperados antes de apagar a imagem.

### 5. Último recurso: PhotoRec

```bash
photorec /log ~/recovery/disco.img
```

Use `Whole` quando a tabela/ext4 estiver muito danificada. O PhotoRec recupera
assinaturas de arquivos, mas normalmente cria nomes genéricos e perde pastas;
use-o apenas quando a recuperação por metadados não funcionar.

## Enviar a recuperação para o Google Drive no Fedora

O cliente oficial de sincronização do Google Drive não está disponível para
Fedora. O `rclone` acessa o Drive pela API e permite retomar cópias:

```bash
sudo dnf install rclone
rclone config
```

No assistente, crie um remote novo (`n`), escolha `Google Drive` e conclua a
autorização no navegador. Confirme o remote antes de copiar:

```bash
rclone about gdrive:
rclone lsd gdrive:
```

Use `copy`, não `sync`, para um backup de recuperação. `copy` não apaga arquivos
que já estejam no destino:

```bash
rclone copy ~/recovery/ext4_recovered \
  gdrive:recuperacao-ext4 \
  --progress --transfers 4 --checkers 8
```

Para continuar depois de uma interrupção, execute o mesmo comando novamente.
Verifique o conteúdo remoto e mantenha a cópia local até confirmar o upload:

```bash
rclone check ~/recovery/ext4_recovered gdrive:recuperacao-ext4
```

Não apague a imagem ou os arquivos locais antes dessa verificação. Para dados
privados, considere configurar um remote `crypt` no rclone antes do upload.

### Sincronizar novamente depois

Para enviar arquivos novos ou modificados sem apagar nada do Drive, repita:

```bash
rclone copy /run/media/fever/dados/arquivos-recuperados \
  gdrive:recuperacao-ext4 \
  --progress
```

Antes de uma execução real, confira o que seria enviado:

```bash
rclone copy /run/media/fever/dados/arquivos-recuperados \
  gdrive:recuperacao-ext4 \
  --dry-run
```

Use `rclone check` para validar os hashes:

```bash
rclone check /run/media/fever/dados/arquivos-recuperados \
  gdrive:recuperacao-ext4 \
  --exclude '/.Trash-1000/**' \
  --one-way
```

Evite `rclone sync` em backups sem entender o efeito: ele pode apagar no Drive
arquivos que não existam mais na origem.

### Montagem fixa por UUID

O caminho `/run/media/$USER/dados` pode variar. Para um caminho fixo, obtenha o
UUID e crie um ponto de montagem:

```bash
sudo mkdir -p /mnt/dados
sudo blkid /dev/sda1
```

Adicione uma linha em `/etc/fstab`, substituindo o UUID pelo valor exibido:

```text
UUID=070d6fdb-b161-41cb-9f3b-8dc486fc4923 /mnt/dados ext4 defaults,nofail 0 2
```

Teste sem reiniciar:

```bash
sudo mount -a
findmnt /mnt/dados
```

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
