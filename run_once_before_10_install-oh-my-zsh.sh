#!/usr/bin/env bash
set -euo pipefail

# "before_": run before chezmoi writes ~/.oh-my-zsh/custom/*.zsh. If chezmoi
# writes those files first, ~/.oh-my-zsh exists without oh-my-zsh.sh, and the
# omz installer refuses to install into an existing folder.
OMZ_DIR="$HOME/.oh-my-zsh"

if [ -f "$OMZ_DIR/oh-my-zsh.sh" ]; then
    echo "omz exists"
    exit 0
fi

# Partial folder from an earlier apply: move it aside (do not delete).
if [ -d "$OMZ_DIR" ]; then
    partial_dir="$OMZ_DIR.partial.$(date +%Y%m%d%H%M%S)"
    echo "omz folder has no oh-my-zsh.sh. Moving it to $partial_dir"
    mv "$OMZ_DIR" "$partial_dir"
fi

sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
