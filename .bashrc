# Prefer shared exports and aliases so bash and zsh stay aligned.
[ -f "$HOME/.exports" ] && . "$HOME/.exports"
[ -f "$HOME/.aliases" ] && . "$HOME/.aliases"

shopt -s histappend checkwinsize

if [ -n "$PS1" ]; then
  case "$TERM" in
    xterm-color|*-256color) color_prompt=yes ;;
  esac

  if [ "$color_prompt" = yes ]; then
    PS1='\[\e[01;32m\]\u@\h\[\e[00m\]:\[\e[01;34m\]\w\[\e[00m\]\$ '
  else
    PS1='\u@\h:\w\$ '
  fi
fi

if command -v dircolors >/dev/null 2>&1; then
  eval "$(dircolors -b)"
fi
