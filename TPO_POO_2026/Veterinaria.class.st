Class {
	#name : 'Veterinaria',
	#superclass : 'Object',
	#instVars : [
		'cuit',
		'colClientes',
		'colPagos',
		'colDiagnosticos',
		'colVeterinarios',
		'colFacturas',
		'colAplicaciones',
		'colTurnos',
		'colMedicamentos'
	],
	#category : 'TPO_POO_2026',
	#package : 'TPO_POO_2026'
}

{ #category : 'initializ' }
Veterinaria class >> crearVeterinaria:unCuit [
	|veterinaria |
		veterinaria := self new.
		veterinaria inicializarVeterinariaCon: unCuit.
	^veterinaria.
]

{ #category : 'aplicacion' }
Veterinaria >> buscarClienteConMascota: unaMascota [
|rta|

rta := colClientes detect: [ :unCliente | unCliente recuperarCliente: unaMascota ] ifNone: [ nil ].
^ rta
]

{ #category : 'accessing' }
Veterinaria >> cuit: anObject [

	cuit := anObject
]

{ #category : 'accessing' }
Veterinaria >> getCuit [

	^ cuit
]

{ #category : 'initialize' }
Veterinaria >> inicializarVeterinariaCon: unCuit [
	cuit := unCuit.
	colDiagnosticos := OrderedCollection new.
	colClientes := OrderedCollection new.
	colVeterinarios := OrderedCollection new.
	colTurnos := OrderedCollection new.
	colPagos := OrderedCollection new.
	colFacturas := OrderedCollection new.
	colAplicaciones := OrderedCollection new.
	colMedicamentos := OrderedCollection new.
]
