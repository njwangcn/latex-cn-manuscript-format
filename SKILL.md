---
name: latex-cn-manuscript-format
description: Use this when a user wants a Chinese academic LaTeX manuscript formatted like a Word/MathType document: A4 page, specific Chinese margins, SimSun Chinese, Times New Roman English, 1.5 line spacing, justified body text, Chinese abstract/keywords, compact tables, and MathType-style equations including Euclid Math One calligraphic capitals. Trigger strongly for requests about formatting a .tex manuscript, matching a Word .docx style, MathType formula style, Chinese paper layout, or compiling/verifying the resulting PDF.
---

# Chinese LaTeX Manuscript Format

Apply the manuscript style the user accepted:

- Engine: XeLaTeX.
- Class: `ctexart`, UTF-8, 11 pt, A4, `fontset=none`.
- Page: A4, top/bottom `25.4mm`, left/right `31.75mm`.
- Chinese body: SimSun when available.
- English body: Times New Roman when available.
- Paragraphs: `\parindent=2em`, `\parskip=0pt`, 1.5 line spacing.
- Body alignment: justified by default; section headings are left aligned.
- Abstract: inline Chinese label `摘要：`.
- Keywords: inline Chinese label `关键词：`.
- Tables: centered, script-size, tighter column spacing.
- Math: classic MathType-like Times stack, with Euclid Math One for `\mc{F}`-style script capitals.

## Workflow

1. Inspect the current `.tex` file before editing. Preserve title, authors, abstract, body, labels, figures, bibliography, and generated includes.
2. Prefer extracting the formatting into a preamble file rather than scattering ad hoc style changes through the manuscript.
3. Use `templates/manuscript_preamble.tex` as the canonical preamble.
4. If the document already has a carefully customized package stack, merge conservatively:
   - Keep required project packages.
   - Replace only conflicting font/page/spacing/math-format lines.
   - Do not rewrite scientific content.
5. Compile with XeLaTeX into a separate verification directory.
6. Verify:
   - PDF page size is A4.
   - `pdffonts` shows SimSun or fallback CJK font, Times/New Roman-compatible fonts, and `EuclidMathOne` if `\mc{...}` is used.
   - No fatal LaTeX errors.
   - Warnings about undefined citations/references should be reported but not hidden.

## Commands

Create a reusable preamble:

```powershell
powershell -ExecutionPolicy Bypass -File scripts\write_preamble.ps1 -OutputPath .\manuscript_format_preamble.tex
```

Compile and verify:

```powershell
powershell -ExecutionPolicy Bypass -File scripts\compile_verify.ps1 -TexPath .\main.tex
```

## Important Font Detail

MathType's `Euclid Math One` is usually `C:\Windows\Fonts\eumat1.ttf`. It is a legacy symbol font. Direct Unicode `ℱ` or ordinary `F` may not render. Use the glyph-index macro in the template:

```tex
\newcommand{\mc}[1]{\text{\EuclidMathOne\csname eumat@#1\endcsname}}
```

If `eumat1.ttf` is unavailable, tell the user to install MathType/Euclid fonts or accept a fallback. Do not silently substitute `euclid.ttf`; that is a different font.

## Public Repository Rule

This skill is safe to publish publicly because it contains templates and scripts, not commercial font binaries. Keep Euclid `.ttf` files out of the public repository unless the user explicitly confirms redistribution rights.

