# PASSO 12 — mise

## Objetivo

Gerenciar versões de linguagens por projeto sem poluir o sistema com runtimes do DNF.

## O que não instalar pelo DNF

Não instale `nodejs`, `npm`, `bun`, `pnpm`, `yarn` ou versões alternativas do Python para este fluxo.

## Instalar mise

```bash
curl https://mise.run | sh
echo 'eval "$(~/.local/bin/mise activate bash)"' >> ~/.bashrc
exec bash
```

## Runtimes globais

```bash
mise use --global node@22
mise use --global bun@latest
mise use --global python@3.13
corepack enable
```

`npm`, `npx` e `corepack` vêm junto com o Node instalado pelo `mise`.

## Verificação

```bash
mise --version
mise doctor
node --version
npm --version
npx --version
corepack --version
bun --version
python --version
```

## Versões por projeto

```bash
mise use node@22
mise use bun@latest
mise use python@3.13
```
