Class {
	#name : 'Veterinaria',
	#superclass : 'Object',
	#instVars : [
		'cuit',
		'colClientes',
		'colPagos',
		'colDiagnosticos',
		'colVeterinarios',
		'colFacturas',
		'colAplicaciones',
		'colTurnos',
		'colMedicamentos'
	],
	#category : 'TPO_POO_2026',
	#package : 'TPO_POO_2026'
}

{ #category : 'initializ' }
Veterinaria class >> crearVeterinaria:unCuit [
	|veterinaria |
		veterinaria := self new.
		veterinaria inicializarVeterinariaCon: unCuit.
	^veterinaria.
]

{ #category : 'operations' }
Veterinaria >> actualizarEstadoTurno: unTurno estado: unEstado [
	unTurno setEstado: unEstado .
]

{ #category : 'operations' }
Veterinaria >> agendarTurno: unTurno [ 
|agregarTurno colTurnosMedico nroDoc verifMas verifMedicoRta nroDocMedico unaFecha unHorario fechaHabilitada verifPenalizacion verifTratamiento|
		agregarTurno := false.
		colTurnosMedico := OrderedCollection new.
		nroDoc := unTurno obtenerDocumento.
		nroDocMedico := unTurno obtenerDocumentoMedico.
		unaFecha := unTurno getFecha .
		unHorario := unTurno getHora .
		fechaHabilitada := self fechaHabilitadaPara: nroDoc.
		verifPenalizacion := (fechaHabilitada isNil) or: [ unaFecha >= fechaHabilitada ].
		verifMas := unTurno verificarMascota.
		verifTratamiento := unTurno verificarTratamientoAsociado.
		(verifPenalizacion and: (verifMas and: verifTratamiento)) ifTrue:[
			colTurnosMedico := colTurnos select:[:turno|turno verificarMedico:nroDocMedico.].
			verifMedicoRta := colTurnosMedico detect: [ :turnoCMedico | turnoCMedico verifHorario: unaFecha yHora: unHorario ] ifNone: [ nil ].
			(verifMedicoRta) ifNil: [ colTurnos add: unTurno. agregarTurno := true ].
		].
^ agregarTurno 

]

{ #category : 'operations' }
Veterinaria >> agregarCliente: unCliente [
	colClientes add:unCliente.
]

{ #category : 'accessing' }
Veterinaria >> agregarDiagnostico: unDiagnostico [
	colDiagnosticos add: unDiagnostico .
]

{ #category : 'operations' }
Veterinaria >> agregarFactura: unaFactura [
	colFacturas add:unaFactura.
]

{ #category : 'operations' }
Veterinaria >> agregarMedicamentos: unMedicamento [
	colMedicamentos add: unMedicamento.
]

{ #category : 'operations' }
Veterinaria >> agregarMedico: unMedico [
 	colVeterinarios add: unMedico.
]

{ #category : 'operations' }
Veterinaria >> buscarClienteConMascota: unaMascota [
|rta|

rta := colClientes detect: [ :unCliente | unCliente recuperarCliente: unaMascota ] ifNone: [ nil ].
^ rta
]

{ #category : 'accessing' }
Veterinaria >> cuit: anObject [

	cuit := anObject
]

{ #category : 'operations' }
Veterinaria >> facturasPendientes [
	| clientesConFacturasPendientes clienteDeudor |
	clientesConFacturasPendientes := OrderedCollection new.
	
	colFacturas do: [ :factura | 
		clienteDeudor := factura verificarEstadoFactura.
		
		"Solo agregamos a la colección si el resultado NO fue nil"
		clienteDeudor ifNotNil: [ 
			clientesConFacturasPendientes add: clienteDeudor.
		].
	].

	^ clientesConFacturasPendientes.
]

{ #category : 'operations' }
Veterinaria >> facturasPendientesDe: unCliente [ 
|pendientes|
		pendientes := colFacturas select: [ :factura | (factura getEstadoPago = 'Pendiente') and: [ factura getCliente = unCliente ] ].
	^ pendientes
]

{ #category : 'operations' }
Veterinaria >> fechaHabilitadaPara: unNroDocumento [ 
|ausentesConsulta ultimoAusente fechaHabilitada turnosTratamiento cantConsecutivas sigueRacha fechaTratamiento|
		fechaHabilitada := nil.
		ausentesConsulta := colTurnos select: [ :turno | (turno verificarCliente: unNroDocumento) and: [ turno esDeConsulta ] ].
		(ausentesConsulta size >= 4) ifTrue: [ultimoAusente := (ausentesConsulta asSortedCollection: [ :t1 :t2 | t1 getFecha <= t2 getFecha ]) last.
		fechaHabilitada := ultimoAusente fechaFinPenalizacion: ausentesConsulta size ].
		turnosTratamiento := (colTurnos select: [ :turno | (turno esDelCliente: unNroDocumento) and: [ turno esDeConsulta not and: [ turno estaAusente or: [ turno fueAtendido ] ] ] ])
		asSortedCollection: [ :t1 :t2 | t1 getFecha <= t2 getFecha ].
		cantConsecutivas := 0.
		ultimoAusente := nil.
		sigueRacha := true.
		turnosTratamiento reverseDo: [ :turno |
			(sigueRacha and: [ turno estaAusente ])
				ifTrue: [ cantConsecutivas := cantConsecutivas + 1.
					ultimoAusente ifNil: [ ultimoAusente := turno ] ]
				ifFalse: [ sigueRacha := false ] ].
		(cantConsecutivas > 0) ifTrue: [fechaTratamiento := ultimoAusente fechaFinPenalizacion: cantConsecutivas. ((fechaHabilitada isNil) or: [ fechaTratamiento > fechaHabilitada ]) ifTrue: [ fechaHabilitada := fechaTratamiento ] ].
	^ fechaHabilitada

]

{ #category : 'operations' }
Veterinaria >> generarFactura:unDiagnostico [
	|existe hoy montoFinal mascota clienteAsociado unaFactura sePudo|
		sePudo := false.
		hoy := Date today.
		existe := colFacturas detect:[:factura|factura verificarFactura: unDiagnostico.] ifNone:[nil].
		(existe) ifNil:[
				montoFinal := unDiagnostico calcularMontoFinal.
				mascota := unDiagnostico getMascota.
				clienteAsociado := self buscarClienteConMascota:mascota.
				unaFactura := Factura crearCon:hoy  diagnostico:unDiagnostico  montoTotal:montoFinal  cuitVet:cuit  estadoPago:'Pendiente'  cliente:clienteAsociado.
				colFacturas add:unaFactura.
				sePudo := true.
			].
		^sePudo.
]

{ #category : 'operations' }
Veterinaria >> generarListadoFaltantes [
|medicamentosSinStock|
medicamentosSinStock := colMedicamentos reject: [ :unMedicamento | unMedicamento verificarStock ].
^ medicamentosSinStock 
]

{ #category : 'accessing' }
Veterinaria >> getColClientes [
	^ colClientes
]

{ #category : 'accessing' }
Veterinaria >> getColDiagnosticos [
^ colDiagnosticos 
]

{ #category : 'accessing' }
Veterinaria >> getColFacturas [
^ colFacturas 
]

{ #category : 'accessing' }
Veterinaria >> getColMedicamentos [
^ colMedicamentos 
]

{ #category : 'accessing' }
Veterinaria >> getColTurnos [
^ colTurnos 
]

{ #category : 'accessing' }
Veterinaria >> getColVeterinarios [
^ colVeterinarios 
]

{ #category : 'accessing' }
Veterinaria >> getCuit [

	^ cuit
]

{ #category : 'operations' }
Veterinaria >> historialClinicoDe:unaMascota [
	|colApli colDiag tupla|
		colApli := OrderedCollection new.
		colDiag := OrderedCollection new.
		colDiag := colDiagnosticos select:[:unDiagnostico|unDiagnostico verificarDiagnosticoDe:unaMascota.].
		colApli := unaMascota getColAplicaciones .
		tupla := Array with: colDiag with: colApli .
	^tupla.
]

{ #category : 'initialize' }
Veterinaria >> inicializarVeterinariaCon: unCuit [
	cuit := unCuit.
	colDiagnosticos := OrderedCollection new.
	colClientes := OrderedCollection new.
	colVeterinarios := OrderedCollection new.
	colTurnos := OrderedCollection new.
	colPagos := OrderedCollection new.
	colFacturas := OrderedCollection new.
	colAplicaciones := OrderedCollection new.
	colMedicamentos := OrderedCollection new.
]

{ #category : 'operations' }
Veterinaria >> mascotasConVacunasVencidas [ 
|colMascotasVacunasVencidas|
		colMascotasVacunasVencidas := OrderedCollection new.
		colClientes do: [ :unCliente | unCliente getColMascotas do: [ :unaMascota | (unaMascota tieneVacunaVencida) ifTrue: [ colMascotasVacunasVencidas add: unaMascota ] ] ].
	^ colMascotasVacunasVencidas
]

{ #category : 'operations' }
Veterinaria >> registrarAplicacion: unaAplicacion [
	colAplicaciones add: unaAplicacion .
	unaAplicacion getMascota agregarAplicacion: unaAplicacion .
]
