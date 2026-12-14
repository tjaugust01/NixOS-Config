{ lib, pkgs, ... }:

{
    # Aktiviert alle aufgeführten Programme pauschal mit `enable = true`.
  # `lib.genAttrs` wandelt die Liste in ein Attribute Set um, z. B.:
  # { bat = { enable = true; }; zsh = { enable = true; }; }
  programs = lib.genAttrs [
    "bat"
    "starship"
    "zoxide"
    "direnv"	
  ] (_: { enable = true; });

  # CLI-Pakete & Helfer
  environment.systemPackages = with pkgs; [
    eza
    fzf
    fd        # Schnelle Alternative zu `find` (u. a. für Terminal & Neovim-Picker)
    ripgrep   # Extrem schnelle Volltextsuche (`rg`, u. a. für Neovim Live-Grep)
    lazygit   # Terminal-Git-UI (auch in Neovim über <Leader>gg genutzt)
    zsh-you-should-use
  ];

  # Antigravity CLI (`agy`) für Shell, TMUX und Neovim verfügbar machen
  environment.extraInit = ''
    if [ -d "$HOME/.gemini/bin" ]; then
      export PATH="$HOME/.gemini/bin:$PATH"
    fi
  '';
}
