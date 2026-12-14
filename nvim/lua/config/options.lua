local opt = vim.opt

-- Oberfläche, Bildschirmplatz & Lesbarkeit (optimiert für 11"-14" HiDPI-Displays)
opt.number = true -- Zeigt die aktuelle Zeilennummer am linken Rand an
opt.relativenumber = true -- Zeigt relative Abstände zu anderen Zeilen (macht Sprünge wie `5j`/`10k` extrem schnell)
opt.signcolumn = "yes" -- Hält die linke Icon-Spalte (Git-Diffs, Fehler, Breakpoints) dauerhaft offen, damit der Text nicht springt
opt.cursorline = true -- Hebt die aktuelle Zeile dezent hervor, damit man den Cursor sofort findet
opt.wrap = false -- Kein automatischer Zeilenumbruch langer Codezeilen (kann bei Bedarf mit <Leader>uw getoggelt werden)
opt.scrolloff = 6 -- Lässt beim Scrollen immer mindestens 6 Zeilen Abstand nach oben/unten
opt.sidescrolloff = 8 -- Lässt beim horizontalen Scrollen immer mindestens 8 Spalten Abstand links/rechts
opt.laststatus = 3 -- Eine einzige globale Statusleiste ganz unten statt pro Split-Fenster (spart vertikalen Platz)
opt.cmdheight = 1 -- Höhe der Befehlszeile ganz unten auf 1 Zeile begrenzen
opt.showmode = false -- Blendet "-- INSERT --" unten aus, weil die Statusleiste (lualine) den Modus bereits anzeigt
opt.showtabline = 2 -- Zeigt oben dauerhaft die Buffer-/Tab-Leiste mit allen offenen Dateien an (per <Leader>ut ausblendbar)
opt.termguicolors = true -- Aktiviert 24-Bit-TrueColor für exakte Catppuccin-Farben im Terminal
opt.pumheight = 10 -- Begrenzt das Autocomplete-Popup auf maximal 10 sichtbare Einträge
opt.winborder = "rounded" -- Abgerundete Rahmen um Floating-Fenster (Hover-Docs, Picker, Terminal)
opt.splitbelow = true -- Neue horizontale Splits (`:split`) öffnen sich unterhalb statt oberhalb
opt.splitright = true -- Neue vertikale Splits (`:vsplit`) öffnen sich rechts statt links
opt.fillchars = { eob = " " } -- Ersetzt die `~`-Tilden unterhalb des Dateiende durch Leerzeichen (ruhigeres Bild)

-- Textbearbeitung & Einrückung
opt.expandtab = true -- Wandelt Tab-Tasten in Leerzeichen um (Standard in Rust, Python, JS/TS, PHP PSR-12, Nix)
opt.shiftwidth = 2 -- Einrückungstiefe für `>>`, `<<` und Auto-Indent auf 2 Leerzeichen (wird pro Sprache ggf. angepasst)
opt.tabstop = 2 -- Stellt ein vorhandenes Tab-Zeichen optisch als 2 Leerzeichen breit dar
opt.smartindent = true -- Automatische, kontextabhängige Einrückung beim Anlegen neuer Zeilen (z. B. nach `{`)
opt.breakindent = true -- Falls Zeilenumbruch aktiv ist, behalten umgebrochene Folgezeilen ihre Einrückung

-- Suche
opt.ignorecase = true -- Sucht mit `/` standardmäßig ohne Beachtung von Groß-/Kleinschreibung
opt.smartcase = true -- Sobald im Suchbegriff mindestens ein Großbuchstabe vorkommt, wird exakt (case-sensitive) gesucht
opt.inccommand = "split" -- Zeigt bei Suchen & Ersetzen (`:%s/alt/neu/g`) eine Live-Vorschau aller Treffer in einem Split

-- Performance & Dateisicherheit
opt.updatetime = 200 -- Wartezeit in ms nach letztem Tastendruck bis Events (z. B. CursorHold, Git-Signs) auslösen
opt.timeoutlen = 350 -- Zeitfenster in ms für mehrteilige Tastenkürzel (steuert auch, wann das `which-key`-Hilfemenü aufpoppt)
opt.swapfile = false -- Deaktiviert `.swp`-Dateien (verhindert nervige Swap-Warnungen bei parallelen Terminals/Crashes)
opt.backup = false -- Legt keine `~`-Backup-Dateien im Projektordner an
opt.undofile = true -- Speichert die Undo-Historie dauerhaft auf Platte (man kann Änderungen auch nach Neovim-Neustart rückgängig machen)
opt.confirm = true -- Fragt beim Schließen ungespeicherter Dateien freundlich nach (`Save changes?`), statt hart abzubrechen

-- Maus & Autocomplete-Verhalten
opt.mouse = "a" -- Aktiviert Mausunterstützung in allen Modi (Scrolling, Split-Größe ziehen, <C-LeftMouse>/<A-LeftMouse>)
opt.completeopt = { "menu", "menuone", "noselect" } -- Zeigt das Completion-Menü auch bei 1 Treffer und wählt nicht ungefragt automatisch aus

-- Zwischenablage (Clipboard): Verbindet Vim-Register (`y`/`p`) direkt mit der System-Zwischenablage
opt.clipboard = "unnamedplus"

-- Prüft über den Linux-Kernel-String `/proc/version`, ob Neovim gerade innerhalb von Windows Subsystem for Linux (WSL) läuft
local function is_wsl()
  local f = io.open("/proc/version", "r")
  if not f then
    return false
  end
  local content = f:read("*a") or ""
  f:close()
  return content:lower():match("microsoft") ~= nil
end

-- In WSL gibt es keinen X11/Wayland-Clipboard-Daemon (und `win32yank` fehlt in nixpkgs):
--  1. Beim Kopieren (`y`) schickt Neovim den Text per nativem OSC52-Terminalprotokoll blitzschnell an Windows Terminal.
--  2. Beim Einfügen (`p`) liest `wsl_paste()` die Windows-Zwischenablage über `powershell.exe Get-Clipboard` aus
--     und entfernt Windows-typische `\r`-Carriage-Returns am Zeilenende, damit keine `^M`-Zeichen im Code landen.
-- Auf nativem Linux (z. B. später auf dem Surface) greift dieser Block nicht und `wl-clipboard` übernimmt automatisch.
if is_wsl() and vim.fn.executable("powershell.exe") == 1 then
  local osc52 = require("vim.ui.clipboard.osc52")
  local function wsl_paste()
    local lines = vim.fn.systemlist('powershell.exe -NoProfile -NoLogo -Command "Get-Clipboard"')
    for i, line in ipairs(lines) do
      lines[i] = line:gsub("\r$", "")
    end
    return lines
  end

  vim.g.clipboard = {
    name = "wsl-osc52-pwsh",
    copy = {
      ["+"] = osc52.copy("+"),
      ["*"] = osc52.copy("*"),
    },
    paste = {
      ["+"] = wsl_paste,
      ["*"] = wsl_paste,
    },
  }
end
