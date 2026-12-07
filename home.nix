{ pkgs, ... }:
{
  home.stateVersion = "26.11";
  programs.git.enable = true;

  programs.bash.shellAliases = {
    rebuild = "sudo nixos-rebuild switch --flake ~/nixos-sway#nixos";
  };

  home.packages = with pkgs; [
    #common
    ghostty
    ripgrep
    fd
    tree-sitter
    zed-editor
    wpsoffice

    #js ts
    bun
    typescript-language-server
    vtsls
    prettier
    nodejs
    pnpm
    tailwindcss-language-server

    #python
    python3
    uv
    ruff
    pyright

    #c / c++
    gcc
    gnumake
    cmake
    gdb
    clang-tools # clangd + clang-format
    pkg-config
    bear # generate compile_commands.json buat clangd

    # lua (buat edit config nvchad)
    lua-language-server

    #font
    nerd-fonts.jetbrains-mono
  ];
  # config shell with zsh
  programs.zsh = {

    enable = true;

    oh-my-zsh = {
      enable = true;
      plugins = [
        "git"
        "sudo"
      ];
      theme = "robbyrussell";
    };
  };

  #noctalia setup
  programs.noctalia = {
    enable = true;

    settings = {
      shell = {
        font = "JetBrainsMono Nerd Font";
      };
      theme = {
        mode = "dark";
        source = "builtin";
        builtin = "Catppuccin";
      };
    };
  };

  #sway setup

  wayland.windowManager.sway = {
    enable = true;
    package = null; # sway-nya tetap dari programs.sway di NixOS
    config = {
      terminal = "ghostty";
      bars = [ ]; # matiin swaybar, Noctalia punya bar sendiri
      startup = [
        { command = "noctalia"; }
      ];
    };
    extraConfig = ''
      include ~/.config/sway/noctalia
    '';
  };

  #font jetbrainsmono

  fonts.fontconfig.enable = true;

}
