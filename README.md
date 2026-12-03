# argvus-assistive-tools

Optional screen reading with Orca, offline speech recognition with Whisper, and regional OCR with Tesseract.

Install with the matching ARGVUS release. Open Control Center → Tools & Diagnostics → Assistive Tools. After the normal Hyprland reload, use `Super+Ctrl+S` for Orca, `Super+Ctrl+D` for dictation, and `Super+Ctrl+Print` for OCR. The model ships with the package. Orca uses the ARGVUS interface language at launch, with local voices from eSpeak NG.

Use `make validate` and `make build` for packaging checks.

With the ARGVUS screen reader active, newly opened ARGVUS terminal apps use the GTK/VTE terminal. Select it explicitly with `argvus tui-terminal --term accessible -- COMMAND`.
The accessible terminal uses the ARGVUS terminal profile for its colors, font and background opacity. Closing its focused window stops the current Orca speech, so the reader can continue in the next window.

[Troubleshooting](docs/en/troubleshooting.md) · [Solução de problemas](docs/pt-br/troubleshooting.md)
