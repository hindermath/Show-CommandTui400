# Show-CommandTui400 – PowerShell module and session

[Deutsch](lernweg.md) · [Project overview](../README.en.md)

The application brings a text interface into your PowerShell session. A manifest is a file that describes the module. Read the minimum version and the command it offers.

## Where to start

Open your local copy of `Show-CommandTui400`. Run `git rev-parse --show-toplevel` and open the
printed directory in your terminal. It contains `src/ShowCommandTui400/ShowCommandTui400.psd1`.

Open PowerShell 7.6.4 or later with `pwsh -NoProfile`. You can read this file before building.

## Try it

PowerShell 7

```powershell
$m = Import-PowerShellDataFile ./src/ShowCommandTui400/ShowCommandTui400.psd1
$m.PowerShellVersion
$m.CmdletsToExport
```

## Check the result

Look for `7.6.4` and `Show-CommandTui400`. Reading the file leaves the module unloaded. A cmdlet is a PowerShell command.

If the path is missing, check the `src/ShowCommandTui400` directory. For the later hands-on test you need an interactive session. Compare `$PSVersionTable.PSVersion` with the minimum version.

## Explain your observation

Which three versions belong in a support request? Give your PowerShell version, .NET SDK 11 for building, and the module target `net10.0`. The interface uses Terminal.Gui 2.6.0. Check the [project file](../src/ShowCommandTui400/ShowCommandTui400.csproj).

[Read the source for this exercise](../src/ShowCommandTui400/ShowCommandTui400.psd1) · [Build, import and test](../docs/lh01/development-setup.md)
