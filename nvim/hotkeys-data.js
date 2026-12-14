// =============================================================================
// Neovim & TMUX Hotkey-Daten (Single Source of Truth für hotkeys.html)
// =============================================================================
// So passt du das Cheat Sheet an:
//   1. Einfach eine Zeile im passenden `items`-Array ändern, ergänzen oder löschen.
//   2. `keys` ist eine Liste von Alternativen, jede Alternative ist eine Liste von Tasten:
//      Beispiel: [["Space", "p"], ["F1"]]  ->  [Space] [p]  oder  [F1]
//      Tastenkombis mit "+" schreiben: ["Strg+Space"] oder ["Shift+k"]
//   3. `modes`: z. B. ["Normal"], ["Insert"], ["Visual"], ["Terminal"], ["TMUX"]
//   4. `pinned: true` markiert deine wichtigsten Must-Know-Hotkeys für den "Wichtigste"-Filter.
//   5. Alternativ kannst du `hotkeys.html` im Browser öffnen, oben "Bearbeiten" aktivieren
//      und die geänderte `hotkeys-data.js` direkt exportieren.
// =============================================================================

window.HOTKEY_CHEATSHEET = {
  meta: {
    title: "Neovim & TMUX Cheat Sheet",
    subtitle: "NixOS-Config · DE-QWERTZ · JetBrains-Ergonomie · Leader = Space · TMUX Prefix = Strg+a",
    updated: "2026-12-14",
  },
  groups: [
    {
      id: "jetbrains",
      title: "JetBrains & VSCode Basics",
      badge: "Leader = Space",
      accent: "mauve",
      items: [
        { keys: [["Space", "Space"]], action: "Search Everywhere", desc: "Dateien, offene Buffer & Recent Files (wie Shift+Shift)", modes: ["Normal"], pinned: true },
        { keys: [["Space", "p"], ["F1"]], action: "Command Palette", desc: "Alle Neovim :Befehle durchsuchen (z. B. LspRestart, Lazy)", modes: ["Normal"], pinned: true },
        { keys: [["Space", "f", "k"]], action: "Alle Keymaps suchen", desc: "Durchsuchbare Liste aller aktiven Shortcuts", modes: ["Normal"], pinned: true },
        { keys: [["Space", "e"]], action: "Explorer umschalten", desc: "Dateibaum (neo-tree) links ein-/ausblenden", modes: ["Normal"], pinned: true },
        { keys: [["Space", "E"]], action: "Datei im Explorer zeigen", desc: "Aktuelle Datei im Dateibaum markieren", modes: ["Normal"] },
        { keys: [["Strg+Space"]], action: "Extend Selection", desc: "AST-Auswahl erweitern: Wort → Ausdruck → Block → Funktion (wie Strg+W)", modes: ["Normal", "Visual"], pinned: true },
        { keys: [["Backspace"]], action: "Shrink Selection", desc: "Semantische Auswahl wieder eine Stufe verkleinern", modes: ["Visual"] },
        { keys: [["g", "d"]], action: "Go to Definition", desc: "Zur Definition springen (mit Strg+o wieder zurück!)", modes: ["Normal"], pinned: true },
        { keys: [["g", "r"]], action: "Find References", desc: "Alle Verwendungen im Projekt anzeigen", modes: ["Normal"], pinned: true },
        { keys: [["Strg+Klick"], ["Alt+Klick"]], action: "Klick-Navigation", desc: "Per Mausklick zur Definition (Alt+Klick als Fallback)", modes: ["Normal"] },
        { keys: [["Shift+k"]], action: "Hover-Dokumentation", desc: "Typ-Info & Docs anzeigen (2× drücken zum Hineinspringen)", modes: ["Normal"], pinned: true },
      ],
    },
    {
      id: "search",
      title: "Suche & Navigation",
      badge: "snacks.nvim · ripgrep · flash",
      accent: "blue",
      items: [
        { keys: [["Space", "f", "g"]], action: "Live-Grep (Volltext)", desc: "Inhalte aller Projektdateien mit ripgrep durchsuchen (Strg+Shift+F)", modes: ["Normal"], pinned: true },
        { keys: [["Space", "f", "w"]], action: "Wort / Auswahl greppen", desc: "Sucht Wort unter Cursor bzw. Markierung projektweit", modes: ["Normal", "Visual"] },
        { keys: [["Space", "f", "f"]], action: "Dateien suchen", desc: "Fuzzy-Suche über alle Projektdateien", modes: ["Normal"] },
        { keys: [["Space", "f", "p"]], action: "Projekt wechseln", desc: "Git-Projekte auswählen & Arbeitsverzeichnis wechseln", modes: ["Normal"], pinned: true },
        { keys: [["Space", "f", "r"]], action: "Zuletzt geöffnet", desc: "Recent Files Picker", modes: ["Normal"] },
        { keys: [["Space", "f", "b"], ["Space", ","]], action: "Offene Buffer wechseln", desc: "Schnell zwischen offenen Dateien springen", modes: ["Normal"] },
        { keys: [["Space", "f", "s"]], action: "Symbole in Datei", desc: "Funktionen, Structs, Methoden der aktuellen Datei", modes: ["Normal"] },
        { keys: [["Space", "f", "S"]], action: "Symbole im Projekt", desc: "Workspace-weite Symbolsuche", modes: ["Normal"] },
        { keys: [["Space", "f", "d"]], action: "Alle Diagnostics", desc: "Alle Fehler & Warnungen im Workspace durchsuchen", modes: ["Normal"] },
        { keys: [["Space", "f", "h"]], action: "Neovim-Hilfe suchen", desc: "Integrierte Dokumentation durchsuchen", modes: ["Normal"] },
        { keys: [["s"]], action: "Flash Jump", desc: "Direkt zu beliebiger sichtbarer Stelle springen (2 Zeichen tippen)", modes: ["Normal", "Visual"], pinned: true },
        { keys: [["S"]], action: "Flash Treesitter Select", desc: "Beliebigen Syntax-Block per Label markieren", modes: ["Normal", "Visual"] },
      ],
    },
    {
      id: "lsp",
      title: "LSP, Refactoring & Fehler",
      badge: "AltGr-frei · Auto-Check",
      accent: "peach",
      items: [
        { keys: [["Space", "r", "n"]], action: "Symbol umbenennen", desc: "Projektweites LSP-Rename (wie Shift+F6)", modes: ["Normal"], pinned: true },
        { keys: [["Space", "c", "a"]], action: "Code Actions / Quick-Fix", desc: "Imports, Fixes & Refactorings (wie Alt+Enter)", modes: ["Normal", "Visual"], pinned: true },
        { keys: [["Space", "d", "n"], ["Space", "d", "p"]], action: "Nächster / vorheriger Fehler", desc: "Springt zwischen Diagnostics inkl. Popup (ohne AltGr)", modes: ["Normal"], pinned: true },
        { keys: [["Space", "d", "l"]], action: "Fehler-Popup der Zeile", desc: "Vollständige Fehlermeldung der aktuellen Zeile anzeigen", modes: ["Normal"] },
        { keys: [["g", "D"], ["g", "I"], ["g", "y"]], action: "Decl / Impl / Type", desc: "Deklaration, Implementierung oder Typ-Definition öffnen", modes: ["Normal"] },
        { keys: [["Space", "c", "f"]], action: "Formatieren", desc: "Manuell formatieren (rustfmt, prettierd, ruff, nixfmt, …)", modes: ["Normal", "Visual"] },
        { keys: [["Space", "u", "f"]], action: "Format-on-Save an/aus", desc: "Automatisches Formatieren beim Speichern umschalten", modes: ["Normal"] },
        { keys: [["Space", "u", "h"]], action: "Inlay Hints an/aus", desc: "Inline-Typ- & Parameter-Hinweise ein-/ausblenden", modes: ["Normal"] },
      ],
    },
    {
      id: "vim",
      title: "Vim-Grundsteuerung & Editieren",
      badge: "Standard-Workflow",
      accent: "green",
      items: [
        { keys: [["i"], ["a"], ["o"], ["O"]], action: "Insert-Mode starten", desc: "Vor/nach Cursor tippen bzw. neue Zeile darunter/darüber (I/A = Zeilenanfang/-ende)", modes: ["Normal"], pinned: true },
        { keys: [["Esc"]], action: "Normal-Mode / Clear", desc: "Beendet Insert-/Visual-Mode und löscht Such-Highlights", modes: ["Normal", "Insert", "Visual"], pinned: true },
        { keys: [["v"], ["V"], ["Strg+v"]], action: "Markieren (Visual)", desc: "Zeichenweise (v), ganze Zeilen (V) oder Spaltenblock (Strg+v)", modes: ["Normal"] },
        { keys: [["u"], ["Strg+r"]], action: "Undo / Redo", desc: "Rückgängig / Wiederholen (Autosave & Cargo-Check laufen nach 500 ms neu)", modes: ["Normal"], pinned: true },
        { keys: [["."]], action: "Letzte Aktion wiederholen", desc: "Wiederholt die letzte Änderung direkt am Cursor", modes: ["Normal"] },
        { keys: [["d", "i", "w"], ["c", "i", "w"]], action: "Wort löschen / ersetzen", desc: "Wort unter Cursor löschen (diw) bzw. direkt neu tippen (ciw)", modes: ["Normal"], pinned: true },
        { keys: [["c", "i", "\""], ["c", "i", "("], ["c", "i", "{"]], action: "Inhalt in Klammern ersetzen", desc: "Löscht Inhalt innerhalb \"\", () oder {} und startet Insert-Mode", modes: ["Normal"] },
        { keys: [["y", "y"], ["d", "d"], ["p"]], action: "Kopieren / Ausschneiden / Paste", desc: "Ganze Zeile in Windows-Zwischenablage kopieren, ausschneiden oder einfügen", modes: ["Normal"] },
        { keys: [["Alt+j"], ["Alt+k"]], action: "Zeilen verschieben", desc: "Markierten Block nach unten bzw. oben verschieben", modes: ["Visual"] },
        { keys: [["<"], [">"]], action: "Einrücken / Ausrücken", desc: "Rückt Auswahl ein/aus und behält die Markierung", modes: ["Visual"] },
        { keys: [["Strg+o"], ["Strg+i"]], action: "Sprung-Historie zurück / vor", desc: "Nach gd einfach Strg+o drücken (wie JetBrains Strg+Alt+←/→)", modes: ["Normal"], pinned: true },
        { keys: [["g", "g"], ["G"], ["%"]], action: "Anfang / Ende / Klammer", desc: "Dateianfang, Dateiende (42G = Zeile 42) oder passende Klammer", modes: ["Normal"] },
        { keys: [["/text"], ["*"], ["n"], ["N"]], action: "In Datei suchen", desc: "Vorwärts suchen, Wort unter Cursor suchen, nächster/vorheriger Treffer", modes: ["Normal"] },
        { keys: [[":%s/alt/neu/gc"]], action: "Suchen & Ersetzen", desc: "Ersetzt in der gesamten Datei mit Einzelbestätigung", modes: ["Normal"] },
      ],
    },
    {
      id: "windows",
      title: "Fenster, Tabs & Speichern",
      badge: "Autosave aktiv",
      accent: "sky",
      items: [
        { keys: [["Space", "w"]], action: "Speichern (:w)", desc: "Manuell speichern (Autosave speichert auch automatisch nach 500 ms)", modes: ["Normal"] },
        { keys: [["q"]], action: "Hilfsfenster schließen", desc: "Schließt Lazy, LspInfo, ConformInfo, help, checkhealth, quickfix", modes: ["Normal"], pinned: true },
        { keys: [["Space", "q"], ["Space", "Q"]], action: "Fenster / Neovim schließen", desc: "Aktives Fenster schließen (:q) bzw. Neovim komplett beenden (:qa)", modes: ["Normal"], pinned: true },
        { keys: [["Space", "s", "v"], ["Space", "s", "h"]], action: "Split vertikal / horizontal", desc: "Neues Split-Fenster rechts bzw. unten (auch Strg+w v / s)", modes: ["Normal"] },
        { keys: [["Strg+w", "="], ["Strg+w", "o"]], action: "Splits ausrichten / allein", desc: "Alle Splits gleich groß machen bzw. alle anderen schließen", modes: ["Normal"] },
        { keys: [["Strg+Pfeile"]], action: "Split-Größe anpassen", desc: "Fensterhöhe/-breite schrittweise ändern", modes: ["Normal"] },
        { keys: [["Shift+h"], ["Shift+l"]], action: "Vorheriger / nächster Tab", desc: "Zwischen offenen Dateien/Buffern oben wechseln", modes: ["Normal"], pinned: true },
        { keys: [["Space", "b", "d"], ["Space", "b", "o"]], action: "Tab schließen / andere zu", desc: "Aktuellen Buffer schließen bzw. alle anderen Tabs schließen", modes: ["Normal"] },
        { keys: [["Space", "b", "p"]], action: "Tab anpinnen", desc: "Aktuellen Tab in der oberen Leiste anpinnen", modes: ["Normal"] },
        { keys: [["Space", "u", "a"], ["Space", "u", "w"], ["Space", "u", "t"]], action: "UI-Toggles", desc: "Autosave (ua), Zeilenumbruch (uw) oder Tab-Leiste (ut) umschalten", modes: ["Normal"] },
      ],
    },
    {
      id: "completion",
      title: "Autocomplete & Snippets",
      badge: "blink.cmp",
      accent: "yellow",
      items: [
        { keys: [["Enter"]], action: "Vorschlag übernehmen", desc: "Ausgewählten LSP-/Snippet-Vorschlag einfügen", modes: ["Insert"], pinned: true },
        { keys: [["Strg+n"], ["Strg+p"]], action: "Nächster / vorheriger Eintrag", desc: "Im Completion-Menü navigieren (oder Pfeiltasten)", modes: ["Insert"] },
        { keys: [["Strg+Space"]], action: "Menü / Doku umschalten", desc: "Autocomplete oder Dokumentations-Popup manuell öffnen/schließen", modes: ["Insert"], pinned: true },
        { keys: [["Strg+e"]], action: "Menü abbrechen", desc: "Completion-Popup schließen ohne einzufügen", modes: ["Insert"] },
        { keys: [["Tab"], ["Shift+Tab"]], action: "Snippet-Platzhalter", desc: "Zum nächsten bzw. vorherigen Parameter im Snippet springen", modes: ["Insert"] },
      ],
    },
    {
      id: "git",
      title: "Git & Lazygit",
      badge: "gitsigns · lazygit",
      accent: "red",
      items: [
        { keys: [["Space", "g", "g"]], action: "Lazygit öffnen", desc: "Vollbild-Float für Commits, Diffs, Branches (q schließt)", modes: ["Normal"], pinned: true },
        { keys: [["Space", "g", "f"], ["Space", "g", "l"]], action: "Git-Status / Git-Log", desc: "Geänderte Dateien oder Commit-Verlauf im Picker durchsuchen", modes: ["Normal"] },
        { keys: [["Space", "g", "n"], ["Space", "g", "p"]], action: "Nächster / vorheriger Hunk", desc: "Zwischen Git-Änderungen in der Datei springen (auch ]h / [h)", modes: ["Normal"] },
        { keys: [["Space", "g", "s"], ["Space", "g", "r"]], action: "Hunk stagen / verwerfen", desc: "Einzelnen Änderungsblock vormerken oder zurücksetzen", modes: ["Normal"] },
        { keys: [["Space", "g", "h"], ["Space", "g", "b"]], action: "Hunk-Diff / Git Blame", desc: "Änderung als Popup zeigen bzw. Autor/Commit der Zeile einblenden", modes: ["Normal"] },
      ],
    },
    {
      id: "terminal",
      title: "Terminal, Antigravity & TMUX",
      badge: "TMUX Prefix = Strg+a",
      accent: "teal",
      items: [
        { keys: [["dev"], ["dev pfad"]], action: "Projekt-Workspace starten", desc: "Startet TMUX mit Tab 1: nvim & Tab 2: term (Wechsel: Strg+a 1 / 2)", modes: ["TMUX"], pinned: true },
        { keys: [["Strg+h"], ["Strg+j"], ["Strg+k"], ["Strg+l"]], action: "Split- & Pane-Wechsel", desc: "Nahtlos zwischen Neovim-Splits und TMUX-Panes navigieren", modes: ["Normal", "TMUX"], pinned: true },
        { keys: [["Space", "t", "t"], ["Alt+t"], ["Strg+ö"]], action: "Bottom-Terminal", desc: "Unten angedocktes Terminal ein-/ausblenden (wie Alt+F12)", modes: ["Normal", "Terminal"], pinned: true },
        { keys: [["Space", "t", "f"]], action: "Floating-Terminal", desc: "Schwebendes Terminal (85 % × 80 %) ein-/ausblenden", modes: ["Normal", "Terminal"] },
        { keys: [["Esc", "Esc"]], action: "Terminal-Mode verlassen", desc: "Im Terminal in den Normal-Mode wechseln (zum Scrollen/Kopieren)", modes: ["Terminal"], pinned: true },
        { keys: [["Space", "a", "a"]], action: "Antigravity (agy) Vollbild", desc: "Persistentes 96 %×94 %-Overlay ein-/ausblenden", modes: ["Normal", "Terminal"], pinned: true },
        { keys: [["Space", "a", "c"]], action: "Antigravity fortsetzen", desc: "Letzte agy-Session (--continue) im Vollbild öffnen", modes: ["Normal"] },
        { keys: [["Space", "a", "s"]], action: "Kontext an agy senden", desc: "Kopiert @datei#Lzeile in die Zwischenablage und öffnet agy", modes: ["Normal", "Visual"] },
        { keys: [["Strg+a", "v"], ["Strg+a", "s"], ["Strg+a", "c"]], action: "TMUX Splits & Fenster", desc: "Vertikaler Split (v), horizontaler Split (s), neues Fenster (c)", modes: ["TMUX"] },
        { keys: [["Strg+a", "a"], ["Strg+a", "b"]], action: "TMUX agy-Tab / Bar", desc: "agy im eigenen Vollbild-Tab (a) bzw. Statusleiste ein/aus (b)", modes: ["TMUX"] },
      ],
    },
    {
      id: "dap",
      title: "Debugging (nvim-dap)",
      badge: "Rust · PHP · Python · Go",
      accent: "lavender",
      items: [
        { keys: [["Space", "d", "b"], ["Space", "d", "B"]], action: "Breakpoint setzen", desc: "Normaler Breakpoint (db) bzw. mit Bedingung (dB)", modes: ["Normal"] },
        { keys: [["Space", "d", "c"]], action: "Debug Start / Continue", desc: "Startet codelldb / Xdebug / debugpy / Delve inkl. DAP-UI", modes: ["Normal"] },
        { keys: [["Space", "d", "i"], ["Space", "d", "o"], ["Space", "d", "O"]], action: "Step Into / Over / Out", desc: "Einzelschritt-Steuerung im Debugger", modes: ["Normal"] },
        { keys: [["Space", "d", "t"], ["Space", "d", "u"]], action: "Stoppen / DAP-UI", desc: "Debug-Session beenden (dt) bzw. Panels umschalten (du)", modes: ["Normal"] },
      ],
    },
  ],
};
