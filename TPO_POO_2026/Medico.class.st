Class {
	#name : 'Medico',
	#superclass : 'Persona',
	#instVars : [
		'fechaNac',
		'cuil',
		'colMatriculas'
	],
	#category : 'TPO_POO_2026',
	#package : 'TPO_POO_2026'
}

{ #category : 'constructor' }
Medico class >> crearConDocumento: unDocumento yNombre: unNombre yApellido: unApellido yDomicilio: unDomicilio yFechaNac: unaFechaNac yCuil: unCuil [

|unMedico|
unMedico := self crearConDocumento: unDocumento yNombre: unNombre yApellido: unApellido yDomicilio: unDomicilio .
unMedico inicializarCon: unaFechaNac yCuil: unCuil .
^ unMedico 
]

{ #category : 'aplicacion' }
Medico >> agregarMatricula: unaMatricula [
colMatriculas add: unaMatricula .
]

{ #category : 'aplicacion' }
Medico >> equals:nroDocMedico [
	^(nroDocumento = nroDocMedico).
]

{ #category : 'accessing' }
Medico >> getColMatriculas [
^ colMatriculas 
]

{ #category : 'accessing' }
Medico >> getCuil [
^ cuil 
]

{ #category : 'accessing' }
Medico >> getFechaNac [ 
^ fechaNac 
]

{ #category : 'initialization' }
Medico >> inicializarCon: unaFechaNac yCuil: unCuil [
fechaNac := unaFechaNac .
cuil := unCuil .
colMatriculas := OrderedCollection new .
]

{ #category : 'aplicacion' }
Medico >> recuperarCliente: unaMascota [
^ false
]

{ #category : 'public - modifiers' }
Medico >> setCuil: unCuil [
cuil := unCuil .
]

{ #category : 'public - modifiers' }
Medico >> setFechaNac: unaFechaNac [
fechaNac := unaFechaNac .
]
