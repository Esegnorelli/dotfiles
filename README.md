# dotfiles

Tema **Solarized Dark** para [Omarchy](https://omarchy.org/), alinhado com a
[referência oficial do Solarized](https://ethanschoonover.com/solarized/), mais
a configuração de Neovim que o acompanha e um prompt/status line
[Powerline](https://powerline.readthedocs.io/en/master/) com ícones Nerd Font.

![Ghostty e Neovim com Solarized Dark no Omarchy](.github/screenshots/desktop.png)

<sub>Ghostty (JetBrainsMono Nerd Font) com a paleta ANSI do tema e Neovim com
[solarized.nvim](https://github.com/maxmx03/solarized.nvim), com o modo glass
(transparência) do Omarchy ligado.</sub>

## Conteúdo

| Caminho | O que faz |
|---|---|
| `omarchy/themes/solarized-dark/colors.toml` | Paleta do tema; o Omarchy gera dela as configs dos apps sem arquivo próprio (alacritty, btop, VS Code…) |
| `omarchy/themes/solarized-dark/ghostty.conf` | Ghostty: ANSI canônico do Solarized e cursor base1 |
| `omarchy/themes/solarized-dark/foot.ini` | foot: a mesma paleta do Ghostty |
| `omarchy/themes/solarized-dark/neovim.lua` | Neovim/LazyVim com `maxmx03/solarized.nvim` no mapeamento oficial do vim-colors-solarized, janelas flutuantes sólidas em base02 e status line no estilo Solarized do vim-airline |
| `omarchy/themes/solarized-dark/unlock.png` | Logo das telas de desbloqueio do disco (Plymouth), desligamento e login (SDDM) |
| `omarchy/themes/solarized-dark/backgrounds/` | Wallpapers CC0 (fontes em `CREDITS.md`) |
| `nvim/lua/plugins/all-themes.lua` | Instala o solarized.nvim para o hot-reload de tema do Omarchy |
| `powerline/config.json` | Powerline: esquema `solarized` em truecolor, tema `prompt` no bash |
| `powerline/themes/nerd.json` | Tema de nível superior do Powerline: separadores e ícones Nerd Font |
| `powerline/themes/shell/prompt.json` | Segmentos do prompt: pasta atual à esquerda; branch com  (U+E0A0) à direita, amarela quando há mudanças |
| `powerline/colorschemes/shell/solarized.json` | Pasta atual do prompt em azul do Solarized, com a pasta final em base3 negrito |
| `bash/powerline.bash` | Prompt com a pasta atual em Powerline azul e `-> ` (vermelho depois de um comando com erro), com a branch encostada na borda direita da mesma linha; tira o Starship que o Omarchy ativa |
| `tmux/tmux.conf` | tmux do Omarchy com a status line do Powerline |
| `nvim/lua/plugins/lualine-powerline.lua` | Separadores e símbolos Powerline no lualine do LazyVim; branch no lado direito |

## Paleta

| Papel | Solarized | Hex |
|---|---|---|
| Fundo | base03 | `#002b36` |
| Fundo de realce, seleção, ANSI 0 | base02 | `#073642` |
| Comentários, ANSI 8 | base01 | `#586e75` |
| Texto | base0 | `#839496` |
| Texto em destaque, texto selecionado, cursor | base1 | `#93a1a1` |
| ANSI 7 | base2 | `#eee8d5` |
| ANSI 15 | base3 | `#fdf6e3` |
| Acento | blue | `#268bd2` |

Diferenças em relação ao Solarized clássico, ambas de propósito:

- **ANSI 8 é base01** e não base03: base03 é a própria cor do fundo e deixa
  invisível o texto "dim".
- **Brights mantêm as cores** (o clássico transforma quase todos em cinzas),
  com o laranja (9) e o violeta (13) do Solarized.

### Neovim

O solarized.nvim muda papéis do Solarized e cria tons fora da paleta
(`#002731` e misturas). O `neovim.lua` do tema volta ao mapeamento do
vim-colors-solarized oficial: constantes e strings cyan, identificadores azul,
instruções verde, preprocessador laranja, tipos amarelo, especiais vermelho,
TODO magenta, comentários base01 em itálico. Erros de ortografia ficam com
sublinhado ondulado (vermelho, violeta, cyan, amarelo). O editor continua
transparente como no glass do Omarchy; linha de comando, menus e janelas
flutuantes usam base02 sólido.

## Tela de desbloqueio e desligamento

![Tela de desbloqueio do disco em Solarized Dark](omarchy/themes/solarized-dark/preview-unlock.png)

A mesma arte aparece ao pedir a senha do disco no boot, ao desligar e ao
reiniciar; o login (SDDM) usa o mesmo fundo e logo.

## Powerline

![Prompt do bash, status do tmux e Neovim com Powerline em Solarized Dark](.github/screenshots/powerline.png)

- **bash**: pasta atual em Powerline azul (até três níveis), prompt `-> `
  (vermelho quando o último comando falha) e a branch git encostada na borda
  direita da mesma linha, amarela quando há mudanças.
- **tmux** (barra no topo): sessão, janelas, uptime, carga, data, hora e host.
- **Neovim**: status line do lualine com branch à direita, as cores do tema
  Solarized do vim-airline (modo em base1/amarelo/magenta/vermelho/violeta,
  branch sobre base00, arquivo sobre base02). O binding de Vim do Powerline
  2.8.4 não roda no Neovim 0.12: chama `.decode()` na `str` que o pynvim
  devolve.

Todos os símbolos do Powerline estão em uso:

| Glifo | Código | Onde |
|---|---|---|
|   | U+E0B0, U+E0B2 | Separadores entre segmentos de cores diferentes |
|   | U+E0B1, U+E0B3 | Separadores entre segmentos da mesma cor |
|  | U+E0A0 | Branch git (bash, Neovim) |
|  | U+E0A1 | Linha atual/total (Neovim) |
|  | U+E0A3 | Coluna (Neovim) |
|  | U+E0A2 | Arquivo somente leitura (Neovim); host no tmux |

Eles e os demais ícones vêm da JetBrainsMono Nerd Font, sem `powerline-fonts`.
O esquema usa os hex do Solarized (`term_truecolor`): os índices de 256 cores
do esquema seguem o Solarized clássico e mostrariam verde no lugar de base01
com a paleta ANSI deste tema.

## Instalação

O repositório espelha `~/.config`. Em outra máquina com Omarchy:

```bash
git clone https://github.com/Esegnorelli/dotfiles /tmp/dotfiles
cp -r /tmp/dotfiles/omarchy/themes/solarized-dark ~/.config/omarchy/themes/
cp /tmp/dotfiles/nvim/lua/plugins/{all-themes,lualine-powerline}.lua ~/.config/nvim/lua/plugins/
cp -r /tmp/dotfiles/{powerline,bash} ~/.config/
cp /tmp/dotfiles/tmux/tmux.conf ~/.config/tmux/

omarchy pkg add powerline
echo '[[ -r ~/.config/bash/powerline.bash ]] && source ~/.config/bash/powerline.bash' >> ~/.bashrc

omarchy theme set solarized-dark
omarchy plymouth set by theme solarized-dark   # boot/desligamento/login; pede sudo
```

Não clone o repositório nem crie um `.git` **dentro** de
`~/.config/omarchy/themes/solarized-dark`: o Omarchy trata um tema com `.git`
como instalado de terceiros e ignora `ghostty.conf`, `foot.ini` e `neovim.lua`.

Terminais foot já abertos só pegam a paleta deste tema depois de reabertos; o
Ghostty recarrega sozinho.

## Ubuntu: oh-my-bash

A pasta `ubuntu/` instala o [oh-my-bash](https://github.com/ohmybash/oh-my-bash)
com o tema `robbyrussell` para o seu usuário e para o root.

| Caminho | O que faz |
|---|---|
| `ubuntu/bashrc` | `.bashrc` do oh-my-bash: tema `robbyrussell`, todos os aliases e completions, e todos os plugins menos `starship` (troca o prompt), `tmux-autoattach` e `zellij-autoattach` (abrem todo terminal dentro do multiplexador) |
| `ubuntu/install.sh` | Instala as dependências dos plugins, clona o oh-my-bash em `~` e em `/root` e copia o `bashrc` para os dois, com backup do `.bashrc` antigo |

```bash
git clone https://github.com/Esegnorelli/dotfiles ~/dotfiles
~/dotfiles/ubuntu/install.sh
exec bash
```

O script pede sudo. Ele instala pelo apt `direnv`, `fasd`, `fzf`, `tmux`,
`virtualenvwrapper`, `zoxide` e `python3-argcomplete`, e o `jump` pelo `.deb`
oficial do GitHub. Sem eles, cada terminal novo avisa que o plugin não achou o
programa.

## Créditos

- [Solarized](https://ethanschoonover.com/solarized/), de Ethan Schoonover
- [solarized.nvim](https://github.com/maxmx03/solarized.nvim), de maxmx03
- [Powerline](https://github.com/powerline/powerline)
- Wallpapers: ver [`CREDITS.md`](omarchy/themes/solarized-dark/CREDITS.md)
