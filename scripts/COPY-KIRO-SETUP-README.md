# Copy Kiro Conversion Guides Scripts

These scripts automatically copy the Kiro conversion guides from the skills repository to other projects.

## What Gets Copied

### Conversion Guides (14 files)
- tdd-for-kiro.md
- diagnose-for-kiro.md
- prototype-for-kiro.md
- grill-with-docs-for-kiro.md
- improve-codebase-architecture-for-kiro.md
- to-issues-for-kiro.md
- to-prd-for-kiro.md
- triage-for-kiro.md
- zoom-out-for-kiro.md
- caveman-for-kiro.md
- grill-me-for-kiro.md
- handoff-for-kiro.md
- write-a-skill-for-kiro.md
- And more...

### Templates (8 files)
- steering-template.md
- hook-template.json
- example-typescript-standards.md
- example-architecture-patterns.md
- example-lint-on-save.json
- example-test-after-task.json
- example-review-write-ops.json
- templates/README.md

### Documentation
- INDEX.md
- README.md
- TEMPLATES-SUMMARY.md
- TRANSFER-GUIDE.md

## Scripts Available

### PowerShell Script (Recommended)

**File:** `Copy-KiroSetup.ps1`

**Features:**
- Full-featured with options and error handling
- Colored output for easy reading
- Prompts before overwriting files
- Supports custom target folders (not just `docs/convert`)
- Can force overwrite existing files
- Opens target directory when done

**Usage:**

```powershell
# Basic usage (copies to docs/convert)
.\Copy-KiroSetup.ps1 -TargetRepoPath "C:\Users\user\code\my-project"

# Copy to custom target folder
.\Copy-KiroSetup.ps1 -TargetRepoPath "C:\Users\user\code\my-project" -TargetFolder "docs/kiro"

# Force overwrite existing files
.\Copy-KiroSetup.ps1 -TargetRepoPath "C:\Users\user\code\my-project" -Force

# Custom folder with force
.\Copy-KiroSetup.ps1 -TargetRepoPath "C:\Users\user\code\my-project" -TargetFolder "documentation/guides" -Force

# Get help
Get-Help .\Copy-KiroSetup.ps1 -Full
```

**Parameters:**
- `-TargetRepoPath` (required): Root path of the target repository
- `-TargetFolder` (optional): Target folder inside repository root (default: `docs/convert`)
- `-Force` (optional): Overwrite existing files without prompting

**Requirements:**
- PowerShell 5.0 or later
- Windows 10/11 or PowerShell Core on other platforms

### Batch Script (Simple)

**File:** `Copy-KiroSetup.bat`

**Features:**
- Simple and straightforward
- Works on any Windows system
- Minimal dependencies
- Supports custom target folders
- Copies everything by default

**Usage:**

```batch
REM Basic usage (copies to docs\convert)
Copy-KiroSetup.bat "C:\Users\user\code\my-project"

REM Copy to custom target folder
Copy-KiroSetup.bat "C:\Users\user\code\my-project" "docs\kiro"

REM From command prompt
cd C:\Users\user\code\skills\scripts
Copy-KiroSetup.bat "C:\Users\user\code\my-project" "documentation\guides"
```

**Parameters:**
1. Target repository root path (required)
2. Target folder inside repository (optional, default: `docs\convert`)

**Requirements:**
- Windows Command Prompt or PowerShell
- No additional dependencies

## Quick Start

### Using PowerShell (Recommended)

1. **Open PowerShell** in the skills repository:
   ```powershell
   cd C:\Users\user\code\skills\scripts
   ```

2. **Run the script** with your target repository path:
   ```powershell
   .\Copy-KiroSetup.ps1 -TargetRepoPath "C:\Users\user\code\my-project"
   ```

   Or with a custom target folder:
   ```powershell
   .\Copy-KiroSetup.ps1 -TargetRepoPath "C:\Users\user\code\my-project" -TargetFolder "docs/kiro"
   ```

3. **Review the output** and confirm files were copied

4. **Use the guides** in your Kiro workflow

5. **Reference templates** from your target folder (e.g., `docs/kiro/templates/`)

### Using Batch Script

