Class {
	#name : 'TurnoTratamiento',
	#superclass : 'Turno',
	#instVars : [
		'tratamiento'
	],
	#category : 'TPO_POO_2026',
	#package : 'TPO_POO_2026'
}

{ #category : 'constructor' }
TurnoTratamiento class >> crearConFecha: unaFecha yHora: unaHora yEstado: unEstado yMotivo: unMotivo yCliente: unCliente yMascota: unaMascota yMedico: unMedico yTratamiento: unTratamiento [
|unTurnoTratamiento|
unTurnoTratamiento := self crearConFecha: unaFecha yHora: unaHora yEstado: unEstado yMotivo: unMotivo yCliente: unCliente yMascota: unaMascota yMedico: unMedico .
unTurnoTratamiento setTratamiento: unTratamiento .
^ unTurnoTratamiento 
]

{ #category : 'aplicacion' }
TurnoTratamiento >> esDeConsulta [
	^ false
]

{ #category : 'aplicacion' }
TurnoTratamiento >> fechaFinPenalizacion: cantAusencias [
|cantDias|
	cantDias := cantAusencias * 10 .
	^ fecha addDays: cantDias
]

{ #category : 'accessing' }
TurnoTratamiento >> getTratamiento [
^ tratamiento 
]

{ #category : 'public - modifiers' }
TurnoTratamiento >> setTratamiento: unTratamiento [
tratamiento := unTratamiento .
]

{ #category : 'aplicacion' }
TurnoTratamiento >> verifPenalizacion: nroAusencias [
|rtaVerifTrat cantDias|
rtaVerifTrat := tratamiento verificarTratamiento .
(rtaVerifTrat )ifTrue:[ 
	cantDias := nroAusencias * 10 .
	fecha := fecha addDays: cantDias .
].

]

{ #category : 'aplicacion' }
TurnoTratamiento >> verificarTratamientoAsociado [
	^ tratamiento verificarTratamiento
]
