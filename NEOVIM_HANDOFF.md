# Handoff & Zusammenfassung: Neovim-, TMUX- & Antigravity-Setup (`NixOS-Config`)

Diese Datei fasst den aktuellen Stand, alle Architekturentscheidungen und alle geänderten/neuen Dateien zusammen, damit ein neuer Agent nahtlos weiterarbeiten kann.

---

## 1. Nutzer-Kontext & Leitplanken

- **Ziel:** Leichtgewichtiger, vollwertiger Ersatz für JetBrains-IDEs (RustRover, PHPStorm) unter **NixOS-WSL (Windows Terminal)** und künftig auf einem älteren **11"–14" Microsoft Surface Laptop** (schwache Hardware, HiDPI ~2600×1600, kleine **deutsche QWERTZ-Tastatur**).
- **Sprachen:** Rust, PHP (Shopware & Symfony), JS/TS/Web, Golang, Python (plus Nix, YAML, XML, TOML, Docker, SQL, Lua).
- **Wichtige Architektur-Regeln (bitte einhalten!):**
  1. **Keine globalen Toolchains:** `cargo`, `rustc`, `php`, `go`, `python3` und `node` dürfen **nicht** global in `environment.systemPackages` installiert werden. Projekt-Toolchains kommen über Projekt-`flake.nix` + `direnv` (`direnv.nvim` lädt sie automatisch in Neovim).
  2. **Kein `mason.nvim`, kein Home Manager, kein NixVim:** Natives Neovim (`0.12.6`) wird über `pkgs.wrapNeovimUnstable` mit `wrapRc = false` und `--suffix PATH` gekapselt, sodass Projekt-Flakes immer Vorrang haben und LSPs/Formatter/DAPs als Fallback sauber aus Nix kommen.
  3. **Live-editierbare Lua-Config:** `~/.config/nvim` ist per NixOS-`activationScript` direkt auf `/home/nixos/NixOS-Config/nvim` gesymlinkt (Lua-Änderungen wirken sofort ohne `nixos-rebuild switch`).
  4. **Kein AI-Ghost-Text-Autocomplete:** Klassisches, schnelles LSP-/Snippet-IntelliSense über `blink.cmp` (mit Nix-kompilierter Rust-Fuzzy-Bibliothek `pkgs.vimPlugins.blink-cmp` via `NVIM_BLINK_CMP_DIR`).
  5. **Antigravity (`agy`) im Vollbild:** `/home/nixos/.gemini/bin/agy` wird über `<Leader>aa` als persistentes 96%×94%-Overlay in Neovim und über `Ctrl+a` → `a` als Vollbild-Tab in TMUX geöffnet (statt Sidebar-Chat).
  6. **DE-QWERTZ & JetBrains-Ergonomie:** `<Space>` als Leader, `which-key.nvim` als Lernhilfe, AltGr-freie Alternativen für Diagnostics/Git-Hunks, `Ctrl+W` bleibt für Vim-Fenster erhalten (`<C-Space>` / `<BS>` übernimmt JetBrains Extend/Shrink Selection via Treesitter).

---

## 2. Erstellte & geänderte Dateien

