# Build script for LaTeX with biblatex/biber
Write-Host "=== Building LaTeX Document ===" -ForegroundColor Green

# Step 1: First pdflatex run
Write-Host "`n[1/4] Running pdflatex (first pass)..." -ForegroundColor Yellow
pdflatex -synctex=1 -interaction=nonstopmode -file-line-error main.tex | Out-Null

# Step 2: Run biber
Write-Host "`n[2/4] Running biber..." -ForegroundColor Yellow
biber main
if ($LASTEXITCODE -ne 0) {
    Write-Host "Warning: biber encountered issues, but continuing..." -ForegroundColor Yellow
}

# Step 3: Second pdflatex run
Write-Host "`n[3/4] Running pdflatex (second pass)..." -ForegroundColor Yellow
pdflatex -synctex=1 -interaction=nonstopmode -file-line-error main.tex | Out-Null

# Step 4: Third pdflatex run
Write-Host "`n[4/4] Running pdflatex (third pass)..." -ForegroundColor Yellow
pdflatex -synctex=1 -interaction=nonstopmode -file-line-error main.tex | Out-Null

Write-Host "`n=== Build Complete! ===" -ForegroundColor Green
Write-Host "PDF file: main.pdf" -ForegroundColor Cyan

# Check if PDF was created
if (Test-Path "main.pdf") {
    $pdfSize = (Get-Item "main.pdf").Length
    Write-Host "PDF size: $([math]::Round($pdfSize/1KB, 2)) KB" -ForegroundColor Cyan
} else {
    Write-Host "Warning: PDF file not found!" -ForegroundColor Red
    exit 1
}
