# NixOS Dev Config

Flake-based NixOS workstation config for user `dev`.

## Includes

- NixOS host config at `hosts/dev/configuration.nix`
- Home Manager user config at `home/home.nix`
- Neovim config vendored at `home/nvim`
- Firefox configured as the default browser with vertical tabs enabled
- Hyprland desktop config at `home/hypr/hyprland.conf`
- Custom Noctalia-inspired Quickshell bar at `home/quickshell/shell.qml`
- Global Gruvbox Dark Medium theme through Stylix
- Zsh with Starship, autosuggestions, syntax highlighting, fzf, and zoxide
- `eza` aliases for `ls`, `ll`, `la`, `l`, and `tree`
- Language tooling for Nix, Rust, Python, HTML, and YAML

## First Install

Generate real hardware config on the target machine:

```bash
sudo nixos-generate-config --show-hardware-config > hosts/dev/hardware-configuration.nix
```

Review `hosts/dev/configuration.nix`, especially:

- `networking.hostName`
- `time.timeZone`
- boot loader settings
- `system.stateVersion`

Apply the config:

```bash
sudo nixos-rebuild switch --flake .#dev
```

## User

The configured user is:

```text
dev
```

The account is placed in `wheel` and `networkmanager` and uses Zsh as its shell.

## Theme

The config uses [Stylix](https://github.com/danth/stylix) as the global theming layer with Gruvbox Dark Medium:

```nix
stylix.base16Scheme = "${pkgs.base16-schemes}/share/themes/gruvbox-dark-medium.yaml";
```

Stylix handles the system-level base16 palette, fonts, cursor, opacity, and supported app targets. Custom files that Stylix cannot fully own are manually aligned to Gruvbox:

- `home/hypr/hyprland.conf`
- `home/quickshell/shell.qml`
- `home/starship/starship.toml`

## Neovim

Neovim is managed as a plain config under:

```text
home/nvim
```

It uses Neovim's built-in `vim.pack` plugin manager and native LSP completion. It is tuned for:

- Nix: `nixd`, `nixfmt`
- Rust: `rust_analyzer`
- Python: `pyright`, `ruff`, `black`
- HTML/YAML: `prettier`, `html`, `yamlls`

Inside Neovim, update plugins with:

```vim
:lua vim.pack.update()
```

## Shell

Zsh is configured through Home Manager with:

- Starship prompt from `home/starship/starship.toml`
- `fzf` integration
- `zoxide` integration
- autosuggestions and syntax highlighting
- `eza` replacing common `ls` aliases

Useful aliases:

```bash
ls    # eza --icons --group-directories-first
ll    # eza -l --icons --git --group-directories-first
la    # eza -la --icons --git --group-directories-first
tree  # eza --tree --icons --group-directories-first
cat   # bat --paging=never
```

## Desktop

Hyprland is enabled as the Wayland desktop session. The Home Manager config installs and manages:

- `hyprland` through the NixOS module
- `quickshell` with a custom Noctalia-inspired top bar
- `foot` terminal
- `rofi` launcher
- `thunar` file manager
- `cliphist` and `wl-clipboard` clipboard history
- `grim` and `slurp` screenshots
- `pamixer`, `pavucontrol`, `playerctl`, and `brightnessctl` media controls
- `wlogout` power menu

The Quickshell bar is started by Hyprland with:

```text
exec-once = quickshell
```

The bar config lives at:

```text
home/quickshell/shell.qml
```

Primary Hyprland bindings:

```text
Super+Return      Open terminal
Super+P           Open launcher
Super+E           Open Thunar
Super+Q           Close focused window
Super+Shift+Q     Exit Hyprland
Super+H/J/K/L     Move focus
Super+Shift+H/J/K/L Move windows
Super+1-0         Switch workspace
Super+Shift+1-0   Move window to workspace
Print             Screenshot region to clipboard
```

## Firefox

Firefox is configured through Home Manager with a default `dev` profile.

Enabled settings:

- Native vertical tabs/sidebar prefs
- Compact density
- Hidden horizontal tab toolbar via `userChrome.css`
- Bookmarks toolbar hidden by default

If Firefox changes the vertical tab preference names in a future release, check `about:config` for the current sidebar/vertical tab keys.
