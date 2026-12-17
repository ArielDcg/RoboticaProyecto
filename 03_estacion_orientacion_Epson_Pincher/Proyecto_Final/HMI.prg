#define KIT_LISTO 11

Function HMI_Button1_Click(Sender$ As String)
	' btnE1_Click
	g_receta = 1
	GSet HMI.lblReceta.Text, "E1 lineal"
Fend

Function HMI_btnE2_Click(Sender$ As String)
	' btnE2_Click
    
	g_receta = 2

	GSet HMI.lblReceta.Text, "E2 en L"
Fend

Function HMI_btnE3_Click(Sender$ As String)
	' btnE3_Click
    
	g_receta = 3

	GSet HMI.lblReceta.Text, "E3 en T"
Fend

Function HMI_btnStart_Click(Sender$ As String)
	' btnStart_Click  (solo si esta en IDLE o DONE)
    
	If g_estado = 0 Then
		Xqt main
	EndIf
Fend

Function HMI_btnStop_Click(Sender$ As String)
	' btnStop_Click   (para al terminar la pieza en curso)
    
	g_stop = True
Fend

Function HMI_btnReset_Click(Sender$ As String)
' btnReset_Click
    g_stop = False
    g_piezas = 0
    GSet HMI.lblPiezas.Text, "0"
    Call Estado(0, "IDLE")
    Off KIT_LISTO
Fend

Function HMI_btnHome_Click(Sender$ As String)
	' btnHome_Click   (no si esta corriendo)
    
	If g_estado <> 2 And g_estado <> 3 Then

		Xqt IrAHome

	EndIf
Fend

Function HMI_lblPiezas_Click(Sender$ As String)

Fend

Function HMI_lblReceta_Click(Sender$ As String)

Fend

Function HMI_lblEstado_Click(Sender$ As String)

Fend
Function HMI_btn_PiezaPuesta_Click(Sender$ As String)
    If g_estado = 3 Then

    	MemOn 1

    EndIf
Fend
Function HMI_btn_KitEntregado_Click(Sender$ As String)
    If g_estado = 5 Then

    	Call Estado(2, "RUN: volviendo a home")

    	Xqt EntregarKit

    EndIf
Fend

Function HMI_TextBox1_KeyPress(Sender$ As String, ByRef Key$ As String)

Fend

