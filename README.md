# 📄 LaTeX Project - Báo Cáo Bài Tập Lớn

Dự án báo cáo bài tập lớn môn Thị Giác Máy Tính sử dụng LaTeX với biblatex/biber cho tài liệu tham khảo.

---

## 📋 Mục Lục

- [Yêu Cầu Hệ Thống](#yêu-cầu-hệ-thống)
- [Cài Đặt](#cài-đặt)
- [Cấu Trúc Thư Mục](#cấu-trúc-thư-mục)
- [Cách Sử Dụng](#cách-sử-dụng)
- [Logic Chạy Chương Trình](#logic-chạy-chương-trình)
- [Cấu Hình](#cấu-hình)
- [Troubleshooting](#troubleshooting)
- [Các File Quan Trọng](#các-file-quan-trọng)

---

## 🖥️ Yêu Cầu Hệ Thống

### 1. **LaTeX Distribution**
- **MiKTeX** (Windows) - [Tải về](https://miktex.org/download)
- Hoặc **TeX Live** (cross-platform)

### 2. **VS Code + Extensions**
- **Visual Studio Code** - [Tải về](https://code.visualstudio.com/)
- **Extension Required**:
  - `James-Yu.latex-workshop` - LaTeX Workshop

### 3. **PowerShell**
- Windows 10/11 đã có sẵn PowerShell
- Kiểm tra: Mở terminal và gõ `powershell`

---

## 🔧 Cài Đặt

### Bước 1: Cài MiKTeX

1. Tải và cài đặt MiKTeX từ [miktex.org](https://miktex.org/download)
2. Trong quá trình cài đặt, chọn:
   - ✅ Install missing packages on-the-fly: **Yes**
   - ✅ Add MiKTeX to PATH

3. Sau khi cài xong, mở **MiKTeX Console**:
   - Click **Check for updates**
   - Click **Update now**

### Bước 2: Cài VS Code và Extension

1. Cài đặt **Visual Studio Code**
2. Mở VS Code, nhấn `Ctrl+Shift+X` để mở Extensions
3. Tìm và cài đặt: **LaTeX Workshop** by James Yu

### Bước 3: Cài Các Gói LaTeX Cần Thiết

Mở terminal và chạy các lệnh sau để cài các gói cần thiết:

```bash
# Cài biber (bibliography processor)
mpm --install=biber

# Cài các gói LaTeX (optional - MiKTeX sẽ tự động cài khi cần)
mpm --install=babel
mpm --install=biblatex
mpm --install=csquotes
mpm --install=vntex
```

### Bước 4: Kiểm Tra Cài Đặt

Mở terminal và kiểm tra:

```bash
pdflatex --version
biber --version
```

Cả hai lệnh phải hiển thị thông tin phiên bản.

---

## 📁 Cấu Trúc Thư Mục

```
testLaTex/
│
├── .vscode/
│   └── settings.json          # Cấu hình LaTeX Workshop
│
├── img/                        # Thư mục chứa hình ảnh
│   ├── generator.PNG
│   ├── RRDB_block.PNG
│   ├── Dense_block.PNG
│   ├── cosine_beta_schedule.png
│   ├── resnet-1.png
│   ├── attention.png
│   ├── u-net-illustration-correct-scale2.pdf
│   └── combined_result.png
│
├── main.tex                    # File LaTeX chính
├── references.bib              # File tài liệu tham khảo
├── img.tex                     # File định nghĩa hình vẽ TikZ (không dùng)
│
├── build.ps1                   # PowerShell script để build
├── build.bat                   # Batch script (không dùng)
├── .latexmkrc                  # Cấu hình latexmk (không dùng)
│
├── main.pdf                    # File PDF output (53 trang)
│
└── README.md                   # File này
```

### Các File Tạm (được tạo tự động):
- `*.aux`, `*.bbl`, `*.blg`, `*.bcf`, `*.run.xml` - File phụ của LaTeX/biber
- `*.toc`, `*.lof`, `*.lot` - Mục lục, danh sách hình, danh sách bảng
- `*.log` - Log file
- `*.out` - Hyperlinks
- `*.synctex.gz` - Đồng bộ giữa source và PDF

---

## 🚀 Cách Sử Dụng

### Phương Pháp 1: Build Bằng VS Code (Khuyến Nghị)

1. **Mở project trong VS Code**:
   ```bash
   cd C:\Users\Admin\Downloads\testLaTex
   code .
   ```

2. **Mở file `main.tex`**

3. **Build document**:
   - Nhấn `Ctrl+Alt+B` (hoặc `Cmd+Alt+B` trên Mac)
   - Hoặc: Click biểu tượng TeX ở sidebar → "Build LaTeX project"
   - Recipe sẽ tự động chạy: **"Full Build (pdflatex + biber + pdflatex x2)"**

4. **Xem PDF**:
   - PDF sẽ tự động mở trong tab bên phải
   - Hoặc nhấn `Ctrl+Alt+V` để xem PDF

### Phương Pháp 2: Build Bằng Script

Mở terminal trong thư mục project và chạy:

```powershell
# Sử dụng PowerShell script
powershell -ExecutionPolicy Bypass -File build.ps1
```

### Phương Pháp 3: Build Thủ Công

```bash
# Bước 1: Chạy pdflatex lần 1
pdflatex -synctex=1 -interaction=nonstopmode main.tex

# Bước 2: Chạy biber để xử lý bibliography
biber main

# Bước 3: Chạy pdflatex lần 2
pdflatex -synctex=1 -interaction=nonstopmode main.tex

# Bước 4: Chạy pdflatex lần 3 (để cập nhật cross-references)
pdflatex -synctex=1 -interaction=nonstopmode main.tex
```

---

## ⚙️ Logic Chạy Chương Trình

### Quy Trình Build Hoàn Chỉnh

```
┌─────────────────────────────────────────────────────┐
│  Người dùng nhấn "Build LaTeX project" trong VS Code│
└─────────────────────┬───────────────────────────────┘
                      │
                      ▼
┌─────────────────────────────────────────────────────┐
│  VS Code LaTeX Workshop đọc .vscode/settings.json   │
│  → Tìm recipe mặc định: "Full Build"               │
└─────────────────────┬───────────────────────────────┘
                      │
                      ▼
┌─────────────────────────────────────────────────────┐
│  Recipe "Full Build" gọi tool "fullbuild"           │
└─────────────────────┬───────────────────────────────┘
                      │
                      ▼
┌─────────────────────────────────────────────────────┐
│  Tool "fullbuild" chạy lệnh:                        │
│  powershell -ExecutionPolicy Bypass -File build.ps1│
└─────────────────────┬───────────────────────────────┘
                      │
                      ▼
┌─────────────────────────────────────────────────────┐
│           Script build.ps1 thực thi                  │
└─────────────────────┬───────────────────────────────┘
                      │
        ┌─────────────┴─────────────┐
        │                           │
        ▼                           ▼
┌───────────────┐           ┌───────────────┐
│ PASS 1        │           │ PASS 2        │
│ pdflatex      │───biber──▶│ pdflatex      │───┐
│ (Thu thập     │           │ (Cập nhật     │   │
│  thông tin)   │           │  citations)   │   │
└───────────────┘           └───────────────┘   │
                                                 │
                                                 ▼
                                        ┌───────────────┐
                                        │ PASS 3        │
                                        │ pdflatex      │
                                        │ (Hoàn thiện   │
                                        │  references)  │
                                        └───────┬───────┘
                                                │
                                                ▼
                                        ┌───────────────┐
                                        │  main.pdf     │
                                        │  (53 trang)   │
                                        └───────────────┘
```

### Chi Tiết Từng Bước

#### **PASS 1: pdflatex (Lần đầu)**
- **Input**: `main.tex`, `references.bib`
- **Output**: `main.aux`, `main.bcf`, `main.toc`, `main.lof`, `main.lot`
- **Mục đích**: 
  - Thu thập thông tin về các `\cite{}`, `\ref{}`, `\label{}`
  - Tạo file `.bcf` cho biber
  - Tạo mục lục, danh sách hình/bảng (chưa có số trang)
- **Kết quả PDF**: Chưa hoàn chỉnh (citations hiện `[?]`)

#### **PASS 2: biber**
- **Input**: `main.bcf`, `references.bib`
- **Output**: `main.bbl`
- **Mục đích**:
  - Đọc file `.bcf` để biết cần citation nào
  - Đọc `references.bib` để lấy thông tin
  - Tạo file `.bbl` chứa formatted bibliography
  - Sắp xếp và format theo style IEEE

#### **PASS 3: pdflatex (Lần 2)**
- **Input**: `main.tex`, `main.bbl`
- **Output**: `main.pdf` (cập nhật)
- **Mục đích**:
  - Đọc file `.bbl` và chèn citations
  - Cập nhật số trang trong mục lục
  - Cập nhật tất cả `\ref{}`
- **Kết quả PDF**: Gần hoàn chỉnh (có thể còn một số ref sai)

#### **PASS 4: pdflatex (Lần 3)**
- **Input**: `main.tex` với tất cả info đã có
- **Output**: `main.pdf` (hoàn chỉnh)
- **Mục đích**:
  - Đảm bảo tất cả cross-references đúng
  - Cập nhật số trang cuối cùng
- **Kết quả PDF**: ✅ **Hoàn chỉnh 100%**

### Tại Sao Cần Chạy Nhiều Lần?

LaTeX sử dụng **two-pass system**:
1. **Pass 1**: Ghi lại vị trí của labels
2. **Pass 2**: Đọc lại và chèn references

Với bibliography, cần thêm biber nên trở thành **four-pass**:
1. Pass 1 → Tạo `.bcf`
2. Biber → Tạo `.bbl`
3. Pass 2 → Chèn bibliography
4. Pass 3 → Hoàn thiện

---

## 🔧 Cấu Hình

### File `.vscode/settings.json`

```json
{
    // Recipe mặc định: chọn recipe đầu tiên
    "latex-workshop.latex.recipe.default": "first",
    
    // Output directory: cùng thư mục với source
    "latex-workshop.latex.outDir": "%DIR%",
    
    // Danh sách recipes (công thức build)
    "latex-workshop.latex.recipes": [
        {
            "name": "Full Build (pdflatex + biber + pdflatex x2)",
            "tools": ["fullbuild"]  // Gọi tool "fullbuild"
        },
        {
            "name": "pdflatex ➞ biber ➞ pdflatex × 2",
            "tools": ["pdflatex", "biber", "pdflatex", "pdflatex"]
        },
        {
            "name": "pdflatex only",
            "tools": ["pdflatex"]
        }
    ],
    
    // Danh sách tools (công cụ thực thi)
    "latex-workshop.latex.tools": [
        {
            "name": "fullbuild",
            "command": "powershell",
            "args": [
                "-ExecutionPolicy", "Bypass",
                "-File", "%DIR%/build.ps1"
            ]
        },
        {
            "name": "pdflatex",
            "command": "pdflatex",
            "args": [
                "-synctex=1",
                "-interaction=nonstopmode",
                "-file-line-error",
                "%DOC%"
            ]
        },
        {
            "name": "biber",
            "command": "biber",
            "args": ["%DOCFILE%"]
        }
    ],
    
    // Auto build khi save file
    "latex-workshop.latex.autoBuild.run": "onSave",
    
    // Các file sẽ bị xóa khi "Clean up"
    "latex-workshop.latex.clean.fileTypes": [
        "*.aux", "*.bbl", "*.blg", "*.bcf", "*.run.xml",
        "*.toc", "*.lof", "*.lot", "*.out", "*.log",
        "*.fdb_latexmk", "*.synctex.gz"
    ],
    
    // Mở PDF trong tab của VS Code
    "latex-workshop.view.pdf.viewer": "tab"
}
```

### File `build.ps1` (PowerShell Script)

```powershell
# Build script for LaTeX with biblatex/biber
Write-Host "=== Building LaTeX Document ===" -ForegroundColor Green

# Pass 1: pdflatex
Write-Host "[1/4] Running pdflatex (first pass)..."
pdflatex -synctex=1 -interaction=nonstopmode -file-line-error main.tex | Out-Null

# Pass 2: biber
Write-Host "[2/4] Running biber..."
biber main

# Pass 3: pdflatex
Write-Host "[3/4] Running pdflatex (second pass)..."
pdflatex -synctex=1 -interaction=nonstopmode -file-line-error main.tex | Out-Null

# Pass 4: pdflatex
Write-Host "[4/4] Running pdflatex (third pass)..."
pdflatex -synctex=1 -interaction=nonstopmode -file-line-error main.tex | Out-Null

# Kiểm tra kết quả
Write-Host "=== Build Complete! ===" -ForegroundColor Green
if (Test-Path "main.pdf") {
    $size = (Get-Item "main.pdf").Length
    Write-Host "PDF size: $([math]::Round($size/1KB, 2)) KB"
}
```

---

## 🐛 Troubleshooting

### Lỗi Thường Gặp

#### 1. **"Cannot find reference..."**
```
LaTeX Warning: Reference `fig:generator' undefined.
```
**Nguyên nhân**: Chưa chạy đủ số lần pdflatex  
**Giải pháp**: Build lại (script sẽ tự động chạy đủ 3 lần)

#### 2. **"Empty bibliography"**
```
LaTeX Warning: Empty bibliography on input line 830.
```
**Nguyên nhân**: Biber chưa được chạy hoặc file `.bbl` bị lỗi  
**Giải pháp**: 
```bash
# Xóa file tạm và build lại
Remove-Item *.aux,*.bbl,*.bcf,*.run.xml
powershell -ExecutionPolicy Bypass -File build.ps1
```

#### 3. **"Citation ... undefined"**
```
LaTeX Warning: Citation 'dong2015image' undefined.
```
**Nguyên nhân**: Biber chưa tạo file `.bbl` hoặc citation không có trong `references.bib`  
**Giải pháp**: 
- Kiểm tra `references.bib` có entry `dong2015image`
- Chạy lại: `biber main` sau đó `pdflatex main.tex`

#### 4. **"There's no line here to end"**
```
LaTeX Error: There's no line here to end. (line 764)
```
**Nguyên nhân**: Có `\\` không đúng chỗ trong caption  
**Giải pháp**: Lỗi này không ảnh hưởng kết quả, có thể bỏ qua hoặc sửa caption ở dòng 764

#### 5. **VS Code Không Chạy Recipe**
**Triệu chứng**: Nhấn Build nhưng không có gì xảy ra  
**Giải pháp**:
1. Reload VS Code: `Ctrl+Shift+P` → "Reload Window"
2. Kiểm tra Output panel: View → Output → chọn "LaTeX Workshop"
3. Chạy thủ công: `powershell -ExecutionPolicy Bypass -File build.ps1`

#### 6. **Biber Error**
```
ERROR - Cannot find control file 'main.bcf'
```
**Giải pháp**: Chạy pdflatex trước để tạo file `.bcf`

### Clean Build (Xóa Tất Cả File Tạm)

```powershell
# Trong PowerShell
Remove-Item *.aux,*.bbl,*.blg,*.bcf,*.run.xml,*.toc,*.lof,*.lot,*.out,*.log,*.synctex.gz,*.fdb_latexmk -ErrorAction SilentlyContinue

# Sau đó build lại
powershell -ExecutionPolicy Bypass -File build.ps1
```

Hoặc trong VS Code:
- Command Palette (`Ctrl+Shift+P`)
- Gõ: "LaTeX Workshop: Clean up auxiliary files"

---

## 📚 Các File Quan Trọng

### `main.tex`
File LaTeX chính chứa toàn bộ nội dung báo cáo.

**Cấu trúc**:
```latex
% Preamble: Khai báo packages
\documentclass[12pt, a4paper]{report}
\usepackage[vietnamese]{babel}
\usepackage[style=ieee, backend=biber]{biblatex}
\addbibresource{references.bib}

\begin{document}
% Nội dung báo cáo
\printbibliography  % In danh sách tài liệu tham khảo
\end{document}
```

### `references.bib`
File chứa tất cả tài liệu tham khảo theo format BibTeX.

**Ví dụ**:
```bibtex
@inproceedings{wang2018esrgan,
    title={Esrgan: Enhanced super-resolution generative adversarial networks},
    author={Wang, Xintao and Yu, Ke and Wu, Shixiang and Gu, Jinjin and Liu, Yihao and Dong, Chao and Qiao, Yu and Change Loy, Chen},
    booktitle={ECCVW},
    year={2018}
}
```

### `.vscode/settings.json`
File cấu hình VS Code LaTeX Workshop. Định nghĩa recipes và tools để build LaTeX.

### `build.ps1`
PowerShell script tự động chạy đầy đủ quy trình build: pdflatex → biber → pdflatex × 2

---

## 📊 Thông Tin Output

### File PDF Cuối Cùng
- **Tên file**: `main.pdf`
- **Số trang**: 53 trang
- **Kích thước**: ~1.8 MB
- **Nội dung**:
  - Trang bìa
  - Mục lục (Table of Contents)
  - Danh sách hình (List of Figures)
  - Danh sách bảng (List of Tables)
  - 3 Chương nội dung
  - Danh mục tài liệu tham khảo (3 trang)
  - 3 Phụ lục

---

## ⚡ Quick Commands

```bash
# Build document
powershell -ExecutionPolicy Bypass -File build.ps1

# Clean up
Remove-Item *.aux,*.bbl,*.bcf,*.run.xml,*.log

# View PDF
start main.pdf

# Check for errors
Select-String -Path main.log -Pattern "Error|Warning" | Select-Object -Last 20
```

---

## 📞 Support

Nếu gặp vấn đề:
1. Kiểm tra [Troubleshooting](#troubleshooting)
2. Xem log file: `main.log`
3. Kiểm tra Output panel trong VS Code

---

## 📝 Notes

- ⚠️ **Quan trọng**: Luôn build ít nhất 3 lần để đảm bảo tất cả references đúng
- 💡 **Tip**: Bật auto-save trong VS Code để tự động build khi lưu file
- 🎯 **Best Practice**: Sử dụng script `build.ps1` thay vì build thủ công
- 🔄 **Git**: File `main.pdf` và các file tạm nên được thêm vào `.gitignore`

---

**Happy LaTeXing! 🎓**
