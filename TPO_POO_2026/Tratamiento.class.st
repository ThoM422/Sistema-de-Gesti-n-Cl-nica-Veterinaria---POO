Class {
	#name : 'Tratamiento',
	#superclass : 'Object',
	#instVars : [
		'fecha',
		'motivo',
		'estado'
	],
	#classVars : [
		'CostoBase'
	],
	#category : 'TPO_POO_2026',
	#package : 'TPO_POO_2026'
}

{ #category : 'initialize' }
Tratamiento class >> crearCon:unaFecha motivo:unMotivo estado:unEstado [
	|unTratamiento|
		unTratamiento := self new.
		unTratamiento inicializarTratamiento:unaFecha  motivo:unMotivo  estado: unEstado.
	^unTratamiento.
]

{ #category : 'initialize' }
Tratamiento class >> iniciar [
	CostoBase := 5000.
]

{ #category : 'operations' }
Tratamiento >> calcularValorTratamiento [
	^ self getCostoBase.
]

{ #category : 'operations' }
Tratamiento >> descontarStock [ 
]

{ #category : 'operations' }
Tratamiento >> esValido [
	|sePudo rta nroDia|
		sePudo := false.
		nroDia := fecha dayOfWeek.
		rta := nroDia between:2 and:6.
		(rta) ifTrue:[sePudo :=true.].
	^sePudo.
]

{ #category : 'accessing' }
Tratamiento >> estado: anObject [

	estado := anObject
]

{ #category : 'accessing' }
Tratamiento >> fecha: anObject [

	fecha := anObject
]

{ #category : 'accessing' }
Tratamiento >> getCostoBase [
	^CostoBase.
]

{ #category : 'accessing' }
Tratamiento >> getEstado [

	^ estado
]

{ #category : 'accessing' }
Tratamiento >> getFecha [

	^ fecha
]

{ #category : 'accessing' }
Tratamiento >> getMotivo [

	^ motivo
]

{ #category : 'initialize' }
Tratamiento >> inicializarTratamiento:unaFecha motivo:unMotivo estado:unEstado [
	fecha := unaFecha.
	motivo := unMotivo.
	estado := unEstado.
]

{ #category : 'accessing' }
Tratamiento >> motivo: anObject [

	motivo := anObject
]

{ #category : 'operations' }
Tratamiento >> verificarTratamiento [
|rtaVerifTrat rtaValido|
rtaVerifTrat := false.
(estado = 'pendiente')ifTrue: [ 
	rtaValido := self esValido .
	(rtaValido)ifTrue:[ rtaVerifTrat := true ].
].
^ rtaVerifTrat 

]
