# Proyecto Final — Robótica Industrial (2026-II)
## Celda Robótica SCARA (EPSON RC+ 7.5.2 · SPEL+) para Preparación de Kits de Tubería PVC

**Universidad Nacional de Colombia — Laboratorio de Sistemas Integrados de Robótica (LabSIR)**  
**Estación:** Orientación y Preparación de Kits por Receta (Manipulador SCARA de 4 ejes Epson `Junior`, controlador simulado `Virtual 1`).

---

### Descripción general

Este repositorio contiene el proyecto desarrollado en **EPSON RC+ 7.5.2** (lenguaje **SPEL+**) para automatizar en simulación la recepción, orientación angular (`U = 0°` / `90°`) y posicionamiento sobre un *fixture* de componentes de tubería y accesorios de **PVC de 1/2 pulgada**, operado mediante una interfaz humano-máquina (**HMI**) creada en **GUI Builder** y vinculado con objetos tridimensionales (`CAD_1`–`CAD_4`) en el simulador de EPSON RC+.

### Recetas implementadas (`g_receta`)

| Receta | Código | Piezas | Destinos en `robot1.pts` |
| :---: | :--- | :---: | :--- |
| `1` | **E1 Lineal** | 3 | `Salida_Centro (P2)` → `Salida_Izq (P3)` → `Salida_Der (P4)` |
| `2` | **E2 en L** | 3 | `Salida_Centro (P2)` → `Salida_Izq (P3)` → `Salida_Sup (P5)` |
| `3` | **E3 en T** | 4 | `Salida_Centro (P2)` → `Salida_Izq (P3)` → `Salida_Der (P4)` → `Salida_Sup (P5)` |

### Estructura del repositorio

```text
.
├── README.md
├── responsables.md
├── .gitignore
├── 01_arquitectura_global/
│   ├── documento_tecnico.md
│   └── diagramas_flujo_y_estados.md
├── 03_estacion_orientacion_Epson_Pincher/
│   ├── INSTRUCCIONES_EJECUCION.md
│   ├── referencia_codigo_SPEL.md
│   ├── Proyecto_Final.zip
│   └── Proyecto_Final/              # Proyecto completo EPSON RC+ 7.5.2
├── 07_hmi_integracion/
│   └── especificacion_hmi_y_protocolo.md
├── 08_simulaciones_cad/
│   └── configuracion_simulador_3d.md
├── 09_pruebas_resultados/
│   └── matriz_pruebas_y_protocolo.md
└── 10_videos_evidencias/
    ├── enlaces_presentacion.md
    ├── Presentacion_Proyecto_Final_Epson_SCARA.pdf
    └── Guion_Exposicion_Proyecto_Final.pdf
```

### Resumen de señales digitales y máquina de estados

- **Entradas / Memoria:** Bit digital `8` (`HAY_PIEZA`) o bit de memoria `1` (`MemSw(1)`, activado desde el botón *Pieza Puesta* de la HMI). Tiempo límite de espera: `T_ESPERA = 30 s`.
- **Salidas digitales:** `9` (`PINZA`, retardo `T_PINZA = 0.3 s`), `10` (`CELDA_LIBRE`) y `11` (`KIT_LISTO`).
- **Estados (`g_estado`):** `0 IDLE`, `1 READY`, `2 RUN`, `3 WAIT`, `4 FAULT`, `5 DONE`.

### Ejecución rápida en EPSON RC+ 7.5.2

1. Copiar `03_estacion_orientacion_Epson_Pincher/Proyecto_Final/` en `C:\EpsonRC70\Projects\Proyecto_Final\`.
2. Abrir `Proyecto_Final.sprj` en **EPSON RC+ 7.5.2** y asegurarse de contar con el robot `Junior` y los modelos `CAD_1`–`CAD_4` en `Virtual 1` (`SimObjects.dat`).
3. Ejecutar **`main1`** desde *Run Window* (abre la ventana `HMI` mediante `GShowDialog HMI`). Consulta el detalle completo en [`INSTRUCCIONES_EJECUCION.md`](03_estacion_orientacion_Epson_Pincher/INSTRUCCIONES_EJECUCION.md).

### Presentación y material de exposición

- **Presentación PDF (10 diapositivas, 16:9):** [`10_videos_evidencias/Presentacion_Proyecto_Final_Epson_SCARA.pdf`](10_videos_evidencias/Presentacion_Proyecto_Final_Epson_SCARA.pdf)
- **Guión de exposición para 3 integrantes (PDF):** [`10_videos_evidencias/Guion_Exposicion_Proyecto_Final.pdf`](10_videos_evidencias/Guion_Exposicion_Proyecto_Final.pdf)
- **Presentación en Canva (Vista):** https://www.canva.com/d/mbdV6Tk8kiAmw8t
- **Presentación en Canva (Edición / Descarga PPTX o PDF):** https://www.canva.com/d/hq1fk-m00WyqNDa
