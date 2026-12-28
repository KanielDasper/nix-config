{ ... }:
{
  programs.tmux = {
    enable = true;
    clock24 = true;
    terminal = "tmux-256color";
    disableConfirmationPrompt = true;
    extraConfig = ''
    set -g terminal-overrides ",*:RGB"
    set -g base-index 1
    set -g pane-base-index 1
    set -g renumber-windows on
    set -g mode-keys vi

    unbind r
    bind r source-file ~/.config/tmux/tmux.conf \; display-message "Config reloaded!"

    bind u copy-mode
    bind h select-pane -L
    bind j select-pane -D
    bind k select-pane -U
    bind l select-pane -R
    bind t new-session -A -s default

    set -g status-position top
    set -g status-justify absolute-centre
    set -g status-interval 1
    set -g status-left-length 50
    set -g status-left "branch: #(cd #{pane_current_path}; git rev-parse --abbrev-ref HEAD || echo "NONE")"
    set -g status-style bg=default,fg=white
    '';
  };
}
