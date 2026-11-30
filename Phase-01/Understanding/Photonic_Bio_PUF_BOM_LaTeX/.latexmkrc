# main.tex uses fontspec, so it needs XeLaTeX (or LuaLaTeX), never pdflatex.
# Build with: latexmk main.tex        (pdf_mode below selects XeLaTeX)
#       or:  latexmk -pdfxe main.tex  (explicit engine, ignores pdf_mode)
# Note: plain `latexmk -pdf` forces pdflatex and will fail here.
$pdf_mode = 5;  # 5 = xelatex
$xelatex  = 'xelatex -interaction=nonstopmode -synctex=1 %O %S';