1. **Open Command Prompt** in the skills repository:
   ```batch
   cd C:\Users\user\code\skills\scripts
   ```

2. **Run the script** with your target repository path:
   ```batch
   Copy-KiroSetup.bat "C:\Users\user\code\my-project"
   ```

   Or with a custom target folder:
   ```batch
   Copy-KiroSetup.bat "C:\Users\user\code\my-project" "docs\kiro"
   ```

3. **Review the output** and confirm files were copied

4. **Use the guides** in your Kiro workflow

5. **Reference templates** from your target folder

## Examples

### Example 1: Copy to a TypeScript Project (Default Folder)

```powershell
.\Copy-KiroSetup.ps1 -TargetRepoPath "C:\Users\user\code\my-typescript-app"
```

Files will be copied to: `C:\Users\user\code\my-typescript-app\docs\convert\`

### Example 2: Copy to a Python Project (Custom Folder)

```powershell
.\Copy-KiroSetup.ps1 -TargetRepoPath "C:\Users\user\code\my-python-app" -TargetFolder "documentation/kiro"
```

Files will be copied to: `C:\Users\user\code\my-python-app\documentation\kiro\`

### Example 3: Copy to Custom Folder with Force Overwrite

```powershell
.\Copy-KiroSetup.ps1 -TargetRepoPath "C:\Users\user\code\my-project" -TargetFolder "docs/guides" -Force
```

Files will be copied to: `C:\Users\user\code\my-project\docs\guides\`

### Example 4: Using Batch Script with Default Folder

```batch
Copy-KiroSetup.bat "C:\Users\user\code\my-project"
```

Files will be copied to: `C:\Users\user\code\my-project\docs\convert\`

### Example 5: Using Batch Script with Custom Folder

```batch
Copy-KiroSetup.bat "C:\Users\user\code\my-project" "docs\kiro"
```

Files will be copied to: `C:\Users\user\code\my-project\docs\kiro\`

## What Happens After Copy

### Files Created (Default Location)

```
target-repo/
└── docs/
    └── convert/
        ├── INDEX.md
        ├── README.md
        ├── TEMPLATES-SUMMARY.md
        ├── TRANSFER-GUIDE.md
        ├── [14 conversion guides]
        └── templates/
            ├── steering-template.md
            ├── hook-template.json
            ├── example-typescript-standards.md
            ├── example-architecture-patterns.md
            ├── example-lint-on-save.json
            ├── example-test-after-task.json
            ├── example-review-write-ops.json
            └── README.md
```

### Files Created (Custom Location)

If you specify `-TargetFolder "docs/kiro"`:

```
target-repo/
└── docs/
    └── kiro/
        ├── INDEX.md
        ├── README.md
        ├── TEMPLATES-SUMMARY.md
        ├── TRANSFER-GUIDE.md
        ├── [14 conversion guides]
        └── templates/
            ├── steering-template.md
            ├── hook-template.json
            ├── example-typescript-standards.md
            ├── example-architecture-patterns.md
            ├── example-lint-on-save.json
            ├── example-test-after-task.json
            ├── example-review-write-ops.json
            └── README.md
