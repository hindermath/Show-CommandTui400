#Requires -Version 7.6
<#
.SYNOPSIS
DE: Isolierter Build-/Negativvertragsnachweis. EN: Isolated build/negative contract proof.
.DESCRIPTION
DE: Baut gesperrte Abhängigkeiten ohne GUI-Start. Fremde Buildausgaben werden nicht
überschrieben. BuildRoot bleibt außerhalb des Quellbestands. Keine Abnahme.
EN: Builds locked dependencies without UI entry. Existing foreign outputs are
preserved. BuildRoot stays outside source. This does not grant acceptance.
.PARAMETER CaseId
DE: B01 oder N01–N07. EN: Build or negative contract case identifier.
.PARAMETER BuildRoot
DE: Isolierter Buildpfad. EN: Isolated build output root.
.EXAMPLE
pwsh -NoProfile -File ./tests/feasibility/lh01/Invoke-Lh01ContractProof.ps1 -CaseId N01 -BuildRoot /tmp/lh01-build-new
#>
[CmdletBinding()]
param([Parameter(Mandatory)][ValidateSet('B01','N01','N02','N03','N04','N05','N06','N07')][string]$CaseId,[Parameter(Mandatory)][string]$BuildRoot)
Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'
$root=(Resolve-Path (Join-Path $PSScriptRoot '../../..')).Path
$build=[IO.Path]::GetFullPath($BuildRoot)
if($build -eq $root -or $build.StartsWith($root+[IO.Path]::DirectorySeparatorChar,[StringComparison]::OrdinalIgnoreCase)){throw 'BuildRoot must stay outside source'}
$parent=$build
while($parent){if(Test-Path -LiteralPath $parent){$item=Get-Item -LiteralPath $parent -Force;if($item.LinkType -or ($item.Attributes -band [IO.FileAttributes]::ReparsePoint)){throw 'Symlink/reparse build parent'}};$next=Split-Path -Parent $parent;if($next -eq $parent){break};$parent=$next}
$marker=Join-Path $build 'lh01-build-owner.json'
$head=(& git -C $root rev-parse HEAD).Trim()
if(Test-Path -LiteralPath $build){
    if(-not(Test-Path -LiteralPath $marker)){throw 'Foreign build output root'}
    $owned=Get-Content -LiteralPath $marker -Raw|ConvertFrom-Json
    if($owned.productCommit -cne $head){throw 'Build root belongs to another revision'}
}else{[void](New-Item -ItemType Directory -Path $build);@{productCommit=$head}|ConvertTo-Json|Set-Content -LiteralPath $marker}
$isolatedEnvironment=@{
    NUGET_PACKAGES=(Join-Path $build 'nuget-packages')
    NUGET_HTTP_CACHE_PATH=(Join-Path $build 'nuget-http-cache')
    DOTNET_CLI_HOME=(Join-Path $build 'dotnet-home')
    DOTNET_SKIP_FIRST_TIME_EXPERIENCE='1'
    DOTNET_CLI_TELEMETRY_OPTOUT='1'
    DOTNET_CLI_WORKLOAD_UPDATE_NOTIFY_DISABLE='1'
    DOTNET_NOLOGO='1'
}
$previousEnvironment=@{}
foreach($name in $isolatedEnvironment.Keys){$previousEnvironment[$name]=[Environment]::GetEnvironmentVariable($name);[Environment]::SetEnvironmentVariable($name,$isolatedEnvironment[$name])}
Push-Location $root
try {
    $buildProperties = @('-p:RestoreLockedMode=true', "-p:RestoreConfigFile=$(Join-Path $root 'src/ShowCommandTui400/NuGet.Config')", "-p:LH01BuildRoot=$build")
    & dotnet build tests/ShowCommandTui400.Tests/ShowCommandTui400.Tests.csproj @buildProperties | Out-Host
    if($LASTEXITCODE -ne 0){throw 'Locked build failed'}
    if($CaseId -eq 'B01'){
        # Some SDK environments redirect intermediate files independently of build outputs.
        $assets = & dotnet msbuild src/ShowCommandTui400/ShowCommandTui400.csproj @buildProperties -getProperty:ProjectAssetsFile
        if ($LASTEXITCODE -ne 0 -or @($assets).Count -ne 1 -or -not (Test-Path -LiteralPath $assets -PathType Leaf)) {
            throw 'Unable to resolve evaluated project assets file'
        }
        & python3 (Join-Path $PSScriptRoot 'assert-no-powershell-runtime.py') --assets $assets --output (Join-Path $build 'ShowCommandTui400/bin/net10.0') | Out-Host
        if($LASTEXITCODE -ne 0){throw 'PowerShell runtime boundary failed'}
    }
    Import-Module (Join-Path $build 'ShowCommandTui400/bin/net10.0/ShowCommandTui400.psd1')
    $proofAssembly = [Hindermath.ShowCommandTui400.Bootstrap.DependencyLoader]::LoadCompanion(
        (Join-Path $build 'ShowCommandTui400/bin/net10.0/ShowCommandTui400.dll'),
        (Join-Path $build 'ShowCommandTui400.Tests/bin/net10.0/ShowCommandTui400.Tests.dll'))
# DE: Typen aus demselben privaten Ladekontext verwenden. EN: Use types from the same private load context.
$lh01AccessibleStateTests = $proofAssembly.GetType('ShowCommandTui400.Tests.AccessibleStateTests', $true)
$lh01ActionContractTests = $proofAssembly.GetType('ShowCommandTui400.Tests.ActionContractTests', $true)
$lh01EntryBoundaryTests = $proofAssembly.GetType('ShowCommandTui400.Tests.EntryBoundaryTests', $true)
$lh01KeyBindingTests = $proofAssembly.GetType('ShowCommandTui400.Tests.KeyBindingTests', $true)
$lh01ResizeStateTests = $proofAssembly.GetType('ShowCommandTui400.Tests.ResizeStateTests', $true)
$lh01SecurityBoundaryTests = $proofAssembly.GetType('ShowCommandTui400.Tests.SecurityBoundaryTests', $true)
$lh01TerminalLifecycleTests = $proofAssembly.GetType('ShowCommandTui400.Tests.TerminalLifecycleTests', $true)

    $checks=@($lh01SecurityBoundaryTests::Run()) + @($lh01EntryBoundaryTests::Run())
    if($CaseId -eq 'B01'){$checks+=@($lh01TerminalLifecycleTests::Run());$checks+=@($lh01ActionContractTests::Run());$checks+=@($lh01KeyBindingTests::Run());$checks+=@($lh01AccessibleStateTests::Run());$checks+=@($lh01ResizeStateTests::Run())}
    $termiosLayout = $null
    if ($CaseId -eq 'B01') {
        if ($IsLinux) {
            $probe = Join-Path $build 'linux-termios-layout'
            & cc -std=c11 -Wall -Wextra -Werror (Join-Path $PSScriptRoot 'linux-termios-layout.c') -o $probe
            if ($LASTEXITCODE -ne 0) { throw 'Linux termios probe compilation failed' }
            $probeOutput = & $probe
            if ($LASTEXITCODE -ne 0) { throw 'Linux termios probe failed' }
            $termiosLayout = [int[]]$probeOutput
            $lh01TerminalLifecycleTests::AssertLinuxTermiosLayout($termiosLayout)
            $checks += 'LINUX01-native-termios-layout'
        }
        # DE: Die neue JSON-Bibliothek darf weder Host-JSON noch die gemeinsame PowerShell-API ersetzen.
        # EN: The new JSON library must replace neither host JSON nor the shared PowerShell API.
        $hostJson = [System.Text.Json.JsonSerializer].Assembly
        $hostPowerShell = [System.Management.Automation.PSCmdlet].Assembly
        $moduleAssembly = [Hindermath.ShowCommandTui400.Bootstrap.DependencyLoader]::LoadModule(
            (Join-Path $build 'ShowCommandTui400/bin/net10.0/ShowCommandTui400.dll'))
        $moduleContext = [System.Runtime.Loader.AssemblyLoadContext]::GetLoadContext($moduleAssembly)
        $jsonName = [Reflection.AssemblyName]::GetAssemblyName(
            (Join-Path $build 'ShowCommandTui400/bin/net10.0/System.Text.Json.dll'))
        $privateJson = $moduleContext.LoadFromAssemblyName($jsonName)
        $sharedPowerShell = $moduleContext.LoadFromAssemblyName($hostPowerShell.GetName())
        if ([object]::ReferenceEquals($hostJson, $privateJson) -or
            -not [object]::ReferenceEquals($moduleContext, [System.Runtime.Loader.AssemblyLoadContext]::GetLoadContext($privateJson)) -or
            -not [object]::ReferenceEquals($hostJson, [System.Text.Json.JsonSerializer].Assembly) -or
            -not [object]::ReferenceEquals($hostPowerShell, $sharedPowerShell)) {
            throw 'Host/module dependency isolation failed'
        }
        $checks += 'BOOT01-private-json-shared-powershell'
    }
    if($CaseId -ne 'B01' -and $CaseId -notin $checks){throw 'Requested negative contract not observed'}
    $outcome=switch($CaseId){'B01'{'LockedBuildAndContractTestsPass'} 'N05'{'RejectedWithoutDomainEffect'} 'N06'{'RejectedBeforeInit'} 'N07'{'SafeDisplayWithoutControlInjection'} default{'RejectedWithoutStateChange'}}
    if(Test-Path (Join-Path $build 'ShowCommandTui400/bin/net10.0/System.Management.Automation.dll')){throw 'Host assembly copied unexpectedly'}
    @{caseId=$CaseId;result='Pass';outcome=$outcome;scope='build and noninteractive contracts';checks=$checks;linuxTermiosLayout=$termiosLayout;hostAssembliesRedistributed=(Test-Path (Join-Path $build 'ShowCommandTui400/bin/net10.0/System.Management.Automation.dll'))}|ConvertTo-Json -Depth 8 -Compress
}finally{Pop-Location;foreach($name in $previousEnvironment.Keys){[Environment]::SetEnvironmentVariable($name,$previousEnvironment[$name])}}
