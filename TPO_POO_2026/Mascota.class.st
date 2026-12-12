Class {
	#name : 'Mascota',
	#superclass : 'Object',
	#instVars : [
		'id',
		'nombre',
		'especie',
		'raza',
		'fechaNac',
		'peso',
		'colAplicaciones'
	],
	#category : 'TPO_POO_2026',
	#package : 'TPO_POO_2026'
}

{ #category : 'constructor' }
Mascota class >> crearConId: unId yNombre: unNombre yEspecie: unaEspecie yRaza: unaRaza yFechaNac: unaFechaNac yPeso: unPeso yColAplicaciones: unaColApli [

|unaMascota|
unaMascota := self new.
unaMascota inicializarConId: unId yNombre: unNombre yEspecie: unaEspecie yRaza: unaRaza yFechaNac: unaFechaNac yPeso: unPeso yColAplicaciones: unaColApli .
^ unaMascota 
]

{ #category : 'accessing' }
Mascota >> agregarAplicacion: unaAplicacion [
colAplicaciones add: unaAplicacion .
]

{ #category : 'aplicacion' }
Mascota >> filtrarFechaReciente: colAplicacionVacuna [
	| fechaABuscar unaAplicacion unaFecha |
	fechaABuscar := nil.
	unaAplicacion := nil.
	colAplicacionVacuna do: [ :unaApli |
		unaFecha := unaApli getFecha.
		(fechaABuscar isNil or: [ unaFecha > fechaABuscar ]) ifTrue: [
			fechaABuscar := unaFecha.
			unaAplicacion := unaApli.
		].
	].
	^ unaAplicacion.
			
		
]

{ #category : 'accessing' }
Mascota >> getColAplicaciones [
^ colAplicaciones 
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
Mascota >> inicializarConId: unId yNombre: unNombre yEspecie: unaEspecie yRaza: unaRaza yFechaNac: unaFechaNac yPeso: unPeso yColAplicaciones: unaColApli [
id := unId .
nombre := unNombre .
especie := unaEspecie .
raza := unaRaza .
fechaNac := unaFechaNac .
peso := unPeso .
colAplicaciones := unaColApli .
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
Mascota >> tieneVacunaVencida [
|vencida unaVacuna ultimaApli|
		vencida := false.
		colAplicaciones do: [ :unaApli | unaVacuna := unaApli getVacuna.
			ultimaApli := self ultimaAplicacionDe: unaVacuna.
			(ultimaApli verificarVigenciaAplicacion: unaVacuna getMesesVigencia) ifFalse: [ vencida := true ].
		].
	^ vencida

]

{ #category : 'aplicacion' }
Mascota >> ultimaAplicacionDe:unaVacuna [
	|colAplicacionVacuna|
		colAplicacionVacuna := OrderedCollection new.
		colAplicacionVacuna := colAplicaciones select: [ :unaApli | unaApli obtenerVacuna: unaVacuna ].
		^ self filtrarFechaReciente: colAplicacionVacuna 
]

{ #category : 'aplicacion' }
Mascota >> verificarMascota: unaMascota [
	|unId|
		unId := unaMascota getId .
	^(id = unId).
]
