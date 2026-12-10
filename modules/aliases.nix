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
    # General
    "-" = "cd -";
    "~" = "cd ~";
    "1" = "cd -1";
    "2" = "cd -2";
    "3" = "cd -3";
    "4" = "cd -4";
    "5" = "cd -5";
    "6" = "cd -6";
    "7" = "cd -7";
    "8" = "cd -8";
    "9" = "cd -9";
    cl = "clear";
    untar = "tar -xf";
    bashrc = "nano ~/.bashrc";
    ausbildung = "cd ~/sandbox/AusbildungsInhalte";
    zshrc = "nano ~/.zshrc";
    nixos = "cd /etc/nixos/";
    desktop = "cd /mnt/c/Users/taugust/Desktop/";
    db = "mysql -u admin -p";

    # Docker
    d = "docker";
    dc = "docker compose";
    dcd = "docker compose down";
    dcdn = "docker compose down";
    dce = "docker compose exec";
    dcl = "docker compose logs";
    dclf = "docker compose logs -f";
    dcstart = "docker compose start";
    dcstop = "docker compose stop";
    dcsts = "docker compose stats";
    dcu = "docker compose up";
    dcupb = "docker compose up --build";
    dcupd = "docker compose up -d";
    dcupdb = "docker compose up -d --build";
    dcupw = "docker compose up --watch";
    dcupwb = "docker compose up --watch --build";
    dps = "docker ps";
    dpu = "docker pull";
    dsts = "docker stats";
    dxcit = "docker container exec -it";

    # Git
    g = "git";
    ga = "git add";
    gaa = "git add --all";

    # eza
    l = "ls -CF";
    la = "eza -a";
    ll = "eza -l";
    ls = "eza";
    lsa = "ls -lah";
    tree = "eza --tree";
    cd = "z";

    # Symfony & Shopware
    sc = "symfony console";
    scli = "shopware-cli";
    sf = "symfony serve -d";
    sfrouter = "bin/console debug:router";
    };
}
