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
Veterinaria >> agendarTurno:unTurno [
	|agregarTurno cantAusencias colTurnosMedico nroDoc rta verifMas verifMedicoRta nroDocMedico unaFecha unHorario|
		agregarTurno := false.
		cantAusencias := 0.
		colTurnosMedico := OrderedCollection new.
		nroDoc := unTurno obtenerDocumento.
		nroDocMedico := unTurno obtenerDocumentoMedico.
		colTurnos do:[:turno|rta := (turno verificarCliente:nroDoc). 
			(rta) ifTrue:[cantAusencias := cantAusencias+1.]].
		verifMas := unTurno verificarMascota.
		(verifMas) ifTrue:[
			unTurno verifPenalizacion: cantAusencias.
			colTurnosMedico := colTurnos select:[:turno|turno verificarMedico:nroDocMedico.].
			unaFecha := unTurno getFecha .
			unHorario := unTurno getHora .
			verifMedicoRta := colTurnosMedico detect: [ :turnoCMedico | turnoCMedico verifHorario: unaFecha yHora: unHorario ] ifNone: [ nil ].
			(verifMedicoRta) ifNil: [ colTurnos add: unTurno. agregarTurno := true ].
		].
^ agregarTurno 
]

{ #category : 'operations' }
Veterinaria >> agregarCliente: unCliente [
	colClientes add:unCliente.
]

{ #category : 'operations' }
Veterinaria >> agregarFactura: unaFactura [
	colFacturas add:unaFactura.
]

{ #category : 'operations' }
Veterinaria >> agregarMedicamentos: unMedicamento [.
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
Veterinaria >> generarFactura:unDiagnostico [
	|existe hoy montoFinal mascota clienteAsociado unaFactura sePudo|
		sePudo := false.
		hoy := Date today.
		existe := colFacturas detect:[:factura|factura verificarFactura: unDiagnostico.] ifNone:[nil].
		(existe isEmpty) ifTrue:[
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
		tupla := #(colDiag colApli).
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
