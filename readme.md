# How to use

## Ubuntu

```sh
./install.sh
```

`install.sh` installs git, curl, stow, tig, vim, tmux and zsh, and links the files in `ubuntu/` into the home directory with stow. Stow stops when a target file already exists, so move an existing `~/.zshrc`, `~/.vimrc` or `~/.tmux.conf` aside first.

It also sets zsh as the default shell and installs oh-my-zsh, zsh-autosuggestions, the spaceship prompt, zplug with base16-shell, z, and node through nvm for coc.nvim.

Go is a manual install in `/usr/local/go`, and `.zshrc` adds it to `PATH`.
