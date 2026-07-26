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
^ unTratFarmacologico 
]

{ #category : 'accessing' }
Farmacologico >> dosis [

	^ dosis
]

{ #category : 'accessing' }
Farmacologico >> dosis: anObject [

	dosis := anObject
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
