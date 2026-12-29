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
    nixd
    nixfmt
    ripgrep
    ruff
    thunderbird
    tmux
    tombi
    ty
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

  home.stateVersion = "26.11";
}
