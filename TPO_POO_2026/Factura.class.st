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
		colPagos do:[:pago|sumaPagos := sumaPagos+pago getMonto].
	^sumaPagos.
]

{ #category : 'operations' }
Factura >> registrarPago:unPago [
	|verifRegistro sumaPagos montoPago rta|
		verifRegistro := false.
		(estadoPago := 'Pendiente') ifTrue:[
			sumaPagos := self obtenerPago.
			montoPago := unPago obtenerMontoPago.
			rta := sumaPagos + montoPago.
			(rta<montoTotal) ifTrue:[colPagos add:unPago] ifFalse:[colPagos add:unPago. estadoPago := 'Pagado'].
			verifRegistro := true.
			
			].
		^verifRegistro.
]

{ #category : 'operations' }
Factura >> verificarEstadoFactura [
	|sumaPagos faltante clienteDeudor|
	(estadoPago='Pendiente')ifTrue:[sumaPagos := self obtenerPago. 
		faltante := (montoTotal - sumaPagos).
		clienteDeudor := Array new.
		clienteDeudor at:1 put: cliente.
		clienteDeudor at:2 put: faltante.].
	^clienteDeudor.
	
]

{ #category : 'operations' }
Factura >> verificarFactura:unDiagnostico [
	|existe|
		existe := diagnostico verificarDiagnostico:unDiagnostico.
	^existe.
]
