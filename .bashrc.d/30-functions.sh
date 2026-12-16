function _vimgrep_and_open() {
  rg -i --vimgrep "$@" | nvim -q -
}

function _replace_rg_with_vg_and_open() {
  replaced=$(history 2 | head -n 1 | sed 's/[[:space:]]*[0-9]*[[:space:]]*rg/vg/')
  eval $replaced | nvim -q -
}

function _send_fd_results_to_quickfix_and_open() {
  command=$(history 2 | head -n 1 | sed 's,[[:space:]]*[0-9]*[[:space:]]*,,')
  quickfix_formatted_command="nvim -q <($command --format {}:1:1:{/})"
  eval $quickfix_formatted_command
}

function _worktree() {
  if [[ -z "$1" ]]; then
    worktree
    return
  fi

  if [[ "$1" == "use" ]]; then
    selected="$2"

    if [[ -z "$selected" ]]; then
      worktree_root="$(worktree root)"

      if [[ $? -eq 1 ]]; then
        echo "Error: can't find worktree root"
        return
      fi

      cd "$worktree_root"

      selected=$(fd --path-separator "" -td -d1 | fzf)
    fi

    if [[ -z "$selected" ]]; then
      return
    fi

    path=$(worktree find "$selected")

    if [[ -d "$path" ]]; then
      cd "$path"
      echo "Switched to worktree $selected"
    else
      echo "Error: worktree $2 not found."
    fi

    return
  fi

  worktree $@
}
