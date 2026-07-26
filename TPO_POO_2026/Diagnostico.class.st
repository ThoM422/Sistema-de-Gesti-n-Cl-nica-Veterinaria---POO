Class {
	#name : 'Diagnostico',
	#superclass : 'Object',
	#instVars : [
		'fecha',
		'descripcion',
		'veterinario',
		'mascota',
		'colTratamientos'
	],
	#category : 'TPO_POO_2026',
	#package : 'TPO_POO_2026'
}

{ #category : 'initialize' }
Diagnostico class >> crearDiagnostico:unaFecha descripcion:unaDescrip veterinario:unVete mascota:unaMascota [ 
	|unDiagnostico|
		unDiagnostico := self new.
		unDiagnostico inicializarDiagnostico:unaFecha  descripcion:unaDescrip  veterinario:unVete      mascota:unaMascota.
		^unDiagnostico.  
]

{ #category : 'accessing' }
Diagnostico >> colTratamientos [

	^ colTratamientos
]

{ #category : 'accessing' }
Diagnostico >> colTratamientos: anObject [

	colTratamientos := anObject
]

{ #category : 'accessing' }
Diagnostico >> descripcion: anObject [

	descripcion := anObject
]

{ #category : 'accessing' }
Diagnostico >> fecha: anObject [

	fecha := anObject
]

{ #category : 'accessing' }
Diagnostico >> getDescripcion [

	^ descripcion
]

{ #category : 'accessing' }
Diagnostico >> getFecha [

	^ fecha
]

{ #category : 'accessing' }
Diagnostico >> getMascota [

	^ mascota
]

{ #category : 'accessing' }
Diagnostico >> getVeterinario [

	^ veterinario
]

{ #category : 'initialize' }
Diagnostico >> inicializarDiagnostico: unaFecha descripcion: unaDes veterinario:unVete mascota:unaMascota [ 
	fecha := unaFecha.
	descripcion := unaDes.
	veterinario := unVete.
	mascota := unaMascota.
	colTratamientos := OrderedCollection new.
]

{ #category : 'accessing' }
Diagnostico >> mascota: anObject [

	mascota := anObject
]

{ #category : 'operations' }
Diagnostico >> registrarTratamiento:unTratamiento [
	|sePudo|
		sePudo := unTratamiento esValido.
		(sePudo) ifTrue:[colTratamientos add:unTratamiento].
	^sePudo.
]

{ #category : 'accessing' }
Diagnostico >> veterinario: anObject [

	veterinario := anObject
]
