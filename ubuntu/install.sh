#!/usr/bin/env bash
# Instala o oh-my-bash com tema robbyrussell, todos os aliases, completions e
# plugins (menos starship, tmux-autoattach e zellij-autoattach) para o usuário
# atual e para o root. Faz backup de cada .bashrc antes de trocar.
set -euo pipefail

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STAMP="$(date +%Y%m%d%H%M%S)"

echo "==> Instalando dependências dos plugins (apt)"
sudo apt-get update -qq
sudo DEBIAN_FRONTEND=noninteractive apt-get install -y -qq \
  git curl direnv fasd fzf tmux virtualenvwrapper zoxide python3-argcomplete

# O plugin virtualenvwrapper procura o script no PATH.
sudo ln -sf /usr/share/virtualenvwrapper/virtualenvwrapper.sh /usr/local/bin/virtualenvwrapper.sh

# jump não está no apt: instala o .deb oficial do GitHub.
if ! command -v jump >/dev/null; then
  echo "==> Instalando jump"
  tmp="$(mktemp -d)"
  curl -fsSL -o "$tmp/jump.deb" \
    https://github.com/gsamokovarov/jump/releases/download/v0.69.0/jump_0.69.0_amd64.deb
  sudo apt-get install -y -qq "$tmp/jump.deb"
  rm -rf "$tmp"
fi

# setup <home> <comando para rodar como o dono dessa home>
setup() {
  local home="$1"; shift
  echo "==> Configurando $home"
  if "$@" test -d "$home/.oh-my-bash"; then
    "$@" git -C "$home/.oh-my-bash" pull -q
  else
    "$@" git clone -q --depth=1 https://github.com/ohmybash/oh-my-bash.git "$home/.oh-my-bash"
  fi
  if "$@" test -f "$home/.bashrc"; then
    "$@" cp "$home/.bashrc" "$home/.bashrc.bak-$STAMP"
  fi
  "$@" cp "$DIR/bashrc" "$home/.bashrc"
}

setup "$HOME" env
setup /root sudo

echo "==> Pronto. Abra um terminal novo ou rode: exec bash"
