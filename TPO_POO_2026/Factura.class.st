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
Factura class >> crearFacturaCon:unaFecha diagnostico:unDiag montoTotal:unMonto cuitVet:cuit estadoPago:estado cliente:unCliente [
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
Factura >> verificarFactura:unDiagnostico [
	|existe|
		existe := diagnostico verificarDiagnostico:unDiagnostico.
	^existe.
]
