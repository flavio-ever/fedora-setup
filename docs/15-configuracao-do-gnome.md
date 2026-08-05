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

Gerencie extensões com o Extension Manager do Flathub. Instale somente versões declaradas como compatíveis com a versão atual do GNOME Shell. Para o visual documentado neste computador, são usados Dash to Dock, Blur my Shell, Conky Gotham e o tema de ícones Reversal.
