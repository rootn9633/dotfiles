#!/usr/bin/zsh
set -e

# oh-my-zsh sets ZSH_CUSTOM in interactive shells, so set a default here
ZSH_CUSTOM=${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}

if [ -d "$ZSH_CUSTOM/themes/spaceship-prompt" ]; then
    echo "(skipped) spaceship prompt was previously installed"
    exit 0
fi

echo "Installing spaceship prompt..."
git clone https://github.com/spaceship-prompt/spaceship-prompt.git "$ZSH_CUSTOM/themes/spaceship-prompt" --depth=1
ln -sf "$ZSH_CUSTOM/themes/spaceship-prompt/spaceship.zsh-theme" "$ZSH_CUSTOM/themes/spaceship.zsh-theme"
