# EMA Optimizer — Optimizador y Asistente Universal de Windows (TUI)

Herramienta portátil de un solo ejecutable en **Rust** para diagnosticar, optimizar, reparar y dar soporte a equipos con **Windows 7 SP1, Windows 10 y Windows 11** (32 y 64 bits), pensada especialmente para hardware modesto (4 GB de RAM / HDD) y técnicos de soporte.

---

## Inicio rápido

1. Descarga la última versión desde [GitHub Releases](https://github.com/JhonnyRamos04/ema-optimizer/releases) o compila desde el código fuente.
2. Ejecuta `ema-win10-11.exe` (Windows 10/11) o `ema-win7.exe` (Windows 7 SP1) con **clic derecho → Ejecutar como administrador**.
3. Navega con `↑ / ↓`, `Enter`, `PgUp / PgDn` (scroll) y `Esc` para volver.

### Modo simulación (sin tocar nada del sistema)

```cmd
ema-win10-11.exe --dry-run            # Simula todas las acciones sin modificar Windows
ema-win10-11.exe --simulate-os win7   # Simula perfil Windows 7
ema-win10-11.exe --simulate-os win11  # Simula perfil Windows 11
ema-win10-11.exe --help               # Muestra ayuda
```

---

## Módulos incluidos

| # | Módulo | Qué hace |
| --- | --- | --- |
| **1** | **Optimizar esta PC** | Perfiles **Recomendado**, **PC Modesta (4 GB / HDD)**, **Básico** y **Personalizado** con punto de restauración nativo previo, **deshacer instantáneo (`Z`)**, verificación en vivo (`[OK]` / `[x/y]` / `[PEND]`), tweaks de RAM/HDD (`SysMain`, `WSearch`, apps UWP en segundo plano, efectos visuales livianos, ahorro de RAM en Edge/Chrome, servicios ociosos), desactivación de clima/widgets (Win 10/11) y parche TLS 1.2 en Win 7. |
| **2** | **Apps de inicio** | Activación y desactivación reversible de programas al arranque en `HKCU`, `HKLM` (64-bit) y `WOW6432Node` (32-bit). |
| **3** | **Auto Diag + Fallas** | Lectura rápida de CPU, RAM, discos y errores críticos del Visor de Eventos (últimas 48 h). |
| **4** | **Salud de Discos (SMART)** | Detección de HDD, SATA SSD y M.2 NVMe: temperatura, horas de uso, vida útil SSD, sectores dañados y espacio libre por partición. |
| **5** | **Explorador de Procesos + VirusTotal** | Árbol de procesos padre/hijo, firmas digitales, SHA-256 local y consulta paralela de hashes en VirusTotal (sin subir archivos). |
| **6** | **Conectar Impresora de Red** | Parches `0x0000011b` / RPC / Point & Print, guardado persistente de credenciales (`cmdkey`), descubrimiento en red (`F3`), selector de drivers universales (`F2`, `.inf` opcional), puerto local UNC, TCP/IP directo y página de prueba (`P`). |
| **7** | **Asistente IA (EMA)** | Soporte técnico con Gemini, detección automática de proxy o conexión directa (WinINET `HKCU`/`HKLM`, WinHTTP y variables de entorno) y base offline integrada. |
| **8** | **Historial de cambios** | Auditoría local en `optimizer_history.jsonl` y reversión rápida (`Z`) de la última optimización aplicada. |
| **9** | **Reparación Rápida** | Limpieza y reinicio de Cola de Impresión, reset de red/DNS/Winsock, **desinfección rápida de pendrives USB** (recupera archivos ocultos y elimina `autorun.inf` y accesos `.lnk` maliciosos), `sfc /scannow` y `DISM /RestoreHealth` con progreso en vivo. |
| **0** | **Clonar Perfil de Oficina** | Captura en 1 paso proxy WinINET, unidades de red mapeadas e impresoras de red en `ema_perfil_oficina.json` para clonarlos en un equipo nuevo o formateado. |

---

## Seguridad y reversibilidad

- **Sin caja negra:** usa utilidades oficiales de Windows (`reg.exe`, `sc.exe`, `schtasks.exe`, `wmic.exe`, `sfc.exe`, `dism.exe`, `srclient.dll`).
- **Punto de restauración automático** antes de aplicar cambios de optimización.
- **Reversión instantánea (`Z`):** guarda los valores originales exactos en `ema_undo_snapshot.json` para deshacer la última optimización en segundos.
- **No instala servicios residentes:** se ejecuta desde un pendrive o carpeta local y al cerrarse no deja procesos activos.

---

## Compilación desde código fuente

1. (Opcional) Copiar [.env.example](.env.example) a `.env` (ignorado por git) y completar `GEMINI_API_KEY` y/o `VT_API_KEY` si se desea incrustarlas al compilar. También pueden configurarse en tiempo de ejecución desde la interfaz con `F2`.
2. Compilar el paquete portátil para Windows 7, 10 y 11 en `dist/ema/`:

```bash
./scripts/build_bundle.sh
```

O compilar manualmente desde `optimizer-tui/`:

```bash
# Windows 10 / 11 (32/64 bits)
cargo zigbuild --release --target i686-pc-windows-gnu

# Windows 7 SP1 (32/64 bits)
cargo +nightly zigbuild --release --target i686-win7-windows-gnu -Z build-std=std,panic_abort

# Pruebas unitarias
cargo test
```

Para detalles técnicos de arquitectura y utilidades nativas, ver [EXPLICACION_TECNICA.md](EXPLICACION_TECNICA.md).

---

## Créditos y agradecimientos

Este proyecto nació y creció tomando como base e inspiración el trabajo de creadores y referentes de la comunidad hispana de optimización de Windows:

- **[OptiJuegos](https://github.com/OptiJuegos/APBOptimizer):** Se utilizó el repositorio de **OptiJuegos** (`APBOptimizer`) como base para el catálogo de optimizaciones y enfoque práctico orientado a equipos modestos.
- **Tomex:** Referencia e inspiración clave en optimización de Windows, rendimiento en PCs de bajos recursos y pruebas reales de tweaks.
- **Quepccomprar:** Referencia e inspiración en guías de optimización de Windows 10/11 y buenas prácticas para exprimir el hardware.

Todo el mérito correspondiente a ellos por compartir sus conocimientos y herramientas con la comunidad.

---

## Licencia

Distribuido bajo la licencia [MIT](LICENSE).
