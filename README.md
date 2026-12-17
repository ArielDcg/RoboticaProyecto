<div align="center">
<picture>
    <source srcset="https://imgur.com/5bYAzsb.png" media="(prefers-color-scheme: dark)">
    <source srcset="https://imgur.com/Os03JoE.png" media="(prefers-color-scheme: light)">
    <img src="https://imgur.com/Os03JoE.png" alt="Escudo UNAL" width="350px">
</picture>

<h3>Curso de Robótica Industrial · 2026-II · LabSIR</h3>

<h1>Proyecto Final — Celda Robótica SCARA (EPSON RC+ 7.5.2 · SPEL+)</h1>

<h2>Profesores:<br>Pedro Fabián Cárdenas Herrera<br>Manuel Felipe Carranza Montenegro</h2>

<h4>
  Ariel Giovanni Cárdenas Santisteban (<a href="https://github.com/labsir-un/Robotica_2026-II_Grupo_5B_Cardenas_Cruz">Grupo 5B</a>)<br>
  Leonardo Acevedo Monroy (<a href="https://github.com/labsir-un/Robotica_2026-II_Grupo_1A_Acevedo_Rodriguez">Grupo 1A</a>)<br>
  José Manuel Rodríguez Sandoval (<a href="https://github.com/labsir-un/Robotica_2026-II_Grupo_1A_Acevedo_Rodriguez">Grupo 1A</a>)
</h4>

<p>
  <img alt="EPSON Robotics" src="https://img.shields.io/badge/EPSON-Robotics-00B0B9?logo=Epson&logoColor=white">
  <img alt="EPSON RC+ 7.5.2" src="https://img.shields.io/badge/EPSON%20RC+-7.5.2%20(SPEL+)-003399">
  <img alt="Robot" src="https://img.shields.io/badge/Robot-SCARA%204--DOF%20Junior-0284c7">
  <img alt="Simulación" src="https://img.shields.io/badge/Controlador-Virtual%201-15803d">
</p>
</div>

---

### Descripción general

Este repositorio reúne el desarrollo implementado en **EPSON RC+ 7.5.2** (lenguaje **SPEL+**) para automatizar en simulación la alimentación, orientación angular (`U = 0°` / `90°`) y posicionamiento sobre un *fixture* de componentes de tubería y accesorios de **PVC de 1/2 pulgada**, operado mediante una interfaz humano-máquina (**HMI**) construida en **GUI Builder** y sincronizado con objetos tridimensionales (`CAD_1`–`CAD_4`) en el simulador de EPSON RC+.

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
    ├── Presentacion_Proyecto_Final_Epson_SCARA.pptx
    └── Guion_Exposicion_Proyecto_Final.pdf
```

### Resumen de señales digitales y máquina de estados

- **Entradas / Memoria:** Bit digital `8` (`HAY_PIEZA`) o bit de memoria `1` (`MemSw(1)`, activado desde el botón *Pieza Puesta* de la HMI). Tiempo límite de espera: `T_ESPERA = 30 s`.
- **Salidas digitales:** `9` (`PINZA`, retardo `T_PINZA = 0.3 s`), `10` (`CELDA_LIBRE`) y `11` (`KIT_LISTO`).
- **Estados (`g_estado`):** `0 IDLE`, `1 READY`, `2 RUN`, `3 WAIT`, `4 FAULT`, `5 DONE`.

### Ejecución rápida en EPSON RC+ 7.5.2

1. Copiar `03_estacion_orientacion_Epson_Pincher/Proyecto_Final/` en `C:\EpsonRC70\Projects\Proyecto_Final\`.
2. Abrir `Proyecto_Final.sprj` en **EPSON RC+ 7.5.2** y verificar el robot `Junior` y los modelos `CAD_1`–`CAD_4` en `Virtual 1` (`SimObjects.dat`).
3. Ejecutar **`main1`** desde *Run Window* (abre la ventana `HMI` mediante `GShowDialog HMI`). Consulta la guía completa en [`INSTRUCCIONES_EJECUCION.md`](03_estacion_orientacion_Epson_Pincher/INSTRUCCIONES_EJECUCION.md).

### Presentación y material de exposición

- **Presentación PDF (Canva):** [`10_videos_evidencias/Presentacion_Proyecto_Final_Epson_SCARA.pdf`](10_videos_evidencias/Presentacion_Proyecto_Final_Epson_SCARA.pdf)
- **Presentación PowerPoint (Canva):** [`10_videos_evidencias/Presentacion_Proyecto_Final_Epson_SCARA.pptx`](10_videos_evidencias/Presentacion_Proyecto_Final_Epson_SCARA.pptx)
- **Guión de exposición para 3 integrantes (PDF):** [`10_videos_evidencias/Guion_Exposicion_Proyecto_Final.pdf`](10_videos_evidencias/Guion_Exposicion_Proyecto_Final.pdf)
- **Presentación en Canva (Vista):** https://www.canva.com/d/nRsIqIUM3UfUYbf
- **Presentación en Canva (Edición):** https://www.canva.com/d/vj3g4FsdjO-xynd
