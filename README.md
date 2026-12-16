# dotfiles

My personal Omarchy setup (and, where possible, any other Linux distro), managed
by [mise](https://mise.jdx.dev). A single `mise.toml` declares everything the
machine needs (system packages, git repos, login shell, dotfiles and dev tools)
and `mise bootstrap` applies it.

This repo is public, but it's built for my own machines. Feel free to look
around and borrow ideas.

## Usage

On a new machine, one command installs git and mise if they are missing, clones
this repo anonymously over HTTPS (no SSH key or GitHub login) into
`~/Code/dcorrea/dotfiles` and runs `mise bootstrap` from it:

```bash
# preview first
curl -fsSL https://raw.githubusercontent.com/dcorrea777/dotfiles/main/install.sh | sh -s -- --dry-run
# apply
curl -fsSL https://raw.githubusercontent.com/dcorrea777/dotfiles/main/install.sh | sh
```

Arguments after `--` go to `mise bootstrap`. `DOTFILES_DIR` and `DOTFILES_REPO`
override the checkout path and the clone URL.

Day to day, from the checkout:

```bash
mise bootstrap status              # state of each part
mise bootstrap --dry-run           # what would change
mise bootstrap plan                # resource-by-resource changes
mise bootstrap                     # apply (idempotent)
mise bootstrap --upgrade           # apply and upgrade packages and tools

mise bootstrap --only dotfiles     # a single part
mise dot status                    # dotfiles state
mise dot diff                      # dotfiles diff
```

### Git identity per company

Repos under `~/Code/<folder>` can commit with a different email (e.g. a work
account), while everything else keeps the default one from `config/git/config`.
The emails stay on the machine and never land in this repo.

```bash
mise run git:work acme me@acme.com   # repos in ~/Code/acme commit as me@acme.com
mise run git:work                    # same, asking for the folder and email
mise run git:work --list             # configured folders
mise run git:work --remove acme      # back to the default email
```

`git:work` is a global mise task (`config/mise/tasks/git/work`), so it runs from
any directory. It writes one file per folder in `~/.config/git/work/` and rebuilds
`~/.config/git/work.gitconfig`, which `~/.config/git/config` includes. On a new
machine, run it again after `mise bootstrap`.

## License

[MIT](LICENSE)
