Class {
	#name : 'Farmacologico',
	#superclass : 'Tratamiento',
	#instVars : [
		'dosis',
		'frecuencia',
		'medicamento'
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

{ #category : 'operations' }
Farmacologico >> calcularValorTratamiento [ 
|costoBase precio valorTratamiento descuento|
costoBase := super calcularValorTratamiento .
precio := medicamento getPrecio .
valorTratamiento := (precio * dosis) + costoBase .
(valorTratamiento > 40000)ifTrue: [ 
	descuento := valorTratamiento * 0.10 .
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
	|sePudo rta rta2 diaHabil| 
		sePudo := false.
		rta := medicamento getVentaLibre.
		(rta) ifFalse:[diaHabil := super esValido. 
			(diaHabil) ifTrue:[ sePudo := true. ]].
		
		rta2 := medicamento verificarStock.
		(rta2) ifTrue:[medicamento actualizarStock:dosis. sePudo := true.].
	^sePudo.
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

{ #category : 'accessing' }
Farmacologico >> medicamento [

	^ medicamento
]

{ #category : 'accessing' }
Farmacologico >> medicamento: anObject [

	medicamento := anObject
]
