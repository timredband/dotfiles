# Programmable completion
if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    source /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    source /etc/bash_completion
  fi
fi

function _worktree_completion() {
  local subcommand
  subcommand="${COMP_WORDS[COMP_CWORD]}"
  COMPREPLY=($(compgen -W "init add find root remove list bare use" -- "$subcommand"))
}

complete -F _worktree_completion worktree
