{ ... }:

{
  programs.zsh = {
    enable = true;
    enableLsColors = true;
    enableCompletion = true;
    enableSyntaxHighlighting = true;
    histSize = 10000;
    histFile = "$HOME/.cache/zsh_history";
    compInitDumpFile = "$HOME/.cache/zcompdump";
    setOptions = [
      "HIST_IGNORE_ALL_DUPS"
    ];
    ohMyZsh = {
      enable = true;
      theme = "gentoo";
      cacheDir = "$HOME/.cache/oh-my-zsh";
    };
    shellAliases = {
      ll = "ls -l";
      update = "sudo nixos-rebuild switch --flake /home/dan-nix/nix-config#nixos";
    };
  };
}
