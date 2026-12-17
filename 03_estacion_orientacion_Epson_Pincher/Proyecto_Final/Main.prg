' Ajustar al cableado real
#define PINZA 9
#define CELDA_LIBRE 10
#define HAY_PIEZA 8
#define T_PINZA 0.3
#define T_ESPERA 30
#define KIT_LISTO 11
#define Z_SIM 180
' Estado: 0 IDLE, 1 READY, 2 RUN, 3 WAIT, 4 FAULT, 5 DONE
Global Integer g_estado
Global Integer g_piezas
Global Integer g_receta
Global Boolean g_stop

Function main
    g_stop = False
    g_piezas = 0
    GSet HMI.lblPiezas.Text, "0"

    If g_receta = 0 Then
        Call Estado(4, "FAULT: elegir receta")
        Exit Function
    EndIf

    Motor On
    Power Low
    Speed 20
    Accel 20, 20
    LimZ 0

    Off PINZA
    Off CELDA_LIBRE
    Off KIT_LISTO
    SimSet CAD_1.SetParent
    SimSet CAD_2.SetParent
    SimSet CAD_3.SetParent
    SimSet CAD_4.SetParent
    SimSet CAD_1.Visible, False
    SimSet CAD_2.Visible, False
    SimSet CAD_3.Visible, False
    SimSet CAD_4.Visible, False
    Go Pos_Home
    Call Estado(1, "READY")

    ' Salidas: 2=Centro  3=Izq  4=Der  5=Sup
    If Mover(2) = False Then GoTo falla
    If Mover(3) = False Then GoTo falla
    Select g_receta
        Case 1
            If Mover(4) = False Then GoTo falla
        Case 2
            If Mover(5) = False Then GoTo falla
        Case 3
            If Mover(4) = False Then GoTo falla
            If Mover(5) = False Then GoTo falla
    Send

    Jump Pos_Entrega
    Call Estado(5, "DONE: KIT_LISTO")
    On KIT_LISTO
    Exit Function

falla:
    Print "Ciclo interrumpido"
Fend

Function Mover(destino As Integer) As Boolean
    Mover = False
    If g_stop = True Then
        Call Estado(0, "IDLE: detenido por STOP")
        Exit Function
    EndIf

    Call Estado(3, "WAIT: esperando pieza")
    MemOff 1
    Call Estado(3, "WAIT: esperando pieza")
    On CELDA_LIBRE
    Wait Sw(HAY_PIEZA) = On Or MemSw(1) = On, T_ESPERA
    If TW = True Then
        Off CELDA_LIBRE
        Call Estado(4, "FAULT: no llego la pieza")
        Exit Function
    EndIf
    MemOff 1
    Off CELDA_LIBRE

    Call Estado(2, "RUN")
    Call Aparecer(destino)
    Wait 0.5
    Jump P0
    On PINZA
    Call Agarrar(destino)
    Wait T_PINZA
    Jump P(destino)
    Off PINZA
    Call Soltar(destino)
    Wait T_PINZA
    Jump Pos_Home

    g_piezas = g_piezas + 1
    GSet HMI.lblPiezas.Text, Str$(g_piezas)
    Mover = True
Fend

Function Estado(n As Integer, txt$ As String)
    g_estado = n
    GSet HMI.lblEstado.Text, txt$
Fend

Function IrAHome
    Motor On
    Power Low
    Speed 20
    Accel 20, 20
    LimZ 0
    Jump Pos_Home
Fend
Function main1
    GShowDialog HMI
Fend
Function Aparecer(d As Integer)
    Select d
        Case 2
            SimSet CAD_1.PositionX, CX(P0) - 22
            SimSet CAD_1.PositionY, CY(P0)
            SimSet CAD_1.PositionZ, CZ(P0) + Z_SIM - 15
            SimSet CAD_1.Visible, True
        Case 3
            SimSet CAD_2.PositionX, CX(P0)
            SimSet CAD_2.PositionY, CY(P0)
            SimSet CAD_2.PositionZ, CZ(P0) + Z_SIM - 12
            SimSet CAD_2.Visible, True
        Case 4
            SimSet CAD_3.PositionX, CX(P0)
            SimSet CAD_3.PositionY, CY(P0)
            SimSet CAD_3.PositionZ, CZ(P0) + Z_SIM - 12
            SimSet CAD_3.Visible, True
        Case 5
            SimSet CAD_4.PositionX, CX(P0)
            SimSet CAD_4.PositionY, CY(P0)
            SimSet CAD_4.PositionZ, CZ(P0) + Z_SIM - 12
            SimSet CAD_4.Visible, True
    Send
Fend

Function Agarrar(d As Integer)
    Select d
        Case 2
            SimSet Junior.Pick, CAD_1
        Case 3
            SimSet Junior.Pick, CAD_2
        Case 4
            SimSet Junior.Pick, CAD_3
        Case 5
            SimSet Junior.Pick, CAD_4
    Send
Fend

Function Soltar(d As Integer)
    Select d
        Case 2
            SimSet Junior.Place, CAD_1
        Case 3
            SimSet Junior.Place, CAD_2
        Case 4
            SimSet Junior.Place, CAD_3
        Case 5
            SimSet Junior.Place, CAD_4
    Send
Fend
Function EntregarKit
    Off KIT_LISTO
    SimSet CAD_1.Visible, False
    SimSet CAD_2.Visible, False
    SimSet CAD_3.Visible, False
    SimSet CAD_4.Visible, False
    Motor On
    Power Low
    Speed 20
    Accel 20, 20
    LimZ 0
    Jump Pos_Home
    Call Estado(0, "IDLE: listo para otro kit")
Fend
