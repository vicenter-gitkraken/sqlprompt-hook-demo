# SQL Prompt Pre-Commit Hook — Test Repo (Windows 11)

## Purpose

This repo reproduces a GitKraken Desktop issue where a pre-commit hook that
formats files and then commits them causes `fatal: cannot lock ref 'HEAD'`.

It uses a **fake SQL formatter** (a PowerShell script) so you don't need
SQL Prompt or SQL Server installed.

## The Bug

The customer's hook does this inside `pre-commit`:

1. Formats staged `.sql` files with SQL Prompt
2. Runs `git add` on the formatted files
3. Runs `git commit --no-verify` with an amended message

Step 3 is the problem — you can't `git commit` inside a pre-commit hook
because Git already holds a lock on HEAD. This works sometimes in terminal
but always fails in GitKraken.

## Setup (Windows 11)

### 1. Clone/extract and initialize

```powershell
cd C:\Users\YourUser\repos
git init sqlprompt-hook-demo
cd sqlprompt-hook-demo
```

### 2. Copy all files from this archive into the repo

### 3. Configure the hooks path and noprefix (to match customer config)

```powershell
git config core.hooksPath .githooks
git config diff.noprefix true
```

### 4. Initial commit

```powershell
git add -A
git commit -m "initial setup"
```

### 5. Reproduce the bug

Edit any `.sql` file under `Databases\`, stage it in GitKraken, and commit.
You should see the hook run the fake formatter, then fail with the lock error.

### 6. Apply the fix

```powershell
copy .githooks\pre-commit-fixed .githooks\pre-commit
```

Now try the same commit in GitKraken — it should work.

## Files

| File | Purpose |
|------|---------|
| `.githooks\pre-commit` | Buggy hook (reproduces the issue) |
| `.githooks\pre-commit-fixed` | Fixed hook (formats + re-stages, no commit) |
| `fake-sqlprompt.ps1` | Simulates SQL Prompt formatting |
| `Databases\StoredProcedures\example.sql` | Sample SQL file to test |
| `tSQLt Tests\test_example.sql` | Sample tSQLt test file |
