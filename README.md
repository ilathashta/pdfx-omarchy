# PDFx for Omarchy

Resize and reposition PDF pages for printing. Pick a paper size, set scale and offsets, and save reusable JSON presets.

## Install

Download and extract this project's GitHub ZIP, or clone the repository. Open a terminal in the extracted directory and run:

```sh
./install.sh
```

The installer uses Omarchy's package manager for Qt for Python, Zenity, and the TeX Live packages that supply PDFjam. Open **PDFx** from the Omarchy application launcher. Rerun the installer to update.

To remove PDFx, delete the `pdfx` folder and `applications/pdfx.desktop` from your user data directory (normally `~/.local/share`). Saved presets live wherever you saved them.