### NixOS-Module (`modules/`)
- **[modules/neovim.nix](file:///home/nixos/NixOS-Config/modules/neovim.nix)** *(neu)*
  - Wrapped `neovim-unwrapped` (0.12.6) mit `--suffix PATH` für alle LSPs/Formatter/Linter (`rust-analyzer`, `rustfmt`, `clippy`, `phpactor`, `phpPackages.php-cs-fixer`, `phpstan`, `vtsls`, `prettierd`, `eslint_d`, `vscode-langservers-extracted`, `tailwindcss-language-server`, `gopls`, `gofumpt`, `gotools`, `delve`, `basedpyright`, `ruff`, `nil`, `nixfmt`, `stylua`, `lua-language-server`, `yaml-language-server`, `lemminx`, `taplo`, `dockerfile-language-server`, `docker-compose-language-service`, `sqls`, `gcc`, `gnumake`, `tree-sitter`).
  - Setzt `NVIM_CODELLDB_PATH`, `NVIM_PHP_DEBUG_PATH`, `NVIM_NODE_BIN`, `NVIM_DEBUGPY_PYTHON`, `NVIM_BLINK_CMP_DIR`.
  - Richtet `EDITOR`/`VISUAL = "nvim"`, den Symlink `~/.config/nvim` sowie `intel-one-mono` + `nerd-fonts.symbols-only` (für nativen Linux-Einsatz) ein.
- **[modules/tmux.nix](file:///home/nixos/NixOS-Config/modules/tmux.nix)** *(neu)*
  - `programs.tmux` (3.8): `Ctrl+a` Prefix, `baseIndex = 1`, `escapeTime = 0`, `keyMode = "vi"`, TrueColor, Maus, `vim-tmux-navigator`, Catppuccin-Mocha-Statusleiste (`Prefix + b` zum Toggeln), `Prefix + a` für `agy`-Vollbild-Tab.
- **[modules/tools.nix](file:///home/nixos/NixOS-Config/modules/tools.nix)** *(geändert)*
  - Ergänzt `fd`, `ripgrep`, `lazygit` in `environment.systemPackages` sowie `environment.extraInit` für `~/.gemini/bin` (`agy`) im `PATH`.

### Neovim Lua-Konfiguration (`nvim/`)
- **[nvim/init.lua](file:///home/nixos/NixOS-Config/nvim/init.lua)** *(neu)*: `<Space>` Leader, lädt `config.*`, bootstrapt `lazy.nvim` (`rocks.enabled = false`).
- **[nvim/lua/config/options.lua](file:///home/nixos/NixOS-Config/nvim/lua/config/options.lua)** *(neu)*: Vollständig auf Deutsch kommentierte Optionen (inkl. `showtabline = 2`, `laststatus = 3`, WSL-Clipboard via `osc52` + `powershell.exe`).
- **[nvim/lua/config/keymaps.lua](file:///home/nixos/NixOS-Config/nvim/lua/config/keymaps.lua)** *(neu)*: DE-QWERTZ-Keymaps, Splits/Buffer, AltGr-freie Diagnostics, UI-Toggles (`<Leader>uw`, `<Leader>uh`, `<Leader>ua` Autosave, `<Leader>ut` Tabline).
- **[nvim/lua/config/autocmds.lua](file:///home/nixos/NixOS-Config/nvim/lua/config/autocmds.lua)** *(neu)*: Highlight on Yank, **JetBrains-Autosave** (`BufLeave`/`FocusLost` sofort, `InsertLeave` 500 ms Debounce), Split-Resize, Last-Cursor-Position, `q`-Close für Hilfsfenster, `LspAttach`-Keymaps (`gd`/`gr`/`gI`/`gy`/`K`/`<Leader>rn`/`<Leader>ca`/`<C-LeftMouse>`/`<A-LeftMouse>`).
- **[nvim/lua/config/antigravity.lua](file:///home/nixos/NixOS-Config/nvim/lua/config/antigravity.lua)** *(neu)*: Gemeinsamer Helper für Vollbild-`agy` (`toggle`, `send_context` mit `@datei#Lzeile`).
- **[nvim/lua/plugins/theme.lua](file:///home/nixos/NixOS-Config/nvim/lua/plugins/theme.lua)** *(neu)*: `catppuccin-mocha` mit Plugin-Integrationen.
- **[nvim/lua/plugins/ui.lua](file:///home/nixos/NixOS-Config/nvim/lua/plugins/ui.lua)** *(neu)*: `snacks.nvim` (Dashboard mit Quick Actions, **Projects**-Übersicht & Recent Files, Picker inkl. `<Space><Space>`, `<Leader>p`/`<F1>`, `<Leader>fp`, Terminal, Notifier, Words), `lualine.nvim`, **`bufferline.nvim`** (Tab-Leiste oben mit offenen Dateien, LSP-Indicators, Neo-tree-Offset), `direnv.nvim`.
- **[nvim/lua/plugins/explorer.lua](file:///home/nixos/NixOS-Config/nvim/lua/plugins/explorer.lua)** *(neu)*: `neo-tree.nvim` (`<Leader>e` / `<Leader>E`, links, Breite 30).
- **[nvim/lua/plugins/editor.lua](file:///home/nixos/NixOS-Config/nvim/lua/plugins/editor.lua)** *(neu)*: `which-key.nvim`, `nvim-autopairs`, `nvim-surround`, `flash.nvim`.
- **[nvim/lua/plugins/terminal.lua](file:///home/nixos/NixOS-Config/nvim/lua/plugins/terminal.lua)** *(neu)*: `vim-tmux-navigator`, Bottom-/Floating-Terminal (`<Leader>tt`, `<M-t>`, `<C-ö>`, `<Leader>tf`), Antigravity-Vollbild (`<Leader>aa`, `<Leader>ac`, `<Leader>as`).
- **[nvim/lua/plugins/git.lua](file:///home/nixos/NixOS-Config/nvim/lua/plugins/git.lua)** *(neu)*: `gitsigns.nvim` + `Snacks.lazygit()` (`<Leader>gg`). *(Später erweiterbar um `diffview.nvim` + `neogit`.)*
- **[nvim/lua/plugins/treesitter.lua](file:///home/nixos/NixOS-Config/nvim/lua/plugins/treesitter.lua)** *(neu)*: 33 kompilierte Parser + AST Extend/Shrink Selection (`<C-Space>` / `<BS>`).
- **[nvim/lua/plugins/lsp.lua](file:///home/nixos/NixOS-Config/nvim/lua/plugins/lsp.lua)** *(neu)*: `nvim-lspconfig` mit nativer Neovim-0.12-API (`vim.lsp.config` / `vim.lsp.enable`).
- **[nvim/lua/plugins/completion.lua](file:///home/nixos/NixOS-Config/nvim/lua/plugins/completion.lua)** *(neu)*: `blink.cmp` (lädt direkt aus `NVIM_BLINK_CMP_DIR`) + `friendly-snippets`.
- **[nvim/lua/plugins/formatting.lua](file:///home/nixos/NixOS-Config/nvim/lua/plugins/formatting.lua)** *(neu)*: `conform.nvim` (Format-on-Save togglebar via `<Leader>uf`, manuell `<Leader>cf`).
- **[nvim/lua/plugins/dap.lua](file:///home/nixos/NixOS-Config/nvim/lua/plugins/dap.lua)** *(neu)*: Lazy-loaded `nvim-dap` + `nvim-dap-ui` + `nvim-dap-virtual-text` für Rust (`codelldb`), PHP (Xdebug 9003), Python (`debugpy`), Go (`delve`).
- **[nvim/HOTKEYS.md](file:///home/nixos/NixOS-Config/nvim/HOTKEYS.md)** *(neu)*: Vollständige Hotkey-Dokumentation inkl. Standard-Vim-Grundlagen.
- **[nvim/lazy-lock.json](file:///home/nixos/NixOS-Config/nvim/lazy-lock.json)** *(automatisch von `lazy.nvim` generiert)*.

---

## 3. Verifizierter Stand & offene nächste Schritte

- **System-Aktivierung:** `sudo nixos-rebuild switch --flake /home/nixos/NixOS-Config` erfolgreich durchgelaufen.
- **Verifiziert:**
  - Globale Shell bleibt sauber (`cargo`, `rustc`, `php`, `go`, `python3`, `node` = `NONE`).
  - Alle LSPs, Formatter, DAP-Pfade, `agy`, `rg`, `fd`, `lazygit`, `tmux` und `nvim` (0.12.6) funktionieren.
  - Neovim Startup ~`79.7 ms`, `blink.cmp` Rust-Fuzzy-Lib `OK`, `33` Treesitter-Parser kompiliert, Autosave & `bufferline.nvim` & Dashboard-Projects getestet.
- **Noch offen / optional für den nächsten Schritt:**
  1. Änderungen in Git committen (die neuen Dateien sind aktuell gestaged, aber noch nicht committed).
  2. In Windows Terminal auf Windows-Seite `Intel One Mono` (mit `liga: 1`, `calt: 1`) hinterlegen und `<C-LeftMouse>` vs. `<A-LeftMouse>` interaktiv testen.
  3. Bei Bedarf später `diffview.nvim` + `neogit` in [nvim/lua/plugins/git.lua](file:///home/nixos/NixOS-Config/nvim/lua/plugins/git.lua) ergänzen.
  4. Später optional einen zweiten NixOS-Host für den Surface-Laptop im `flake.nix` anlegen.
