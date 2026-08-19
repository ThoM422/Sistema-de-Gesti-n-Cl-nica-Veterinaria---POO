Class {
	#name : 'Vacuna',
	#superclass : 'Object',
	#instVars : [
		'nombre',
		'laboratorio',
		'espDestino',
		'mesesVigencia'
	],
	#category : 'TPO_POO_2026',
	#package : 'TPO_POO_2026'
}

{ #category : 'constructor' }
Vacuna class >> crearConNombre: unNombre yLaboratorio: unLaboratorio yEspDestino: unEspDestino yMesesVig: meses [

|unaVacuna|
unaVacuna := self new.
unaVacuna inicializarConNombre: unNombre yLaboratorio: unLaboratorio yEspDestino: unEspDestino yMeses: meses .
^ unaVacuna 
]

{ #category : 'operations' }
Vacuna >> esLaVacuna:unaVacuna [
	^(unaVacuna getNombre = nombre)
]

{ #category : 'accessing' }
Vacuna >> getEspDestino [
^ espDestino 
]

{ #category : 'accessing' }
Vacuna >> getLaboratorio [
^ laboratorio 
]

{ #category : 'accessing' }
Vacuna >> getMesesVigencia [
^ mesesVigencia 
]

{ #category : 'accessing' }
Vacuna >> getNombre [ 
^ nombre 
]

{ #category : 'initialization' }
Vacuna >> inicializarConNombre: unNombre yLaboratorio: unLaboratorio yEspDestino: unEspDestino yMeses: meses [
nombre := unNombre .
laboratorio := unLaboratorio .
espDestino := unEspDestino .
mesesVigencia := meses.
]

{ #category : 'public - modifiers' }
Vacuna >> setEspDestino: unEspDestino [
espDestino := unEspDestino .
]

{ #category : 'public - modifiers' }
Vacuna >> setLaboratorio: unLaboratorio [
laboratorio := unLaboratorio .
]

{ #category : 'public - modifiers' }
Vacuna >> setMesesVigencia: mesesVig [
mesesVigencia := mesesVig .
]

{ #category : 'public - modifiers' }
Vacuna >> setNombre: unNombre [
nombre := unNombre .
]
