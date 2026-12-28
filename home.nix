{ ... }: {
  imports = [
    ./modules/git.nix
    ./modules/neovim.nix
    ./modules/tmux.nix
  ];

  programs.discord.enable = true;
  programs.ghostty.enable = true;
  programs.thunderbird.enable = true;
  programs.zathura.enable = true;

  home.stateVersion = "26.11";
}
