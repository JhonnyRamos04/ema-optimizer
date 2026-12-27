#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TUI_DIR="$ROOT_DIR/optimizer-tui"
BUNDLE_DIR="$ROOT_DIR/dist/ema"

echo "[EMA] Building Win10/11 (i686-pc-windows-gnu)..."
(cd "$TUI_DIR" && cargo zigbuild --release --target i686-pc-windows-gnu)

echo "[EMA] Building Win7 SP1 (i686-win7-windows-gnu)..."
(cd "$TUI_DIR" && cargo +nightly zigbuild --release --target i686-win7-windows-gnu -Z build-std=std,panic_abort)

echo "[EMA] Assembling portable bundle in $BUNDLE_DIR ..."
mkdir -p "$BUNDLE_DIR"
cp "$TUI_DIR/target/i686-pc-windows-gnu/release/optimizer-tui.exe" "$ROOT_DIR/dist/ema-win10-11.exe"
cp "$TUI_DIR/target/i686-win7-windows-gnu/release/optimizer-tui.exe" "$ROOT_DIR/dist/ema-win7.exe"
cp "$ROOT_DIR/dist/ema-win10-11.exe" "$BUNDLE_DIR/ema-win10-11.exe"
cp "$ROOT_DIR/dist/ema-win7.exe" "$BUNDLE_DIR/ema-win7.exe"

cat > "$BUNDLE_DIR/LEEME.txt" <<'EOF'
EMA Optimizer - Paquete Portatil (Windows 7 / 10 / 11)
======================================================

1. Copia esta carpeta 'ema' completa a tu pendrive o carpeta local.
2. En la PC destino, ejecuta con clic derecho -> "Ejecutar como administrador":
   - ema-win10-11.exe (Windows 10 / 11, 32 o 64 bits)
   - ema-win7.exe     (Windows 7 SP1, 32 o 64 bits)
3. Para probar sin aplicar cambios reales, ejecuta desde CMD o PowerShell:
   - ema-win10-11.exe --dry-run
EOF

ZIP_PATH="$ROOT_DIR/dist/ema-windows-bundle.zip"
rm -f "$ZIP_PATH"
echo "[EMA] Creating complete archive $ZIP_PATH ..."
(cd "$ROOT_DIR/dist" && zip -qr "$ZIP_PATH" ema)

echo "[EMA] Bundle ready:"
du -sh "$BUNDLE_DIR"
ls -lh "$BUNDLE_DIR" "$ZIP_PATH"
