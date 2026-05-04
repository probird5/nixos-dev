{ config, pkgs, username, ... }:

{
  home.username = username;
  home.homeDirectory = "/home/${username}";
  home.stateVersion = "25.11";

  home.packages = with pkgs; [
    bat
    black
    brightnessctl
    cliphist
    eza
    fd
    firefox
    foot
    fzf
    git
    grim
    hypridle
    hyprlock
    hyprpaper
    jq
    nixd
    nixfmt
    prettier
    pyright
    ripgrep
    ruff
    rustup
    shfmt
    slurp
    starship
    stylua
    thunar
    pamixer
    pavucontrol
    playerctl
    quickshell
    rofi
    tree
    unzip
    uv
    wget
    wl-clipboard
    wlogout
    yaml-language-server
    zoxide
  ];

  home.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
    BROWSER = "firefox";
    XDG_CURRENT_DESKTOP = "Hyprland";
    XDG_SESSION_DESKTOP = "Hyprland";
    XDG_SESSION_TYPE = "wayland";
  };

  home.file.".config/nvim".source = ./nvim;
  home.file.".config/starship/starship.toml".source = ./starship/starship.toml;
  home.file.".config/hypr/hyprland.conf".source = ./hypr/hyprland.conf;
  home.file.".config/quickshell/shell.qml".source = ./quickshell/shell.qml;

  programs.home-manager.enable = true;

  programs.git = {
    enable = true;
    settings.user = {
      name = "Dev User";
      email = "dev@example.com";
    };
  };

  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.starship = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.firefox = {
    enable = true;
    configPath = ".mozilla/firefox";
    profiles.dev = {
      id = 0;
      name = "dev";
      isDefault = true;
      settings = {
        "browser.tabs.firefox-view" = false;
        "browser.tabs.inTitlebar" = 0;
        "browser.tabs.tabmanager.enabled" = false;
        "browser.toolbars.bookmarks.visibility" = "never";
        "browser.uidensity" = 1;
        "sidebar.revamp" = true;
        "sidebar.verticalTabs" = true;
        "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
      };
      userChrome = ''
        #TabsToolbar {
          visibility: collapse !important;
        }

        #sidebar-main {
          min-width: 44px !important;
        }
      '';
    };
  };

  gtk.gtk4.theme = config.gtk.theme;

  stylix.targets.firefox.profileNames = [ "dev" ];

  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    history = {
      path = "$HOME/.zsh_history";
      size = 10000;
      save = 20000;
      ignoreDups = true;
      ignoreSpace = true;
    };
    shellAliases = {
      cat = "bat --paging=never";
      grep = "rg";
      l = "eza -la --icons --git --group-directories-first";
      la = "eza -la --icons --git --group-directories-first";
      ll = "eza -l --icons --git --group-directories-first";
      ls = "eza --icons --group-directories-first";
      tree = "eza --tree --icons --group-directories-first";
      vim = "nvim";
    };
    initContent = ''
      bindkey -e
      setopt autocd interactivecomments magicequalsubst nonomatch notify numericglobsort promptsubst
      WORDCHARS=''${WORDCHARS//\/}

      export PATH="$HOME/.local/bin:$HOME/bin:$PATH"

      mkcd() {
        mkdir -p "$1" && cd "$1"
      }
    '';
  };
}
