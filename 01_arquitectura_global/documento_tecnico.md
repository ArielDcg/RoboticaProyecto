# Documento Técnico — Celda Robótica SCARA (`Proyecto_Final`)

## 1. Planteamiento del problema y objetivo

El proyecto implementa en simulación una celda robotizada orientada a la **preparación y posicionamiento por receta de kits de tubería y accesorios de PVC de 1/2 pulgada**. A partir de una selección realizada por el operador en la interfaz humano-máquina (**HMI**), el robot espera confirmación de entrada de cada pieza, la recoge, la orienta según el ángulo requerido en el eje `U` y la deposita en el nido correspondiente del *fixture* hasta completar el conjunto y notificar su entrega.

## 2. Recetas de operación implementadas

El comportamiento de ensamble se controla mediante la variable global entera `g_receta` en `Main.prg`:

| `g_receta` | Nombre en HMI | Cantidad de piezas | Secuencia de destinos (`robot1.pts`) | Descripción geométrica |
| :---: | :--- | :---: | :--- | :--- |
| `1` | **E1 lineal** | 3 | `P2` (`Salida_Centro`) → `P3` (`Salida_Izq`) → `P4` (`Salida_Der`) | Accesorio central con dos tramos coaxiales opuestos. |
| `2` | **E2 en L** | 3 | `P2` (`Salida_Centro`) → `P3` (`Salida_Izq`) → `P5` (`Salida_Sup`) | Accesorio central con derivación perpendicular a 90°. |
| `3` | **E3 en T** | 4 | `P2` (`Salida_Centro`) → `P3` (`Salida_Izq`) → `P4` (`Salida_Der`) → `P5` (`Salida_Sup`) | Accesorio central con tres salidas (izquierda, derecha y superior). |

## 3. Arquitectura de hardware y software (simulación)

- **Software de desarrollo:** EPSON RC+ versión `7.5.2` (`sRCVersion="7.5.2"`).
- **Lenguaje de programación:** SPEL+.
- **Controlador:** `Virtual 1` (controlador virtual local `127.0.0.1`, tipo `6`).
- **Manipulador:** Robot SCARA de 4 ejes (`nNumberOfJoints=4`) identificado en el simulador como `Junior`.
- **Interfaz gráfica:** Formulario `HMI` diseñado en GUI Builder (`Proyecto_Final.gui`, `850 x 430 px`, 13 controles) y enlazado a `HMI.prg`.
- **Simulador 3D:** Referencia a `C:\EpsonRC70\Simulator\Virtual 1\SimObjects.dat` con los objetos `CAD_1` a `CAD_4` manipulados por `SimSet`.

## 4. Sistemas de referencia y geometría del fixture (`robot1.pts`)

El archivo `robot1.pts` define **8 puntos cartesianos** (`P0` a `P7`) expresados en milímetros (`X`, `Y`, `Z`) y grados (`U`), con los ángulos `V=0`, `W=0`:

| Índice | Etiqueta (`sLabel`) | `X` (mm) | `Y` (mm) | `Z` (mm) | `U` (°) | `nHand` | Función |
| :---: | :--- | ---: | ---: | ---: | ---: | :---: | :--- |
| `P0` | `Entrada_Accesorio` | `175` | `175` | `-140` | `0` | `2` | Zona de recogida de piezas (`Jump P0` en `Mover`) |
| `P1` | `Entrada_Tubos` | `175` | `275` | `-140` | `0` | `2` | Punto definido en tabla para entrada de tubos |
| `P2` | `Salida_Centro` | `0` | `272` | `-140` | `90` | `2` | Nido del accesorio central (compensación de 22 mm respecto a `Y=250`) |
| `P3` | `Salida_Izq` | `57` | `250` | `-143` | `0` | `2` | Nido lateral izquierdo (`+57 mm` desde el centro `(0, 250)`) |
| `P4` | `Salida_Der` | `-57` | `250` | `-143` | `0` | `2` | Nido lateral derecho (`-57 mm` desde el centro `(0, 250)`) |
| `P5` | `Salida_Sup` | `0` | `307` | `-143` | `90` | `2` | Nido superior (`250 + 57 = 307 mm`, rotado `90°`) |
| `P6` | `Pos_Home` | `0` | `468.51` | `-105.6` | `90` | `1` | Posición de reposo entre ciclos y al inicializar |
| `P7` | `Pos_Entrega` | `468.51` | `0` | `-105.6` | `0` | `1` | Posición final de entrega de kit completo |

