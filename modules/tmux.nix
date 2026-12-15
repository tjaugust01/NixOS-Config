{ pkgs, ... }:

let
  devCmd = pkgs.writeShellScriptBin "dev" ''
    set -euo pipefail

    target_dir="''${1:-$PWD}"
    if [ ! -d "$target_dir" ]; then
      echo "Verzeichnis existiert nicht: $target_dir" >&2
      exit 1
    fi

    target_dir="$(cd "$target_dir" && pwd)"
    session="$(basename "$target_dir" | tr '.:/ ' '----')"
    if [ -z "$session" ] || [ "$session" = "-" ]; then
      session="dev"
    fi

    tmux_bin="${pkgs.tmux}/bin/tmux"
    grep_bin="${pkgs.gnugrep}/bin/grep"
    user_shell="''${SHELL:-bash}"

    editor_cmd="nvim"
    term_cmd=""
    if [ -f "$target_dir/.envrc" ]; then
      # direnv (via modules/tools.nix) lädt die Projektumgebung automatisch in beiden Fenstern
      :
    elif [ -f "$target_dir/flake.nix" ] && "$grep_bin" -qE '(^|[^[:alnum:]_])(devShells?|mkShell)([^[:alnum:]_]|$)' "$target_dir/flake.nix"; then
      editor_cmd="nix develop --command nvim"
      term_cmd="nix develop --command \"$user_shell\""
    elif [ -f "$target_dir/shell.nix" ]; then
      editor_cmd="nix-shell --run nvim"
      term_cmd="nix-shell --run \"$user_shell\""
    fi

    if ! "$tmux_bin" has-session -t "=$session" 2>/dev/null; then
      editor_pane="$("$tmux_bin" new-session -d -P -F '#{pane_id}' -s "$session" -c "$target_dir" -n "nvim")"
      "$tmux_bin" send-keys -l -t "$editor_pane" "$editor_cmd"
      "$tmux_bin" send-keys -t "$editor_pane" C-m
      term_pane="$("$tmux_bin" new-window -d -P -F '#{pane_id}' -t "=$session:" -c "$target_dir" -n "term")"
      if [ -n "$term_cmd" ]; then
        "$tmux_bin" send-keys -l -t "$term_pane" "$term_cmd"
        "$tmux_bin" send-keys -t "$term_pane" C-m
      fi
    fi

    if [ -n "''${TMUX:-}" ]; then
      exec "$tmux_bin" switch-client -t "=$session"
    else
      exec "$tmux_bin" attach-session -t "=$session"
    fi
  '';
in
{
  environment.systemPackages = [ devCmd ];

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

      # Direct prefix-free tab switching (Alt+1..9 like browser tabs)
      bind -n M-1 select-window -t 1
      bind -n M-2 select-window -t 2
      bind -n M-3 select-window -t 3
      bind -n M-4 select-window -t 4
      bind -n M-5 select-window -t 5
      bind -n M-6 select-window -t 6
      bind -n M-7 select-window -t 7
      bind -n M-8 select-window -t 8
      bind -n M-9 select-window -t 9

      # Quick Alt+Tab-like toggle between the two most recently used TMUX tabs
      bind -n M-q last-window
      bind C-a last-window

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
