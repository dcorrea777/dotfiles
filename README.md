# dotfiles

My personal Omarchy setup (and, where possible, any other Linux distro), managed
by [mise](https://mise.jdx.dev). A single `mise.toml` declares everything the
machine needs (system packages, git repos, login shell, dotfiles and dev tools)
and `mise bootstrap` applies it.

This repo is public, but it's built for my own machines. Feel free to look
around and borrow ideas.

## Usage

```bash
# New machine: install mise first (https://mise.jdx.dev/installing-mise.html)
git clone git@github.com:dcorrea777/dotfiles.git ~/Code/dcorrea/dotfiles
cd ~/Code/dcorrea/dotfiles
mise trust

mise bootstrap status              # state of each part
mise bootstrap --dry-run           # what would change
mise bootstrap plan                # resource-by-resource changes
mise bootstrap --prompt-vars       # apply (idempotent), asking for per-machine vars
mise bootstrap --upgrade           # apply and upgrade packages and tools

mise bootstrap --only dotfiles     # a single part
mise dot status                    # dotfiles state
mise dot diff                      # dotfiles diff
```

## License

[MIT](LICENSE)
