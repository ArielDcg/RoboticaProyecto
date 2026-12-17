# Especificación de la Interfaz Humano-Máquina (HMI) y Protocolo de Señales

## 1. Diseño del formulario (`Proyecto_Final.gui`)

- **Nombre del formulario:** `HMI`
- **Dimensiones:** `850 x 430 px`
- **Función de lanzamiento:** `main1` (`GShowDialog HMI`)
- **Controles definidos:** `13` controles distribuidos entre selección de receta, monitoreo de estado, comandos operativos y botones de confirmación simulada.

### Inventario de controles (`Proyecto_Final.gui`)

| # | Nombre (`sName`) | Tipo | Texto (`sText`) | Posición (`Left, Top`) | Tamaño (`W x H`) | Evento en `HMI.prg` |
| :---: | :--- | :--- | :--- | :---: | :---: | :--- |
| 1 | `btnE1` | `Button` | `E1 Lineal` | `50, 45` | `110 x 110` | `HMI_Button1_Click` |
| 2 | `btnE2` | `Button` | `E2 en L` | `50, 160` | `110 x 110` | `HMI_btnE2_Click` |
| 3 | `btnE3` | `Button` | `E3 en T` | `50, 275` | `111 x 110` | `HMI_btnE3_Click` |
| 4 | `btnStart` | `Button` (Lime) | `START` | `175, 300` | `245 x 62` | `HMI_btnStart_Click` |
| 5 | `btnStop` | `Button` (Red) | `STOP` | `430, 300` | `245 x 62` | `HMI_btnStop_Click` |
| 6 | `btnReset` | `Button` | `Reset` | `650, 10` | `110 x 120` | `HMI_btnReset_Click` |
| 7 | `btnHome` | `Button` | `Home` | `650, 150` | `110 x 120` | `HMI_btnHome_Click` |
| 8 | `lblEstado` | `Label` | `IDLE` | `300, 45` | `250 x 40` | `HMI_lblEstado_Click` |
| 9 | `lblReceta` | `Label` | `(sin receta)` | `300, 105` | `250 x 40` | `HMI_lblReceta_Click` |
| 10 | `lblPiezas` | `Label` | `0` | `300, 165` | `250 x 40` | `HMI_lblPiezas_Click` |
| 11 | `TextBox1` | `TextBox` (ReadOnly) | `Selección de la Union` | `5, 12` | `200 x 26` | `HMI_TextBox1_KeyPress` |
| 12 | `btn_PiezaPuesta` | `Button` | `Pieza Puesta` | `222, 230` | `150 x 50` | `HMI_btn_PiezaPuesta_Click` |
| 13 | `btn_KitEntregado` | `Button` | `Kit Entregado` | `477, 230` | `150 x 50` | `HMI_btn_KitEntregado_Click` |

> **Nota sobre íconos:** Los botones `btnE1`, `btnE2`, `btnE3`, `btnReset` y `btnHome` conservan en `.gui` la referencia original a rutas locales (`C:\Users\rodri\Downloads\...`). Si se abre en otro equipo, los botones conservan igualmente su texto y funcionalidad completos; opcionalmente pueden reasignarse desde GUI Builder en EPSON RC+.

---

## 2. Protocolo de coordinación por señales y memoria

1. **Solicitud de pieza:** Al entrar a `Mover(destino)`, la estación pone `g_estado = 3 (WAIT)`, apaga el bit de memoria `MemOff 1` y activa la salida `CELDA_LIBRE (DO 10)`.
2. **Confirmación de llegada:** El controlador espera `Sw(HAY_PIEZA) = On` (entrada física `DI 8`) **o** `MemSw(1) = On` (disparado al presionar `Pieza Puesta` en la HMI) durante un máximo de `T_ESPERA = 30 s`.
3. **Transferencia y entrega:** Tras completar todas las piezas requeridas por `g_receta`, el robot se posiciona en `Pos_Entrega`, cambia a `g_estado = 5 (DONE: KIT_LISTO)` y enciende `KIT_LISTO (DO 11)`.
4. **Liberación para nuevo ciclo:** Al presionar `Kit Entregado`, la rutina `EntregarKit` apaga `KIT_LISTO`, oculta los modelos 3D, retorna a `Pos_Home` y restaura `g_estado = 0 (IDLE: listo para otro kit)`.
