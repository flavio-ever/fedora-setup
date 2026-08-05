# PASSO 16 — Aliases

## Objetivo

Adicionar atalhos sem ocultar operações críticas.

## Criar `~/.bash_aliases`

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

## Verificação

```bash
type ll gpu dc gst
```
