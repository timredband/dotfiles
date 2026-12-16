# History
HISTCONTROL=ignoreboth
shopt -s histappend
HISTSIZE=1000
HISTFILESIZE=2000
PROMPT_COMMAND="history -a"

# Update LINES and COLUMNS after each command
shopt -s checkwinsize

# Make less more friendly for non-text input files
[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

# Enable color support for ls
if [ -x /usr/bin/dircolors ]; then
  test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
fi

# Prompt
PROMPT_DIRTRIM=3

if [ -r ~/git-prompt.sh ]; then
  source ~/git-prompt.sh
  export PS1="\[\033[01;34m\]\w\[\033[1;31m\]\$(__git_ps1 \"(%s)\")\[\033[00m\]\$ "
fi
