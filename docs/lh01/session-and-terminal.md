# Sitzung und Terminal / Session and terminal

DE: Für die ersten manuellen Build-, Import- und Bedienproben auf Mac A siehe
[Manueller Einstieg auf Mac A](manual-smoke-test-maca.md).

EN: For first manual build, import and usage checks, see
[Manual first run on Mac A](manual-smoke-test-maca.md).

## Ubuntu 26.04 ARM64

DE: Verwende eine ARM64-Ausgabe von PowerShell ab 7.6.4 unter Ubuntu 26.04
mit glibc. Für den Build und den Test brauchst du das SDK aus `global.json`,
Python 3 und einen C-Compiler (`cc`) mit glibc-Entwicklungsheadern. Starte `pwsh`
in einem interaktiven VT-Terminal mit `TERM=xterm` oder `TERM=xterm-256color`
und führe im Repository den folgenden Block aus. Das temporäre Buildverzeichnis
liegt außerhalb des Checkouts. B01 vergleicht die C#-Struktur für den
Terminalzustand mit dem nativen Linux-Header.

EN: Use an ARM64 edition of PowerShell 7.6.4 or later on Ubuntu 26.04 with glibc.
Build and verification require the SDK specified in `global.json`, Python 3
and a C compiler (`cc`) with glibc development headers. Start `pwsh` in an
interactive VT terminal with `TERM=xterm` or `TERM=xterm-256color` and run this
block from the repository. The temporary build directory is outside the
checkout. B01 compares the managed terminal state structure with the native
Linux header.

```powershell
$proof = mktemp -d /tmp/show-commandtui400-arm64.XXXXXX
if ($LASTEXITCODE -ne 0) { throw 'Unable to create proof directory' }
$build = Join-Path $proof 'build'
pwsh -NoProfile -File ./tests/feasibility/lh01/Invoke-Lh01ContractProof.ps1 -CaseId B01 -BuildRoot $build
if ($LASTEXITCODE -ne 0) { throw 'LH-01 build or ABI check failed' }
Import-Module (Join-Path $build 'ShowCommandTui400/bin/net10.0/ShowCommandTui400.psd1') -ErrorAction Stop
Show-CommandTui400
```

DE: F1 öffnet die Hilfe, Alt+X beendet die Oberfläche. Starte das Cmdlet erneut
und brich mit Strg+C ab. Prüfe nach beiden Durchläufen, ob dieselbe Sitzung
wieder Eingaben annimmt. Für die automatisierte Suite in der Sandbox verwende
aus einem sauberen Checkout den folgenden Befehl. `suite-result.json`
dokumentiert Ubuntu-Version, Host-Architektur, PowerShell-Version und Commit.
Die GitHub-Jobs auf `ubuntu-26.04-arm` führen dieselbe Suite im Pseudoterminal
mit PowerShell 7.6.4, 7.6.6 und 7.7.0 aus und speichern eigene Belege.
Praktische Terminal- und Barrierefreiheitsabnahmen bleiben gesondert.

EN: F1 opens help and Alt+X exits. Start the cmdlet again and cancel with Ctrl+C.
Check that the same shell accepts input after both runs. For the automated
sandbox suite, run the following command from a clean checkout.
`suite-result.json` records the Ubuntu version, host architecture, PowerShell
version and commit. The `ubuntu-26.04-arm` GitHub jobs run the same suite in a
pseudoterminal with PowerShell 7.6.4, 7.6.6 and 7.7.0 and keep separate evidence.
Practical terminal and accessibility acceptance remain separate.

```bash
proof=$(mktemp -d /tmp/show-commandtui400-arm64.XXXXXX) &&
  python3 tests/feasibility/lh01/run-product-suite.py \
    --scope linux-arm64-sandbox --output-root "$proof/suite"
```

