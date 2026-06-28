# Accepted Manuscript Format

This skill encodes the accepted LaTeX formatting used for the user's Chinese manuscript.

## Page

- A4.
- Margins: top `25.4mm`, bottom `25.4mm`, left `31.75mm`, right `31.75mm`.

## Text

- Chinese: SimSun on Windows.
- English: Times New Roman.
- Font size: 11 pt base.
- Line spacing: 1.5.
- Paragraph indent: 2 Chinese characters, implemented as `2em`.
- Paragraph spacing: `0pt`.
- Body: justified by default.
- Sections: left aligned.

## Abstract And Keywords

- Abstract label: bold inline `摘要：`.
- Keywords label: bold inline `关键词：`.

## MathType-Like Equations

- Packages: `amsmath`, `mathtools`, `mathptmx`, `bm`, `amssymb`, `amsfonts`.
- Use `Euclid Math One` for script capitals through `\mc{...}`.
- `Euclid Math One` is `eumat1.ttf`; do not substitute `euclid.ttf`.
- Use XeTeX glyph indices for legacy symbol-font characters.

## Verification

- Compile with XeLaTeX.
- Check page size with `pdfinfo`.
- Check embedded fonts with `pdffonts`.
- Expected font table should include CJK font, Times-like font, and `EuclidMathOne` when `\mc` appears.

