# Claude Code: personal and work accounts kept fully separate.
#   claude       -> personal account, config in ~/.claude (Omarchy-managed, shows in the top bar)
#   claude-team  -> work account, config in ~/.claude-team (own login, history, settings)
# Sourced by both ~/.bashrc and ~/.zshrc.

unalias claude claude-team 2>/dev/null

claude-team() {
  CLAUDE_CONFIG_DIR="$HOME/.claude-team" command claude "$@"
}
