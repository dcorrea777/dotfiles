# Omarchy defaults for zsh: loads the same aliases and functions Omarchy ships
# for bash (from $OMARCHY_PATH/default/bash), so they follow Omarchy updates.
# Source this AFTER oh-my-zsh so Omarchy's aliases win over the omz git plugin.

: "${OMARCHY_PATH:=/usr/share/omarchy}"
_omarchy_bash="$OMARCHY_PATH/default/bash"

# Env: EDITOR, BROWSER, BAT_THEME, MANPAGER, locale... (POSIX, works as is)
source "$_omarchy_bash/envs"

# History (same sizes as Omarchy's bash)
HISTSIZE=32768
SAVEHIST=32768
setopt HIST_IGNORE_SPACE HIST_IGNORE_DUPS APPEND_HISTORY

# Omarchy's aliases replace some omz git/ls aliases, and some become functions
unalias g gcm gcam gcad ga gd ls lsa lt lta ff eff sff 2>/dev/null

# Aliases and small functions (ls/eza, ff, cd/zd, open, .., a, c, cx, d, t, n, g...)
source "$_omarchy_bash/aliases"

# Functions (tdl, tds, tsl, hdl, hsl, ga, gd, compress, iso2sd, fip, rsw, ssh...)
# are bash code: load them with sticky ksh emulation (0-based arrays, word
# splitting) so they run the same way they do in bash.
for _f in "$_omarchy_bash"/fns/*(N); do
  emulate ksh -c "source ${(q)_f}"
done
unset _f

# These use bash-only builtins (mapfile, read -p): run them in bash itself
lsw() { bash -c 'source "$1"; shift; lsw "$@"' _ "$_omarchy_bash/fns/rsyncing" "$@"; }
format-drive() { bash -c 'source "$1"; shift; format-drive "$@"' _ "$_omarchy_bash/fns/drives" "$@"; }

# Herdr tab naming (bash uses PROMPT_COMMAND)
if [[ -n $HERDR_TAB_ID ]] && (( $+functions[_herdr_tab_name] )); then
  autoload -Uz add-zsh-hook
  add-zsh-hook precmd _herdr_tab_name
fi

# Keep the claude/codex/grok account dispatchers first in PATH, even after mise
_omarchy_prioritize_agent_accounts_path() {
  local dir="$HOME/.local/state/omarchy/agent-accounts/bin"
  if [[ $PATH != "$dir":* && $PATH != "$dir" ]]; then
    path=("$dir" ${path:#$dir})
  fi
}

autoload -Uz add-zsh-hook
if (( $+commands[mise] )); then
  eval "$(mise activate zsh)"
  add-zsh-hook precmd _omarchy_prioritize_agent_accounts_path
  add-zsh-hook chpwd _omarchy_prioritize_agent_accounts_path
  _omarchy_prioritize_agent_accounts_path
fi

(( $+commands[zoxide] )) && eval "$(zoxide init zsh)"

if (( $+commands[try] )); then
  try() {
    unfunction try
    eval "$(SHELL=/usr/bin/zsh command try init ~/Work/tries)"
    try "$@"
  }
fi

# fzf key bindings (Ctrl-R, Ctrl-T, Alt-C)
[[ -f /usr/share/fzf/key-bindings.zsh ]] && source /usr/share/fzf/key-bindings.zsh

# `omarchy <Tab>` completion: reuse Omarchy's bash completion through bash
_omarchy_zsh_complete() {
  local -a cands
  cands=("${(@f)$(bash -c 'source "$1" 2>/dev/null; shift; COMP_WORDS=("$@"); COMP_CWORD=$(( $# - 1 )); _omarchy_complete; printf "%s\n" "${COMPREPLY[@]}"' _ "$_omarchy_bash/completions" "${(@)words[1,CURRENT]}" 2>/dev/null)}")
  cands=(${cands:#})
  if (( ${#cands} )); then
    compadd -a cands
  else
    _files
  fi
}
(( $+functions[compdef] )) && compdef _omarchy_zsh_complete omarchy
