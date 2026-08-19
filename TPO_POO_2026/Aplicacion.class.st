Class {
	#name : 'Aplicacion',
	#superclass : 'Object',
	#instVars : [
		'vacuna',
		'mascota',
		'fecha',
		'medico'
	],
	#category : 'TPO_POO_2026',
	#package : 'TPO_POO_2026'
}

{ #category : 'constructor' }
Aplicacion class >> crearConVacuna: unaVacuna yMascota: unaMascota yFecha: unaFecha yMedico: unMedico [

|unaAplicacion|
unaAplicacion := self new.
unaAplicacion inicializarConVacuna: unaVacuna yMascota: unaMascota yFecha: unaFecha yMedico: unMedico .
^ unaAplicacion 
]

{ #category : 'operations' }
Aplicacion >> filtrarFechaReciente:colAplicacionVacuna [
	|fechaABuscar unaAplicacion unaFecha|
		fechaABuscar := nil.
		unaAplicacion := nil.
		colAplicacionVacuna do:[:unaApli|unaFecha := unaApli getFecha.
													(unaFecha < fechaABuscar) ifTrue:[fechaABuscar := unaFecha .
																							unaAplicacion := unaApli.]].
			^unaAplicacion.
]

{ #category : 'accessing' }
Aplicacion >> getFecha [
^ fecha 
]

{ #category : 'accessing' }
Aplicacion >> getMascota [ 
^ mascota 
]

{ #category : 'accessing' }
Aplicacion >> getMedico [ 
^ medico 
]

{ #category : 'accessing' }
Aplicacion >> getVacuna [
^ vacuna 
]

{ #category : 'initialization' }
Aplicacion >> inicializarConVacuna: unaVacuna yMascota: unaMascota yFecha: unaFecha yMedico: unMedico [
vacuna := unaVacuna .
mascota := unaMascota .
fecha := unaFecha .
medico := unMedico .

]

{ #category : 'operations' }
Aplicacion >> obtenerVacuna:unaVacuna [
	|rtaVacuna|
		rtaVacuna := vacuna esLaVacuna:unaVacuna.
	^rtaVacuna.
]

{ #category : 'public - modifiers' }
Aplicacion >> setFecha: unaFecha [
fecha := unaFecha .
]

{ #category : 'public - modifiers' }
Aplicacion >> setMascota: unaMascota [
mascota := unaMascota .
]

{ #category : 'public - modifiers' }
Aplicacion >> setMedico: unMedico [
medico := unMedico .
]

{ #category : 'public - modifiers' }
Aplicacion >> setVacuna: unaVacuna [
vacuna := unaVacuna .
]

{ #category : 'operations' }
Aplicacion >> verificarAplicacionDe:unaMascota [
	|rtaMascota|
		rtaMascota := mascota verificarMascota:unaMascota.
	^rtaMascota.
]
