{ config, ... }:
{
   # recursive sets so the sets can use each other
   environment.shellAliases = rec {
        # Apply changes to the config
        switch = "sudo nixos-rebuild switch --flake ${config.myUser.configPath}";

        # Apply changes to the config on next boot
        boot = "sudo nixos-rebuild boot";

        # Apply changes to the config and update
        update = "nix flake update && " + switch;

        # Revert the changes applied most recently (does not revert the config files, use git)
        revert = switch + " --rollback";
    };
}
