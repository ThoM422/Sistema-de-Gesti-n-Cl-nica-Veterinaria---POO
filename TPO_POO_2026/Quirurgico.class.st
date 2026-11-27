Class {
	#name : 'Quirurgico',
	#superclass : 'Tratamiento',
	#instVars : [
		'nombreProcedimiento',
		'nivelRiesgo',
		'tipoAnestesia'
	],
	#classVars : [
		'TablaAnestesia',
		'TablaRiesgo'
	],
	#category : 'TPO_POO_2026',
	#package : 'TPO_POO_2026'
}

{ #category : 'class variables' }
Quirurgico class >> TablaAnestesia [
	TablaAnestesia := Dictionary new.
	TablaAnestesia at: 'Local' put: 30000.
	TablaAnestesia at: 'Regional' put: 60000.
	TablaAnestesia at: 'General' put: 100000.
	
]

{ #category : 'class variables' }
Quirurgico class >> TablaRiesgo [ 
	TablaRiesgo := Dictionary new.
	TablaRiesgo at: '1' put: 0.10.
	TablaRiesgo at: '2' put: 0.20.
	

]

{ #category : 'initialize' }
Quirurgico class >> crearCon:unaFecha  yMotivo:unMotivo  yEstado:unEstado  yNombre:unNombre  yNivel:unNivel  yAnestesia:unTipo [
	|unTratamientoQuirurgico|
		unTratamientoQuirurgico := self crearCon:unaFecha  motivo:unMotivo  estado:unEstado.
		unTratamientoQuirurgico inicializarTratQuirurgicoCon:unNombre  nivelRiesgo:unNivel  tipoAnestesia:unTipo.
	^unTratamientoQuirurgico.
]

{ #category : 'operations' }
Quirurgico >> calcularValorTratamiento [ 
|costoBase porcentajeRiesgo valorAnestesia subtotal aumento valorTratamiento|
costoBase := super calcularValorTratamiento .
porcentajeRiesgo := self obtenerPorcentaje .
valorAnestesia := self obtenerValorAnestesia .
subtotal := costoBase + valorAnestesia .
aumento := subtotal * porcentajeRiesgo .
valorTratamiento := subtotal + aumento .
^ valorTratamiento 
]

{ #category : 'operations' }
Quirurgico >> esValido [ 
	|tratamientoRegistrado diaHabil|
		tratamientoRegistrado := true.
		diaHabil := super esValido.
		(diaHabil) ifTrue:[(nivelRiesgo='2') ifTrue:[ (tipoAnestesia='General') ifFalse:[tratamientoRegistrado := false.]]].
	^tratamientoRegistrado.
]

{ #category : 'accessing' }
Quirurgico >> getNivelRiesgo [

	^ nivelRiesgo
]

{ #category : 'accessing' }
Quirurgico >> getNombreProcedimiento [

	^ nombreProcedimiento
]

{ #category : 'accessing' }
Quirurgico >> getTipoAnestesia [

	^ tipoAnestesia
]

{ #category : 'initialize' }
Quirurgico >> inicializarTratQuirurgicoCon:unNombre nivelRiesgo:unNivel tipoAnestesia:unTipoAnestesia [
	nombreProcedimiento := unNombre.
	nivelRiesgo := unNivel.
	tipoAnestesia := unTipoAnestesia.
]

{ #category : 'accessing' }
Quirurgico >> nivelRiesgo: anObject [

	nivelRiesgo := anObject
]

{ #category : 'accessing' }
Quirurgico >> nombreProcedimiento: anObject [

	nombreProcedimiento := anObject
]

{ #category : 'operations' }
Quirurgico >> obtenerPorcentaje [
^ TablaRiesgo at: nivelRiesgo .
]

{ #category : 'operations' }
Quirurgico >> obtenerValorAnestesia [
^ TablaAnestesia at: tipoAnestesia 
]

{ #category : 'accessing' }
Quirurgico >> tipoAnestesia: anObject [

	tipoAnestesia := anObject
]
