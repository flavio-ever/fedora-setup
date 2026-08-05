# PASSO 1 — BIOS e preparação

## Objetivo

Garantir UEFI, Secure Boot e TPM ativos antes da instalação.

## Configuração recomendada

- CSM Support: `Disabled`
- Secure Boot: `Enabled`
- Secure Boot Mode: `Standard`, quando disponível
- Intel Platform Trust Technology / PTT: `Enabled`
- Boot do pendrive: entrada iniciada por `UEFI:`

## Verificação

No Windows, use `msinfo32` e confirme UEFI e Inicialização Segura ativada.

No Fedora Live:

```bash
[ -d /sys/firmware/efi ] && echo "OK: boot UEFI" || echo "ERRO: boot Legacy/CSM"
mokutil --sb-state
```

## Saída esperada

```text
OK: boot UEFI
SecureBoot enabled
```
