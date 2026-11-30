#!/bin/sh
set -e

DOTFILES_DIR=$(cd "$(dirname "$0")" && pwd)

echo "Installing packages..."
sudo apt-get update
sudo apt-get install -y git curl stow tig vim tmux zsh

# Link the dotfiles into the home directory
echo "Linking dotfiles..."
cd "$DOTFILES_DIR"
stow ubuntu

# Change default shell to zsh
ZSH_PATH=$(command -v zsh)
if [ "$SHELL" != "$ZSH_PATH" ]; then
    chsh -s "$ZSH_PATH"
else
    echo "(skipped) default shell is already zsh"
fi

# Install zplug
if [ ! -d "$HOME/.zplug" ]; then
    echo "Installing zplug..."
    curl -sL --proto-redir -all,https https://raw.githubusercontent.com/zplug/installer/master/installer.zsh | zsh
else
    echo "(skipped) zplug was previously installed"
fi

# Install oh-my-zsh, keeping the stowed ~/.zshrc and staying in this script
if [ ! -d "$HOME/.oh-my-zsh" ]; then
    echo "Installing oh-my-zsh..."
    RUNZSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
else
    echo "(skipped) oh-my-zsh was previously installed"
fi

ZSH_CUSTOM=${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}

if [ ! -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ]; then
    echo "Installing zsh-autosuggestions..."
    git clone https://github.com/zsh-users/zsh-autosuggestions "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
else
    echo "(skipped) zsh-autosuggestions was previously installed"
fi

# Install the spaceship prompt
ZSH_CUSTOM="$ZSH_CUSTOM" zsh "$DOTFILES_DIR/install-spaceship.sh"

# Install z - jump around
if [ ! -d "$HOME/tools/z" ]; then
    echo "Installing z..."
    git clone https://github.com/rupa/z.git "$HOME/tools/z"
else
    echo "(skipped) z - jump around was previously installed"
fi

# Install node (for coc.nvim) through nvm.
# PROFILE=/dev/null leaves ~/.zshrc as it is, since it already loads nvm.
export NVM_DIR="$HOME/.nvm"
if [ ! -s "$NVM_DIR/nvm.sh" ]; then
    echo "Installing nvm..."
    curl -fsSL https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.1/install.sh | PROFILE=/dev/null bash
fi
if ! command -v node >/dev/null 2>&1; then
    echo "Installing node..."
    # nvm.sh expects errexit off
    set +e
    . "$NVM_DIR/nvm.sh"
    nvm install --lts
    set -e
else
    echo "(skipped) node is already installed"
fi
