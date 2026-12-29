{ pkgs, config, ... }:
let
  dotfiles = "${config.home.homeDirectory}/nix-config/config";
in
{
  home.username = "dan-nix";
  home.homeDirectory = "/home/dan-nix";
  home.packages = with pkgs; [
    discord
    ghostty
    jdt-language-server
    lua-language-server
    neovim
    nil
    ripgrep
    ruff
    thunderbird
    tmux
    tombi
    ty
    uv
    vscode-json-languageserver
    zathura
  ];

  # symlink the dotfiles in $HOME/nix-config/config to $HOME/.config/{pkgs}
  xdg.configFile = {
    nvim.source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/nvim";
    tmux.source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/tmux";
  };

  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "KanielDasper";
        email = "dkdanielkasper@gmail.com";
      };
    };
  };

  programs.zsh = {
    enable = true;
    history = {
      ignoreAllDups = true;
      save = 10000;
    };
    oh-my-zsh = {
      enable = true;
      theme = "gentoo";
    };
    shellAliases = {
      ll = "ls -l";
      update = "sudo nixos-rebuild switch --flake /home/dan-nix/nix-config#nixos";
    };
    fastSyntaxHighlighting.enable = true;
  };

  home.stateVersion = "26.11";
}
