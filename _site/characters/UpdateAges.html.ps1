$sourceDir = "C:\Users\echri\One-Mind-Two-Stars-Wiki\_characters"
$targetDir = "C:\Users\echri\One-Mind-Two-Stars-Wiki\_characters\identities"

Write-Host "Starting age extraction and injection..." -ForegroundColor Cyan

$files = Get-ChildItem -Path $sourceDir -Filter "*.md"

foreach ($file in $files) {
    $sourcePath = $file.FullName
    $targetPath = Join-Path -Path $targetDir -ChildPath $file.Name

    # Check if the identity file exists
    if (-Not (Test-Path $targetPath)) {
        Write-Host "Target file not found for $($file.Name), skipping." -ForegroundColor Yellow
        continue
    }

    # Read source character file
    $sourceContent = Get-Content -Path $sourcePath -Raw -Encoding UTF8
    
    # Extract lines matching 'bookX_age:'
    $ageLines = $sourceContent -split "`r?`n" | Where-Object { $_ -match "^\s*book\d+_age:" }

    if ($ageLines.Count -eq 0) {
        Write-Host "No ages found in $($file.Name), skipping." -ForegroundColor Yellow
        continue
    }

    # Read target identity file
    $targetContent = Get-Content -Path $targetPath -Raw -Encoding UTF8

    # Split by '---' into max 3 parts (Before FM, Front Matter, After FM)
    $parts = $targetContent -split "---", 3

    if ($parts.Count -lt 3) {
        Write-Host "Invalid front matter in $($file.Name), skipping." -ForegroundColor Red
        continue
    }

    $frontMatter = $parts[1]
    $newAges = @()

    foreach ($line in $ageLines) {
        $cleanLine = $line.Trim()
        $key = ($cleanLine -split ":")[0].Trim()
        
        # Check if the key already exists to prevent duplicates
        if ($frontMatter -notmatch "^\s*$key\s*:") {
            $newAges += $cleanLine
        }
    }

    if ($newAges.Count -gt 0) {
        # Append new ages to the end of the front matter
        $agesBlock = "`n" + ($newAges -join "`n") + "`n"
        $parts[1] = $frontMatter.TrimEnd() + "`n" + $agesBlock

        # Reconstruct the file
        $newContent = $parts -join "---"

        # Write back using .NET to avoid PowerShell BOM (Byte Order Mark) issues
        [System.IO.File]::WriteAllText($targetPath, $newContent, [System.Text.Encoding]::UTF8)
        Write-Host "✅ Updated $($file.Name) with $($newAges.Count) age(s)." -ForegroundColor Green
    } else {
        Write-Host "ℹ️ $($file.Name) already up to date." -ForegroundColor Cyan
    }
}

Write-Host "`nProcess complete!" -ForegroundColor Green
Read-Host "Press Enter to exit"