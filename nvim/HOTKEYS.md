# Neovim & TMUX Hotkey-Dokumentation

> **`<Leader>` = `Space` (Leertaste)**  
> Wenn du `<Space>` drückst und kurz wartest (~250 ms), zeigt **`which-key`** automatisch alle verfügbaren Untermenüs und Kürzel direkt unten am Bildschirm an.

---

## 0. Neovim / Vim Grundsteuerung (Standard-Hotkeys)

### Modi & Text eingeben (Editieren)
| Aktion | Shortcut | Beschreibung |
| :--- | :--- | :--- |
| **Normal-Mode (zurück)** | `<Esc>` | Beendet Insert-/Visual-Mode und kehrt in den Befehlsmodus zurück |
| **Einfügen vor / nach Cursor** | `i` / `a` | Wechselt in den Insert-Mode zum Tippen |
| **Am Zeilenanfang / Zeilenende tippen** | `I` / `A` | Springt an Zeilenanfang bzw. Zeilenende und startet Insert-Mode |
| **Neue Zeile darunter / darüber** | `o` / `O` | Legt neue Zeile an und startet direkt im Insert-Mode |
| **Markieren (Visual Mode)** | `v` / `V` / `<C-q>` | Zeichenweise (`v`), ganze Zeilen (`V`) oder Block-Auswahl (`Strg+q`, da `Strg+v` in Windows Terminal einfügt) |

### Dateien speichern, öffnen & beenden
*(Hinweis: **Autosave** ist standardmäßig aktiv und speichert beim Verlassen des Insert-Modes, Buffer-Wechsel oder Fokusverlust automatisch. Mit `<Leader>ua` umschaltbar.)*

| Aktion | Shortcut / Befehl | Beschreibung |
| :--- | :--- | :--- |
| **Datei speichern** | `:w` (oder `<Leader>w`) | Speichert aktuelle Datei |
| **Alle Dateien speichern** | `:wa` | Speichert alle offenen geänderten Dateien |
| **Speichern & schließen** | `:wq` oder `ZZ` | Speichert und schließt das aktuelle Fenster |
| **Schließen (ohne Speichern)** | `:q` / `:q!` | Schließt Fenster (`:q!` verwirft ungespeicherte Änderungen) |
| **Neovim komplett beenden** | `:qa` (oder `<Leader>Q`) | Beendet alle Fenster (`:qa!` erzwingt Beenden) |
| **Datei öffnen / neu anlegen** | `:e pfad/datei.rs` | Öffnet bestehende Datei oder legt sie beim Speichern neu an |
| **Projektordner wechseln** | `:cd ~/pfad` (oder `<Leader>fp`) | Wechselt das aktuelle Arbeitsverzeichnis |

### Bewegung & Navigation
| Aktion | Shortcut | Beschreibung |
| :--- | :--- | :--- |
| **Cursor bewegen** | `h` / `j` / `k` / `l` | Links / runter / hoch / rechts |
| **Wort vor / zurück / Wortende** | `w` / `b` / `e` | Springt wortweise durch die Zeile |
| **Zeilenanfang / erster Text / Zeilenende** | `0` / `^` / `$` | Schnelle horizontale Sprünge in der Zeile |
| **Dateianfang / Dateiende / Zeile N** | `gg` / `G` / `42G` | Springt ganz nach oben, unten oder zu Zeile 42 |
| **Passende Klammer** | `%` | Springt zwischen `()`, `{}`, `[]` hin und her |
| **Zurück / Vor in Sprung-Historie** | `<C-o>` / `<C-i>` | Wie JetBrains `Ctrl+Alt+Left/Right` (nach `gd` einfach `<C-o>`!) |

### Bearbeiten, Löschen, Kopieren & Rückgängig
| Aktion | Shortcut | Beschreibung |
| :--- | :--- | :--- |
| **Undo / Redo** | `u` / `<C-r>` | Letzte Änderung rückgängig machen / wiederherstellen |
| **Letzte Aktion wiederholen** | `.` | Wiederholt die letzte Bearbeitung am aktuellen Cursor |
| **Zeichen / ganze Zeile löschen** | `x` / `dd` | Löscht Zeichen bzw. schneidet ganze Zeile aus |
| **Wort löschen / neu tippen** | `diw` / `ciw` | `diw` löscht das Wort unter dem Cursor, `ciw` ersetzt es direkt im Insert-Mode |
| **Inhalt in Klammern/Quotes ersetzen** | `ci"` / `ci(` / `ci{` | Löscht Inhalt innerhalb `""`, `()` oder `{}` und startet Insert-Mode |
| **Zeile kopieren (Yank)** | `yy` (oder `y` im Visual-Mode) | Kopiert in die System-/Windows-Zwischenablage |
| **Einfügen (Paste)** | `p` / `P` | Fügt nach bzw. vor dem Cursor ein |

