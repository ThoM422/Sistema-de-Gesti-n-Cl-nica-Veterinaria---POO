"
VentanaVeterinaria (CLASE NUEVA - interfaz grafica Morphic).
Es la vista: observa a la Veterinaria como dependiente (addDependent: / update:) y el modelo no la conoce.
Para abrirla:  VentanaVeterinaria abrir
"
Class {
	#name : 'VentanaVeterinaria',
	#superclass : 'BorderedMorph',
	#instVars : [
		'clinica',
		'panelClientes',
		'panelResultados',
		'etiquetaMascotas'
	],
	#category : 'TPO_POO_2026',
	#package : 'TPO_POO_2026'
}

{ #category : 'instance creation' }
VentanaVeterinaria class >> abrir [

	^ self new openInWorld
]

{ #category : 'acciones registro' }
VentanaVeterinaria >> accionAsignarTratamiento [
	| unDiagnostico tipo fecha motivo unTratamiento sePudo lineas nombre nivel anestesia unMedicamento dosis frecuencia |
	unDiagnostico := self elegirDiagnostico.
	unDiagnostico ifNil: [ ^ self ].
	tipo := self elegir: 'Tipo de tratamiento' de: #('Quirurgico' 'Farmacologico') descripcion: [ :texto | texto ].
	tipo ifNil: [ ^ self ].
	fecha := self pedirFecha: 'Fecha del tratamiento'.
	fecha ifNil: [ ^ self ].
	motivo := self pedir: 'Motivo del tratamiento'.
	motivo ifNil: [ ^ self ].
	tipo = 'Quirurgico'
		ifTrue: [
			nombre := self pedir: 'Nombre del procedimiento'.
			nombre ifNil: [ ^ self ].
			nivel := self elegir: 'Nivel de riesgo' de: #('1' '2') descripcion: [ :texto | 'Nivel ', texto ].
			nivel ifNil: [ ^ self ].
			anestesia := self elegir: 'Tipo de anestesia' de: #('Local' 'Regional' 'General') descripcion: [ :texto | texto ].
			anestesia ifNil: [ ^ self ].
			unTratamiento := Quirurgico crearCon: fecha yMotivo: motivo yEstado: 'pendiente' yNombre: nombre yNivel: nivel yAnestesia: anestesia ]
		ifFalse: [
			unMedicamento := self elegir: 'Elija el medicamento' de: clinica getColMedicamentos descripcion: [ :med |
				med getNomDroga asString, ' - ', (self textoMonto: med getPrecio), ' - stock ', med getStock asString ].
			unMedicamento ifNil: [ ^ self ].
			dosis := self pedirNumero: 'Dosis (cantidad de unidades)'.
			dosis ifNil: [ ^ self ].
			frecuencia := self pedir: 'Frecuencia' inicial: 'Cada 12 hs'.
			frecuencia ifNil: [ ^ self ].
			unTratamiento := Farmacologico crearCon: fecha yMotivo: motivo yEstado: 'pendiente' yDosis: dosis yFrecuencia: frecuencia yMedicamento: unMedicamento ].
	sePudo := clinica asignarTratamiento: unTratamiento aDiagnostico: unDiagnostico.
	lineas := OrderedCollection new.
	sePudo
		ifTrue: [
			lineas add: 'Tratamiento asignado al Dx ', unDiagnostico getId asString, ' (', unDiagnostico getMascota getNombre asString, ').'.
			lineas add: (self textoTratamiento: unTratamiento).
			lineas add: 'Valor del tratamiento: ', (self textoMonto: unTratamiento calcularValorTratamiento) ]
		ifFalse: [
			lineas add: 'El tratamiento NO se pudo asignar porque no cumple las reglas:'.
			tipo = 'Quirurgico'
				ifTrue: [ lineas add: '- las cirugias solo se hacen de lunes a viernes; - riesgo 2 exige anestesia General.' ]
				ifFalse: [ lineas add: '- si el medicamento no es de venta libre solo de lunes a viernes; - la dosis no puede superar el stock (', unMedicamento getStock asString, ').' ] ].
	self mostrar: 'Asignar tratamiento' lineas: lineas
]

{ #category : 'acciones turnos' }
VentanaVeterinaria >> accionCancelarTurno [
	| unTurno |
	unTurno := self elegir: 'Elija el turno pendiente a cancelar' de: clinica turnosActivos descripcion: [ :t | self textoTurno: t ].
	unTurno ifNil: [ ^ self ].
	(clinica cancelarTurno: unTurno)
		ifTrue: [ self mostrar: 'Turno cancelado' lineas: (OrderedCollection with: (self textoTurno: unTurno)) ]
		ifFalse: [ self avisar: 'Ese turno ya no esta pendiente.' ]
]

{ #category : 'acciones facturacion' }
VentanaVeterinaria >> accionFacturar [
	| unDiagnostico sePudo unaFactura |
	unDiagnostico := self elegirDiagnostico.
	unDiagnostico ifNil: [ ^ self ].
	unDiagnostico colTratamientos isEmpty ifTrue: [ ^ self avisar: 'El diagnostico no tiene tratamientos para facturar.' ].
	sePudo := clinica generarFactura: unDiagnostico.
	sePudo
		ifTrue: [
			unaFactura := clinica facturaDe: unDiagnostico.
			self mostrar: 'Factura generada' lineas: (OrderedCollection with: (self textoFactura: unaFactura) with: 'Estado: ', unaFactura getEstadoPago asString) ]
		ifFalse: [ self avisar: 'Ese diagnostico ya tiene una factura (solo se factura una vez por diagnostico).' ].
	clinica notificarCambio
]

{ #category : 'acciones facturacion' }
VentanaVeterinaria >> accionFacturasPendientes [
	| unCliente pendientes lineas |
	unCliente := self elegirCliente.
	unCliente ifNil: [ ^ self ].
	pendientes := clinica facturasPendientesDe: unCliente.
	lineas := OrderedCollection new.
	pendientes do: [ :f | lineas add: (self textoFactura: f) ].
	lineas isEmpty ifTrue: [ lineas add: 'El cliente no tiene facturas pendientes.' ].
	self mostrar: 'Facturas pendientes de ', unCliente getApellido asString, ', ', unCliente getNombre asString lineas: lineas
]

{ #category : 'acciones consultas' }
VentanaVeterinaria >> accionFaltantes [
	| lineas |
	lineas := OrderedCollection new.
	clinica generarListadoFaltantes do: [ :med | lineas add: med getNomDroga asString, ' - stock: ', med getStock asString ].
	lineas isEmpty ifTrue: [ lineas add: 'No hay medicamentos faltantes.' ].
	self mostrar: 'Medicamentos faltantes' lineas: lineas
]

{ #category : 'acciones consultas' }
VentanaVeterinaria >> accionHistorialClinico [
	| unCliente unaMascota historial lineas |
	unCliente := self elegirCliente.
	unCliente ifNil: [ ^ self ].
	unaMascota := self elegirMascotaDe: unCliente.
	unaMascota ifNil: [ ^ self ].
	historial := clinica historialClinicoDe: unaMascota.
	lineas := OrderedCollection new.
	lineas add: 'DIAGNOSTICOS Y TRATAMIENTOS'.
	historial first isEmpty ifTrue: [ lineas add: '   (sin diagnosticos)' ].
	historial first do: [ :unDiagnostico |
		lineas add: '   Dx ', unDiagnostico getId asString, ' - ', (clinica textoFecha: unDiagnostico getFecha), ' - ', unDiagnostico getDescripcion asString,
			' (Dr/a. ', unDiagnostico getVeterinario getApellido asString, ')'.
		unDiagnostico colTratamientos do: [ :unTratamiento | lineas add: '        > ', (self textoTratamiento: unTratamiento) ] ].
	lineas add: 'VACUNAS APLICADAS'.
	historial last isEmpty ifTrue: [ lineas add: '   (sin vacunas)' ].
	historial last do: [ :unaAplicacion |
		lineas add: '   ', unaAplicacion getVacuna getNombre asString, ' - ', (clinica textoFecha: unaAplicacion getFecha), ' - ',
			((unaAplicacion verificarVigenciaAplicacion: unaAplicacion getVacuna getMesesVigencia) ifTrue: [ 'vigente' ] ifFalse: [ 'VENCIDA' ]) ].
	self mostrar: 'Historial clinico de ', unaMascota getNombre asString lineas: lineas
]

{ #category : 'acciones turnos' }
VentanaVeterinaria >> accionHistorialTurnos [
	| unCliente lineas |
	unCliente := self elegirCliente.
	unCliente ifNil: [ ^ self ].
	lineas := OrderedCollection new.
	(clinica historialTurnosDe: unCliente) do: [ :t | lineas add: (self textoTurno: t) ].
	lineas isEmpty ifTrue: [ lineas add: 'El cliente no tiene turnos.' ].
	self mostrar: 'Historial de turnos de ', unCliente getApellido asString lineas: lineas
]

{ #category : 'acciones sistema' }
VentanaVeterinaria >> accionInicializar [
	| notas lineas |
	(UIManager default confirm: 'Se borraran los datos actuales y se cargaran los datos de prueba. Continuar?') ifFalse: [ ^ self ].
	self ejecutar: [
		clinica inicializarVeterinariaCon: '30-5548776-5'.
		notas := CargadorDatosPrueba cargarEn: clinica.
		lineas := OrderedCollection new.
		lineas add: 'Se cargaron: ', clinica getColClientes size printString, ' clientes, ', clinica cantidadMascotas printString, ' mascotas, ',
			clinica getColVeterinarios size printString, ' veterinarios, ', clinica getColMedicamentos size printString, ' medicamentos,'.
		lineas add: clinica getColDiagnosticos size printString, ' diagnosticos, ', clinica getColFacturas size printString, ' facturas y ', clinica getColTurnos size printString, ' turnos.'.
		notas do: [ :nota | lineas add: 'Aviso: ', nota ].
		self mostrar: 'Sistema inicializado con datos de prueba' lineas: lineas.
		self refrescar ]
]

{ #category : 'acciones registro' }
VentanaVeterinaria >> accionNuevaMascota [
	| unCliente nombre especie raza fechaNac peso unaMascota |
	unCliente := self elegirCliente.
	unCliente ifNil: [ ^ self ].
	nombre := self pedir: 'Nombre de la mascota'.
	nombre ifNil: [ ^ self ].
	especie := self pedir: 'Especie' inicial: 'Perro'.
	especie ifNil: [ ^ self ].
	raza := self pedir: 'Raza'.
	raza ifNil: [ ^ self ].
	fechaNac := self pedirFecha: 'Fecha de nacimiento'.
	fechaNac ifNil: [ ^ self ].
	peso := self pedirNumero: 'Peso en kg'.
	peso ifNil: [ ^ self ].
	unaMascota := Mascota crearConId: clinica proximoIdMascota yNombre: nombre yEspecie: especie yRaza: raza yFechaNac: fechaNac yPeso: peso yColAplicaciones: OrderedCollection new.
	clinica registrarMascota: unaMascota de: unCliente.
	self mostrar: 'Mascota registrada' lineas: (OrderedCollection with: nombre, ' (', especie, ') - cliente: ', unCliente getApellido asString)
]

{ #category : 'acciones registro' }
VentanaVeterinaria >> accionNuevoCliente [
	| documento nombre apellido domicilio telefono correo unCliente |
	documento := self pedir: 'Documento del cliente'.
	documento ifNil: [ ^ self ].
	(clinica buscarClientePorDocumento: documento) ifNotNil: [ ^ self avisar: 'Ya existe un cliente con ese documento.' ].
	nombre := self pedir: 'Nombre'.
	nombre ifNil: [ ^ self ].
	apellido := self pedir: 'Apellido'.
	apellido ifNil: [ ^ self ].
	domicilio := self pedir: 'Domicilio'.
	domicilio ifNil: [ ^ self ].
	telefono := self pedir: 'Telefono de contacto'.
	telefono ifNil: [ ^ self ].
	correo := self pedir: 'Correo electronico'.
	correo ifNil: [ ^ self ].
	unCliente := Cliente crearConDocumento: documento yNombre: nombre yApellido: apellido yDomicilio: domicilio yTelContacto: telefono yCorreo: correo.
	(clinica registrarClienteNuevo: unCliente)
		ifTrue: [ self mostrar: 'Cliente registrado' lineas: (OrderedCollection with: apellido, ', ', nombre, ' (', documento, ')') ]
		ifFalse: [ self avisar: 'No se pudo registrar el cliente.' ]
]

{ #category : 'acciones registro' }
VentanaVeterinaria >> accionNuevoDiagnostico [
	| unCliente unaMascota unMedico descripcion unDiagnostico |
	unCliente := self elegirCliente.
	unCliente ifNil: [ ^ self ].
	unaMascota := self elegirMascotaDe: unCliente.
	unaMascota ifNil: [ ^ self ].
	unMedico := self elegirMedico.
	unMedico ifNil: [ ^ self ].
	descripcion := self pedir: 'Descripcion del diagnostico'.
	descripcion ifNil: [ ^ self ].
	unDiagnostico := Diagnostico crearDiagnostico: clinica proximoIdDiagnostico fecha: Date today descripcion: descripcion veterinario: unMedico mascota: unaMascota.
	clinica registrarDiagnostico: unDiagnostico.
	self mostrar: 'Diagnostico registrado' lineas: (OrderedCollection with: 'Dx ', unDiagnostico getId asString, ' - ', unaMascota getNombre asString, ' - ', descripcion)
]

{ #category : 'acciones registro' }
VentanaVeterinaria >> accionNuevoVeterinario [
	| documento nombre apellido domicilio fechaNac cuil unMedico nroMatricula colegio fechaInscr vigencia tipo unaMatricula |
	documento := self pedir: 'Documento del veterinario'.
	documento ifNil: [ ^ self ].
	(clinica buscarMedicoPorDocumento: documento) ifNotNil: [ ^ self avisar: 'Ya existe un veterinario con ese documento.' ].
	nombre := self pedir: 'Nombre'.
	nombre ifNil: [ ^ self ].
	apellido := self pedir: 'Apellido'.
	apellido ifNil: [ ^ self ].
	domicilio := self pedir: 'Domicilio'.
	domicilio ifNil: [ ^ self ].
	fechaNac := self pedirFecha: 'Fecha de nacimiento'.
	fechaNac ifNil: [ ^ self ].
	cuil := self pedir: 'CUIL'.
	cuil ifNil: [ ^ self ].
	nroMatricula := self pedir: 'Numero de matricula'.
	nroMatricula ifNil: [ ^ self ].
	colegio := self pedir: 'Colegio emisor'.
	colegio ifNil: [ ^ self ].
	fechaInscr := self pedirFecha: 'Fecha de inscripcion de matricula'.
	fechaInscr ifNil: [ ^ self ].
	vigencia := self pedir: 'Vigencia de matricula' inicial: 'Vigente'.
	vigencia ifNil: [ ^ self ].
	tipo := self pedir: 'Tipo de matricula' inicial: 'Nacional'.
	tipo ifNil: [ ^ self ].

	unMedico := Medico crearConDocumento: documento yNombre: nombre yApellido: apellido yDomicilio: domicilio yFechaNac: fechaNac yCuil: cuil.
	unaMatricula := Matricula crearConNro: nroMatricula yColegio: colegio yFechaInscr: fechaInscr yVigencia: vigencia yTipo: tipo.
	unMedico agregarMatricula: unaMatricula.

	(clinica registrarNuevoMedico: unMedico)
		ifTrue: [
			self mostrar: 'Veterinario registrado' lineas: (OrderedCollection
				with: 'Dr/a. ', apellido, ', ', nombre, ' (DNI: ', documento, ' | CUIL: ', cuil, ')'
				with: 'Matricula: ', nroMatricula, ' - ', colegio, ' (', tipo, ', ', vigencia, ')') ]
		ifFalse: [ self avisar: 'No se pudo registrar el veterinario.' ]

]

{ #category : 'acciones facturacion' }
VentanaVeterinaria >> accionRecaudacion [
	| desde hasta total |
	desde := self pedirFecha: 'Fecha desde'.
	desde ifNil: [ ^ self ].
	hasta := self pedirFecha: 'Fecha hasta'.
	hasta ifNil: [ ^ self ].
	hasta < desde ifTrue: [ ^ self avisar: 'La fecha hasta no puede ser anterior a la fecha desde.' ].
	total := clinica recaudacionEntre: desde y: hasta.
	self mostrar: 'Recaudacion entre ', (clinica textoFecha: desde), ' y ', (clinica textoFecha: hasta) lineas: (OrderedCollection
		with: 'Total recaudado: ', (self textoMonto: total)
		with: '(suma de los pagos del periodo, incluyendo recargos por medio de pago)')
]

{ #category : 'acciones turnos' }
VentanaVeterinaria >> accionRegistrarAtencion [
	| unCliente unTurno resultado |
	unCliente := self elegirCliente.
	unCliente ifNil: [ ^ self ].
	unTurno := self elegir: 'Turno a registrar' de: (clinica turnosActivosDe: unCliente) descripcion: [ :t | self textoTurno: t ].
	unTurno ifNil: [ ^ self ].
	resultado := self elegir: 'El cliente...' de: #('Atendido' 'Ausente') descripcion: [ :texto | texto = 'Atendido' ifTrue: [ 'Se presento: turno ATENDIDO' ] ifFalse: [ 'No se presento: turno AUSENTE' ] ].
	resultado ifNil: [ ^ self ].
	(clinica registrarAtencion: unTurno estado: resultado)
		ifTrue: [ self mostrar: 'Atencion registrada' lineas: (OrderedCollection with: (self textoTurno: unTurno)) ]
		ifFalse: [ self avisar: 'Ese turno ya no esta pendiente.' ]
]

{ #category : 'acciones facturacion' }
VentanaVeterinaria >> accionRegistrarPago [
	| unaFactura monto medio fecha unPago sePudo lineas |
	unaFactura := self elegir: 'Elija una factura pendiente' de: clinica facturasPendientesAbiertas descripcion: [ :f |
		f getCliente getApellido asString, ' | ', (self textoFactura: f) ].
	unaFactura ifNil: [ ^ self ].
	monto := self pedirNumero: 'Monto a pagar (sin recargo). Saldo: ', (self textoMonto: unaFactura getMontoTotal - unaFactura obtenerPago).
	monto ifNil: [ ^ self ].
	medio := self elegir: 'Medio de pago' de: #('Efectivo' 'Tarjeta de crédito' 'Tarjeta de débito' 'Transferencia bancaria' 'Billetera virtual') descripcion: [ :texto | texto ].
	medio ifNil: [ ^ self ].
	fecha := self pedirFecha: 'Fecha del pago'.
	fecha ifNil: [ ^ self ].
	unPago := Pago crearPagoCon: fecha monto: monto medioPago: medio.
	sePudo := clinica registrarPago: unPago enFactura: unaFactura.
	lineas := OrderedCollection new.
	sePudo
		ifTrue: [
			lineas add: 'Pago registrado: ', (self textoMonto: monto), ' por ', medio, ' (con recargo: ', (self textoMonto: unPago obtenerMontoPago), ').'.
			lineas add: (self textoFactura: unaFactura).
			lineas add: 'Estado de la factura: ', unaFactura getEstadoPago asString ]
		ifFalse: [ lineas add: 'La factura ya estaba pagada: no se registro el pago.' ].
	self mostrar: 'Registrar pago' lineas: lineas
]

{ #category : 'acciones turnos' }
VentanaVeterinaria >> accionSolicitarTurno [
	| unCliente unaMascota unMedico tipo fecha hora motivo unTratamiento unTurno lineas |
	unCliente := self elegirCliente.
	unCliente ifNil: [ ^ self ].
	unaMascota := self elegirMascotaDe: unCliente.
	unaMascota ifNil: [ ^ self ].
	unMedico := self elegirMedico.
	unMedico ifNil: [ ^ self ].
	tipo := self elegir: 'Tipo de turno' de: #('Consulta' 'Tratamiento') descripcion: [ :texto | texto ].
	tipo ifNil: [ ^ self ].
	tipo = 'Tratamiento' ifTrue: [
		unTratamiento := self elegir: 'Tratamiento pendiente a realizar' de: (clinica tratamientosPendientesDe: unaMascota) descripcion: [ :t | self textoTratamiento: t ].
		unTratamiento ifNil: [ ^ self ] ].
	fecha := self pedirFecha: 'Fecha del turno'.
	fecha ifNil: [ ^ self ].
	hora := self pedirHora: 'Hora del turno'.
	hora ifNil: [ ^ self ].
	motivo := self pedir: 'Motivo del turno' inicial: tipo.
	motivo ifNil: [ ^ self ].
	unTurno := tipo = 'Consulta'
		ifTrue: [ TurnoConsulta crearConFecha: fecha yHora: hora yEstado: 'Pendiente' yMotivo: motivo yCliente: unCliente yMascota: unaMascota yMedico: unMedico ]
		ifFalse: [ TurnoTratamiento crearConFecha: fecha yHora: hora yEstado: 'Pendiente' yMotivo: motivo yCliente: unCliente yMascota: unaMascota yMedico: unMedico yTratamiento: unTratamiento ].
	lineas := OrderedCollection new.
	(clinica solicitarTurno: unTurno)
		ifTrue: [
			lineas add: 'Turno agendado y confirmado:'.
			lineas add: (self textoTurno: unTurno) ]
		ifFalse: [
			lineas add: 'No se pudo agendar el turno:'.
			(clinica motivosRechazoDe: unTurno) do: [ :motivoRechazo | lineas add: '- ', motivoRechazo ] ].
	self mostrar: 'Solicitud de turno' lineas: lineas
]

{ #category : 'acciones consultas' }
VentanaVeterinaria >> accionTratamientosDeVeterinario [
	| unMedico pares lineas |
	unMedico := self elegirMedico.
	unMedico ifNil: [ ^ self ].
	pares := clinica tratamientosRealizadosPor: unMedico.
	lineas := OrderedCollection new.
	pares do: [ :par |
		lineas add: 'Dx ', par first getId asString, ' - ', par first getMascota getNombre asString, ' - ', (self textoTratamiento: par last) ].
	lineas isEmpty ifTrue: [ lineas add: 'El veterinario no tiene tratamientos registrados.' ].
	self mostrar: 'Tratamientos de ', unMedico getApellido asString, ', ', unMedico getNombre asString lineas: lineas
]

{ #category : 'acciones turnos' }
VentanaVeterinaria >> accionTurnosCancelados [
	| unCliente lineas |
	unCliente := self elegirCliente.
	unCliente ifNil: [ ^ self ].
	lineas := OrderedCollection new.
	(clinica turnosCanceladosDe: unCliente) do: [ :t | lineas add: (self textoTurno: t) ].
	lineas isEmpty ifTrue: [ lineas add: 'El cliente no tiene turnos cancelados.' ].
	self mostrar: 'Turnos cancelados de ', unCliente getApellido asString lineas: lineas
]

{ #category : 'acciones turnos' }
VentanaVeterinaria >> accionTurnosDeFecha [
	| fecha lineas |
	fecha := self pedirFecha: 'Fecha a consultar'.
	fecha ifNil: [ ^ self ].
	lineas := OrderedCollection new.
	(clinica turnosDeFecha: fecha) do: [ :t | lineas add: (self textoTurno: t) ].
	lineas isEmpty ifTrue: [ lineas add: 'No hay turnos en esa fecha.' ].
	self mostrar: 'Turnos del ', (clinica textoFecha: fecha) lineas: lineas
]

{ #category : 'acciones consultas' }
VentanaVeterinaria >> accionVacunasVencidas [
	| lineas |
	lineas := OrderedCollection new.
	clinica mascotasConVacunasVencidas asSet do: [ :unaMascota | lineas add: unaMascota getNombre asString, ' (', unaMascota getEspecie asString, ')' ].
	lineas isEmpty ifTrue: [ lineas add: 'Ninguna mascota tiene vacunas vencidas.' ].
	self mostrar: 'Mascotas con vacunas vencidas' lineas: lineas
]

{ #category : 'armado' }
VentanaVeterinaria >> agregarBoton: unTexto en: unPunto ancho: unAncho alto: unAlto accion: unBloque [
	| boton |
	boton := BotonAccionVet new.
	boton label: unTexto.
	boton color: (Color r: 0.6 g: 0.75 b: 0.95).
	boton mouseAction: unBloque.
	boton position: self position + unPunto.
	boton extent: unAncho @ unAlto.
	self addMorph: boton.
	^ boton
]

{ #category : 'armado' }
VentanaVeterinaria >> agregarEtiqueta: unTexto en: unPunto color: unColor [
	| etiqueta |
	etiqueta := StringMorph contents: unTexto.
	etiqueta color: unColor.
	etiqueta position: self position + unPunto.
	self addMorph: etiqueta.
	^ etiqueta
]

{ #category : 'vista' }
VentanaVeterinaria >> allowsSubmorphDrag [

	^ false
]

{ #category : 'initialization' }
VentanaVeterinaria >> armarBotones [
	| x0 ancho paso |
	x0 := 296.
	ancho := 152.
	paso := 160.
	self agregarEtiqueta: 'Registro' en: x0 @ 52 color: Color lightGray.
	self agregarBoton: 'Nuevo cliente' en: x0 @ 70 ancho: ancho alto: 28 accion: [ self ejecutar: [ self accionNuevoCliente ] ].
	self agregarBoton: 'Nueva mascota' en: (x0 + paso) @ 70 ancho: ancho alto: 28 accion: [ self ejecutar: [ self accionNuevaMascota ] ].
	self agregarBoton: 'Nuevo diagnostico' en: (x0 + (2 * paso)) @ 70 ancho: ancho alto: 28 accion: [ self ejecutar: [ self accionNuevoDiagnostico ] ].
	self agregarBoton: 'Asignar tratamiento' en: (x0 + (3 * paso)) @ 70 ancho: ancho alto: 28 accion: [ self ejecutar: [ self accionAsignarTratamiento ] ].
	self agregarBoton: 'Nuevo veterinario' en: x0 @ 104 ancho: ancho alto: 28 accion: [ self ejecutar: [ self accionNuevoVeterinario ] ].

	self agregarEtiqueta: 'Facturacion y pagos' en: x0 @ 140 color: Color lightGray.
	self agregarBoton: 'Facturar diagnostico' en: x0 @ 158 ancho: ancho alto: 28 accion: [ self ejecutar: [ self accionFacturar ] ].
	self agregarBoton: 'Registrar pago' en: (x0 + paso) @ 158 ancho: ancho alto: 28 accion: [ self ejecutar: [ self accionRegistrarPago ] ].
	self agregarBoton: 'Facturas pendientes' en: (x0 + (2 * paso)) @ 158 ancho: ancho alto: 28 accion: [ self ejecutar: [ self accionFacturasPendientes ] ].
	self agregarBoton: 'Recaudacion' en: (x0 + (3 * paso)) @ 158 ancho: ancho alto: 28 accion: [ self ejecutar: [ self accionRecaudacion ] ].

	self agregarEtiqueta: 'Consultas' en: x0 @ 194 color: Color lightGray.
	self agregarBoton: 'Historial clinico' en: x0 @ 212 ancho: ancho alto: 28 accion: [ self ejecutar: [ self accionHistorialClinico ] ].
	self agregarBoton: 'Tratam. de veterinario' en: (x0 + paso) @ 212 ancho: ancho alto: 28 accion: [ self ejecutar: [ self accionTratamientosDeVeterinario ] ].
	self agregarBoton: 'Medicam. faltantes' en: (x0 + (2 * paso)) @ 212 ancho: ancho alto: 28 accion: [ self ejecutar: [ self accionFaltantes ] ].
	self agregarBoton: 'Vacunas vencidas' en: (x0 + (3 * paso)) @ 212 ancho: ancho alto: 28 accion: [ self ejecutar: [ self accionVacunasVencidas ] ].

	self agregarEtiqueta: 'Turnos' en: x0 @ 248 color: Color lightGray.
	self agregarBoton: 'Solicitar turno' en: x0 @ 266 ancho: ancho alto: 28 accion: [ self ejecutar: [ self accionSolicitarTurno ] ].
	self agregarBoton: 'Cancelar turno' en: (x0 + paso) @ 266 ancho: ancho alto: 28 accion: [ self ejecutar: [ self accionCancelarTurno ] ].
	self agregarBoton: 'Registrar atencion' en: (x0 + (2 * paso)) @ 266 ancho: ancho alto: 28 accion: [ self ejecutar: [ self accionRegistrarAtencion ] ].
	self agregarBoton: 'Turnos de una fecha' en: (x0 + (3 * paso)) @ 266 ancho: ancho alto: 28 accion: [ self ejecutar: [ self accionTurnosDeFecha ] ].
	self agregarBoton: 'Historial de turnos' en: x0 @ 300 ancho: ancho alto: 28 accion: [ self ejecutar: [ self accionHistorialTurnos ] ].
	self agregarBoton: 'Turnos cancelados' en: (x0 + paso) @ 300 ancho: ancho alto: 28 accion: [ self ejecutar: [ self accionTurnosCancelados ] ]
]

{ #category : 'initialization' }
VentanaVeterinaria >> armarPanelClientes [
	panelClientes := self crearPanel: 'Clientes' en: 12 @ 52 extent: 270 @ 450.
	self agregarBoton: 'Inicializar con datos de prueba' en: 12 @ 512 ancho: 270 alto: 40 accion: [ self accionInicializar ].
	self agregarBoton: 'Cerrar' en: 12 @ 562 ancho: 270 alto: 36 accion: [ self delete ]
]

{ #category : 'initialization' }
VentanaVeterinaria >> armarPanelResultados [
	panelResultados := self crearPanel: 'Resultados' en: 296 @ 338 extent: 632 @ 270.
	self agregarBoton: 'Limpiar' en: 820 @ 342 ancho: 100 alto: 22 accion: [ self mostrar: 'Resultados' lineas: OrderedCollection new ]
]

{ #category : 'initialization' }
VentanaVeterinaria >> armarTitulo [
	| caja |
	self agregarEtiqueta: 'Clinica Veterinaria - Sistema de Gestion' en: 16 @ 14 color: (Color r: 0.55 g: 0.75 b: 1.0).
	caja := BorderedMorph new.
	caja color: (Color r: 0.17 g: 0.2 b: 0.26).
	caja borderWidth: 2.
	caja borderColor: (Color r: 0.3 g: 0.8 b: 0.5).
	caja position: self position + (690 @ 8).
	caja extent: 236 @ 34.
	self addMorph: caja.
	etiquetaMascotas := StringMorph contents: 'Mascotas registradas: 0'.
	etiquetaMascotas color: (Color r: 0.5 g: 0.95 b: 0.65).
	etiquetaMascotas position: caja position + (14 @ 9).
	caja addMorph: etiquetaMascotas
]

{ #category : 'dialogos' }
VentanaVeterinaria >> avisar: unTexto [
	UIManager default inform: unTexto
]

{ #category : 'armado' }
VentanaVeterinaria >> crearPanel: unTitulo en: unPunto extent: unExtent [

	| panel titulo |
	panel := BorderedMorph new.
	panel color: (Color r: 0.17 g: 0.2 b: 0.26).
	panel borderWidth: 1.
	panel borderColor: (Color r: 0.35 g: 0.4 b: 0.5).
	panel position: self position + unPunto.
	panel extent: unExtent.
	self addMorph: panel.
	titulo := StringMorph contents: unTitulo.
	titulo color: (Color r: 0.55 g: 0.75 b: 1.0).
	titulo position: panel position + (10 @ 6).
	panel addMorph: titulo.
	^ panel
]

{ #category : 'initialization' }
VentanaVeterinaria >> delete [
	(clinica respondsTo: #removeDependent:) ifTrue: [ clinica removeDependent: self ].
	super delete
]

{ #category : 'dialogos' }
VentanaVeterinaria >> ejecutar: unBloque [

	unBloque on: Error do: [ :error |
		self avisar: 'Ocurrio un error (', error class name, '): ', error description ]
]

{ #category : 'dialogos' }
VentanaVeterinaria >> elegir: unTitulo de: unaColeccion descripcion: unBloque [

	| etiquetas indice |
	unaColeccion isEmpty ifTrue: [
		self avisar: 'No hay elementos disponibles para: ', unTitulo, '.'.
		^ nil ].
	etiquetas := (unaColeccion collect: [ :elemento | (unBloque value: elemento) asString ]) asArray.
	indice := UIManager default chooseFrom: etiquetas values: (1 to: etiquetas size) asArray title: unTitulo.
	indice ifNil: [ ^ nil ].
	^ unaColeccion asArray at: indice
]

{ #category : 'dialogos' }
VentanaVeterinaria >> elegirCliente [
	^ self elegir: 'Elija un cliente' de: clinica getColClientes descripcion: [ :unCliente |
		unCliente getApellido asString, ', ', unCliente getNombre asString, ' (', unCliente getNroDocumento asString, ')' ]
]

{ #category : 'dialogos' }
VentanaVeterinaria >> elegirDiagnostico [
	^ self elegir: 'Elija un diagnostico' de: clinica getColDiagnosticos descripcion: [ :unDiagnostico |
		'Dx ', unDiagnostico getId asString, ' - ', unDiagnostico getMascota getNombre asString, ' - ', unDiagnostico getDescripcion asString ]
]

{ #category : 'dialogos' }
VentanaVeterinaria >> elegirMascotaDe: unCliente [
	^ self elegir: 'Elija una mascota de ', unCliente getApellido asString de: unCliente getColMascotas descripcion: [ :unaMascota |
		unaMascota getNombre asString, ' (', unaMascota getEspecie asString, ', ', unaMascota getRaza asString, ')' ]
]

{ #category : 'dialogos' }
VentanaVeterinaria >> elegirMedico [
	^ self elegir: 'Elija un veterinario' de: clinica getColVeterinarios descripcion: [ :unMedico |
		unMedico getApellido asString, ', ', unMedico getNombre asString ]
]

{ #category : 'initialization' }
VentanaVeterinaria >> initialize [
	super initialize.
	CargadorDatosPrueba inicializarTablas.
	clinica := Veterinaria crearVeterinaria: '30-5548776-5'.
	self color: (Color r: 0.11 g: 0.13 b: 0.17).
	self borderWidth: 2.
	self borderColor: (Color r: 0.35 g: 0.5 b: 0.8).
	self position: 40 @ 40.
	self extent: 940 @ 620.
	self armarTitulo.
	self armarPanelClientes.
	self armarBotones.
	self armarPanelResultados.
	(clinica respondsTo: #addDependent:) ifTrue: [ clinica addDependent: self ].
	self refrescar
]

{ #category : 'vista' }
VentanaVeterinaria >> llenarPanel: unPanel con: unasLineas desde: unY maximo: unMaximo ancho: unAncho [

	| visibles |
	unPanel submorphs allButLast do: [ :unMorph | unPanel removeMorph: unMorph ].
	unPanel changed.
	visibles := unasLineas asOrderedCollection.
	visibles size > unMaximo ifTrue: [
		visibles := (visibles first: unMaximo - 1) asOrderedCollection.
		visibles add: '... (hay mas lineas; refine la consulta)' ].
		visibles doWithIndex: [ :texto :indice |
		| linea |
		linea := StringMorph contents: (self recortar: texto a: unAncho).
		linea color: (Color r: 0.9 g: 0.92 b: 0.96).
		linea position: unPanel position + (10 @ (unY + ((indice - 1) * 17))).
		unPanel addMorph: linea ].
		unPanel changed
]

{ #category : 'vista' }
VentanaVeterinaria >> mostrar: unTitulo lineas: unasLineas [

	panelResultados submorphs last contents: unTitulo.
	self llenarPanel: panelResultados con: unasLineas desde: 30 maximo: 15 ancho: 88
]

{ #category : 'vista' }
VentanaVeterinaria >> nombresMascotasDe: unCliente [
	| nombres |
	nombres := unCliente getColMascotas collect: [ :unaMascota | unaMascota getNombre asString ].
	^ nombres isEmpty
		ifTrue: [ '-' ]
		ifFalse: [ nombres inject: '' into: [ :texto :nombre | texto isEmpty ifTrue: [ nombre ] ifFalse: [ texto, ', ', nombre ] ] ]
]

{ #category : 'dialogos' }
VentanaVeterinaria >> parsearFecha: unTexto [
	| partes |
	partes := unTexto substrings: '/'.
	partes size = 3 ifFalse: [ ^ nil ].
	^ [ Date newDay: partes first asInteger month: (partes at: 2) asInteger year: (partes at: 3) asInteger ] on: Error do: [ :error | nil ]
]

{ #category : 'dialogos' }
VentanaVeterinaria >> pedir: unaPregunta [
	^ self pedir: unaPregunta inicial: ''
]

{ #category : 'dialogos' }
VentanaVeterinaria >> pedir: unaPregunta inicial: unaRespuesta [

	| respuesta |
	respuesta := UIManager default request: unaPregunta initialAnswer: unaRespuesta.
	respuesta ifNil: [ ^ nil ].
	respuesta := respuesta asString trimBoth.
	^ respuesta isEmpty ifTrue: [ nil ] ifFalse: [ respuesta ]
]

{ #category : 'dialogos' }
VentanaVeterinaria >> pedirFecha: unaPregunta [

	| texto fecha |
	texto := self pedir: unaPregunta, ' (dd/mm/aaaa)' inicial: (clinica textoFecha: Date today).
	texto ifNil: [ ^ nil ].
	fecha := self parsearFecha: texto.
	fecha ifNil: [ self avisar: 'Fecha invalida. Use el formato dd/mm/aaaa.' ].
	^ fecha
]

{ #category : 'dialogos' }
VentanaVeterinaria >> pedirHora: unaPregunta [

	| texto partes hora |
	texto := self pedir: unaPregunta, ' (hh:mm)' inicial: '10:00'.
	texto ifNil: [ ^ nil ].
	partes := texto substrings: ':'.
	hora := partes size = 2
		ifTrue: [ [ Time hour: partes first asInteger minute: (partes at: 2) asInteger second: 0 ] on: Error do: [ :error | nil ] ]
		ifFalse: [ nil ].
	hora ifNil: [ self avisar: 'Hora invalida. Use el formato hh:mm.' ].
	^ hora
]

{ #category : 'dialogos' }
VentanaVeterinaria >> pedirNumero: unaPregunta [

	| texto numero |
	texto := self pedir: unaPregunta.
	texto ifNil: [ ^ nil ].
	numero := texto asNumber.
	(numero isNil or: [ numero <= 0 ]) ifTrue: [ self avisar: 'Ingrese un numero mayor a cero.'. ^ nil ].
	^ numero
]

{ #category : 'vista' }
VentanaVeterinaria >> recortar: unTexto a: unLargo [
	| texto |
	texto := unTexto asString.
	^ texto size > unLargo
		ifTrue: [ (texto copyFrom: 1 to: unLargo - 3), '...' ]
		ifFalse: [ texto ]
]

{ #category : 'vista' }
VentanaVeterinaria >> refrescar [

	| lineas |
	etiquetaMascotas contents: 'Mascotas registradas: ', clinica cantidadMascotas printString.
	lineas := OrderedCollection new.
	clinica getColClientes do: [ :unCliente |
		lineas add: unCliente getApellido asString, ', ', unCliente getNombre asString, ' (', unCliente getNroDocumento asString, ')'.
		lineas add: '     Mascotas: ', (self nombresMascotasDe: unCliente) ].
	lineas isEmpty ifTrue: [ lineas add: '(sin clientes: use Inicializar)' ].
	self llenarPanel: panelClientes con: lineas desde: 30 maximo: 24 ancho: 38
]

{ #category : 'formato' }
VentanaVeterinaria >> textoFactura: unaFactura [
	^ 'Dx ', unaFactura getDiagnostico getId asString, ' - ', unaFactura getDiagnostico getMascota getNombre asString, ' - total ',
		(self textoMonto: unaFactura getMontoTotal), ' - pagado ', (self textoMonto: unaFactura obtenerPago), ' - saldo ',
		(self textoMonto: unaFactura getMontoTotal - unaFactura obtenerPago)
]

{ #category : 'formato' }
VentanaVeterinaria >> textoHora: unaHora [
	^ (unaHora hour24 printPaddedWith: $0 to: 2), ':', (unaHora minute printPaddedWith: $0 to: 2)
]

{ #category : 'formato' }
VentanaVeterinaria >> textoMonto: unMonto [
	^ '$', unMonto rounded printString
]

{ #category : 'formato' }
VentanaVeterinaria >> textoTipoTratamiento: unTratamiento [
	^ (unTratamiento isKindOf: Quirurgico) ifTrue: [ 'Quirurgico' ] ifFalse: [ 'Farmacologico' ]
]

{ #category : 'formato' }
VentanaVeterinaria >> textoTratamiento: unTratamiento [
	^ (self textoTipoTratamiento: unTratamiento), ' - ', unTratamiento getMotivo asString, ' - ', (clinica textoFecha: unTratamiento getFecha), ' - ', unTratamiento getEstado asString
]

{ #category : 'formato' }
VentanaVeterinaria >> textoTurno: unTurno [
	^ (clinica textoFecha: unTurno getFecha), ' ', (self textoHora: unTurno getHora), ' | ',
		(unTurno esDeConsulta ifTrue: [ 'Consulta' ] ifFalse: [ 'Tratamiento' ]), ' | ',
		unTurno getCliente getApellido asString, ' / ', unTurno getMascota getNombre asString, ' | Dr/a. ',
		unTurno getMedico getApellido asString, ' | ', unTurno getEstado asString
]

{ #category : 'vista' }
VentanaVeterinaria >> update: unParametro [

	self refrescar
]
