{ config, lib, pkgs, ... }:

let
  # Only expose LSPs, formatters, linters, and search tools to Neovim's own
  # fallback PATH (--suffix PATH). Project Flakes / direnv always take precedence,
  # and no language toolchains (cargo, rustc, php, go, python, nodejs) are added globally.
  nvimFallbackTools = with pkgs; [
    # Core Search & Treesitter parser compilation
    ripgrep
    fd
    gcc
    gnumake
    tree-sitter

    # Rust (without global cargo/rustc; project flake supplies those)
    rust-analyzer
    rustfmt
    clippy

    # PHP / Shopware / Symfony (without global php)
    phpactor
    phpPackages.php-cs-fixer
    phpstan

    # JS / TS / Web (without global nodejs)
    vtsls
    prettierd
    eslint_d
    vscode-langservers-extracted
    tailwindcss-language-server

    # Golang (without global go)
    gopls
    gofumpt
    gotools
    delve

    # Python (without global python)
    basedpyright
    ruff

    # Nix, Configs, Docker, SQL, Lua
    nil
    nixfmt
    stylua
    lua-language-server
    yaml-language-server
    lemminx
    taplo
    dockerfile-language-server
    docker-compose-language-service
    sqls
  ];

  debugpyPython = pkgs.python3.withPackages (ps: [ ps.debugpy ]);
  codelldbBin = "${pkgs.vscode-extensions.vadimcn.vscode-lldb}/share/vscode/extensions/vadimcn.vscode-lldb/adapter/codelldb";
  phpDebugScript = "${pkgs.vscode-extensions.xdebug.php-debug}/share/vscode/extensions/xdebug.php-debug/out/phpDebug.js";

  neovimWrapped = pkgs.wrapNeovimUnstable pkgs.neovim-unwrapped {
    # Keep ~/.config/nvim/init.lua active instead of Nix-generated VIMINIT
    wrapRc = false;
    viAlias = true;
    vimAlias = true;
    withPython3 = false;
    withNodeJs = false;
    withRuby = false;
    wrapperArgs = [
      "--suffix"
      "PATH"
      ":"
      (lib.makeBinPath nvimFallbackTools)
      "--set"
      "NVIM_CODELLDB_PATH"
      codelldbBin
      "--set"
      "NVIM_PHP_DEBUG_PATH"
      phpDebugScript
      "--set"
      "NVIM_NODE_BIN"
      "${pkgs.nodejs}/bin/node"
      "--set"
      "NVIM_DEBUGPY_PYTHON"
      "${debugpyPython}/bin/python"
      "--set"
      "NVIM_BLINK_CMP_DIR"
      "${pkgs.vimPlugins.blink-cmp}"
    ];
  };
in
{
  environment.systemPackages = [
    neovimWrapped
  ];

  environment.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
  };

  # Prepared for native Linux on the Surface Laptop (WSL uses Windows Terminal fonts)
  fonts.packages = with pkgs; [
    intel-one-mono
    nerd-fonts.symbols-only
  ];

  # Symlink ~/.config/nvim -> ${config.myUser.configPath}/nvim for instant Lua edits
  system.activationScripts.neovimConfigLink.text = ''
    userHome="/home/nixos"
    mkdir -p "$userHome/.config"
    if [ -d "$userHome/.config/nvim" ] && [ ! -L "$userHome/.config/nvim" ]; then
      mv "$userHome/.config/nvim" "$userHome/.config/nvim.bak.$(date +%s)"
    fi
    ln -sfn "${config.myUser.configPath}/nvim" "$userHome/.config/nvim"
    chown -h nixos:users "$userHome/.config/nvim"
  '';

  # Lightweight local web server for the visual Neovim/TMUX hotkey cheat sheet (~1-2 MB RAM, 0% idle CPU)
  # Accessible at http://localhost:6767 (WSL2 forwards localhost to Windows automatically)
  systemd.services.nvim-cheatsheet = {
    description = "Neovim & TMUX Hotkey Cheat Sheet (http://localhost:6767)";
    after = [ "network.target" ];
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
      User = "nixos";
      Group = "users";
      ExecStart = "${pkgs.darkhttpd}/bin/darkhttpd ${lib.escapeShellArg "${config.myUser.configPath}/nvim"} --addr 127.0.0.1 --port 6767 --index hotkeys.html --no-listing";
      Restart = "on-failure";
      RestartSec = "2s";
      NoNewPrivileges = true;
    };
  };
}
