[ -f "$HOME/.exports" ] && . "$HOME/.exports"

if [ -n "$BASH_VERSION" ] && [ -f "$HOME/.bashrc" ]; then
  . "$HOME/.bashrc"
fi
