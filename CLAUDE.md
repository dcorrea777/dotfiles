# CLAUDE.md

Repositório de dotfiles do usuário, gerenciado pelo **mise** (`mise bootstrap` + `mise dotfiles`).
Leia o `README.md` para a visão geral. Responda em português.

## Contexto

- Máquina principal: **Omarchy** (Arch Linux ARM, Hyprland, shell = zsh + oh-my-zsh).
  O objetivo também é rodar em outras distros, então prefira entradas que o mise
  pule quando o gerenciador não existir (`pacman:`, `aur:`, `apt:`, `flatpak:`).
- mise 2026.12.x. Na dúvida sobre sintaxe, confie no `mise <cmd> --help` local,
  e não na memória: `bootstrap` e `dotfiles` são recentes e mudam rápido.
- `mise.toml` (raiz) = manifesto: `[bootstrap.packages]`, `[bootstrap.repos]`,
  `[bootstrap.user]`, `[dotfiles]`.
- `config/mise/config.toml` = `[tools]` globais, linkado em `~/.config/mise/config.toml`.
- O Omarchy já ativa o mise no shell (bash pelo próprio Omarchy, zsh por
  `config/zsh/omarchy.zsh`). Não adicione `[bootstrap.mise_shell_activate]`.

## Regras

- **Sempre** use `--dry-run`, `mise bootstrap plan` ou `mise dot diff` antes de aplicar,
  e peça confirmação antes de `mise bootstrap` ou `mise dot apply` de verdade
  (principalmente com `--force-dotfiles`, que substitui arquivos da home).
- Só versione **overrides do usuário**. Nada de temas, `current/`, backgrounds,
  `*.bak.*`, arquivos de `/usr/share/omarchy` nem estado de apps.
- Nunca coloque segredos no repo.
- Para editar config do Omarchy/Hyprland, use a skill `omarchy`.
- Validar: `mise bootstrap status` (sem `WARN unknown field`) e `mise dot status`.

## Estado atual

- Dotfiles **aplicados** em 2026-12-16: a home aponta por symlink para o repo.
  Editar o arquivo do repo = editar a config real.
- `~/.config/hypr/monitors.lua` fica **fora** do repo de propósito (é por máquina).
- Emails de empresa no git: genérico, sem nome de empresa no repo. `mise run git:work <pasta> <email>`
  (task global em `config/mise/tasks/git/work`) grava em `~/.config/git/work/` e gera
  `~/.config/git/work.gitconfig` (includeIf por pasta em `~/Code/<pasta>`). Esses dados nunca vão para o repo.
- Versionado em `git@github.com:dcorrea777/dotfiles.git` (`main`). Commits em inglês, sem co-autor.
