# Configuración del Simulador 3D (`SimObjects.dat` y `SimSet`)

## 1. Objetos referenciados por el proyecto

En [`Proyecto_Final.sprj`](../03_estacion_orientacion_Epson_Pincher/Proyecto_Final/Proyecto_Final.sprj) se referencia la escena del controlador virtual:

```text
sSimProjFile="C:\EpsonRC70\Simulator\Virtual 1\SimObjects.dat"
```

Dentro de [`Main.prg`](../03_estacion_orientacion_Epson_Pincher/Proyecto_Final/Main.prg), el programa interactúa mediante `SimSet` con los siguientes nombres de objetos en la escena 3D:

- **Robot:** `Junior` (manipulador SCARA 4-DOF).
- **Piezas CAD:** `CAD_1`, `CAD_2`, `CAD_3`, `CAD_4`.

## 2. Correspondencia entre destinos y modelos CAD

| Destino (`d`) | Punto en `robot1.pts` | Objeto 3D | Posición en `Aparecer(d)` | Operación Pick & Place |
| :---: | :--- | :--- | :--- | :--- |
| `2` | `Salida_Centro` | `CAD_1` | `X = CX(P0) - 22`, `Y = CY(P0)`, `Z = CZ(P0) + Z_SIM - 15` | `Junior.Pick, CAD_1` → `Junior.Place, CAD_1` |
| `3` | `Salida_Izq` | `CAD_2` | `X = CX(P0)`, `Y = CY(P0)`, `Z = CZ(P0) + Z_SIM - 12` | `Junior.Pick, CAD_2` → `Junior.Place, CAD_2` |
| `4` | `Salida_Der` | `CAD_3` | `X = CX(P0)`, `Y = CY(P0)`, `Z = CZ(P0) + Z_SIM - 12` | `Junior.Pick, CAD_3` → `Junior.Place, CAD_3` |
| `5` | `Salida_Sup` | `CAD_4` | `X = CX(P0)`, `Y = CY(P0)`, `Z = CZ(P0) + Z_SIM - 12` | `Junior.Pick, CAD_4` → `Junior.Place, CAD_4` |

Donde `#define Z_SIM 180` ajusta la altura de aparición respecto al plano de referencia del simulador.

## 3. Requisitos del entorno al migrar a otro equipo

> Los archivos externos de modelos CAD (`.stp`, `.wrl`, `.xv3`) y el `SimObjects.dat` del equipo donde se creó originalmente la escena no están empaquetados dentro de `Proyecto_Final.zip` (comportamiento estándar de EPSON RC+, ya que el simulador guarda su escena en `C:\EpsonRC70\Simulator\Virtual 1\`).

Para visualizar las piezas `CAD_1..CAD_4` moviéndose en otro PC:
1. Copiar la escena `SimObjects.dat` (y los archivos CAD asociados si aplica) en `C:\EpsonRC70\Simulator\Virtual 1\`.
2. Verificar en **Tools → Simulator** que el robot esté nombrado **`Junior`** y las piezas **`CAD_1`** a **`CAD_4`**, con alcance suficiente para los puntos `P0..P7` de `robot1.pts`.
