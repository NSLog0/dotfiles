# dotfiles

Neovim, zsh, tmux and Ghostty setup for macOS and Linux/WSL, mainly for TypeScript, React and Python.

## Install

```
git clone git@github.com:NSLog0/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh               # links, then Neovim plugins and language tools
./install.sh --links-only  # only the config symlinks
```

Existing files are moved to `<name>.bak-<timestamp>`. Put secrets and machine-specific settings in `~/.zshrc.local`, which is not tracked.

On macOS the tools come from the `Brewfile`. Install [Homebrew](https://brew.sh) first.

## Windows (WSL, Ubuntu)

1. Install the basics:

   ```
   sudo apt install zsh git curl tmux ripgrep fzf autojump python3 libatomic1
   chsh -s "$(which zsh)"
   ```

2. Install these from their own sites: [Neovim](https://github.com/neovim/neovim/releases) (apt's version is usually too old), [oh-my-zsh](https://ohmyz.sh), [nvm](https://github.com/nvm-sh/nvm) and then `nvm install --lts`, and [uv](https://docs.astral.sh/uv/).
3. Run `./install.sh`.
4. On the Windows side, install Hack Nerd Font and select it in Windows Terminal, or icons show as boxes.

Keep projects inside WSL (`~/...`), not under `/mnt/c`, which is much slower. Copying in Neovim goes to the Windows clipboard.

## Optional zsh plugins

Loaded automatically once cloned:

```
git clone https://github.com/zsh-users/zsh-autosuggestions ~/.oh-my-zsh/custom/plugins/zsh-autosuggestions
git clone https://github.com/zsh-users/zsh-syntax-highlighting ~/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting
```

## Forgot a key?

Press `\` in Neovim and wait, or press `\k` to search every mapping.
