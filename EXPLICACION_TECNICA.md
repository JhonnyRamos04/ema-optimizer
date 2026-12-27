# EMA Optimizer — Guía de Explicación Técnica

Documento de referencia rápida para entender cómo funciona **EMA Optimizer** por dentro, qué utilidades nativas de Windows ejecuta y cómo ofrece una doble red de seguridad antes de tocar el sistema.

---

## 1. ¿Qué es EMA en una frase?

EMA es una herramienta portátil de diagnóstico, optimización y soporte técnico para **Windows 7 SP1, Windows 10 y Windows 11** (32 y 64 bits), escrita en **Rust**, que automatiza tareas de mantenimiento usando únicamente utilidades nativas de Windows.

---

## 2. ¿Por qué está desarrollada en Rust?

- **Un solo ejecutable portátil sin dependencias:** No requiere instalar Python, Java, .NET moderno ni actualizar PowerShell. Se copia a un pendrive y funciona igual en una PC antigua con Windows 7 que en Windows 11.
- **Consumo mínimo de recursos:** Pesa entre 5 y 8 MB y ocupa muy poca RAM, ideal para equipos con 4 GB de RAM y disco mecánico (HDD).
- **Más robusta que un script `.bat` o `.ps1`:** No depende de políticas de ejecución de PowerShell, maneja diferencias entre Windows 32/64 bits (`Sysnative` y `/reg:64`) e idioma español/inglés, y muestra progreso en tiempo real sin congelar la consola.

---

## 3. ¿Qué hace EMA por dentro? (Sin "caja negra")

EMA **no instala drivers ocultos ni servicios residentes**. Ejecuta las mismas utilidades oficiales de Windows que un técnico usaría manualmente:

- `reg.exe` (ajustes de registro, apps de inicio y políticas de navegador)
- `sc.exe` (estado y tipo de inicio de servicios)
- `schtasks.exe` (tareas programadas de telemetría)
- `wmic.exe` / `wevtutil.exe` (CPU, RAM, SMART de discos y Visor de Eventos)
- `net.exe` / `rundll32 printui.dll` (unidades compartidas e impresoras de red)
- `attrib.exe` (recuperación de archivos ocultos en pendrives USB)
- `sfc.exe` / `dism.exe` (reparación de integridad de Windows)
- `srclient.dll` (`SRSetRestorePointW`, API nativa de Punto de Restauración)

### Estructura interna en 4 capas simples

1. **Interfaz en consola (TUI):** Menús en texto con paleta de 16 colores estándar (compatible incluso con la consola clásica de Windows 7).
2. **Hilos en segundo plano:** Las tareas lentas (escaneos, optimizaciones, reparaciones) corren en segundo plano y muestran el registro paso a paso en vivo.
3. **Doble red de seguridad:**
   - Crea un **Punto de Restauración nativo** antes de aplicar optimizaciones.
   - Guarda los valores originales exactos en `ema_undo_snapshot.json` para poder **deshacer en segundos** presionando `Z`.
   - Registra cada acción con fecha y resultado en `optimizer_history.jsonl`.
4. **Modo simulación (`--dry-run`):** Permite probar y demostrar exactamente qué haría EMA en cualquier equipo **sin modificar absolutamente nada**.

---

## 4. Cómo ejecutar el modo simulación en Windows

Abrir **CMD** o **PowerShell** en la carpeta donde está `ema-win10-11.exe` (o `ema-win7.exe`) y ejecutar:

```cmd
ema-win10-11.exe --dry-run
```

O para simular un sistema operativo específico (activa `--dry-run` automáticamente):

```cmd
ema-win10-11.exe --simulate-os win10
ema-win10-11.exe --simulate-os win7
ema-win10-11.exe --simulate-os win11
```

En la barra superior aparecerá **Simulación** en amarillo. Todo se puede recorrer y probar sin realizar cambios reales.

---

## 5. Resumen rápido de módulos

| Módulo | Qué resuelve |
| --- | --- |
| **1. Optimizar esta PC** | Perfiles *Recomendado*, *PC Modesta (4 GB / HDD)*, *Básico* y *Personalizado*. Verifica estado real (`[OK]/[PEND]`) y permite deshacer con `Z`. |
| **2. Apps de inicio** | Activa o desactiva programas de arranque (`HKCU`, `HKLM` y `WOW6432Node`) con respaldo reversible. |
| **3. Auto Diag + Fallas** | CPU, RAM, discos y errores críticos del Visor de Eventos (últimas 48 h) en menos de 5 segundos. |
| **4. Salud de Discos (SMART)** | Temperatura, horas de uso, sectores dañados/pendientes y espacio libre por partición. |
| **5. Procesos + VirusTotal** | Árbol de procesos con firmas digitales y consulta en paralelo por hash SHA-256 (sin subir archivos). |
| **6. Impresora de Red** | Soluciona `0x0000011b` / RPC / Point & Print, guarda credenciales y conecta por UNC o TCP/IP. |
| **7. Asistente IA (EMA)** | Soporte guiado con Gemini, detección automática de proxy o conexión directa y base de conocimiento offline. |
| **8. Historial de cambios** | Auditoría local en `optimizer_history.jsonl` y reversión rápida (`Z`) de la última optimización. |
| **9. Reparación Rápida** | Cola de impresión, reset de red/DNS/Winsock, **desinfección de pendrives USB (`.lnk` y archivos ocultos)**, `sfc /scannow` y `DISM`. |
| **0. Clonar Perfil de Oficina** | Guarda proxy, unidades de red e impresoras en `ema_perfil_oficina.json` y los clona en 1 paso en otra PC. |

---

## 6. Preguntas frecuentes

- **¿Puede dañar Windows o programas instalados?**
  No toca archivos personales ni aplicaciones de usuario. Crea un Punto de Restauración previo y guarda respaldo exacto de cada cambio para revertirlo en segundos con la tecla `Z`.
- **¿Envía datos personales a internet?**
  No queda instalada ni corriendo en segundo plano. Solo usa red cuando se invoca explícitamente el Asistente IA o VirusTotal (y VirusTotal solo recibe el hash SHA-256, nunca sube archivos).
- **¿Por qué desactivar `SysMain` en el perfil *PC Modesta*?**
  `SysMain` (Superfetch) precarga programas leyendo intensivamente del disco al encender. En equipos con disco mecánico (HDD) y 4 GB de RAM provoca disco al 100% durante minutos. Desactivarlo es seguro y 100% reversible; solo añade 1–3 segundos la primera vez que se abre un programa pesado tras encender.