### Suchen & Ersetzen in der Datei
| Aktion | Shortcut / Befehl | Beschreibung |
| :--- | :--- | :--- |
| **Vorwärts / rückwärts suchen** | `/begriff` / `?begriff` | Springt mit `n` / `N` zum nächsten / vorherigen Treffer |
| **Wort unter Cursor suchen** | `*` | Sucht direkt alle Vorkommen des aktuellen Worts |
| **Suchen & Ersetzen** | `:%s/alt/neu/gc` | Ersetzt in der ganzen Datei mit Bestätigung (`g` = alle pro Zeile, `c` = fragen) |

### Fenster-Steuerung (Vim-Standard `Ctrl+w`)
| Aktion | Shortcut | Beschreibung |
| :--- | :--- | :--- |
| **Split vertikal / horizontal** | `<C-w> v` / `<C-w> s` | Alternativ zu `<Leader>sv` / `<Leader>sh` |
| **Fenster schließen / nur dieses behalten** | `<C-w> q` / `<C-w> o` | Schließt aktuelles bzw. alle anderen Splits |
| **Splits gleichmäßig ausrichten** | `<C-w> =` | Setzt alle Fenster wieder auf gleiche Größe |

---

## 1. JetBrains- & VSCode-Äquivalente

| Aktion | Shortcut | Modus | Beschreibung |
| :--- | :--- | :--- | :--- |
| **Search Everywhere** (`Shift+Shift`) | `<Space><Space>` | Normal | Fuzzy-Suche über Projektdateien, offene Buffer & zuletzt genutzte Dateien |
| **Command Palette** (`Ctrl+Shift+P`) | `<Leader>p` oder `<F1>` | Normal | Durchsuchbare Liste aller Neovim-Befehle |
| **Ordnerstruktur links** | `<Leader>e` | Normal | Dateibaum (`neo-tree`) links ein-/ausblenden |
| **Aktuelle Datei im Baum zeigen** | `<Leader>E` | Normal | Dateibaum öffnen und aktuelle Datei markieren |
| **Extend Selection** (`Ctrl+W`) | `<C-Space>` (oder `<C-@>`) | Normal, Visual | Auswahl semantisch über den AST erweitern (`Wort → Ausdruck → Block → Funktion`) |
| **Shrink Selection** | `<BS>` (Backspace) | Visual | Semantische Auswahl wieder um eine Stufe verkleinern |
| **Definition / Referenzen** | `gd` / `gr` | Normal | Zur Definition / zu allen Referenzen springen (via Snacks Picker) |
| **Klick-Navigation** | `<C-LeftMouse>` / `<A-LeftMouse>` | Normal | Zur Definition springen (`Alt+Klick` als Fallback für Windows Terminal) |

---

## 2. Suche & Navigation (`snacks.nvim` & `flash.nvim`)

| Aktion | Shortcut | Modus | Beschreibung |
| :--- | :--- | :--- | :--- |
| **Projekt wechseln (Picker)** | `<Leader>fp` | Normal | Git-Projekte durchsuchen und Arbeitsverzeichnis wechseln |
| **Dateien suchen** | `<Leader>ff` | Normal | Alle Projektdateien durchsuchen |
| **Live-Grep (Textsuche)** | `<Leader>fg` | Normal | Volltextsuche über das gesamte Projekt (`ripgrep`) |
| **Wort/Auswahl greppen** | `<Leader>fw` | Normal, Visual | Sucht das Wort unter dem Cursor bzw. die Markierung im Projekt |
| **Zuletzt geöffnete Dateien** | `<Leader>fr` | Normal | Recent Files Picker |
| **Offene Buffer wechseln** | `<Leader>fb` oder `<Leader>,` | Normal | Schneller Wechsel zwischen offenen Dateien (ersetzt Tabline) |
| **Symbole in Datei** | `<Leader>fs` | Normal | Funktionen, Klassen, Methoden der aktuellen Datei |
| **Symbole im Projekt** | `<Leader>fS` | Normal | Workspace-weite Symbolsuche |
| **Alle Diagnostics suchen** | `<Leader>fd` | Normal | Alle Fehler/Warnungen im Workspace durchsuchen |
| **Keymaps durchsuchen** | `<Leader>fk` | Normal | Alle aktiven Tastenkürzel durchsuchen |
| **Hilfe durchsuchen** | `<Leader>fh` | Normal | Neovim-Dokumentation durchsuchen |
| **Flash Jump** | `s` | Normal, Visual, Operator | Direkt zu beliebiger Stelle im sichtbaren Text springen (2 Zeichen tippen) |
| **Flash Treesitter Select** | `S` | Normal, Visual, Operator | Beliebigen Syntax-Block visuell per Label auswählen |

---

## 3. Autocomplete & Snippets (`blink.cmp`)

