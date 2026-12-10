{ lib, ... }:
{
  options.myUser = {
    gitName = lib.mkOption {
      type = lib.types.str;
      description = "Git user.name";
    };
    gitEmail = lib.mkOption {
      type = lib.types.str;
      description = "Git user.email";
    };
    configPath = lib.mkOption {
      type = lib.types.str;
      default = "/etc/Nixos";
      description = "Ordner mit der flake.nix dieser Konfiguration";
    };
  };

  config.myUser = {
    gitName = "Tom August";
    gitEmail = "tomaugust2001@proton.me";
    configPath = "/home/nixos/NixOS-Config";
  };
}
