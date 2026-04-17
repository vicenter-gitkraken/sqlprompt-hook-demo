# fake-sqlprompt.ps1
# Simulates SQL Prompt formatting by normalizing SQL keywords to uppercase
# and adding a standard header. No SQL Server or SQL Prompt needed.

param(
    [Parameter(Mandatory=$true)]
    [string]$FilePath,

    [string]$StylePath = "",

    # Accept and ignore all SQL Prompt CLI flags so the hook script works unchanged
    [switch]$i_agree_to_the_eula,
    [string]$p,
    [string]$s,
    [string]$e,
    [string]$ca,
    [string]$ta,
    [switch]$ac,
    [switch]$n,
    [switch]$is
)

# Use -p param if -FilePath not directly provided
if (-not $FilePath -and $p) { $FilePath = $p }

if (-not (Test-Path $FilePath)) {
    Write-Error "File not found: $FilePath"
    exit 1
}

Write-Host "[fake-sqlprompt] Formatting: $FilePath" -ForegroundColor Cyan

$content = Get-Content -Path $FilePath -Raw

# Simulate formatting: uppercase SQL keywords
$keywords = @(
    'SELECT', 'FROM', 'WHERE', 'INSERT', 'INTO', 'UPDATE', 'DELETE',
    'CREATE', 'ALTER', 'DROP', 'TABLE', 'INDEX', 'VIEW', 'PROCEDURE',
    'FUNCTION', 'BEGIN', 'END', 'IF', 'ELSE', 'DECLARE', 'SET',
    'EXEC', 'EXECUTE', 'RETURN', 'AND', 'OR', 'NOT', 'NULL',
    'JOIN', 'LEFT', 'RIGHT', 'INNER', 'OUTER', 'ON', 'AS',
    'ORDER', 'BY', 'GROUP', 'HAVING', 'UNION', 'ALL', 'EXISTS',
    'IN', 'BETWEEN', 'LIKE', 'IS', 'CASE', 'WHEN', 'THEN', 'GO',
    'VALUES', 'PRIMARY', 'KEY', 'FOREIGN', 'REFERENCES', 'CONSTRAINT',
    'VARCHAR', 'INT', 'NVARCHAR', 'BIT', 'DATETIME', 'DECIMAL', 'FLOAT'
)

foreach ($kw in $keywords) {
    $content = [regex]::Replace($content, "\b$kw\b", $kw, [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)
}

# Add formatted timestamp header if not already present
$header = "-- Formatted by SQL Prompt on $(Get-Date -Format 'yyyy-MM-dd')"
if ($content -notmatch '-- Formatted by SQL Prompt') {
    $content = "$header`r`n$content"
}

Set-Content -Path $FilePath -Value $content -NoNewline
Write-Host "[fake-sqlprompt] Done: $FilePath" -ForegroundColor Green
