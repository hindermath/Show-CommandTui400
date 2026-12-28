# Show-CommandTui400

[Deutsche Einführung](README.md) · [First exercise in English](docs/lernweg.en.md)

The application brings a text interface into your PowerShell session. A manifest is a file that describes the module. Read the minimum version and the command it offers.

## PowerShell module and session

1. Open a local copy of `Show-CommandTui400` in a terminal.
2. Follow the [exercise and troubleshooting steps](docs/lernweg.en.md).
3. Compare your observation with the [source](./src/ShowCommandTui400/ShowCommandTui400.psd1).

Look for `7.6.4` and `Show-CommandTui400`. Reading the file leaves the module unloaded. A cmdlet is a PowerShell command.

## Take the next step

Which three versions belong in a support request? Give your PowerShell version, .NET SDK 11 for building, and the module target `net10.0`. The interface uses Terminal.Gui 2.6.0. Check the [project file](./src/ShowCommandTui400/ShowCommandTui400.csproj).

- [Build, import and test](./docs/lh01/development-setup.md)
- [Project reference and maintenance history (German and English)](README.md)