> **Observación geométrica:** El origen de armado del *fixture* está centrado en `(X=0, Y=250)`. Los tres nidos perimetrales (`P3`, `P4`, `P5`) guardan una distancia simétrica exacta de **57 mm** alrededor de `(0, 250)`, mientras que `P2` compensa **22 mm** (`Y=272` y `CX(P0)-22` en `Aparecer()`) acorde a la geometría del modelo `CAD_1`.

## 5. Señales de E/S digitales y parámetros de movimiento

Definidas mediante directivas `#define` en `Main.prg`:

| Constante | Canal / Valor | Tipo | Descripción |
| :--- | :---: | :--- | :--- |
| `HAY_PIEZA` | `8` | Entrada digital (`Sw`) | Confirmación física de pieza presente en estación de entrada. |
| `MemSw(1)` / `MemOn 1` | `1` | Bit de memoria | Confirmación simulada desde el botón `Pieza Puesta` de la HMI. |
| `PINZA` | `9` | Salida digital (`On`/`Off`) | Activación (`On`) y liberación (`Off`) del gripper. |
| `CELDA_LIBRE` | `10` | Salida digital (`On`/`Off`) | Señal de solicitud/disponibilidad mientras la estación está en `WAIT`. |
| `KIT_LISTO` | `11` | Salida digital (`On`/`Off`) | Indica que la receta finalizó y el kit está disponible en `Pos_Entrega`. |
| `T_PINZA` | `0.3` s | Temporización | Espera tras accionar o liberar la pinza antes de mover el brazo. |
| `T_ESPERA` | `30` s | Timeout | Tiempo máximo de espera por llegada de pieza antes de pasar a `FAULT`. |
| `Z_SIM` | `180` mm | Parámetro 3D | Altura de referencia para posicionar `CAD_1..CAD_4` en `Aparecer()`. |

### Parámetros cinemáticos configurados

- `Motor On`
- `Power Low` (operación en baja potencia)
- `Speed 20` (20% de velocidad punto a punto)
- `Accel 20, 20` (20% de aceleración y desaceleración)
- `LimZ 0` (plano superior de recorrido libre en movimientos `Jump`)

## 6. Medidas de seguridad e interbloqueos programados

1. **Validación previa de receta:** Al ejecutar `main`, si `g_receta = 0`, el robot no energiza movimiento y pasa de inmediato a estado `4 (FAULT: elegir receta)`.
2. **Inicialización segura de actuadores:** Antes de mover al punto de reposo, se apagan `PINZA`, `CELDA_LIBRE` y `KIT_LISTO`, y se desvinculan los objetos 3D (`SetParent`).
3. **Timeout de alimentación (`TW`):** Si transcurren 30 segundos sin recibir `HAY_PIEZA` ni `MemSw(1)`, se desactiva `CELDA_LIBRE`, se declara `FAULT` y se aborta el ciclo de forma controlada.
4. **Parada limpia (`STOP`):** El botón `STOP` activa la bandera `g_stop = True`; al finalizar el traslado en curso, `Mover()` detiene la secuencia y transiciona a `0 (IDLE: detenido por STOP)`.
5. **Bloqueo de `Home` en ejecución:** `HMI_btnHome_Click` impide enviar el robot a `Pos_Home` mientras `g_estado` sea `2 (RUN)` o `3 (WAIT)`.
6. **Bloqueo de `START` y `Kit Entregado`:** `START` solo responde en estado `0 (IDLE)` y `Kit Entregado` solo responde en estado `5 (DONE)`.
