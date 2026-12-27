{ ... }:

{
  programs.zsh = {
    enable = true;
    enableLsColors = true;
    enableSyntaxHighlighting = true;
    histSize = 10000;
    histFile = "$HOME/.cache/zsh_history";
    setOptions = [
      "HIST_IGNORE_ALL_DUPS"
    ];
    ohMyZsh = {
      enable = true;
      theme = "gentoo";
    };
  };
}
