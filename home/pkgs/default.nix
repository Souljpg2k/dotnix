{ pkgs, ... }:
{
  home.packages = with pkgs; [
    discord
    loupe
    obsidian

    nautilus
    yazi

    neovim

    nil
    nixd
    nixfmt
    statix

    prettier
    ruff
    stylua

    fzf
    psmisc
    ripgrep
    tree

    ffmpeg
    ffmpegthumbnailer
    obs-studio
    playerctl
    pwvucontrol
    yt-dlp

    cliphist
    libnotify
    wl-clipboard

    gnutar
    unrar
    unzip
    zip

    quickshell
    qt6.qtdeclarative

    hyprpicker
    hyprshot
    hyprshutdown

    gh

    bun
    nodejs

    go
    gopls

    clang-tools
    gcc
    cmake
    ninja
    pkg-config

    python3
    basedpyright

    rustc
    rust-analyzer
    cargo

    typescript
    typescript-language-server
    tailwindcss-language-server
    vscode-langservers-extracted
    emmet-language-server
    astro-language-server

    lua-language-server

    bash-language-server
  ];
}
