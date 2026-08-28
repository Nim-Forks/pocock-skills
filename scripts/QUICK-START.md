# Quick Start: Copy Kiro Conversion Guides to Another Repository

## TL;DR

```powershell
.\Copy-KiroSetup.ps1 -TargetRepoPath "C:\path\to\your\repo"
```

Or with custom target folder:

```powershell
.\Copy-KiroSetup.ps1 -TargetRepoPath "C:\path\to\your\repo" -TargetFolder "docs/kiro"
```

## Step-by-Step

### 1. Open PowerShell

```powershell
cd C:\Users\user\code\skills\scripts
```

### 2. Run the Script

**Default (copies to `docs/convert`):**
```powershell
.\Copy-KiroSetup.ps1 -TargetRepoPath "C:\Users\user\code\my-project"
```

**Custom target folder:**
```powershell
.\Copy-KiroSetup.ps1 -TargetRepoPath "C:\Users\user\code\my-project" -TargetFolder "documentation/kiro-guides"
```

Replace paths with your repository path and desired target folder.

### 3. Wait for Completion

The script will:
- ✅ Copy all conversion guides
- ✅ Copy all templates
- ✅ Copy documentation

### 4. Use the Guides

Reference the guides in your Kiro workflow. Files will be in your specified target folder:

```
your-repo/docs/convert/  (or your custom folder)
├── tdd-for-kiro.md
├── diagnose-for-kiro.md
├── prototype-for-kiro.md
├── [and 11 more guides]
└── templates/
    ├── steering-template.md
    ├── hook-template.json
    └── [and 6 more templates]
```

### 5. Create Steering Files & Hooks (Optional)

Use templates to create project-specific files:

```powershell
# Copy template
Copy-Item "docs/convert/templates/steering-template.md" ".kiro/steering/my-standards.md"

# Customize
Edit ".kiro/steering/my-standards.md"
```

## Common Commands

### Copy with Force (Overwrite Existing)

```powershell
.\Copy-KiroSetup.ps1 -TargetRepoPath "C:\path\to\repo" -Force
```

### Copy to Custom Folder with Force

```powershell
.\Copy-KiroSetup.ps1 -TargetRepoPath "C:\path\to\repo" -TargetFolder "docs/kiro" -Force
```

### Using Batch Script (Windows Only)

```batch
Copy-KiroSetup.bat "C:\path\to\repo"
```

Or with custom target folder:

```batch
Copy-KiroSetup.bat "C:\path\to\repo" "docs\kiro"
```

## What Gets Copied

```
target-folder/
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

## Troubleshooting

### Script Won't Run

Enable script execution:
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### Path Not Found

Verify the path exists:
```powershell
Test-Path "C:\Users\user\code\my-project"
```

### Permission Denied

Run PowerShell as Administrator and try again.

## Next Steps

1. ✅ Run the script with your target repo path
2. ✅ Optionally specify a custom target folder
3. ✅ Verify files were copied
4. ✅ Reference guides in your Kiro workflow
5. ✅ Use templates to create steering files and hooks
6. ✅ Commit to repository

## More Information

- [Full Documentation](./COPY-KIRO-SETUP-README.md)
- [Conversion Guides](../docs/convert/README.md)
- [Templates Guide](../docs/convert/templates/README.md)

---

**That's it! You now have all the Kiro conversion guides in your project.**
