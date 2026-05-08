[ -f "$HOME/.exports" ] && . "$HOME/.exports"
[ -f "$HOME/.aliases" ] && . "$HOME/.aliases"

autoload -Uz compinit
compinit

setopt HIST_IGNORE_DUPS SHARE_HISTORY AUTO_CD

HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000

PROMPT='%F{green}%n@%m%f:%F{blue}%~%f %# '
