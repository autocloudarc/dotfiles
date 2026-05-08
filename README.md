# dotfiles

Personal GitHub repo to automatically customize each GitHub Codespaces environment.

## Target environment

These dotfiles assume a GitHub Codespaces environment based on Ubuntu.

## Included artifacts

- `.bashrc`, `.zshrc`, and `.profile` for shell startup on Ubuntu-based Codespaces
- `.aliases` and `.exports` for reusable shell configuration
- `.gitconfig` and `.gitignore_global` for consistent git behavior
- `.vimrc` for a small, practical Vim setup

## Installation behavior

`install.sh` links the managed dotfiles into `$HOME` and installs a small set of common Ubuntu CLI tools used in Codespaces, including `git`, `ripgrep`, `jq`, `vim`, and `zsh`.
