# Personalização do GNOME

Arquivos reproduzíveis do visual usado nesta máquina.

## Visual

- esquema escuro do GNOME;
- ícones Reversal Blue Dark;
- fonte Montserrat Light no Conky;
- texto principal `#F3F3F3` e destaque laranja `#FF8A32`;
- Gotham clássico transparente no canto superior esquerdo;
- Blur my Shell com painel transparente;
- Dash to Panel inferior, preto translúcido, 90% de largura e 48 px de altura.

O preset alternativo `extensions/dash-to-dock.ini` permite voltar ao dock separado. Não mantenha Dash to Dock e Dash to Panel ativos simultaneamente.

## Dependências externas

Instale pelo Extension Manager:

- Blur my Shell;
- Dash to Panel 73 ou posterior para GNOME 50;
- Dash to Dock somente se escolher o preset alternativo.

O Reversal deve ser instalado a partir de <https://github.com/yeyushengfan258/Reversal-icon-theme> com `./install.sh -t blue`.

## Aplicação

Depois de instalar as extensões e o Reversal:

```bash
chmod +x customization/gnome/apply.sh
./customization/gnome/apply.sh
```

O script salva as configurações anteriores em `~/.config/gnome-customization-backup`, instala Conky e Montserrat, copia o Gotham e importa os presets. Configurações de monitor do Dash to Panel podem precisar ser refeitas pela interface da extensão quando o identificador do monitor for diferente.
