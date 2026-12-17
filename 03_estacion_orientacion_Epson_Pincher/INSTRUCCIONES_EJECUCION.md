# Instrucciones de Instalación y Ejecución (`Proyecto_Final`)

## Requisitos previos

- **Software:** EPSON RC+ **7.5.2** instalado en Windows (ruta estándar `C:\EpsonRC70\`).
- **Controlador virtual:** `Virtual 1` configurado en EPSON RC+.
- **Escena 3D (para visualización completa con `SimSet`):** El archivo `C:\EpsonRC70\Simulator\Virtual 1\SimObjects.dat` debe contener el robot `Junior` y los objetos 3D `CAD_1`, `CAD_2`, `CAD_3` y `CAD_4`. *(Consulta [`configuracion_simulador_3d.md`](../08_simulaciones_cad/configuracion_simulador_3d.md) para más detalles).*

---

## Paso 1: Copiar el proyecto al directorio de EPSON RC+

EPSON RC+ solo lista en **Project → Open...** los proyectos alojados dentro de `C:\EpsonRC70\Projects\`.

1. Copia la carpeta [`Proyecto_Final/`](./Proyecto_Final) (o descomprime [`Proyecto_Final.zip`](./Proyecto_Final.zip)) en:
   ```text
   C:\EpsonRC70\Projects\Proyecto_Final\
   ```
2. Verifica que dentro de `C:\EpsonRC70\Projects\Proyecto_Final\` queden directamente `Proyecto_Final.sprj`, `Main.prg`, `HMI.prg`, `Proyecto_Final.gui` y `robot1.pts` (sin carpetas anidadas duplicadas).

---

## Paso 2: Abrir y compilar el proyecto

1. Abre **EPSON RC+ 7.5.2**.
2. Ve a **Project → Open...**, selecciona **`Proyecto_Final`** y haz clic en **Open**.
3. Asegúrate de que el controlador seleccionado en la barra superior sea **`Virtual 1`**.
4. Haz clic en **Project → Build** (o **Rebuild All**) y verifica en la ventana *Status* que compila sin errores.
5. Abre **Tools → Simulator** para visualizar el manipulador 3D durante la ejecución.

---

## Paso 3: Ejecutar desde la HMI (`main1`)

> **Importante:** No ejecutes la función `main` directamente desde *Run Window*, ya que `g_receta` inicia en `0` y la rutina entrará inmediatamente en `FAULT: elegir receta`. Debes iniciar **`main1`**, que abre la HMI.

1. Abre **Run → Run Window** (o pulsa `F5`).
2. En el selector de función inicial elige **`main1`** y presiona **Start**.
3. Se abrirá la ventana **`HMI`** en estado `IDLE`:
   - Selecciona una receta: **`E1 Lineal`**, **`E2 en L`** o **`E3 en T`**.
   - Haz clic en **`START`**.
   - Cuando `lblEstado` muestre `WAIT: esperando pieza`, haz clic en **`Pieza Puesta`** (o activa la entrada digital `8` en el Monitor E/S) por cada pieza de la receta.
   - Al completar la receta (`DONE: KIT_LISTO`), pulsa **`Kit Entregado`** para ocultar las piezas y regresar el robot a `Pos_Home` (`IDLE`).
4. Si en algún momento pulsas **`STOP`**, el robot se detendrá al terminar la pieza en curso; usa **`Reset`** para reiniciar variables y salidas a `IDLE`.
