Class {
	#name : 'Mascota',
	#superclass : 'Object',
	#instVars : [
		'id',
		'nombre',
		'especie',
		'raza',
		'fechaNac',
		'peso'
	],
	#category : 'TPO_POO_2026',
	#package : 'TPO_POO_2026'
}

{ #category : 'constructor' }
Mascota class >> crearConId: unId yNombre: unNombre yEspecie: unaEspecie yRaza: unaRaza yFechaNac: unaFechaNac yPeso: unPeso [

|unaMascota|
unaMascota := self new.
unaMascota inicializarConNombre: unNombre yEspecie: unaEspecie yRaza: unaRaza yFechaNac: unaFechaNac yPeso: unPeso.
^ unaMascota 
]

{ #category : 'accessing' }
Mascota >> getEspecie [

	^ especie
]

{ #category : 'accessing' }
Mascota >> getFechaNac [

	^ fechaNac
]

{ #category : 'accessing' }
Mascota >> getId [ 
^ id
]

{ #category : 'accessing' }
Mascota >> getNombre [

	^ nombre
]

{ #category : 'accessing' }
Mascota >> getPeso [

	^ peso
]

{ #category : 'accessing' }
Mascota >> getRaza [

	^ raza
]

{ #category : 'initialization' }
Mascota >> inicializarConId: unId yNombre: unNombre yEspecie: unaEspecie yRaza: unaRaza yFechaNac: unaFechaNac yPeso: unPeso [
id := unId .
nombre := unNombre .
especie := unaEspecie .
raza := unaRaza .
fechaNac := unaFechaNac .
peso := unPeso .
]

{ #category : 'public - modifiers' }
Mascota >> setEspecie: anObject [

	especie := anObject
]

{ #category : 'public - modifiers' }
Mascota >> setFechaNac: anObject [

	fechaNac := anObject
]

{ #category : 'public - modifiers' }
Mascota >> setId: unId [
id := unId . 
]

{ #category : 'public - modifiers' }
Mascota >> setNombre: anObject [

	nombre := anObject
]

{ #category : 'public - modifiers' }
Mascota >> setPeso: anObject [

	peso := anObject
]

{ #category : 'public - modifiers' }
Mascota >> setRaza: anObject [

	raza := anObject
]

{ #category : 'aplicacion' }
Mascota >> verificarMascota: unaMascota [
|unId|
unId := unaMascota getId .
^ (id = unId)
]
