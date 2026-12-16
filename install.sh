#!/bin/sh
# Bootstrap a fresh machine from this repo. No SSH key or GitHub login needed:
# the repo is cloned anonymously over HTTPS.
#
#   curl -fsSL https://raw.githubusercontent.com/dcorrea777/dotfiles/main/install.sh | sh
#   curl -fsSL https://raw.githubusercontent.com/dcorrea777/dotfiles/main/install.sh | sh -s -- --dry-run
#
# Any argument is passed to `mise bootstrap`. Override with env vars:
#   DOTFILES_REPO  git URL to clone   (default: this repo over HTTPS)
#   DOTFILES_DIR   where to clone it  (default: ~/Code/dcorrea/dotfiles)
set -eu

DOTFILES_REPO="${DOTFILES_REPO:-https://github.com/dcorrea777/dotfiles.git}"
DOTFILES_DIR="${DOTFILES_DIR:-$HOME/Code/dcorrea/dotfiles}"

info() { printf '\033[1;34m==>\033[0m %s\n' "$*"; }
die() { printf '\033[1;31merror:\033[0m %s\n' "$*" >&2; exit 1; }
has() { command -v "$1" >/dev/null 2>&1; }

# `curl | sh` feeds the script through stdin, so prompts (sudo, mise) read the terminal.
if [ -t 0 ]; then TTY=/dev/stdin
elif (: </dev/tty) 2>/dev/null; then TTY=/dev/tty
else TTY=/dev/null
fi

# git: mise clones the repo with it. No sudo when already root (containers).
if ! has git; then
  SUDO=sudo; [ "$(id -u)" -eq 0 ] && SUDO=
  info "Installing git"
  if has pacman; then $SUDO pacman -S --needed --noconfirm git <"$TTY"
  elif has apt-get; then $SUDO apt-get update && $SUDO apt-get install -y git <"$TTY"
  elif has dnf; then $SUDO dnf install -y git <"$TTY"
  else die "git not found; install it and run again"
  fi
fi

# mise: the only real dependency.
if has mise; then
  MISE="$(command -v mise)"
elif [ -x "$HOME/.local/bin/mise" ]; then
  MISE="$HOME/.local/bin/mise"
else
  info "Installing mise"
  if has curl; then curl -fsSL https://mise.run | sh
  elif has wget; then wget -qO- https://mise.run | sh
  else die "curl or wget is needed to install mise"
  fi
  MISE="$HOME/.local/bin/mise"
fi

# Clone here rather than leaving it to mise: `--dry-run` would not clone, and
# there would be no mise.toml to plan from. Cloning changes nothing in $HOME.
if [ ! -d "$DOTFILES_DIR/.git" ]; then
  info "Cloning $DOTFILES_REPO into $DOTFILES_DIR"
  git clone "$DOTFILES_REPO" "$DOTFILES_DIR"
fi

# mise refuses a checkout whose origin differs from --from (e.g. switched to SSH
# to push), so reuse whatever origin the checkout has.
DOTFILES_REPO="$(git -C "$DOTFILES_DIR" remote get-url origin)"

info "Bootstrapping from $DOTFILES_REPO into $DOTFILES_DIR"
exec "$MISE" bootstrap --from "$DOTFILES_REPO" --from-dir "$DOTFILES_DIR" "$@" <"$TTY"
