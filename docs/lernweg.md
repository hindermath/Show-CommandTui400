# Show-CommandTui400 – PowerShell-Modul und Sitzung

[English](lernweg.en.md) · [Projektübersicht](../README.md)

Die Anwendung bringt eine textbasierte Oberfläche in deine PowerShell-Sitzung. Ein Manifest ist eine Datei mit Angaben zum Modul. Lies daraus die Mindestversion und den Namen des angebotenen Befehls.

## Wo fange ich an?

Öffne deine lokale Kopie von `Show-CommandTui400`. Gib `git rev-parse --show-toplevel` ein.
Öffne den angezeigten Ordner im Terminal. Er enthält `src/ShowCommandTui400/ShowCommandTui400.psd1`.

Öffne PowerShell ab 7.6.4 mit `pwsh -NoProfile`. Du kannst diese Datei vor dem Bauen lesen.

## Ausprobieren

PowerShell 7

```powershell
$m = Import-PowerShellDataFile ./src/ShowCommandTui400/ShowCommandTui400.psd1
$m.PowerShellVersion
$m.CmdletsToExport
```

## Ergebnis prüfen

Du liest `7.6.4` und `Show-CommandTui400`. Das Lesen der Datei lädt das Modul noch nicht. Ein Cmdlet ist ein Befehl für PowerShell.

Wenn der Pfad fehlt, prüfe den Ordner `src/ShowCommandTui400`. Für die spätere Bedienprobe brauchst du eine geeignete interaktive Sitzung. Vergleiche `$PSVersionTable.PSVersion` mit der Mindestversion.

## Beobachtung erklären

Welche drei Versionen gehören in einen Supportfall? Nenne die verwendete PowerShell, das .NET SDK 11 zum Bauen und das Ziel `net10.0` des Moduls. Die Oberfläche nutzt Terminal.Gui 2.6.0. Prüfe die Angaben in [der Projektdatei](../src/ShowCommandTui400/ShowCommandTui400.csproj).

[Quelle der Übung lesen](../src/ShowCommandTui400/ShowCommandTui400.psd1) · [Bauen, laden und prüfen](../docs/lh01/development-setup.md)
