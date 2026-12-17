# Matriz de Pruebas y Protocolo de Verificación

## 1. Casos de prueba funcionales sobre el proyecto (`Main.prg` / `HMI.prg`)

| ID | Caso de prueba | Precondición | Acción | Resultado esperado en código |
| :---: | :--- | :--- | :--- | :--- |
| **CP-01** | Arranque sin receta seleccionada | `g_estado = 0`, `g_receta = 0` | Pulsar `START` | Pasa a `Estado(4, "FAULT: elegir receta")` y sale sin activar movimiento. |
| **CP-02** | Selección y ciclo **E1 Lineal** | `g_estado = 0` | Pulsar `E1 Lineal` → `START` → confirmar 3 piezas con `Pieza Puesta` | Ejecuta `Mover(2)`, `Mover(3)`, `Mover(4)`; `g_piezas = 3`; llega a `Pos_Entrega` (`DONE: KIT_LISTO`, `DO 11 = On`). |
| **CP-03** | Selección y ciclo **E2 en L** | `g_estado = 0` | Pulsar `E2 en L` → `START` → confirmar 3 piezas | Ejecuta `Mover(2)`, `Mover(3)`, `Mover(5)`; `g_piezas = 3`; finaliza en `DONE: KIT_LISTO`. |
| **CP-04** | Selección y ciclo **E3 en T** | `g_estado = 0` | Pulsar `E3 en T` → `START` → confirmar 4 piezas | Ejecuta `Mover(2)`, `Mover(3)`, `Mover(4)`, `Mover(5)`; `g_piezas = 4`; finaliza en `DONE: KIT_LISTO`. |
| **CP-05** | Timeout de alimentación (`30 s`) | En estado `WAIT` (`CELDA_LIBRE = On`) | No activar `DI 8` ni `Pieza Puesta` por `30 s` | `TW = True`, apaga `CELDA_LIBRE` y cambia a `Estado(4, "FAULT: no llego la pieza")`. |
| **CP-06** | Parada controlada (`STOP`) | Ciclo en ejecución | Pulsar `STOP` (`g_stop = True`) | Al entrar a la siguiente llamada de `Mover()`, detiene ciclo y pasa a `Estado(0, "IDLE: detenido por STOP")`. |
| **CP-07** | Entrega de kit y reinicio (`Reset`) | Estado `DONE` (`g_estado = 5`) | Pulsar `Kit Entregado` (o `Reset`) | `EntregarKit` apaga `KIT_LISTO`, oculta `CAD_1..4`, vuelve a `Pos_Home` y pasa a `IDLE`. |

---

## 2. Plantilla de registro experimental de ciclos

> Completar esta tabla durante las corridas en laboratorio o simulación cronometrada si se anexan mediciones adicionales al informe.

| Corrida | Receta | Piezas movidas | Tiempo de ciclo (s) | Resultado (`OK` / `FAULT`) | Observaciones |
| :---: | :--- | :---: | :---: | :---: | :--- |
| 1 | `[Por completar]` | | | | |
| 2 | `[Por completar]` | | | | |
| 3 | `[Por completar]` | | | | |
