Class {
	#name : 'Matricula',
	#superclass : 'Object',
	#instVars : [
		'nroMatricula',
		'colegioEmisor',
		'fechaInscr',
		'vigencia',
		'tipo'
	],
	#category : 'TPO_POO_2026',
	#package : 'TPO_POO_2026'
}

{ #category : 'constructor' }
Matricula class >> crearConNro: unNroMatricula yColegio: unColegio yFechaInscr: unaFechaInscr yVigencia: unaVigencia yTipo: unTipo [

|unaMatricula|
unaMatricula := self new.
unaMatricula inicializarConMatricula: unNroMatricula yColegio: unColegio yFechaInscr: unaFechaInscr yVigencia: unaVigencia yTipo: unTipo .
^ unaMatricula 
]

{ #category : 'accessing' }
Matricula >> getColegioEmisor [
^ colegioEmisor 
]

{ #category : 'accessing' }
Matricula >> getFechaInscr [
^ fechaInscr 
]

{ #category : 'accessing' }
Matricula >> getNroMatricula [
^ nroMatricula 
]

{ #category : 'accessing' }
Matricula >> getTipo [ 
^ tipo
]

{ #category : 'accessing' }
Matricula >> getVigencia [
^ vigencia 
]

{ #category : 'initialization' }
Matricula >> inicializarConMatricula: unNroMatricula yColegio: unColegio yFechaInscr: unaFecha yVigencia: unaVigencia yTipo: unTipo [
nroMatricula := unNroMatricula .
colegioEmisor := unColegio .
fechaInscr := unaFecha .
vigencia := unaVigencia .
tipo := unTipo .
]

{ #category : 'public - modifiers' }
Matricula >> setColegioEmisor: unColegio [
colegioEmisor := unColegio .
]

{ #category : 'public - modifiers' }
Matricula >> setFechaInscr: unaFecha [
fechaInscr := unaFecha .
]

{ #category : 'public - modifiers' }
Matricula >> setNroMatricula: unNroMatricula [
nroMatricula := unNroMatricula .
]

{ #category : 'public - modifiers' }
Matricula >> setTipo: unTipo [
tipo := unTipo .
]

{ #category : 'public - modifiers' }
Matricula >> setVigencia: unaVigencia [
vigencia := unaVigencia .
]
