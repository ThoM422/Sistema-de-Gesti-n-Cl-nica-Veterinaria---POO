Class {
	#name : 'Cliente',
	#superclass : 'Persona',
	#instVars : [
		'telContacto',
		'correo',
		'colMascotas'
	],
	#category : 'TPO_POO_2026',
	#package : 'TPO_POO_2026'
}

{ #category : 'constructor' }
Cliente class >> crearConDocumento: nroDocumento yNombre: unNombre yApellido: unApellido yDomicilio: unDomicilio yTelContacto: unTelContacto yCorreo: unCorreo [

|unCliente|
unCliente := self crearConDocumento: nroDocumento yNombre: unNombre yApellido: unApellido yDomicilio: unDomicilio .
unCliente inicializarCon: unTelContacto yCorreo: unCorreo .
^ unCliente
]

{ #category : 'aplicacion' }
Cliente >> agregarMascota: unaMascota [
colMascotas add: unaMascota .
]

{ #category : 'aplicacion' }
Cliente >> equals:unNroDocumento [ 
	^(nroDocumento = unNroDocumento ).
]

{ #category : 'accessing' }
Cliente >> getColMascotas [
^ colMascotas 
]

{ #category : 'accessing' }
Cliente >> getCorreo [
^ correo 
]

{ #category : 'accessing' }
Cliente >> getTelContacto [
^ telContacto 
]

{ #category : 'initialization' }
Cliente >> inicializarCon: unTel yCorreo: unCorreo [
telContacto := unTel .
correo := unCorreo .
colMascotas := OrderedCollection new.
]

{ #category : 'aplicacion' }
Cliente >> recuperarCliente: unaMascota [
|rta|

rta := colMascotas detect: [ :mascota | mascota verificarMascota: unaMascota ] ifNone: [ nil ] .
^ (rta) ifNotNil: [ true ] ifNil: [ false ]
]

{ #category : 'public - modifiers' }
Cliente >> setCorreo: unCorreo [
correo := unCorreo .
]

{ #category : 'public - modifiers' }
Cliente >> setTelContacto: unTel [
telContacto := unTel .
]
