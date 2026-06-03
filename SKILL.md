---
name: pandoc-docx-export
description: Create polished Word .docx documents from Markdown sources containing LaTeX math, especially reports, course papers, technical writeups, and presentation scripts that need Word-native equation rendering. Use when the user wants Markdown/LaTeX content converted to Word, wants Pandoc installed/located, wants formulas to display cleanly in DOCX, or wants a repeatable Markdown-to-DOCX workflow.
---

# Pandoc Docx Export

## Overview

Use Pandoc to convert Markdown with LaTeX math into a `.docx` document. Prefer this workflow when equation rendering matters more than editing an existing Word file in place.

## Workflow

1. Create or update a Markdown source file with normal Markdown headings and LaTeX math.
2. Use display math with `$$...$$` for important formulas and inline math with `$...$`.
3. Convert with Pandoc using `markdown+tex_math_dollars` as the input format.
4. Put the generated `.docx` somewhere easy for the user to open, usually the desktop or the workspace.
5. If styling matters, use a `reference.docx` template rather than post-processing equations.

## Pandoc Command

Basic conversion:

```powershell
& "D:\Pandoc\pandoc-3.9.0.2\pandoc.exe" input.md `
  -f markdown+tex_math_dollars `
  -t docx `
  -s `
  --toc `
  --number-sections `
  -o output.docx
```

With a Word style template:

```powershell
& "D:\Pandoc\pandoc-3.9.0.2\pandoc.exe" input.md `
  -f markdown+tex_math_dollars `
  -t docx `
  -s `
  --reference-doc reference.docx `
  -o output.docx
```

If `pandoc` is on PATH, use `pandoc` directly. If not, search common install locations such as `D:\Pandoc`, `C:\Program Files\Pandoc`, and `%LOCALAPPDATA%\Pandoc`.

## Math Authoring Guidelines

- Use LaTeX display math for important equations:

```markdown
$$
J=\frac{1}{2}\int_0^\infty \left(e^TQe+u_f^TRu_f\right)\,dt
$$
```

- Prefer `\begin{bmatrix}...\end{bmatrix}` for matrices.
- Use `\operatorname{diag}` for diagonal matrix notation.
- Avoid Word-only linear equation syntax in Markdown; let Pandoc convert LaTeX to OMML.
- For Chinese technical reports, keep Chinese prose outside formulas; use explanatory text before and after displayed equations.

## Script

Use `scripts/export_docx.ps1` for repeatable exports. It locates Pandoc, accepts input/output paths, and supports optional table of contents, numbered sections, and a reference document.

Example:

```powershell
powershell -ExecutionPolicy Bypass -File scripts/export_docx.ps1 `
  -InputPath .\report.md `
  -OutputPath .\report.docx `
  -Toc `
  -NumberSections
```

## Installation Notes

If Pandoc is missing, install it with winget when the user approves:

```powershell
winget install --id JohnMacFarlane.Pandoc --location D:\Pandoc --accept-package-agreements --accept-source-agreements --silent
```

Do not assume PATH refreshes after installation. Locate `pandoc.exe` directly and invoke it by absolute path.

## Validation

After conversion:

1. Verify the output `.docx` exists and is non-empty.
2. Open or inspect the document when practical.
3. Ask the user to check formula display if Word rendering quality is the main goal.
