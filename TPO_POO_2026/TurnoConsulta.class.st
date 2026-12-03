Class {
	#name : 'TurnoConsulta',
	#superclass : 'Turno',
	#category : 'TPO_POO_2026',
	#package : 'TPO_POO_2026'
}

{ #category : 'constructor' }
TurnoConsulta class >> crearConFecha: unaFecha yHora: unaHora yEstado: unEstado yMotivo: unMotivo yCliente: unCliente yMascota: unaMascota yMedico: unMedico [
|unTurnoConsulta|
unTurnoConsulta := super crearConFecha: unaFecha yHora: unaHora yEstado: unEstado yMotivo: unMotivo yCliente: unCliente yMascota: unaMascota yMedico: unMedico .
^ unTurnoConsulta 
]

{ #category : 'operations' }
TurnoConsulta >> esDeConsulta [ 
^ true
]

{ #category : 'operations' }
TurnoConsulta >> fechaFinPenalizacion: cantAusencias [
|dia mes anio|
	dia := fecha dayOfMonth .
	mes := fecha monthIndex + 1 .
	anio := fecha year .
	(mes > 12) ifTrue: [
		mes := 1 .
		anio := anio + 1 ].
	dia := dia min: (Date daysInMonth: mes forYear: anio) .
	^ Date newDay: dia month: mes year: anio
]

{ #category : 'operations' }
TurnoConsulta >> verificarTratamientoAsociado [ 
^ true
]
