{ ... }: {
  imports = [
    ./modules/git.nix
    ./modules/neovim.nix
  ];
  home.stateVersion = "26.11";
}
