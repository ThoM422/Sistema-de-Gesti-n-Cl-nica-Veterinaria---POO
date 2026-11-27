Class {
	#name : 'Farmacologico',
	#superclass : 'Tratamiento',
	#instVars : [
		'dosis',
		'frecuencia',
		'medicamento'
	],
	#classVars : [
		'PorcentajeDescuento'
	],
	#category : 'TPO_POO_2026',
	#package : 'TPO_POO_2026'
}

{ #category : 'constructor' }
Farmacologico class >> crearCon: fecha yMotivo: unMotivo yEstado: unEstado yDosis: unaDosis yFrecuencia: unaFrecuencia yMedicamento: unMedicamento [

|unTratFarmacologico|
	unTratFarmacologico := self crearCon: fecha motivo: unMotivo estado: unEstado.
	unTratFarmacologico inicializarTratFarmacologico: unaDosis frecuencia: unaFrecuencia medicamento: unMedicamento .
^ unTratFarmacologico.
]

{ #category : 'initialize' }
Farmacologico class >> initialize [ 
	super initialize.
	PorcentajeDescuento := 0.10.
]

{ #category : 'operations' }
Farmacologico >> calcularValorTratamiento [ 
|costoBase precio valorTratamiento descuento|
costoBase := super calcularValorTratamiento .
precio := medicamento getPrecio .
valorTratamiento := (precio * dosis) + costoBase .
(valorTratamiento > 40000)ifTrue: [ 
	descuento := valorTratamiento * PorcentajeDescuento .
	valorTratamiento := valorTratamiento - descuento .
].
^ valorTratamiento 
]

{ #category : 'accessing' }
Farmacologico >> dosis [

	^ dosis
]

{ #category : 'accessing' }
Farmacologico >> dosis: anObject [

	dosis := anObject
]

{ #category : 'operations' }
Farmacologico >> esValido [
	|hayVentaLibre tratamientoRegistrado diaHabil| 
		tratamientoRegistrado := false.
		hayVentaLibre := medicamento getVentaLibre.
		(hayVentaLibre) ifFalse:[diaHabil := super esValido. 
			(diaHabil) ifTrue:[tratamientoRegistrado := self irAVerificarStock.]]
			ifTrue:[tratamientoRegistrado := self irAVerificarStock.].
		^tratamientoRegistrado.
]

{ #category : 'accessing' }
Farmacologico >> frecuencia [

	^ frecuencia
]

{ #category : 'accessing' }
Farmacologico >> frecuencia: anObject [

	frecuencia := anObject
]

{ #category : 'initialize' }
Farmacologico >> inicializarTratFarmacologico:unaDosis frecuencia:unaFrecuencia medicamento:unMedicamento [
	dosis := unaDosis.
	frecuencia := unaFrecuencia.
	medicamento := unMedicamento.
]

{ #category : 'operations' }
Farmacologico >> irAVerificarStock [
	|hayStock |
		hayStock := medicamento verificarStock.
		(hayStock & (dosis <= medicamento getStock)) ifTrue:[medicamento actualizarStock:dosis] ifFalse:[hayStock := false.].
	^hayStock.


]

{ #category : 'accessing' }
Farmacologico >> medicamento [

	^ medicamento
]

{ #category : 'accessing' }
Farmacologico >> medicamento: anObject [

	medicamento := anObject
]