| Aktion | Shortcut | Modus | Beschreibung |
| :--- | :--- | :--- | :--- |
| **Vorschlag übernehmen** | `<Enter>` | Insert | Ausgewählten LSP-/Snippet-Vorschlag einfügen (`preset = "enter"`) |
| **Nächster / vorheriger Eintrag** | `<C-n>` / `<C-p>` (oder Pfeile) | Insert | Im Completion-Menü navigieren |
| **Menü / Docs manuell öffnen** | `<C-Space>` | Insert | Autocomplete oder Dokumentationsfenster sofort ein-/ausblenden |
| **Menü schließen** | `<C-e>` | Insert | Completion-Popup abbrechen |
| **Nächster Snippet-Platzhalter** | `<Tab>` | Insert | Zum nächsten Parameter/Platzhalter im Snippet springen |
| **Vorheriger Snippet-Platzhalter** | `<S-Tab>` | Insert | Zum vorherigen Snippet-Platzhalter zurückspringen |

---

## 4. LSP, Refactoring, Diagnostics & Formatting

| Aktion | Shortcut | Modus | Beschreibung |
| :--- | :--- | :--- | :--- |
| **Go to Declaration / Impl / Type** | `gD` / `gI` / `gy` | Normal | Deklaration / Implementierung / Typ-Definition öffnen |
| **Hover-Dokumentation** | `K` | Normal | Typ-Info & Doku zum Symbol unter dem Cursor |
| **Symbol umbenennen** (`Shift+F6`) | `<Leader>rn` | Normal | LSP-Rename über alle Projektdateien |
| **Code Actions** (`Alt+Enter`) | `<Leader>ca` | Normal, Visual | Quick-Fixes, Imports, Refactorings |
| **Nächster / vorheriger Fehler** | `<Leader>dn` / `<Leader>dp` | Normal | AltGr-freie Alternative zu `]d` / `[d` |
| **Fehler-Popup der Zeile** | `<Leader>dl` | Normal | Zeigt vollständige Fehlermeldung der aktuellen Zeile |
| **Buffer formatieren** | `<Leader>cf` | Normal, Visual | Formatiert über `conform.nvim` (`rustfmt`, `php-cs-fixer`, `prettierd`, `ruff`, `nixfmt`, …) |
| **Format-on-Save an/aus** | `<Leader>uf` | Normal | Automatisches Formatieren beim Speichern umschalten |
| **Inlay Hints an/aus** | `<Leader>uh` | Normal | Inline-Typ- & Parameter-Hinweise ein-/ausblenden |

---

## 5. Basis-Editing, Splits & Buffer (`keymaps.lua`)

| Aktion | Shortcut | Modus | Beschreibung |
| :--- | :--- | :--- | :--- |
| **Zeilenweise auf Wrapped Lines** | `j` / `k` | Normal, Visual | Bewegt sich optisch Zeile für Zeile (bei Zähler wie `5j` normal) |
| **Zentriertes Scrollen & Suchen** | `<C-d>` / `<C-u>`, `n` / `N` | Normal | Hält den Cursor nach Sprüngen in der Bildschirmmitte |
| **Such-Highlight löschen** | `<Esc>` | Normal | Entfernt farbige Treffer-Markierungen nach `/` |
| **Einrücken ohne Auswahlverlust** | `<` / `>` | Visual | Rückt ein/aus und behält die Markierung |
| **Markierte Zeilen verschieben** | `<A-j>` / `<A-k>` | Visual | Verschiebt markierten Block nach unten/oben |
| **Speichern / Schließen / Beenden** | `<Leader>w` / `<Leader>q` / `<Leader>Q` | Normal | Datei speichern / Fenster schließen / Neovim komplett beenden |
| **Split vertikal / horizontal** | `<Leader>sv` / `<Leader>sh` | Normal | Neues Split-Fenster rechts / unten öffnen |
| **Buffer/Tab schließen / wechseln** | `<Leader>bd` / `<S-h>` / `<S-l>` | Normal | Aktuellen Tab schließen / zum vorherigen oder nächsten Tab wechseln (auch per Mausklick oben!) |
| **Tab anpinnen / andere schließen** | `<Leader>bp` / `<Leader>bo` | Normal | Tab oben anpinnen bzw. alle anderen Tabs schließen (`<Leader>bh`/`<Leader>bl` links/rechts) |
| **Tab-Leiste oben an/aus** | `<Leader>ut` | Normal | Blendet die offene-Dateien-Leiste oben bei Bedarf aus/ein |
| **Split-Größe anpassen** | `<C-Up/Down/Left/Right>` | Normal | Fensterhöhe/-breite schnell anpassen |
| **Autosave an/aus** | `<Leader>ua` | Normal | Automatisches Speichern (InsertLeave / BufLeave / FocusLost) umschalten |
| **Zeilenumbruch an/aus** | `<Leader>uw` | Normal | `wrap` umschalten |
| **Hilfsfenster schließen** | `q` | Help, Quickfix, Health | Schließt Hilfs- & Info-Fenster sofort mit `q` |

