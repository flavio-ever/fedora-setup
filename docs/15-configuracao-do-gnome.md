# PASSO 15 — Configuração do GNOME

## Objetivo

Configurar uma sessão GNOME consistente para trabalho e jogos.

## Sessão

Use GNOME com Wayland e confirme:

```bash
echo "$XDG_CURRENT_DESKTOP"
echo "$XDG_SESSION_TYPE"
```

A saída deve indicar `GNOME` e `wayland`.

## Tela e energia

- Em **Configurações → Monitores**, ajuste resolução, taxa de atualização e escala.
- Habilite VRR somente se o monitor suportar e não houver flicker.
- Evite suspensão automática durante downloads e jogos.
- Não mantenha o perfil de desempenho permanentemente sem necessidade.

```bash
powerprofilesctl list
powerprofilesctl get
```

## Personalização

Gerencie extensões com o Extension Manager do Flathub. Instale somente versões declaradas como compatíveis com a versão atual do GNOME Shell.

O visual reproduzível desta máquina está em [`customization/gnome`](../customization/gnome/README.md) e inclui:

- Blur my Shell;
- Dash to Panel como painel principal;
- Dash to Dock como alternativa, nunca ativo ao mesmo tempo;
- Reversal Blue Dark;
- Conky Gotham clássico transparente com SSD, RAM e CPU;
- Montserrat Light, branco `#F3F3F3` e destaque laranja `#FF8A32`.

O script de aplicação cria backup das configurações atuais antes de importar os presets. Depois de instalar uma extensão nova no Wayland, encerre e abra novamente a sessão para o GNOME Shell carregá-la.
