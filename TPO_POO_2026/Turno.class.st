Class {
	#name : 'Turno',
	#superclass : 'Object',
	#instVars : [
		'fecha',
		'hora',
		'estado',
		'motivo',
		'cliente',
		'mascota',
		'medico'
	],
	#category : 'TPO_POO_2026',
	#package : 'TPO_POO_2026'
}

{ #category : 'constructor' }
Turno class >> crearConFecha: unaFecha yHora: unaHora yEstado: unEstado yMotivo: unMotivo yCliente: unCliente yMascota: unaMascota yMedico: unMedico [
|unTurno|
unTurno := self new.
unTurno inicializarConFecha: unaFecha yHora: unaHora yEstado: unEstado yMotivo: unMotivo yCliente: unCliente yMascota: unaMascota yMedico: unMedico .
^ unTurno 
]

{ #category : 'accessing' }
Turno >> getCliente [
^ cliente 
]

{ #category : 'accessing' }
Turno >> getEstado [
^ estado 
]

{ #category : 'accessing' }
Turno >> getFecha [
^ fecha 
]

{ #category : 'accessing' }
Turno >> getHora [
^ hora
]

{ #category : 'accessing' }
Turno >> getMascota [ 
^ mascota 
]

{ #category : 'accessing' }
Turno >> getMedico [
^ medico 
]

{ #category : 'accessing' }
Turno >> getMotivo [ 
^ motivo 
]

{ #category : 'initialization' }
Turno >> inicializarConFecha: unaFecha yHora: unaHora yEstado: unEstado yMotivo: unMotivo yCliente: unCliente yMascota: unaMascota yMedico: unMedico [
fecha := unaFecha .
hora := unaHora .
estado := unEstado .
motivo := unMotivo .
cliente := unCliente .
mascota := unaMascota .
medico := unMedico .
]

{ #category : 'public - modifiers' }
Turno >> setCliente: unCliente [
cliente := unCliente .
]

{ #category : 'public - modifiers' }
Turno >> setEstado: unEstado [
estado := unEstado .
]

{ #category : 'public - modifiers' }
Turno >> setFecha: unaFecha [
fecha := unaFecha .
]

{ #category : 'public - modifiers' }
Turno >> setHora: unaHora [
hora := unaHora .
]

{ #category : 'public - modifiers' }
Turno >> setMascota: unaMascota [
mascota := unaMascota .
]

{ #category : 'public - modifiers' }
Turno >> setMedico: unMedico [
medico := unMedico .
]

{ #category : 'public - modifiers' }
Turno >> setMotivo: unMotivo [
motivo := unMotivo .
]
