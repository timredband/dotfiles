# Editor & dotfiles
alias vim='nvim'
alias vimdiff="nvim -d"
alias vc='cd ~/.config/nvim && vim'
alias config='/usr/bin/git --git-dir=$HOME/.cfg/ --work-tree=$HOME'

# Listing & grep colors
if [ -x /usr/bin/dircolors ]; then
  alias ls='ls --color=auto'
  alias grep='grep --color=auto'
  alias fgrep='fgrep --color=auto'
  alias egrep='egrep --color=auto'
fi
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

# Search & files
alias dev='cd /mnt/c/dev'
alias rg="rg -i --glob '!*.git'"
alias rgh="rg -i --hidden --glob '!.git' --glob '!.vs' --glob '!vendor' --glob '!.bin' --glob '!node_modules' --glob '!package-lock.json' --glob '!target' --glob '!cargo.toml'"
alias vg='rg -i --vimgrep'
alias vgg='_vimgrep_and_open'
alias rr='_replace_rg_with_vg_and_open'
alias ff='_send_fd_results_to_quickfix_and_open'
alias fdf='fd --format {}:1:1:{/}'
alias fdh='fd --hidden'
alias vf='fd --format {}:1:1:{/}'
alias batp='bat --paging=never'

# Git & worktree
alias gs='git switch "$(git branch --all | fzf | sed s,remotes\/origin\/,, | tr -d '\''[:space:]'\'')"'
alias gp='git p'
alias gh='git show | head -n 1 | sed '\''s/.*[[:space:]]//'\'' | tr -d "\n" | xclip'
alias lg='lazygit'
alias worktree='_worktree'
alias wt='cp worktree.sh .local/bin/worktree'

# Kubernetes & misc
alias kx='SHELL= kubectx'
alias ks='SHELL= kubens'
alias argocd='argocd --grpc-web'
alias argocd_login_dev='argocd login dhargocd-dev.dunnhumby.co.uk --sso'
alias argocd_login_prod='argocd login dhargocd.dunnhumby.co.uk --sso'
alias jira='acli jira workitem view'
alias pn='pnpm'
alias xclip="xclip -selection c"
alias alert='notify-send --urgency=low -i "$([ $? = 0 ] && echo terminal || echo error)" "$(history|tail -n1|sed -e '\''s/^\s*[0-9]\+\s*//;s/[;&|]\s*alert$//'\'')"'

# Quick reference:
# rg --vimgrep environment -i -g '*.yaml' | nvim -q -   # send grep results to quickfix (:cdo s/... or :cfdo %/s/.../c)
# rg ENV -l | xargs sed -i 's/ENV/something/'           # find and replace
