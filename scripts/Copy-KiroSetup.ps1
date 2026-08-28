#!/usr/bin/env pwsh
<#
.SYNOPSIS
    Copy Kiro conversion guides to another repository.

.DESCRIPTION
    This script copies the Kiro conversion guides from the skills repository to another project.
    It includes:
    - All conversion guides (docs/convert/*.md)
    - Templates (docs/convert/templates/)
    - Documentation (INDEX.md, README.md, etc.)

.PARAMETER TargetRepoPath
    The root path of the target repository where files will be copied.
    Example: C:\Users\user\code\my-project

.PARAMETER TargetFolder
    Optional. The target folder inside the repository root where files will be copied.
    Default: docs/convert
    Example: documentation/kiro-guides

.PARAMETER Force
    If specified, overwrites existing files without prompting.
    Default: $false

.EXAMPLE
    .\Copy-KiroSetup.ps1 -TargetRepoPath "C:\Users\user\code\my-project"

.EXAMPLE
    .\Copy-KiroSetup.ps1 -TargetRepoPath "C:\Users\user\code\my-project" -TargetFolder "docs/kiro"

.EXAMPLE
    .\Copy-KiroSetup.ps1 -TargetRepoPath "C:\Users\user\code\my-project" -TargetFolder "docs/kiro" -Force

.NOTES
    Author: Kiro Setup Script
    Version: 1.1.0
    Date: May 2026
#>

param(
    [Parameter(Mandatory = $true, HelpMessage = "Root path of the target repository")]
    [string]$TargetRepoPath,

    [Parameter(Mandatory = $false, HelpMessage = "Target folder inside repository root (default: docs/convert)")]
    [string]$TargetFolder = "docs/convert",

    [Parameter(Mandatory = $false)]
    [switch]$Force
)

# Get the source repository path (where this script is located)
# PSScriptRoot = scripts directory, go up one level to get to skills repo
$SourceRepoPath = Split-Path -Parent $PSScriptRoot

# Define source and target directories
$SourceDocsConvertPath = Join-Path $SourceRepoPath "docs" "convert"

# Convert target folder path (handle both forward and back slashes)
$TargetFolderPath = $TargetFolder -replace '/', '\'
$TargetDocsConvertPath = Join-Path $TargetRepoPath $TargetFolderPath

# Verify target repo path exists, create if needed
if (-not (Test-Path $TargetRepoPath)) {
    Write-Host ""
    Write-Host "Target repository path does not exist: $TargetRepoPath" -ForegroundColor Yellow
    Write-Host "Creating target repository directory..." -ForegroundColor Cyan
    try {
        New-Item -ItemType Directory -Path $TargetRepoPath -Force | Out-Null
        Write-Host "Created: $TargetRepoPath" -ForegroundColor Green
    }
    catch {
        Write-Host "Error: Failed to create target repository directory: $_" -ForegroundColor Red
        exit 1
    }
}

# Colors for output
$Colors = @{
    Success = "Green"
    Warning = "Yellow"
    Error   = "Red"
    Info    = "Cyan"
}

function Write-Status {
    param(
        [string]$Message,
        [string]$Type = "Info"
    )
    $Color = $Colors[$Type]
    Write-Host "[$Type] $Message" -ForegroundColor $Color
}

function Copy-DirectoryRecursive {
    param(
        [string]$Source,
        [string]$Destination,
        [string]$Description
    )

    if (-not (Test-Path $Source)) {
        Write-Status "Source not found: $Source" "Error"
        return $false
    }

    # Create destination directory if it doesn't exist
    if (-not (Test-Path $Destination)) {
        New-Item -ItemType Directory -Path $Destination -Force | Out-Null
        Write-Status "Created directory: $Destination" "Success"
    }

    # Copy files
    try {
        $Files = Get-ChildItem -Path $Source -Recurse -File
        $CopiedCount = 0

        foreach ($File in $Files) {
            $RelativePath = $File.FullName.Substring($Source.Length + 1)
            $TargetFile = Join-Path $Destination $RelativePath
            $TargetDir = Split-Path -Parent $TargetFile

            # Create target directory if needed
            if (-not (Test-Path $TargetDir)) {
                New-Item -ItemType Directory -Path $TargetDir -Force | Out-Null
            }

            # Check if file exists and handle accordingly
            if ((Test-Path $TargetFile) -and -not $Force) {
                Write-Status "File exists (skipping): $RelativePath" "Warning"
            }
            else {
                Copy-Item -Path $File.FullName -Destination $TargetFile -Force
                Write-Status "Copied: $RelativePath" "Success"
                $CopiedCount++
            }
        }

        Write-Status "$Description - Copied $CopiedCount files" "Success"
        return $true
    }
    catch {
        Write-Status "Error copying $Description - $_" "Error"
        return $false
    }
}

# Main execution
Write-Host ""
Write-Status "Kiro Conversion Guides Copy Script" "Info"
Write-Status "===================================" "Info"
Write-Host ""

Write-Status "Source Repository: $SourceRepoPath" "Info"
Write-Status "Target Repository: $TargetRepoPath" "Info"
Write-Status "Target Folder: $TargetFolderPath" "Info"
Write-Host ""

# Verify source exists
if (-not (Test-Path $SourceDocsConvertPath)) {
    Write-Status "Source docs/convert directory not found: $SourceDocsConvertPath" "Error"
    exit 1
}

# Copy conversion guides and templates
Write-Status "Copying conversion guides and templates..." "Info"

$ConversionSuccess = Copy-DirectoryRecursive `
    -Source $SourceDocsConvertPath `
    -Destination $TargetDocsConvertPath `
    -Description "Conversion guides and templates"

if (-not $ConversionSuccess) {
    Write-Status "Failed to copy conversion guides" "Error"
    exit 1
}

Write-Host ""

# Summary
Write-Status "Copy Complete!" "Success"
Write-Host ""
Write-Status "Next Steps:" "Info"
Write-Host "1. Review the copied files in: $TargetDocsConvertPath" -ForegroundColor Cyan
Write-Host "2. Reference the guides in your Kiro workflow" -ForegroundColor Cyan
Write-Host "3. Use templates from $TargetFolderPath/templates/" -ForegroundColor Cyan
Write-Host ""

# Optional: Open target directory
$OpenDir = Read-Host "Open target folder? (y/n)"
if ($OpenDir -eq "y" -or $OpenDir -eq "Y") {
    Invoke-Item $TargetDocsConvertPath
}

Write-Host ""
Write-Status "Done!" "Success"