DE: Am 29.11.2026 erfüllten alle 20 Fälle in der Sandbox mit Ubuntu 26.04.1,
`aarch64`, glibc 2.43, PowerShell 7.6.9 ARM64 und .NET 10.0.15 die erwarteten
Ergebnisse. Teststand `53f97a4f78bef0d1990d792d8e44ec06bfda8058` ist ein
isolierter Prüfcommit auf Basis von `526ad55`. Der ABI-Test bestätigte 60 Byte
und 32 Steuerzeichen. Der absichtlich ausgelöste Wiederherstellungsfehler S07
lieferte wie erwartet `Fail`. Start, Beenden und Abbrechen bestanden zusätzlich
mit den drei geprüften CI-Archiven. Die separaten GitHub-Ergebnisse stehen bei
[PR #79](https://github.com/hindermath/Show-CommandTui400/pull/79/checks).

EN: On 29 November 2026 all 20 cases matched their expected results in the
Ubuntu 26.04.1 sandbox with `aarch64`, glibc 2.43, ARM64 PowerShell 7.6.9 and
.NET 10.0.15. The isolated verification commit
`53f97a4f78bef0d1990d792d8e44ec06bfda8058` is based on `526ad55`. The ABI probe
confirmed 60 bytes and 32 control characters. The injected restoration failure
S07 returned `Fail` as expected. Start, exit and cancel also passed with the
three verified CI archives. See the separate GitHub results for
[PR #79](https://github.com/hindermath/Show-CommandTui400/pull/79/checks).

### GitHub-Nachweis auf `main` / GitHub evidence on `main`

DE: Am 29.11.2026 wurden beide GitHub-Actions-Läufe nach dem Merge von PR #79
auf `main` durch einen Push ausgelöst. GitHub meldet für beide Läufe `success`+auf Commit `c5ed07edb8f4e0ec219dce95bd913ac3d76cee22`. Alle sieben Produktjobs
waren grün, darunter die drei ARM64-Jobs. Die GSDB-Regression war auf allen
drei Plattformen erfolgreich, ebenso die separate Prüfung der Quellnavigation.
Die Ergebnisse belegen die ausgeführten automatisierten Prüfungen. Die
praktische Terminal- und Barrierefreiheitsabnahme bleibt gesondert.

EN: On 29 November 2026 a push to `main` triggered both GitHub Actions runs
after PR #79 was merged. GitHub reports `success` for both runs on commit
`c5ed07edb8f4e0ec219dce95bd913ac3d76cee22`. All seven product jobs passed,
including the three ARM64 jobs. The GSDB regression passed on all three
platforms, as did the separate source navigation check. These results cover
the automated checks that ran. Practical terminal and accessibility acceptance
remains separate.

| Prüfung / Check | Erfolgreiche Jobs / Successful jobs | GitHub Actions |
| --- | --- | --- |
| LH-01 auf Ubuntu 26.04 ARM64 / LH-01 on Ubuntu 26.04 ARM64 | PowerShell [7.6.4](https://github.com/hindermath/Show-CommandTui400/actions/runs/46278128863/job/141393926309), [7.6.6](https://github.com/hindermath/Show-CommandTui400/actions/runs/46278128863/job/141393926469), [7.7.0](https://github.com/hindermath/Show-CommandTui400/actions/runs/46278128863/job/141393926335) | [LH-01 Product Automation](https://github.com/hindermath/Show-CommandTui400/actions/runs/46278128863) |
| GSDB 3.4.4 | [Ubuntu 22.04](https://github.com/hindermath/Show-CommandTui400/actions/runs/46278128858/job/141393926036), [macOS 15](https://github.com/hindermath/Show-CommandTui400/actions/runs/46278128858/job/141393925994), [Windows Server 2022](https://github.com/hindermath/Show-CommandTui400/actions/runs/46278128858/job/141393926069) und Quellnavigation / and source navigation | [GSDB Pilot Contracts](https://github.com/hindermath/Show-CommandTui400/actions/runs/46278128858) |

**Documentation Impact: UpdateRequired.** DE: Für Entwickler und Prüfer führt
der Leserpfad von Sitzung und Terminal über Build und Modulimport zur
ARM64-Suite und zu den GitHub-Nachweisen. EN: Developers and reviewers can
follow session and terminal setup through build and module import to the
ARM64 suite and GitHub evidence.

## DE — Historischer Stand T018–T036

Der folgende Abschnitt beschreibt die erste gelieferte Generation. Aktuell ergänzt
die Tastatursektion unten T037–T044 und erweitert die Remapoberfläche.

`Show-CommandTui400` öffnet eine einfache Hilfe-/Ende-Ansicht in der aktuellen
PowerShell-Sitzung. Voraussetzung: ConsoleHost, PowerShell mindestens7.6.4,
Host-.NET10, interaktive Eingabe/Ausgabe und unterstützte Terminalfähigkeit.
Mac A wurde mit7.6.6 geprüft. macOS unterstützt derzeit arm64, Linux glibc/x64;
Unix verlangt TERM=xterm oder xterm-256color und Virtual-Terminal-Unterstützung.
Windows nutzt native Console-APIs. Fremde OS-Adapter haben bisher Double-Nachweise.

Build aus dem Repository mit `Invoke-Lh01ContractProof.ps1 -CaseId B01 -BuildRoot`
und einem neuen kanonischen externen Verzeichnis, etwa `/private/tmp/lh01-build`.
Unter Windows einen expliziten neuen Pfad verwenden. Der Testeinstieg nutzt den
laufenden PSHOME und gesperrte Pakete; keine Werkzeuge eigenmächtig installieren.
Danach das erzeugte `ShowCommandTui400/bin/net10.0/ShowCommandTui400.psd1` importieren
und `Show-CommandTui400` aufrufen. Build-/Testartefakte sind keine Releasepakete.

F1/Alt+H zeigt Hilfe, F3/Alt+X beendet, F12/Esc/Alt+B kehrt zur einfachen Ansicht
zurück. `-KeyBinding @{Help='F2'}` ändert eine Startbelegung. Nur Help/Back/Exit,
exakte Schreibweise und dokumentierte Tasten sind zulässig; Kollisionen und
Verdrängen fester Alternativen werden vor Terminaländerung abgewiesen.
Vollständige Aktionen, Aktionsmenü, Größen-/A11Y-Oberflächen und Modulhelp folgen
T037–T056. Keine Suche, Formulare, Zielmodule oder Befehlsausführung vorhanden.

Kein neues pwsh/Runspace/Host wird erzeugt; keine Ausgabeobjekte. Variablen,
Funktionen, Arbeitsort und Präferenzen bleiben im bestehenden Kontext. Das ist
keine Zusage für beliebige private Scopezugriffe. Ctrl+C/StopProcessing endet
ohne Zielwirkung; die Pipeline darf PipelineStopped melden. Unsupported/Redirect
liefert CapabilityRejected; falsches Remap InvalidConfiguration; Konflikt mit
laufender UI InvalidContext; behandelter Fehler HandledFailure. Restorefehler
liefert RestorationFailure; beide Ursachen bleiben bei Doppelfehlern erhalten.
Dann keine weiteren positiven Starts, sondern Nachweis/Korrektur prüfen.

Mode-/Cursorrestore ist auf Mac A synthetisch belegt. Externer Kill, Hostausfall
und Stromverlust sind nicht garantiert beherrschbar. Praktische Terminals und
Screenreader bleiben Deferred; Braillehardware wegen fehlendem Gerät Excluded.
Andere Plattformen, vollständige LH-01-/LH-00-Abnahme und Folgefeatures sind offen.
Details: [Mac-A-Nachweise](../validation/lh01/session-terminal.md).

## EN — Historical T018–T036 state

This section records the first delivered generation. The keyboard section below
adds T037–T044 and expands the remap surface.

The command opens a simple help/exit view in the current PowerShell session.
It requires interactive ConsoleHost, PS7.6.4+, host.NET10 and supported VT capability.
Mac A was tested on7.6.6. Current native boundaries are macOS arm64, Linux glibc/x64
and Windows Console APIs; Unix requires TERM=xterm or xterm-256color. Foreign OS
adapters currently have double evidence only.

Use the contract proof script with B01 and a new canonical external BuildRoot,
then import the built module manifest listed above. It references the caller's
PSHOME and locked packages; install nothing implicitly. Build outputs are not releases.
F1/Alt+H opens help, F3/Alt+X exits, F12/Esc/Alt+B returns to the simple view.
The shown Help-to-F2 configuration accepts exact supported names/keys only;
conflicts and displaced fixed alternatives are rejected before terminal mutation.
Full actions, resize/accessibility views and module help remain T037–T056 work.
No search, forms, target modules or target execution exist.

No new host/process/runspace is created and no objects are emitted. Existing
context is retained without promising arbitrary private scope access. Ctrl+C or
StopProcessing exits without domain effects; PowerShell may report PipelineStopped.
Error prefixes distinguish capability, configuration, context, handled operation
and restoration failures. Combined failures retain both causes; stop positive
runs after restoration failure. Native mode/cursor proof is synthetic Mac A only.
External kill, host or power failure cannot guarantee recovery. Practical terminals
and screen readers remain Deferred, Braille hardware Excluded for lack of a device.
Other platforms and complete LH-01/LH-00 acceptance remain open; see linked evidence.

## DE — Tastaturinkrement T037–T044

F1/Alt+H öffnet lokale Hilfe, Alt+M die textuelle Aktionsübersicht. Tab,
Umschalt+Tab, Pfeile und Bildtasten bewegen den Fokus zwischen den lokalen
Hilfe-/Aktions-/Refreshknöpfen. Enter betätigt den fokussierten Knopf, niemals
einen Zielbefehl. F5 aktualisiert die Ansicht und erhält Werte/Fokus; F12/Esc/Alt+B
kehrt eine Ebene zurück. Auf der Wurzel bleibt Zurück ohne Beenden. F3/Alt+X
beendet. F4/F9/F10/F11 bleiben sichtbar nicht verfügbar.

`-KeyBinding @{Help='F2';Refresh='F6'}` ersetzt die Primärtasten tatsächlich.
Alle acht definierten Funktionstastenaktionen sind konfigurierbar; feste
Alt+H/B/X/M- und Esc-Pfade bleiben erhalten. Kollisionen werden vor Init abgewiesen.
Die Legende zeigt die wirksame Belegung. [Nachweis und Grenzen](../validation/lh01/keyboard-actions.md).

## EN — Keyboard increment T037–T044

F1/Alt+H opens local help, Alt+M the text action overview. Tab, Shift+Tab, arrows
and page keys move focus between local Help/Actions/Refresh controls. Enter
activates that control without invoking any target. F5 refreshes while retaining
values/focus; F12/Esc/Alt+B goes back one level. Root back never exits. F3/Alt+X
exits. F4/F9/F10/F11 stay visibly unavailable.

The example above really replaces the primary keys. All eight defined function-key
actions can be remapped; fixed Alt+H/B/X/M and Esc remain reachable. Conflicts fail
before Init. The legend shows effective bindings. The linked proof records limits.

## DE — Textzustand und Größe bis T052

Die TUI zeigt Namen, Verfügbarkeit, Fokus, Beschäftigtzustand, Status und Fehler
als Text. Hilfe/Aktionen lassen sich mit Bildtasten blättern. Unterhalb der aus
den konkreten Knöpfen und Textzeilen abgeleiteten Mindestgröße erscheinen zuerst
Alt+X Ende und Alt+H Hilfe. Bei1x1ist kein Volltext möglich; Alt+X bleibt wirksam.
Resize erhält lokale Werte/Fokus, nach Vergrößern ist Navigation wieder möglich.
Fehlertexte enthalten keine Terminal-Steuerzeichen. Kein zusätzlicher öffentlicher
Parameter. [Text-/Größennachweis](../accessibility/lh01-text-state.md) und
[Negativgrenzen](../validation/lh01/security-negative.md).

## EN — Text state and size through T052

Names, availability, focus, busy state, status and errors are text. Page keys scroll
help/actions. Below the layout-derived minimum, recovery keys appear first. A1x1
view cannot display full text; Alt+X still exits. Resize retains local values/focus
and navigation resumes after enlargement. Errors cannot inject terminal control
characters. No new public parameter. The linked proof records practical limits.
