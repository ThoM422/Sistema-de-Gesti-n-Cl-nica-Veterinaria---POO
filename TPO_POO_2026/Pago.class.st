Class {
	#name : 'Pago',
	#superclass : 'Object',
	#instVars : [
		'fecha',
		'monto',
		'medioPago'
	],
	#classVars : [
		'TablaPorcentajeRecargo'
	],
	#category : 'TPO_POO_2026',
	#package : 'TPO_POO_2026'
}

{ #category : 'class variables' }
Pago class >> TablaConRecargo [
	TablaPorcentajeRecargo := Dictionary new.
	TablaPorcentajeRecargo at: 'Efectivo' put: 0.
	TablaPorcentajeRecargo at: 'Tarjeta de crédito' put: 10.
	TablaPorcentajeRecargo at: 'Tarjeta de débito' put: 0.
	TablaPorcentajeRecargo at: 'Transferencia bancaria' put: 0.
	TablaPorcentajeRecargo at: 'Billetera virtual' put: 5.
]

{ #category : 'initialize' }
Pago class >> crearPagoCon:unaFecha monto:unMonto medioPago:unMedio [
	|unPago|
		unPago := self new.
		unPago inicializarPagoCon:unaFecha  monto:unMonto  medioPago: unMedio.
	^unPago. 
]

{ #category : 'accessing' }
Pago >> fecha: anObject [

	fecha := anObject
]

{ #category : 'accessing' }
Pago >> getFecha [

	^ fecha
]

{ #category : 'accessing' }
Pago >> getMedioPago [

	^ medioPago
]

{ #category : 'accessing' }
Pago >> getMonto [

	^ monto
]

{ #category : 'initialize' }
Pago >> inicializarPagoCon: unaFecha monto:unMonto medioPago:unMedio [
	fecha := unaFecha.
	monto := unMonto.
	medioPago := unMedio.
]

{ #category : 'accessing' }
Pago >> medioPago: anObject [

	medioPago := anObject
]

{ #category : 'accessing' }
Pago >> monto: anObject [

	monto := anObject
]

{ #category : 'operations' }
Pago >> obtenerMontoPago [
	|recargo porcentaje montoConRecargo|
		montoConRecargo := 0.
		porcentaje := TablaPorcentajeRecargo at:medioPago.
		recargo := (monto * porcentaje)/100.
		montoConRecargo := (monto + recargo).
	^montoConRecargo. 
]
