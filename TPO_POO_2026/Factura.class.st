Class {
	#name : 'Factura',
	#superclass : 'Object',
	#instVars : [
		'fecha',
		'diagnostico',
		'montoTotal',
		'cuitVet',
		'estadoPago',
		'cliente',
		'colPagos'
	],
	#category : 'TPO_POO_2026',
	#package : 'TPO_POO_2026'
}

{ #category : 'initialization' }
Factura class >> crearCon:unaFecha diagnostico:unDiag montoTotal:unMonto cuitVet:cuit estadoPago:estado cliente:unCliente [
	|unaFactura|
		unaFactura := self new.
		unaFactura inicializarFacturaCon:unaFecha  diagnostico:unDiag  montoTotal:unMonto  cuitVet:cuit  estadoPago:estado  cliente: unCliente.
	^unaFactura.
]

{ #category : 'operations' }
Factura >> agregarPago: unPago [
	colPagos add:unPago.
]

{ #category : 'accessing' }
Factura >> getCliente [ 
^ cliente 
]

{ #category : 'accessing' }
Factura >> getColPagos [
^ colPagos 
]

{ #category : 'accessing' }
Factura >> getDiagnostico [
^ diagnostico 
]

{ #category : 'accessing' }
Factura >> getEstadoPago [
^ estadoPago 
]

{ #category : 'accessing' }
Factura >> getFecha [
^ fecha 
]

{ #category : 'accessing' }
Factura >> getMontoTotal [
^ montoTotal
]

{ #category : 'initialize' }
Factura >> inicializarFacturaCon:unaFecha diagnostico:unDiag montoTotal:unMonto cuitVet:cuit estadoPago:unEstadoPago cliente:unCliente [ 
	fecha := unaFecha.
	diagnostico := unDiag.
	montoTotal := unMonto.
	cuitVet := cuit.
	estadoPago := unEstadoPago.
	cliente := unCliente.
	colPagos := OrderedCollection new.
]

{ #category : 'operations' }
Factura >> obtenerPago [
	|sumaPagos|
		sumaPagos := 0.
		colPagos do:[:pago|sumaPagos := sumaPagos+pago obtenerMontoPago].
	^sumaPagos.
]

{ #category : 'operations' }
Factura >> registrarPago:unPago [
	|verifRegistro sumaPagos montoConRecargo montoAPagar|
		verifRegistro := false.
		(estadoPago = 'Pendiente') ifTrue:[
			sumaPagos := self obtenerPago.
			montoConRecargo := unPago obtenerMontoPago.
			montoAPagar := montoTotal - sumaPagos.
			(montoAPagar>montoConRecargo) ifTrue:[colPagos add:unPago] ifFalse:[colPagos add:unPago. estadoPago := 'Pagado'].
			verifRegistro := true.
			].
		^verifRegistro.
]

{ #category : 'operations' }
Factura >> verificarEstadoFactura [
	|sumaPagos faltante clienteDeudor|
	(estadoPago='Pendiente')ifTrue:[sumaPagos := self obtenerPago.
		clienteDeudor := Array new: 2. 
		faltante := (montoTotal - sumaPagos).
		clienteDeudor at:1 put: cliente.
		clienteDeudor at:2 put: faltante.] ifFalse:[clienteDeudor :=nil].
	^clienteDeudor.
	
]

{ #category : 'operations' }
Factura >> verificarFactura:unDiagnostico [
	|existe|
		existe := diagnostico verificarDiagnostico:unDiagnostico.
	^existe.
]
