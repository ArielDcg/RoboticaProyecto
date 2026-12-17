# Diagramas de Flujo, Arquitectura y Estados (`Proyecto_Final`)

## 1. Arquitectura modular del proyecto en EPSON RC+

```mermaid
flowchart LR
    GUI["Proyecto_Final.gui (Formulario HMI 850x430)"] -->|"Eventos sClick / sKeyPress"| HMI["HMI.prg (Manejadores)"]
    HMI -->|"Xqt main / IrAHome / EntregarKit / g_receta / MemOn 1"| MAIN["Main.prg (Logica SPEL+)"]
    MAIN -->|"GSet HMI.lblEstado / lblReceta / lblPiezas"| GUI
    MAIN -->|"Jump / Go a P0..P7"| PTS["robot1.pts (8 puntos SCARA)"]
    MAIN -->|"SimSet Pick / Place / Visible"| SIM["SimObjects.dat (Junior + CAD_1..CAD_4)"]
    SPRJ["Proyecto_Final.sprj"] --> MAIN
    SPRJ --> HMI
    SPRJ --> PTS
    SPRJ --> GUI
```

## 2. Máquina de estados (`g_estado`)

```mermaid
stateDiagram-v2
    [*] --> IDLE: "Inicio HMI (main1)"
    IDLE --> FAULT: "START con g_receta = 0"
    IDLE --> READY: "START con g_receta 1..3"
    READY --> WAIT: "Entra a Mover(destino)"
    WAIT --> RUN: "Sw(HAY_PIEZA)=On o MemSw(1)=On"
    WAIT --> FAULT: "Timeout T_ESPERA = 30 s (TW=True)"
    WAIT --> IDLE: "g_stop = True al inicio de Mover"
    RUN --> WAIT: "Pieza completada y faltan piezas"
    RUN --> DONE: "Todas las piezas listas -> Jump Pos_Entrega"
    DONE --> RUN: "Boton Kit Entregado -> EntregarKit"
    RUN --> IDLE: "Fin EntregarKit en Pos_Home"
    FAULT --> IDLE: "Boton Reset"
    DONE --> IDLE: "Boton Reset"
```

## 3. Diagrama de flujo de `main` y `Mover(destino)`

```mermaid
flowchart TD
    A["Inicio main"] --> B{"g_receta = 0?"}
    B -- "Si" --> B1["Estado(4, FAULT: elegir receta) -> Fin"]
    B -- "No" --> C["Motor On, Power Low, Speed 20, Accel 20, LimZ 0"]
    C --> D["Off PINZA, CELDA_LIBRE, KIT_LISTO; Ocultar CAD_1..4"]
    D --> E["Go Pos_Home -> Estado(1, READY)"]
    E --> F["Mover(2) Centro y Mover(3) Izq"]
    F --> G{"Select g_receta"}
    G -- "Case 1 (E1)" --> G1["Mover(4) Der"]
    G -- "Case 2 (E2)" --> G2["Mover(5) Sup"]
    G -- "Case 3 (E3)" --> G3["Mover(4) Der y Mover(5) Sup"]
    G1 --> H{"Algun Mover = False?"}
    G2 --> H
    G3 --> H
    H -- "Si" --> H1["falla: Print Ciclo interrumpido"]
    H -- "No" --> I["Jump Pos_Entrega -> Estado(5, DONE) -> On KIT_LISTO"]

    subgraph MOVER["Rutina Mover(destino)"]
      M1{"g_stop = True?"} -- "Si" --> M1A["Estado(0, IDLE) -> Return False"]
      M1 -- "No" --> M2["Estado(3, WAIT) -> On CELDA_LIBRE"]
      M2 --> M3["Wait Sw(8)=On Or MemSw(1)=On, 30s"]
      M3 --> M4{"TW = True?"}
      M4 -- "Si" --> M4A["Off CELDA_LIBRE -> Estado(4, FAULT) -> Return False"]
      M4 -- "No" --> M5["Off CELDA_LIBRE -> Estado(2, RUN) -> Aparecer(destino)"]
      M5 --> M6["Jump P0 -> On PINZA -> Agarrar(destino) -> Wait 0.3s"]
      M6 --> M7["Jump P(destino) -> Off PINZA -> Soltar(destino) -> Wait 0.3s"]
      M7 --> M8["Jump Pos_Home -> g_piezas + 1 -> Return True"]
    end
```

## 4. Secuencia de interacción Operador — HMI — Robot — Simulador 3D

```mermaid
sequenceDiagram
    participant Op as "Operador"
    participant HMI as "HMI.prg / .gui"
    participant Main as "Main.prg"
    participant Sim as "Simulador 3D (Junior)"

    Op->>HMI: "Elige receta (E1 / E2 / E3)"
    HMI->>Main: "g_receta = 1..3"
    Op->>HMI: "Pulsa START"
    HMI->>Main: "Xqt main"
    Main->>Sim: "Go Pos_Home (READY)"
    loop "Por cada pieza de la receta"
        Main->>HMI: "Estado(3, WAIT) + On CELDA_LIBRE"
        Op->>HMI: "Pulsa Pieza Puesta (o Sensor DI 8)"
        HMI->>Main: "MemOn 1"
        Main->>Sim: "Aparecer(d) -> Jump P0 -> Pick -> Jump P(d) -> Place -> Home"
        Main->>HMI: "Actualiza lblPiezas"
    end
    Main->>Sim: "Jump Pos_Entrega"
    Main->>HMI: "Estado(5, DONE: KIT_LISTO) + On KIT_LISTO"
    Op->>HMI: "Pulsa Kit Entregado"
    HMI->>Main: "Xqt EntregarKit"
    Main->>Sim: "Oculta CAD_1..4 + Jump Pos_Home -> IDLE"
```
