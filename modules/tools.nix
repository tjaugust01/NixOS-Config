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
    zsh-you-should-use
  ];
}	