---

## 6. Git & Lazygit (`git.lua`)

| Aktion | Shortcut | Modus | Beschreibung |
| :--- | :--- | :--- | :--- |
| **Lazygit (Vollbild-Float)** | `<Leader>gg` | Normal | Öffnet `lazygit` im Floating-Fenster (`q` schließt wieder) |
| **Git-Log / Git-Status Picker** | `<Leader>gl` / `<Leader>gf` | Normal | Commit-Verlauf oder geänderte Dateien durchsuchen |
| **Nächster / vorheriger Git-Hunk** | `<Leader>gn` / `<Leader>gp` (oder `]h` / `[h`) | Normal | Zwischen Änderungen in der Datei springen |
| **Hunk stagen / zurücksetzen** | `<Leader>gs` / `<Leader>gr` | Normal | Einzelnen Änderungsblock für Commit vormerken oder verwerfen |
| **Hunk-Diff-Vorschau** | `<Leader>gh` | Normal | Zeigt die Änderung der aktuellen Stelle als Popup |
| **Git Blame der Zeile** | `<Leader>gb` | Normal | Blendet Autor & Commit-Info am Zeilenende ein/aus |

---

## 7. Terminal, Antigravity (`agy`) & TMUX

### Neovim-Terminal & Antigravity (`terminal.lua`)
| Aktion | Shortcut | Modus | Beschreibung |
| :--- | :--- | :--- | :--- |
| **Split-Navigation (Vim & TMUX)** | `<C-h>` / `<C-j>` / `<C-k>` / `<C-l>` | Normal | Nahtlos zwischen Neovim-Splits und TMUX-Panes wechseln |
| **Bottom-Terminal ein/aus** | `<Leader>tt` oder `<M-t>` (oder `<C-ö>`) | Normal, Terminal | Unten angedocktes Terminal (30 % Höhe, JetBrains `Alt+F12`) |
| **Floating-Terminal ein/aus** | `<Leader>tf` | Normal, Terminal | Schwebendes Terminal (85 % × 80 %) |
| **Terminal-Insert-Modus verlassen** | `<Esc><Esc>` | Terminal | In den Normal-Mode im Terminal wechseln (zum Scrollen/Kopieren) |
| **Antigravity Vollbild ein/aus** | `<Leader>aa` | Normal, Terminal | Öffnet/versteckt `agy` als 96 % × 94 % Overlay (Session bleibt aktiv!) |
| **Letzte Antigravity-Session fortsetzen** | `<Leader>ac` | Normal | Startet `agy --continue` im Vollbild-Overlay |
| **Datei/Zeile an Antigravity senden** | `<Leader>as` | Normal, Visual | Kopiert `@datei#Lzeile` in die Zwischenablage und öffnet `agy` |

### TMUX (`modules/tmux.nix`, Prefix = `Ctrl+a`)
| Aktion | Shortcut | Beschreibung |
| :--- | :--- | :--- |
| **Neuer Split vertikal / horizontal** | `Ctrl+a` dann `v` / `s` | Teilt Pane im aktuellen Arbeitsverzeichnis |
| **Neues Tab / Fenster** | `Ctrl+a` dann `c` | Öffnet neues TMUX-Fenster im aktuellen Ordner |
| **Antigravity Vollbild-Tab** | `Ctrl+a` dann `a` | Öffnet `agy` in einem eigenen TMUX-Fenster |
| **Statusleiste ein/aus** | `Ctrl+a` dann `b` | Blendet TMUX-Leiste für maximalen Platz aus/ein |
| **Pane wechseln / Größe ändern** | `Ctrl+h/j/k/l` bzw. `Ctrl+a` + `H/J/K/L` | Pane-Fokus wechseln oder Größe anpassen |

---

## 8. Debugging (`dap.lua`, Lazy-Loaded)

| Aktion | Shortcut | Modus | Beschreibung |
| :--- | :--- | :--- | :--- |
| **Breakpoint setzen/löschen** | `<Leader>db` | Normal | Normaler Breakpoint |
| **Bedingter Breakpoint** | `<Leader>dB` | Normal | Breakpoint mit Bedingungs-Eingabe |
| **Start / Continue** | `<Leader>dc` | Normal | Lädt `nvim-dap` + UI und startet/setzt Debugging fort |
| **Step Into / Over / Out** | `<Leader>di` / `<Leader>do` / `<Leader>dO` | Normal | Einzelschritt-Steuerung |
| **Debugging beenden / UI togglen** | `<Leader>dt` / `<Leader>du` | Normal | Session stoppen / DAP-Panels ein-/ausblenden |
