#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"

omarchy pkg add pyside6 zenity texlive-binextra texlive-latexrecommended

data_dir=${XDG_DATA_HOME:-"$HOME/.local/share"}
app_dir="$data_dir/pdfx"
entry="$data_dir/applications/pdfx.desktop"

install -Dm755 pdfx "$app_dir/pdfx"
install -Dm644 logo.png "$app_dir/logo.png"
install -d -- "$(dirname -- "$entry")"
python - "$app_dir/pdfx" "$entry" <<'PY'
from pathlib import Path
import sys

executable, entry = sys.argv[1:]
escaped = "".join("\\" + char if char in '\\"$`' else char for char in executable)
escaped = escaped.replace("\\", "\\\\").replace("%", "%%")
Path(entry).write_text(
    "[Desktop Entry]\nType=Application\nName=PDFx\n"
    "Comment=Resize and reposition PDF pages\n"
    f'Exec="{escaped}"\n'
    "Icon=application-pdf\nTerminal=false\nCategories=Office;\n",
    encoding="utf-8",
)
PY
printf '%s\n' 'PDFx installed. Search for PDFx in the Omarchy app launcher.'
