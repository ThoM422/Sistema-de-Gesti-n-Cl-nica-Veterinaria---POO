Class {
	#name : 'Diagnostico',
	#superclass : 'Object',
	#instVars : [
		'id',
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
Diagnostico class >> crearDiagnostico:unId fecha:unaFecha descripcion:unaDescrip veterinario:unVete mascota:unaMascota [ 
	|unDiagnostico|
		unDiagnostico := self new.
		unDiagnostico inicializarDiagnostico:unId fecha:unaFecha  descripcion:unaDescrip  veterinario:unVete mascota:unaMascota.
		^unDiagnostico.  
]

{ #category : 'operations' }
Diagnostico >> agregarTratamiento: unTratamiento [
	colTratamientos add: unTratamiento.
]

{ #category : 'operations' }
Diagnostico >> calcularMontoFinal [
|valorTratamiento|
valorTratamiento := colTratamientos inject: 0 into: [ :montoFinal :unTratamiento | montoFinal + (unTratamiento calcularValorTratamiento) ].
^ valorTratamiento 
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
Diagnostico >> getId [ 
	^id.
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
Diagnostico >> inicializarDiagnostico: unId fecha:unaFecha descripcion: unaDes veterinario:unVete mascota:unaMascota [ 
	id := unId.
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
		(sePudo) ifTrue:[colTratamientos add:unTratamiento. unTratamiento descontarStock].
	^sePudo.
]

{ #category : 'operations' }
Diagnostico >> verificarDiagnostico:unDiagnostico [
	^(id = unDiagnostico getId).
]

{ #category : 'operations' }
Diagnostico >> verificarDiagnosticoDe:unaMascota [
	|rtaMascota|
		rtaMascota := mascota verificarMascota:unaMascota.
	^rtaMascota.
]

{ #category : 'accessing' }
Diagnostico >> veterinario: anObject [

	veterinario := anObject
]
