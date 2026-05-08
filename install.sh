#!/usr/bin/env bash
set -e

echo "▶ Setting up dotfiles for GitHub Codespaces..."

# Ensure we're in Codespaces (optional but recommended)
if [[ -z "$CODESPACES" ]]; then
  echo "⚠ Not running inside Codespaces. Exiting."
  exit 0
fi

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "▶ Linking dotfiles..."
for file in \
  .aliases \
  .bashrc \
  .exports \
  .gitconfig \
  .gitignore_global \
  .profile \
  .vimrc \
  .zshrc; do
  ln -sf "$DOTFILES_DIR/$file" "$HOME/$file"
done

# Example: install packages if not already installed
echo "▶ Installing common tools..."
sudo apt-get update -y
sudo apt-get install -y \
  curl \
  git \
  jq \
  ripgrep \
  tree \
  htop \
  vim \
  zsh

echo "✅ Dotfiles setup complete."
