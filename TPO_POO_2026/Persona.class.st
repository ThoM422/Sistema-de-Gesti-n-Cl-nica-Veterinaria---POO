Class {
	#name : 'Persona',
	#superclass : 'Object',
	#instVars : [
		'nroDocumento',
		'nombre',
		'apellido',
		'domicilio'
	],
	#category : 'TPO_POO_2026',
	#package : 'TPO_POO_2026'
}

{ #category : 'constructor' }
Persona class >> crearConDocumento: unNroDoc yNombre: unNombre yApellido: unApellido yDomicilio: unDomicilio [

|unaPersona|
unaPersona := self new.
unaPersona inicializarConDocumento: unNroDoc yNombre: unNombre yApellido: unApellido yDomicilio: unDomicilio .
^ unaPersona 
]

{ #category : 'accessing' }
Persona >> getApellido [
^ apellido 
]

{ #category : 'accessing' }
Persona >> getDomicilio [
^ domicilio 
]

{ #category : 'accessing' }
Persona >> getNombre [ 
^ nombre 
]

{ #category : 'accessing' }
Persona >> getNroDocumento [
^ nroDocumento 
]

{ #category : 'initialization' }
Persona >> inicializarConDocumento: unNroDocumento yNombre: unNombre yApellido: unApellido yDomicilio: unDomicilio [
nroDocumento := unNroDocumento .
nombre := unNombre .
apellido := unApellido .
domicilio := unDomicilio .
]

{ #category : 'aplicacion' }
Persona >> recuperarCliente: unaMascota [
self subclassResponsibility .
]

{ #category : 'public - modifiers' }
Persona >> setApellido: unApellido [
apellido := unApellido .
]

{ #category : 'public - modifiers' }
Persona >> setDomicilio: unDomicilio [
domicilio := unDomicilio .
]

{ #category : 'public - modifiers' }
Persona >> setNombre: unNombre [
nombre := unNombre .
]

{ #category : 'public - modifiers' }
Persona >> setNroDocumento: unNroDocumento [
nroDocumento := unNroDocumento .
]
