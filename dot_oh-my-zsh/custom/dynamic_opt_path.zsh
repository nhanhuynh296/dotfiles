#!/bin/zsh

# Adds ~/.local/bin (fzf, yazi, just from run_00_install-tools) and
# /opt/*/bin to PATH. The omz .zshrc template does not add ~/.local/bin.
# -U removes duplicates, e.g. when .zshrc also adds ~/.local/bin.
# (N) prevents errors if no folders exist.
# (N/) ensures we only grab actual directories.
typeset -U path
path=( $HOME/.local/bin(N/) /opt/*/bin(N/) $path )

# Export it to ensure child processes see it
export PATH
