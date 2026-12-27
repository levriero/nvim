# Neovim

Install Git and Neovim 0.12 or later, then run:

```sh
git clone https://github.com/levriero/nvim ~/.config/nvim
nvim
```

The first launch downloads plugins from GitHub. Install `fzf` for pickers, `ripgrep` for text search, and any language servers you use.

## Updates

```sh
git -C ~/.config/nvim pull --ff-only
nvim +:packupdate!
```
