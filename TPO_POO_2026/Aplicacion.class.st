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
Aplicacion >> verificarVigenciaAplicacion: mesesVigencia [
|hoy mesesTranscurridos|
	hoy := Date today.
	mesesTranscurridos := ((hoy year - fecha year) * 12) + (hoy monthIndex - fecha monthIndex).
	(hoy dayOfMonth < fecha dayOfMonth) ifTrue: [ mesesTranscurridos := mesesTranscurridos - 1 ].
	^ mesesTranscurridos < mesesVigencia

]
