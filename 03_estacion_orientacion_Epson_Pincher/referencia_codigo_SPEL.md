# Referencia de Código SPEL+ (`Main.prg` y `HMI.prg`)

## 1. Constantes y variables globales (`Main.prg`)

### Directivas `#define`
```text
#define PINZA 9         ' Salida digital para apertura/cierre de gripper
#define CELDA_LIBRE 10  ' Salida digital de solicitud de pieza
#define HAY_PIEZA 8     ' Entrada digital de presencia de pieza
#define T_PINZA 0.3     ' Tiempo de estabilizacion de pinza (s)
#define T_ESPERA 30     ' Timeout maximo de espera de pieza (s)
#define KIT_LISTO 11    ' Salida digital de kit finalizado
#define Z_SIM 180       ' Desplazamiento vertical en Simulator para Aparecer()
```

### Variables globales
- `Global Integer g_estado`: Estado actual (`0 IDLE`, `1 READY`, `2 RUN`, `3 WAIT`, `4 FAULT`, `5 DONE`).
- `Global Integer g_piezas`: Contador acumulado de piezas movidas en el kit en curso.
- `Global Integer g_receta`: Receta seleccionada (`1 = E1 lineal`, `2 = E2 en L`, `3 = E3 en T`).
- `Global Boolean g_stop`: Bandera de solicitud de parada controlada al término de la pieza actual.

---

## 2. Catálogo de funciones en [`Main.prg`](./Proyecto_Final/Main.prg)

| Función | Firma / Tipo | Responsabilidad |
| :--- | :--- | :--- |
| `main` | `Function main` | Verifica `g_receta`, enciende motores (`Power Low`, `Speed 20`, `Accel 20, 20`, `LimZ 0`), limpia salidas y CADs, va a `Pos_Home`, ejecuta `Mover(destino)` según receta (`1..3`), traslada a `Pos_Entrega` y activa `KIT_LISTO`. |
| `Mover` | `Function Mover(destino As Integer) As Boolean` | Comprueba `g_stop`, entra en `WAIT` activando `CELDA_LIBRE`, espera `Sw(HAY_PIEZA)=On Or MemSw(1)=On` por hasta `30 s`, realiza `Aparecer`, `Jump P0`, `PINZA On`, `Agarrar`, `Jump P(destino)`, `PINZA Off`, `Soltar`, `Jump Pos_Home`, actualiza `g_piezas` y retorna `True`. |
| `Estado` | `Function Estado(n As Integer, txt$ As String)` | Actualiza `g_estado` y escribe `txt$` en `HMI.lblEstado.Text`. |
| `IrAHome` | `Function IrAHome` | Enciende motores/parámetros y ejecuta `Jump Pos_Home`. |
| `main1` | `Function main1` | Punto de entrada principal del operador; muestra el diálogo `GShowDialog HMI`. |
| `Aparecer` | `Function Aparecer(d As Integer)` | Posiciona `CAD_1` (`d=2`, `X-22`, `Z+Z_SIM-15`) o `CAD_2..CAD_4` (`d=3..5`, `Z+Z_SIM-12`) sobre `P0` y los hace visibles. |
| `Agarrar` | `Function Agarrar(d As Integer)` | Ejecuta `SimSet Junior.Pick` sobre el objeto `CAD_1..CAD_4` correspondiente al destino `d`. |
| `Soltar` | `Function Soltar(d As Integer)` | Ejecuta `SimSet Junior.Place` para liberar `CAD_1..CAD_4` en el nido destino. |
| `EntregarKit` | `Function EntregarKit` | Apaga `KIT_LISTO`, oculta `CAD_1..CAD_4`, ejecuta `Jump Pos_Home` y deja la estación en `Estado(0, "IDLE: listo para otro kit")`. |

---

## 3. Manejadores de eventos en [`HMI.prg`](./Proyecto_Final/HMI.prg)

| Función | Acción ejecutada |
| :--- | :--- |
| `HMI_Button1_Click` | Asigna `g_receta = 1` y muestra `"E1 lineal"` en `lblReceta`. |
| `HMI_btnE2_Click` | Asigna `g_receta = 2` y muestra `"E2 en L"` en `lblReceta`. |
| `HMI_btnE3_Click` | Asigna `g_receta = 3` y muestra `"E3 en T"` en `lblReceta`. |
| `HMI_btnStart_Click` | Si `g_estado = 0`, inicia la tarea `Xqt main`. |
| `HMI_btnStop_Click` | Activa `g_stop = True` para detener al completar la pieza actual. |
| `HMI_btnReset_Click` | Limpia `g_stop = False`, `g_piezas = 0`, pone `"0"` en `lblPiezas`, llama `Estado(0, "IDLE")` y apaga `KIT_LISTO`. |
| `HMI_btnHome_Click` | Si `g_estado <> 2 And g_estado <> 3`, lanza `Xqt IrAHome`. |
| `HMI_btn_PiezaPuesta_Click` | Si `g_estado = 3` (`WAIT`), activa `MemOn 1`. |
| `HMI_btn_KitEntregado_Click` | Si `g_estado = 5` (`DONE`), cambia a `Estado(2, "RUN: volviendo a home")` y lanza `Xqt EntregarKit`. |
