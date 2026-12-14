{ pkgs, ... }:

{
  programs.tmux = {
    enable = true;
    shortcut = "a";
    baseIndex = 1;
    escapeTime = 0;
    historyLimit = 10000;
    keyMode = "vi";
    terminal = "tmux-256color";
    clock24 = true;
    customPaneNavigationAndResize = true;

    plugins = with pkgs.tmuxPlugins; [
      vim-tmux-navigator
    ];

    extraConfig = ''
      # TrueColor & focus events for Neovim
      set -as terminal-features ",*:RGB"
      set -g focus-events on
      set -g mouse on
      set -g renumber-windows on
      set -g set-clipboard on

      # Intuitive splits keeping current working directory
      bind v split-window -h -c "#{pane_current_path}"
      bind s split-window -v -c "#{pane_current_path}"
      bind c new-window -c "#{pane_current_path}"

      # Toggle status bar for maximum screen real estate on 11"-14" displays
      bind b set-option -g status

      # Open Antigravity (`agy`) in a dedicated fullscreen TMUX window
      bind a new-window -n "agy" -c "#{pane_current_path}" 'if command -v agy >/dev/null 2>&1; then exec agy; else exec "$HOME/.gemini/bin/agy"; fi'

      # Catppuccin Mocha minimal single-line status bar
      set -g status-position bottom
      set -g status-style "bg=#181825,fg=#cdd6f4"
      set -g status-left "#[bg=#89b4fa,fg=#11111b,bold] #S #[bg=#181825] "
      set -g status-right "#[fg=#a6adc8]#{b:pane_current_path} #[fg=#cba6f7]%H:%M "
      set -g status-left-length 30
      set -g status-right-length 50
      setw -g window-status-format "#[fg=#6c7086] #I:#W "
      setw -g window-status-current-format "#[bg=#313244,fg=#cdd6f4,bold] #I:#W "
      set -g pane-border-style "fg=#313244"
      set -g pane-active-border-style "fg=#89b4fa"
    '';
  };
}
