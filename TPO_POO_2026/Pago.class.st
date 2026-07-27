Class {
	#name : 'Pago',
	#superclass : 'Object',
	#instVars : [
		'fecha',
		'monto',
		'medioPago'
	],
	#category : 'TPO_POO_2026',
	#package : 'TPO_POO_2026'
}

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
	|recargo porcentaje|
		recargo := 0.
		porcentaje := 0.
		(medioPago := 'Tarjeta de Credito') ifTrue:[porcentaje := (monto*0.10)]
		 ifFalse:[(medioPago := 'Billetera Virtual') ifTrue:[porcentaje := (monto*0.05)]].
		recargo := monto + porcentaje.
	^recargo. 
]
