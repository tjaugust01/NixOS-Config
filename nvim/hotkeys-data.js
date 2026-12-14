// =============================================================================
// Neovim & TMUX Hotkey-Daten (Single Source of Truth für hotkeys.html)
// =============================================================================
// Aufbau:
//   - `essentials`: Hauptseite (Tab 1 "★ Essentials") – deine täglichen Must-Haves
//   - `groups`:     Vollständige Referenz (Tab 2 "Alle Hotkeys")
//
// So passt du Einträge an:
//   1. Einfach eine Zeile im passenden `items`-Array ändern, ergänzen oder löschen.
//   2. `keys` ist eine Liste von Alternativen, jede Alternative eine Tasten-Sequenz:
//      Beispiel: [["Space", "p"], ["F1"]]  ->  [Space] [p] / [F1]
//   3. Alternativ in hotkeys.html oben `✎` aktivieren und `hotkeys-data.js` exportieren.
// =============================================================================

window.HOTKEY_CHEATSHEET = {
  meta: {
    title: "Nvim & TMUX",
    subtitle: "NixOS-Config · DE-QWERTZ · Space = Leader · Strg+a = TMUX Prefix",
    updated: "2026-12-14",
  },

  // Visuelle Merkhilfe für h / j / k / l auf der Essentials-Startseite
  hjklGuide: {
    keys: [
      { key: "h", arrow: "←", label: "Links" },
      { key: "j", arrow: "↓", label: "Runter (Haken nach unten)" },
      { key: "k", arrow: "↑", label: "Hoch" },
      { key: "l", arrow: "→", label: "Rechts" },
    ],
    combos: [
      { keys: [["Strg+h/j/k/l"]], desc: "Fokus zwischen Splits & TMUX-Panes wechseln" },
      { keys: [["Shift+h/l"], ["Shift+←/→"]], desc: "Vorheriger / nächster offener Tab" },
      { keys: [["Alt+j/k"], ["Alt+↓/↑"]], desc: "Zeile / Auswahl runter bzw. hoch schieben" },
      { keys: [["Alt+h/l"], ["Alt+←/→"]], desc: "Zurück / Vor zum letzten Standort (wie Seiten-Maustasten)" },
    ],
  },

  // TAB 1 (Standard / Main Page): Deine wichtigsten Hotkeys
  essentials: [
    {
      id: "ess-tmux",
      title: "TMUX",
      badge: "Prefix = Strg+a",
      accent: "teal",
      items: [
        { keys: [["Alt+q"], ["Alt+1..9"]], action: "TMUX-Tab wechseln", desc: "Alt+q wie Windows Alt+Tab (letzter Tab), Alt+1..9 direkt zu Tab 1–9", modes: ["TMUX"] },
        { keys: [["Strg+a", "c"]], action: "Neuer TMUX-Tab", desc: "Öffnet neuen Vollbild-Tab im aktuellen Projektordner", modes: ["TMUX"] },
        { keys: [["Strg+a", "w"]], action: "TMUX Overview", desc: "Übersicht aller laufenden Sessions & Tabs zum Auswählen", modes: ["TMUX"] },
        { keys: [["dev"], ["dev pfad"]], action: "Projekt starten", desc: "Startet TMUX mit Tab 1: nvim & Tab 2: term (oder verbindet bestehende Session)", modes: ["TMUX"] },
      ],
    },
    {
      id: "ess-windows",
      title: "Neovim: Fenster & Tabs",
      badge: "Space = Leader",
      accent: "sky",
      items: [
        { keys: [["Space", "Q"]], action: "Neovim schließen", desc: "Beendet Neovim komplett (:qa)", modes: ["Normal"] },
        { keys: [["Space", "Pfeile"], ["Strg+Pfeile"]], action: "Split-Größe anpassen", desc: "Bewegt die Trennlinie immer in Pfeilrichtung", modes: ["Normal"] },
        { keys: [["Shift+Tab"], ["Shift+←/→"], ["Shift+h/l"]], action: "Tab wechseln", desc: "Zwischen offenen Dateien / Tabs oben wechseln", modes: ["Normal"] },
        { keys: [["Space", "b", "d"]], action: "Aktuellen Tab schließen", desc: "Schließt den aktuellen Tab/Buffer (egal ob Datei oder agy), Layout bleibt heil", modes: ["Normal"] },
        { keys: [["Space", "b", "o"]], action: "Andere Tabs schließen", desc: "Schließt alle Tabs außer dem aktuellen", modes: ["Normal"] },
        { keys: [["Space", "e"]], action: "Explorer (neo-tree)", desc: "Dateibaum links ein-/ausblenden (Strg+l springt zurück in den Code)", modes: ["Normal"] },
      ],
    },
    {
      id: "ess-search",
      title: "Neovim: Suche & Übersicht",
      badge: "snacks · ripgrep · flash",
      accent: "blue",
      items: [
        { keys: [["Space", "Space"]], action: "Search Everywhere", desc: "Dateien, offene Buffer & Recent Files durchsuchen", modes: ["Normal"] },
        { keys: [["Space", "p"], ["F1"]], action: "Command Palette", desc: "Alle Neovim :Befehle suchen & ausführen", modes: ["Normal"] },
        { keys: [["Space", "f", "k"]], action: "Hotkey-Hilfe", desc: "Alle aktiven Tastenkürzel durchsuchen", modes: ["Normal"] },
        { keys: [["Space", "f", "g"]], action: "Globale Suche (ripgrep)", desc: "Volltextsuche über alle Projektdateien", modes: ["Normal"] },
        { keys: [["Space", "f", "s"]], action: "Structure (Symbole)", desc: "Funktionen, Structs & Methoden der aktuellen Datei", modes: ["Normal"] },
        { keys: [["Space", "f", "d"]], action: "Alle Errors / Diagnostics", desc: "Alle Fehler & Warnungen im gesamten Projekt", modes: ["Normal"] },
        { keys: [["s"]], action: "In-File-Sprung (Flash)", desc: "Direkt zu beliebiger sichtbarer Stelle springen (2 Zeichen tippen)", modes: ["Normal", "Visual"] },
      ],
    },
    {
      id: "ess-code",
      title: "Neovim: Code, Fehler & Editieren",
      badge: "LSP · Navigation",
      accent: "peach",
      items: [
        { keys: [["g", "d"]], action: "Go to Definition", desc: "Zur Definition des Symbols springen", modes: ["Normal"] },
        { keys: [["g", "r"]], action: "Find References", desc: "Alle Verwendungen im Projekt anzeigen", modes: ["Normal"] },
        { keys: [["Alt+←/→"], ["Alt+h/l"], ["Maus-Seite"]], action: "Letzter Standort (Zurück/Vor)", desc: "Wie JetBrains Seiten-Maustasten nach gd / Sprüngen (auch Strg+o / Strg+i)", modes: ["Normal"] },
        { keys: [["Space", "r", "n"]], action: "Refactor / Umbenennen", desc: "Symbol projektweit per LSP umbenennen", modes: ["Normal"] },
        { keys: [["Space", "c", "a"]], action: "Code Actions", desc: "Quick-Fixes, Imports & Refactorings (Alt+Enter)", modes: ["Normal", "Visual"] },
        { keys: [["Space", "d", "n"], ["Space", "d", "p"]], action: "Nächster / vorh. Fehler", desc: "Springt zwischen Diagnostics inkl. Popup (ohne AltGr)", modes: ["Normal"] },
        { keys: [["Space", "d", "l"]], action: "Voller Fehler (Popup)", desc: "Zeigt die komplette Fehlermeldung der aktuellen Zeile", modes: ["Normal"] },
        { keys: [["y"], ["d"], ["p"]], action: "Copy / Cut / Paste", desc: "Kopieren (yy = Zeile), Ausschneiden (dd), Einfügen (p)", modes: ["Normal", "Visual"] },
        { keys: [["Alt+↑/↓"], ["Alt+k/j"]], action: "Zeile / Auswahl schieben", desc: "Aktuelle Zeile oder markierten Block hoch / runter bewegen", modes: ["Normal", "Visual"] },
        { keys: [["u"]], action: "Undo", desc: "Letzte Änderung rückgängig (Autosave & Cargo-Check laufen nach 500 ms neu)", modes: ["Normal"] },
      ],
    },
  ],

  // TAB 2: Vollständige Hotkey-Referenz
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
        { keys: [["g", "d"]], action: "Go to Definition", desc: "Zur Definition springen (mit Alt+← oder Strg+o zurück)", modes: ["Normal"], pinned: true },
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
        { keys: [["Space", "f", "s"]], action: "Symbole in Datei (Structure)", desc: "Funktionen, Structs, Methoden der aktuellen Datei", modes: ["Normal"], pinned: true },
        { keys: [["Space", "f", "S"]], action: "Symbole im Projekt", desc: "Workspace-weite Symbolsuche", modes: ["Normal"] },
        { keys: [["Space", "f", "d"]], action: "Alle Diagnostics / Errors", desc: "Alle Fehler & Warnungen im Workspace durchsuchen", modes: ["Normal"], pinned: true },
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
        { keys: [["Space", "d", "l"]], action: "Fehler-Popup der Zeile", desc: "Vollständige Fehlermeldung der aktuellen Zeile anzeigen", modes: ["Normal"], pinned: true },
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
        { keys: [["v"], ["V"], ["Strg+q"]], action: "Markieren (Visual)", desc: "Zeichenweise (v), ganze Zeilen (V) oder Spaltenblock (Strg+q; Strg+v pastet in Windows Terminal)", modes: ["Normal"] },
        { keys: [["u"], ["Strg+r"]], action: "Undo / Redo", desc: "Rückgängig / Wiederholen (Autosave & Cargo-Check laufen nach 500 ms neu)", modes: ["Normal"], pinned: true },
        { keys: [["."]], action: "Letzte Aktion wiederholen", desc: "Wiederholt die letzte Änderung direkt am Cursor", modes: ["Normal"] },
        { keys: [["d", "i", "w"], ["c", "i", "w"]], action: "Wort löschen / ersetzen", desc: "Wort unter Cursor löschen (diw) bzw. direkt neu tippen (ciw)", modes: ["Normal"], pinned: true },
        { keys: [["c", "i", "\""], ["c", "i", "("], ["c", "i", "{"]], action: "Inhalt in Klammern ersetzen", desc: "Löscht Inhalt innerhalb \"\", () oder {} und startet Insert-Mode", modes: ["Normal"] },
        { keys: [["y", "y"], ["d", "d"], ["p"]], action: "Kopieren / Ausschneiden / Paste", desc: "Ganze Zeile in Windows-Zwischenablage kopieren, ausschneiden oder einfügen", modes: ["Normal"], pinned: true },
        { keys: [["Alt+↑/↓"], ["Alt+k/j"]], action: "Zeile / Auswahl verschieben", desc: "Aktuelle Zeile oder markierten Block hoch / runter schieben", modes: ["Normal", "Visual"], pinned: true },
        { keys: [["<"], [">"]], action: "Einrücken / Ausrücken", desc: "Rückt Auswahl ein/aus und behält die Markierung", modes: ["Visual"] },
        { keys: [["Alt+←/→"], ["Alt+h/l"], ["Maus-Seite"]], action: "Letzter Standort (Zurück / Vor)", desc: "Sprung-Historie zurück/vor wie JetBrains Seiten-Maustasten (auch Strg+o / Strg+i)", modes: ["Normal"], pinned: true },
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
        { keys: [["q"]], action: "Hilfsfenster schließen", desc: "Schließt Lazy, LspInfo, ConformInfo, help, checkhealth, Diff-Float", modes: ["Normal"], pinned: true },
        { keys: [["Space", "q"], ["Space", "Q"]], action: "Fenster / Neovim schließen", desc: "Aktives Fenster schließen (:q) bzw. Neovim komplett beenden (:qa)", modes: ["Normal"], pinned: true },
        { keys: [["Space", "s", "v"], ["Space", "s", "h"]], action: "Split vertikal / horizontal", desc: "Neues Split-Fenster rechts bzw. unten (auch Strg+w v / s)", modes: ["Normal"] },
        { keys: [["Strg+w", "="], ["Strg+w", "o"]], action: "Splits ausrichten / allein", desc: "Alle Splits gleich groß machen bzw. alle anderen schließen", modes: ["Normal"] },
        { keys: [["Space", "Pfeile"], ["Strg+Pfeile"]], action: "Split-Größe anpassen", desc: "Bewegt die Trennlinie immer in Pfeilrichtung", modes: ["Normal"], pinned: true },
        { keys: [["Shift+Tab"], ["Shift+←/→"], ["Shift+h/l"]], action: "Zwischen offenen Tabs wechseln", desc: "Schaltet durch alle offenen Tabs oben (Shift+h/← zurück, Shift+l/→ vor)", modes: ["Normal"], pinned: true },
        { keys: [["Space", "b", "d"], ["Space", "b", "o"]], action: "Tab schließen / andere zu", desc: "Aktuellen Tab schließen (egal was drin ist) bzw. alle anderen Tabs schließen", modes: ["Normal"], pinned: true },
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
        { keys: [["Rechtsklick"], ["g", "a"], ["g", "u"], ["g", "d"], ["g", "r"]], action: "Git im Explorer (neo-tree)", desc: "Im Dateibaum per Rechtsklick oder ga/gu/gd/gr: Stage, Unstage, Diff, Verwerfen", modes: ["Normal"] },
      ],
    },
    {
      id: "terminal",
      title: "Terminal, Antigravity & TMUX",
      badge: "TMUX Prefix = Strg+a",
      accent: "teal",
      items: [
        { keys: [["dev"], ["dev pfad"]], action: "Projekt-Workspace starten", desc: "Startet TMUX mit Tab 1: nvim & Tab 2: term (Wechsel: Alt+1/2 oder Alt+q)", modes: ["TMUX"], pinned: true },
        { keys: [["Alt+1..9"]], action: "TMUX-Tab direkt wählen", desc: "Ohne Prefix direkt zu Tab 1 (nvim), 2 (term), 3 (agy) springen", modes: ["TMUX"], pinned: true },
        { keys: [["Alt+q"], ["Strg+a", "Strg+a"]], action: "TMUX letzter Tab (Alt+Tab)", desc: "Wechselt wie Windows Alt+Tab zwischen den letzten beiden TMUX-Tabs", modes: ["TMUX"], pinned: true },
        { keys: [["Strg+a", "w"]], action: "TMUX Overview", desc: "Interaktive Übersicht aller Sessions & Tabs", modes: ["TMUX"], pinned: true },
        { keys: [["Strg+a", "c"], ["Strg+a", "v"], ["Strg+a", "s"]], action: "TMUX Neuer Tab / Splits", desc: "Neuer Tab (c), Split rechts (v), Split unten (s)", modes: ["TMUX"] },
        { keys: [["Strg+a", "a"], ["Strg+a", "b"]], action: "TMUX agy-Tab / Bar", desc: "agy im eigenen Vollbild-Tab (a) bzw. Statusleiste ein/aus (b)", modes: ["TMUX"] },
        { keys: [["Strg+h"], ["Strg+j"], ["Strg+k"], ["Strg+l"]], action: "Split- & Pane-Wechsel", desc: "Nahtlos zwischen Neovim-Splits und TMUX-Panes navigieren", modes: ["Normal", "Terminal", "TMUX"], pinned: true },
        { keys: [["Alt+t"], ["Space", "t", "t"], ["Strg+ö"]], action: "Bottom-Terminal", desc: "Unten angedocktes Terminal ein-/ausblenden (wie Alt+F12)", modes: ["Normal", "Terminal"], pinned: true },
        { keys: [["Space", "t", "f"]], action: "Floating-Terminal", desc: "Schwebendes Terminal (85 % × 80 %) ein-/ausblenden", modes: ["Normal", "Terminal"] },
        { keys: [["Esc", "Esc"]], action: "Terminal-Mode verlassen", desc: "Im Terminal in den Normal-Mode wechseln (zum Scrollen/Kopieren)", modes: ["Terminal"], pinned: true },
        { keys: [["Alt+a"], ["Space", "a", "a"]], action: "Antigravity (agy) Editor-Tab", desc: "Öffnet/wechselt agy als normalen Editor-Tab in der Tab-Leiste (wie JetBrains Air)", modes: ["Normal", "Terminal"], pinned: true },
        { keys: [["Space", "a", "c"]], action: "Antigravity fortsetzen", desc: "Letzte agy-Session (--continue) öffnen", modes: ["Normal"] },
        { keys: [["Space", "a", "s"]], action: "Kontext an agy senden", desc: "Fügt @datei#Lzeile direkt in den agy-Prompt ein (und kopiert es zusätzlich)", modes: ["Normal", "Visual"] },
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
