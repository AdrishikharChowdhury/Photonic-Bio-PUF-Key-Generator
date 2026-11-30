Photonic Bio PUF Key Generator - Prototype BOM (LaTeX source)

REQUIRED ENGINE: XeLaTeX (or LuaLaTeX). Do NOT use pdfLaTeX - main.tex
loads fontspec for the rupee symbol (U+20B9), and fontspec aborts on pdfTeX
with "The fontspec package requires either XeTeX or LuaTeX".

Recommended build (the bundled .latexmkrc already selects XeLaTeX):
  latexmk main.tex

Manual build (run twice so the full-page header band and page numbers settle):
  xelatex main.tex
  xelatex main.tex

Note: `latexmk -pdf` forces pdfLaTeX and will fail. Use `latexmk main.tex`
or `latexmk -pdfxe main.tex`.

FONTS
Body text is Times New Roman. The document picks the first of these that is
installed, so layout is identical on every machine (all are metric-compatible
with Times New Roman):

  1. Times New Roman   - Windows, macOS, Overleaf
  2. Liberation Serif  - Linux substitute for Times New Roman
  3. TeX Gyre Termes   - TeX Live clone of Times
  4. Nimbus Roman      - URW clone of Times

None of those contain the Indian rupee sign, so the single U+20B9 glyph is
borrowed from DejaVu Serif (falling back to Noto Serif, then to the bundled
./fonts/DejaVuSans.ttf). This affects only the rupee symbol, not body text.

Overleaf: upload the zip, then Menu > Compiler > XeLaTeX.

Output: main.pdf (A4, 3 pages).
