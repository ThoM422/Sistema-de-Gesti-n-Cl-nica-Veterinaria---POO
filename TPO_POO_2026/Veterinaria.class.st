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

{ #category : 'interface' }
Veterinaria >> asignarTratamiento: unTratamiento aDiagnostico: unDiagnostico [
| sePudo |
sePudo := unDiagnostico registrarTratamiento: unTratamiento .
self notificarCambio .
^ sePudo 
]

{ #category : 'operations' }
Veterinaria >> buscarClienteConMascota: unaMascota [
|rta|

rta := colClientes detect: [ :unCliente | unCliente recuperarCliente: unaMascota ] ifNone: [ nil ].
^ rta
]

{ #category : 'interface' }
Veterinaria >> buscarClientePorDocumento: unNroDocumento [
^ colClientes detect: [ :unCliente | unCliente equals: unNroDocumento ] ifNone: [ nil ]
]

{ #category : 'interface' }
Veterinaria >> buscarMedicoPorDocumento: unNroDocumento [
	^colVeterinarios detect: [: unMedico | unMedico equals: unNroDocumento ] ifNone: [ nil ].
]

{ #category : 'interface' }
Veterinaria >> cancelarTurno: unTurno [
| sePudo |
sePudo := false.
(self turnoActivo: unTurno) ifTrue: [ self actualizarEstadoTurno: unTurno estado: 'Cancelado'. sePudo := true].
self notificarCambio .
^ sePudo 
]

{ #category : 'interface' }
Veterinaria >> cantidadMascotas [
^ colClientes inject: 0 into: [ :suma :unCliente  | suma + unCliente getColMascotas size ]
]

{ #category : 'accessing' }
Veterinaria >> cuit: anObject [

	cuit := anObject
]

{ #category : 'interface' }
Veterinaria >> facturaDe: unDiagnostico [
^ colFacturas detect: [ :unaFactura | unaFactura verificarFactura: unDiagnostico ] ifNone: [ nil ]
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

{ #category : 'interface' }
Veterinaria >> facturasPendientesAbiertas [
^ colFacturas select: [ :unaFactura | unaFactura getEstadoPago = 'Pendiente' ]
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

{ #category : 'interface' }
Veterinaria >> historialTurnosDe: unCliente [
^ (colTurnos select: [ :unTurno | unTurno getCliente == unCliente ]) asSortedCollection: [ :t1 :t2 | t1 getFecha <= t2 getFecha ]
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

{ #category : 'interface' }
Veterinaria >> motivosRechazoDe: unTurno [
| motivos fechaHabilitada ocupado |
motivos := OrderedCollection new.
fechaHabilitada := self fechaHabilitadaPara: unTurno obtenerDocumento.
(fechaHabilitada notNil and: [ unTurno getFecha < fechaHabilitada ]) ifTrue: [ motivos add: 'El cliente esta penalizado por ausencias hasta el ', (self textoFecha: fechaHabilitada), '.' ].
unTurno verificarMascota ifFalse: [ motivos add: 'La mascota no pertenece al cliente indicado.' ].
unTurno verificarTratamientoAsociado ifFalse: [ motivos add: 'El tratamiento asociado no esta pendiente o no es valido.' ].
ocupado := colTurnos anySatisfy: [ :otroTurno | (otroTurno verificarMedico: unTurno obtenerDocumentoMedico) and: [ otroTurno verifHorario: unTurno getFecha yHora: unTurno getHora ] ].
ocupado ifTrue: [ motivos add: 'El veterinario ya tiene turno en esa fecha y horario.' ].
^ motivos
]

{ #category : 'interface' }
Veterinaria >> notificarCambio [
(self respondsTo: #changed) ifTrue: [ self changed: #datos ].
]

{ #category : 'interface' }
Veterinaria >> proximoIdDiagnostico [
| maximo |
maximo := 0.
colDiagnosticos do: [ :unDiagnostico | (unDiagnostico getId isNumber and: [ unDiagnostico getId > maximo ]) ifTrue: [ maximo := unDiagnostico getId ] ].
^ maximo + 1
]

{ #category : 'interface' }
Veterinaria >> proximoIdMascota [
^ self cantidadMascotas + 1
]

{ #category : 'interface' }
Veterinaria >> recaudacionEntre: unaFechaDesde y: unaFechaHasta [
| total |
total := 0.
colFacturas do: [ :unaFactura | unaFactura getColPagos do: [ :unPago | (unPago getFecha between: unaFechaDesde and: unaFechaHasta ) ifTrue: [ total := total + unPago obtenerMontoPago ] ] ].
^ total 
]

{ #category : 'operations' }
Veterinaria >> registrarAplicacion: unaAplicacion [
	colAplicaciones add: unaAplicacion .
	unaAplicacion getMascota agregarAplicacion: unaAplicacion .
]

{ #category : 'interface' }
Veterinaria >> registrarAtencion: unTurno estado: unEstado [
| sePudo | 
sePudo := false.
(self turnoActivo: unTurno) ifTrue: [ self actualizarEstadoTurno: unTurno estado: unEstado. sePudo := true].
self notificarCambio .
^ sePudo 
]

{ #category : 'interface' }
Veterinaria >> registrarClienteNuevo: unCliente [
| sePudo |
sePudo := false.
(self buscarClientePorDocumento: unCliente getNroDocumento) ifNil: [ 
	self agregarCliente: unCliente.
	sePudo := true. 
	self notificarCambio ].
^ sePudo 
]

{ #category : 'interface' }
Veterinaria >> registrarDiagnostico: unDiagnostico [
self agregarDiagnostico: unDiagnostico .
self notificarCambio 
]

{ #category : 'interface' }
Veterinaria >> registrarMascota: unaMascota de: unCliente [
unCliente agregarMascota: unaMascota .
self notificarCambio 
]

{ #category : 'interface' }
Veterinaria >> registrarNuevoMedico: unMedico [
	|sePudo|
		sePudo := false.
		(self buscarMedicoPorDocumento: unMedico getNroDocumento) ifNil:[self agregarMedico: unMedico. sePudo := true. self notificarCambio].
	^sePudo.
]

{ #category : 'interface' }
Veterinaria >> registrarPago: unPago enFactura: unaFactura [
| sePudo |
sePudo := unaFactura registrarPago: unPago.
self notificarCambio. 
^ sePudo 
]

{ #category : 'interface' }
Veterinaria >> solicitarTurno: unTurno [
| sePudo |
sePudo := self agendarTurno: unTurno.
sePudo ifTrue: [ self actualizarEstadoTurno: unTurno estado: 'Confirmado' ].
self notificarCambio. 
^ sePudo 
]

{ #category : 'interface' }
Veterinaria >> textoFecha: unaFecha [
^ (unaFecha dayOfMonth printPaddedWith: $0 to: 2), '/', (unaFecha  monthIndex printPaddedWith: $0 to: 2), '/', unaFecha year printString
]

{ #category : 'interface' }
Veterinaria >> tratamientosPendientesDe: unaMascota [
| resultado |
resultado := OrderedCollection new.
colDiagnosticos do: [ :unDiagnostico | (unDiagnostico verificarDiagnosticoDe: unaMascota) ifTrue: [ unDiagnostico colTratamientos do: [ :unTratamiento | (unTratamiento getEstado = 'pendiente') ifTrue: [ resultado add: unTratamiento ] ] ] ].
^ resultado 
]

{ #category : 'interface' }
Veterinaria >> tratamientosRealizadosPor: unMedico [
| resultado |
resultado := OrderedCollection new.
colDiagnosticos do: [ :unDiagnostico | (unDiagnostico getVeterinario == unMedico) ifTrue: [ unDiagnostico colTratamientos do: [ :unTratamiento | resultado add: (Array with: unDiagnostico with: unTratamiento ) ] ] ].
^ resultado 
]

{ #category : 'interface' }
Veterinaria >> turno: unTurno tieneEstado: unEstado [
^ unTurno getEstado asString asUppercase = unEstado asUppercase 
]

{ #category : 'interface' }
Veterinaria >> turnoActivo: unTurno [
^ (self turno: unTurno tieneEstado: 'Pendiente') or: [ self  turno: unTurno tieneEstado: 'Confirmado' ]
]

{ #category : 'interface' }
Veterinaria >> turnosActivos [
^ colTurnos select: [ :unTurno | self turnoActivo: unTurno ]
]

{ #category : 'interface' }
Veterinaria >> turnosActivosDe: unCliente [
^ colTurnos select: [ :unTurno | (unTurno getCliente == unCliente) and: [ self turnoActivo: unTurno ] ]
]

{ #category : 'interface' }
Veterinaria >> turnosCanceladosDe: unCliente [
^ (self historialTurnosDe: unCliente) select: [ :unTurno | self turno: unTurno tieneEstado: 'Cancelado' ]
]

{ #category : 'interface' }
Veterinaria >> turnosDeFecha: unaFecha [
^ (colTurnos select: [ :unTurno | unTurno getFecha = unaFecha ]) asSortedCollection: [ :t1 :t2 | t1 getHora <= t2 getHora ]
]
