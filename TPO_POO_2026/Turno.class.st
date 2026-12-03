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

{ #category : 'aplicacion' }
Turno >> esDeConsulta [
^ self subclassResponsibility 
]

{ #category : 'aplicacion' }
Turno >> esDelCliente: unNroDocumento [
^ cliente equals: unNroDocumento 
]

{ #category : 'aplicacion' }
Turno >> estaAusente [
^ estado = 'Ausente'
]

{ #category : 'aplicacion' }
Turno >> fechaFinPenalizacion: cantAusencias [
^ self subclassResponsibility 
]

{ #category : 'aplicacion' }
Turno >> fueAtendido [
^ estado = 'Atendido'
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

{ #category : 'aplicacion' }
Turno >> obtenerDocumento [
	^cliente getNroDocumento.
]

{ #category : 'aplicacion' }
Turno >> obtenerDocumentoMedico [
	^medico getNroDocumento.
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

{ #category : 'aplicacion' }
Turno >> verifHorario: unaFecha yHora: unaHora [
^ ((fecha = unaFecha) & (hora = unaHora) & (estado ~= 'Cancelado'))

]

{ #category : 'aplicacion' }
Turno >> verificarCliente:unNroDocumento [
	|rta rta2|
		rta2 := false.
		rta := cliente equals:unNroDocumento.
		(rta) ifTrue:[
			(estado='Ausente') ifTrue:[ rta2 := true]].
	^rta2.
]

{ #category : 'aplicacion' }
Turno >> verificarMascota [
	|verifMas rta |
		verifMas := false.
		rta := cliente recuperarCliente:mascota.
		(rta) ifTrue:[verifMas := true.].
	^verifMas.
]

{ #category : 'aplicacion' }
Turno >> verificarMedico:nroDocMedico [
	|rta|
		rta := false.
		rta := medico equals:nroDocMedico.
	^rta.
]

{ #category : 'aplicacion' }
Turno >> verificarTratamientoAsociado [
^ self subclassResponsibility 
]
