"
BotonAccionVet: boton de la interfaz (METODO/CLASE NUEVA para la GUI).
Es el mismo esquema BotonAccion de la teoria: hereda de SimpleButtonMorph y guarda
un bloque que se evalua cuando se suelta el boton.
"
Class {
	#name : 'BotonAccionVet',
	#superclass : 'SimpleButtonMorph',
	#instVars : [
		'bloqueAccion'
	],
	#category : 'TPO_POO_2026',
	#package : 'TPO_POO_2026'
}

{ #category : 'accion' }
BotonAccionVet >> mouseAction: unBloque [
	bloqueAccion := unBloque
]

{ #category : 'event handling' }
BotonAccionVet >> mouseUp: evt [
	super mouseUp: evt.
	bloqueAccion ifNotNil: [ bloqueAccion value ]
]