```

### Next Steps

1. **Review conversion guides** — Understand how to use skills in Kiro
2. **Reference guides in your workflow** — Use them when creating specs
3. **Use templates** — Copy templates to create steering files and hooks
4. **Commit to repository** — Share with your team

## Customization

### Use Conversion Guides

The guides are ready to use immediately:

1. Reference them in your Kiro workflow
2. Follow the methodology described in each guide
3. Use templates from `docs/convert/templates/`

### Create Steering Files from Templates

1. Copy `templates/steering-template.md`
2. Customize for your project
3. Save to `.kiro/steering/`

### Create Hooks from Templates

1. Copy `templates/hook-template.json`
2. Customize for your project's tools
3. Save to `.kiro/hooks/`

## Troubleshooting

### PowerShell Script Won't Run

**Problem:** "cannot be loaded because running scripts is disabled"

**Solution:** Enable script execution:
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

Then run the script again.

### Target Directory Not Found

**Problem:** "Target repository not found"

**Solution:** Verify the path exists:
```powershell
Test-Path "C:\Users\user\code\my-project"
```

Use the correct path to your repository.

### Permission Denied

**Problem:** "Access to the path is denied"

**Solution:** Run PowerShell as Administrator:
1. Right-click PowerShell
2. Select "Run as Administrator"
3. Run the script again

### Files Not Copied

**Problem:** Some files weren't copied

**Solution:** Use the `-Force` flag to overwrite:
```powershell
.\Copy-KiroSetup.ps1 -TargetRepoPath "C:\path\to\repo" -Force
```

## Advanced Usage

### Copy Only Conversion Guides

```powershell
# Copy conversion guides manually
Copy-Item -Path ".\docs\convert\*" -Destination "C:\target\repo\docs\convert\" -Recurse -Force
```

### Copy Only Templates

```powershell
# Copy templates manually
Copy-Item -Path ".\docs\convert\templates\*" -Destination "C:\target\repo\docs\convert\templates\" -Recurse -Force
```

### Automate with Batch File

Create a batch file to copy to multiple repositories:

```batch
@echo off
call Copy-KiroSetup.bat "C:\Users\user\code\project1"
call Copy-KiroSetup.bat "C:\Users\user\code\project2"
call Copy-KiroSetup.bat "C:\Users\user\code\project3"
```

## Integration with CI/CD

### GitHub Actions

```yaml
# Copy to default location (docs/convert)
- name: Copy Kiro Setup
  run: |
    powershell -Command ".\scripts\Copy-KiroSetup.ps1 -TargetRepoPath '.' -Force"

# Copy to custom location
- name: Copy Kiro Setup to Custom Folder
  run: |
    powershell -Command ".\scripts\Copy-KiroSetup.ps1 -TargetRepoPath '.' -TargetFolder 'docs/kiro' -Force"
```

### Azure Pipelines

```yaml
# Copy to default location (docs/convert)
- task: PowerShell@2
  inputs:
    targetType: 'filePath'
    filePath: '$(Build.SourcesDirectory)/scripts/Copy-KiroSetup.ps1'
    arguments: '-TargetRepoPath "$(Build.SourcesDirectory)" -Force'

# Copy to custom location
- task: PowerShell@2
  inputs:
    targetType: 'filePath'
    filePath: '$(Build.SourcesDirectory)/scripts/Copy-KiroSetup.ps1'
    arguments: '-TargetRepoPath "$(Build.SourcesDirectory)" -TargetFolder "docs/kiro" -Force'
```

## Best Practices

### Before Running

1. ✅ Verify target repository path is correct
2. ✅ Ensure you have write permissions
3. ✅ Back up existing `.kiro/` directory if it exists
4. ✅ Close Kiro before copying

### After Running

1. ✅ Review copied files
2. ✅ Customize steering files for your project
3. ✅ Customize hooks for your tools
4. ✅ Test hooks work correctly
5. ✅ Restart Kiro
6. ✅ Commit to repository
7. ✅ Share with team

## Support

### Getting Help

```powershell
# Get help for PowerShell script
Get-Help .\Copy-KiroSetup.ps1 -Full

# Get help for specific parameter
Get-Help .\Copy-KiroSetup.ps1 -Parameter TargetRepoPath
```

### Common Issues

See [Troubleshooting](#troubleshooting) section above.

### More Information

- [Kiro Setup Documentation](../.kiro/README.md)
- [Conversion Guides](../docs/convert/README.md)
- [Templates Guide](../docs/convert/templates/README.md)
- [Transfer Guide](../docs/convert/TRANSFER-GUIDE.md)

## Version History

### v1.1.0 (May 2026)
- Added optional `-TargetFolder` parameter for custom target locations
- Updated both PowerShell and Batch scripts to support custom folders
- Enhanced documentation with custom folder examples
- Improved flexibility for projects with different folder structures

### v1.0.0 (May 2026)
- Initial release
- PowerShell script with full features
- Batch script for simple usage
- Comprehensive documentation

## License

These scripts are provided as part of the skills repository and follow the same license.

---

**Last Updated:** May 2026

**Version:** 1.1.0

**Status:** Ready for use
