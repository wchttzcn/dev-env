# dev-env

Dotfiles and install scripts for macOS and Arch Linux / Omarchy.

- `./run` runs the install scripts in `runs/` in order. Each one has a macOS
  (Homebrew) branch and an Arch (pacman + yay) branch.
- `./dev-env` copies the dotfiles into `$HOME` and `~/.config`.

Both scripts take `--dry` to print what they would do, and both are safe to
re-run.

| script | does |
| --- | --- |
| `runs/00-package-manager` | Homebrew (macOS), or base-devel + yay (Arch) |
| `runs/10-packages` | CLI tools: neovim, tree-sitter-cli (nvim-treesitter parsers), tmux, fzf, ripgrep, lazygit, go, odin… |
| `runs/20-apps` | ghostty, browser, spotify, Nerd Fonts, Claude Code; aerospace + tinycast on macOS |
| `runs/30-shell` | oh-my-zsh + zsh-autosuggestions, zsh as login shell (Arch), tpm + catppuccin, Node LTS via fnm |
| `runs/40-macos` | macOS settings from the old machine: shortcuts (ctrl-space, cmd-space and ctrl-arrows freed), dark mode, reduce motion, pointer speed, Dock on the right, menu bar clock |

## New machine

### macOS

```sh
xcode-select --install          # git; wait for the dialog to finish
git clone https://github.com/wchttzcn/dev-env.git ~/dev-env
cd ~/dev-env
./run
./dev-env
exec zsh
```

### Omarchy (or plain Arch)

```sh
git clone https://github.com/wchttzcn/dev-env.git ~/dev-env
cd ~/dev-env
./run
./dev-env
```

Then log out and back in, so that zsh becomes your login shell.

Omarchy notes:

- Omarchy's own `~/.config/hypr` is kept. `./dev-env` adds
  `~/.config/hypr/dev-env.conf`, which contains aerospace-like ALT bindings
  (alt-hjkl, alt-1..5, alt-tab), and sources it from `hyprland.conf`. The
  default Omarchy SUPER bindings keep working.
- To make Ghostty the default terminal (SUPER+Enter), run
  `omarchy-install-terminal ghostty`.
- `./dev-env` replaces Omarchy's `~/.config/nvim` with this repo's nvim
  config, as it does every other config dir. Omarchy's theme switching no
  longer reaches nvim after that.
- Walker (SUPER+Space) takes the place of Tinycast.

## Notes

- `.config/nvim` is a submodule (`init.lua.git`). Edit nvim there, then run
  `./dev-env` to copy it to `~/.config/nvim`, like every other config dir.
  A plain `git clone` leaves it empty: `./dev-env` checks it out on its
  branch, fetching over https and pushing over SSH.
- If `~/.config/nvim` is a git checkout (older versions cloned it there),
  `./dev-env` moves it to `~/.config/nvim.bak.<date>` once, so unpushed
  work there is kept.
- The run scripts need no SSH key. To push, add a key to GitHub, then switch
  this repo's remote to SSH:
  `git remote set-url origin git@github.com:wchttzcn/dev-env.git`
- For tmux plugins, `runs/30-shell` runs tpm's installer. If that did not
  happen, press `C-a I` inside tmux.
