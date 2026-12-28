{ ... }: {
  imports = [
    ./modules/git.nix
    ./modules/neovim.nix
    ./modules/tmux.nix
  ];
  home.stateVersion = "26.11";
}
