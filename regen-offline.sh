#!/bin/bash

GIT_DESCRIBE=$(git describe)
echo "Building $GIT_DESCRIBE"

if [ -f documentation.html ]; then
  exit 1
fi

function make_pdf() {
  TOC_FILE="$1"
  DOC_TITLE="$2"
  OUTPUT_PREFIX="$3"

  HTML_FILENAME="$OUTPUT_PREFIX-"$GIT_DESCRIBE".html"
  PDF_FILENAME="$OUTPUT_PREFIX-"$GIT_DESCRIBE".pdf"

  # Generate two times, one with CSS to fix sidebar width
  # one without sidebar width for the PDF version
  rm -rf documentation.html
  gwtc --css style-additional-pdf.css --title "$DOC_TITLE" --toc "$TOC_FILE" . || exit 1
  mv documentation.html "$HTML_FILENAME" || exit 1
  wkhtmltopdf "$HTML_FILENAME" "$PDF_FILENAME" || exit 1
  echo Made PDF: "$PDF_FILENAME"
  gwtc --css style-additional-html.css --title "$DOC_TITLE" --toc "$TOC_FILE" . || exit 1
  mv documentation.html "$HTML_FILENAME" || exit 1
}

TMP_TOC="tempToc.$$.md"

echo "# False Profits User Guide" > "$TMP_TOC"
cat False-Profits-User-Guide.md >> "$TMP_TOC"
make_pdf "$TMP_TOC" "False Profits User Guide" false-profits-userguide

echo "# False Profits Developer Guide" > "$TMP_TOC"
cat False-Profits-Development-Guide.md >> "$TMP_TOC"
make_pdf "$TMP_TOC" "False Profits Developer Guide" false-profits-devguide

rm "$TMP_TOC"
