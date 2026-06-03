param(
    [Parameter(Mandatory=$true)]
    [string]$InputPath,

    [Parameter(Mandatory=$true)]
    [string]$OutputPath,

    [string]$ReferenceDoc,

    [switch]$Toc,

    [switch]$NumberSections
)

$ErrorActionPreference = "Stop"

function Find-Pandoc {
    $cmd = Get-Command pandoc -ErrorAction SilentlyContinue
    if ($cmd) {
        return $cmd.Source
    }

    $candidates = @(
        "D:\Pandoc",
        "C:\Program Files\Pandoc",
        "$env:LOCALAPPDATA\Pandoc"
    )

    foreach ($base in $candidates) {
        if (Test-Path -LiteralPath $base) {
            $found = Get-ChildItem -LiteralPath $base -Recurse -Filter pandoc.exe -ErrorAction SilentlyContinue | Select-Object -First 1
            if ($found) {
                return $found.FullName
            }
        }
    }

    throw "Pandoc was not found. Install it first, for example: winget install --id JohnMacFarlane.Pandoc --location D:\Pandoc"
}

$pandoc = Find-Pandoc

$args = @(
    $InputPath,
    "-f", "markdown+tex_math_dollars",
    "-t", "docx",
    "-s",
    "-o", $OutputPath
)

if ($Toc) {
    $args += "--toc"
}

if ($NumberSections) {
    $args += "--number-sections"
}

if ($ReferenceDoc) {
    $args += @("--reference-doc", $ReferenceDoc)
}

& $pandoc @args

if (-not (Test-Path -LiteralPath $OutputPath)) {
    throw "Pandoc did not create the output file: $OutputPath"
}

$item = Get-Item -LiteralPath $OutputPath
if ($item.Length -eq 0) {
    throw "Pandoc created an empty output file: $OutputPath"
}

Write-Output "Wrote $($item.FullName) ($($item.Length) bytes)"
