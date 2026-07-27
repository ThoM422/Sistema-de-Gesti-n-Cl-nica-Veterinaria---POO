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
