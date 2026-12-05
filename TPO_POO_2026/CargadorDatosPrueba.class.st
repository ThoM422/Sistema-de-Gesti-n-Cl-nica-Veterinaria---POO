"
CargadorDatosPrueba (CLASE NUEVA para la GUI): carga en una Veterinaria los mismos datos de prueba
del playground, pero ya corregidos para que el sistema los acepte (ver comentarios DIFERENCIA).
Uso:  CargadorDatosPrueba cargarEn: unaVeterinaria
"
Class {
	#name : 'CargadorDatosPrueba',
	#superclass : 'Object',
	#instVars : [
		'med1',
		'med2',
		'med3',
		'med4',
		'v1',
		'v2',
		'mat1',
		'mat2',
		'c1',
		'c2',
		'c3',
		'vacuna1',
		'vacuna2',
		'vacuna3',
		'm1_1',
		'm2_1',
		'm2_2',
		'm3_1',
		'ap1',
		'ap2',
		'ap3',
		'ap4',
		'ap5',
		'ap6',
		'tratFarma1',
		'tratFarma2',
		'tratFarma3',
		'tratFarma4',
		'tratFarma5',
		'tratFarma6',
		'tratQuir1',
		'tratQuir2',
		'tratQuir3',
		'diag1',
		'diag2_1',
		'diag2_2',
		'diag2_2_B',
		'diag3',
		'diag3_B',
		'factura1',
		'factura2',
		'pago1',
		'pago2',
		'turno1',
		'turno2',
		'turno3',
		'turno4',
		'turno5',
		'notas',
		'hoy',
		'clinica'
	],
	#category : 'TPO_POO_2026',
	#package : 'TPO_POO_2026'
}

{ #category : 'inicializacion' }
CargadorDatosPrueba class >> inicializarTablas [
	"Carga las variables de clase (tablas) que necesitan Tratamiento, Farmacologico, Pago y Quirurgico.
	Es seguro llamarlo varias veces."
	(Tratamiento respondsTo: #iniciar) ifTrue: [ Tratamiento iniciar ].
	(Farmacologico respondsTo: #initialize) ifTrue: [ Farmacologico initialize ].
	(Pago respondsTo: #TablaConRecargo) ifTrue: [ Pago TablaConRecargo ].
	(Quirurgico respondsTo: #TablaAnestesia) ifTrue: [ Quirurgico TablaAnestesia ].
	(Quirurgico respondsTo: #TablaRiesgo) ifTrue: [ Quirurgico TablaRiesgo ]
]

{ #category : 'inicializacion' }
CargadorDatosPrueba class >> cargarEn: unaClinica [
	"Carga los datos de prueba en la clinica. Devuelve una coleccion de notas (textos) con lo que se rechazo."
	^ self new cargarEn: unaClinica
]

{ #category : 'inicializacion' }
CargadorDatosPrueba >> cargarEn: unaClinica [
	clinica := unaClinica.
	self class inicializarTablas.
	notas := OrderedCollection new.
	hoy := Date today.
	self cargarMedicamentos.
	self cargarVeterinarios.
	self cargarClientes.
	self cargarVacunas.
	self cargarMascotas.
	self cargarAplicaciones.
	self cargarTratamientos.
	self cargarDiagnosticos.
	self cargarFacturas.
	self cargarTurnos.
	clinica notificarCambio.
	^ notas
]

{ #category : 'carga' }
CargadorDatosPrueba >> cargarMedicamentos [
	"--- Medicamentos ---"
	med1 := Medicamento crearMedicamentoCon: 'Amoxicilina' precio: 3000 ventaLibre: true stock: 50.
	med2 := Medicamento crearMedicamentoCon: 'Ibuprofeno' precio: 2000 ventaLibre: true stock: 100.
	med3 := Medicamento crearMedicamentoCon: 'Meloxicam' precio: 4500 ventaLibre: false stock: 50.
	med4 := Medicamento crearMedicamentoCon: 'Simparica' precio: 8500 ventaLibre: true stock: 0.
	clinica agregarMedicamentos: med1.
	clinica agregarMedicamentos: med2.
	clinica agregarMedicamentos: med3.
	clinica agregarMedicamentos: med4.
]

{ #category : 'carga' }
CargadorDatosPrueba >> cargarVeterinarios [
	"--- Veterinarios ---"
	v1 := Medico crearConDocumento: '22.147.996' yNombre: 'Juan' yApellido: 'Gonzalez' yDomicilio: 'Mitre 852' yFechaNac: '22/08/1973' yCuil: '20-22147996-4'.
	v2 := Medico crearConDocumento: '24.150.196' yNombre: 'Oscar' yApellido: 'Gutierrez' yDomicilio: 'Tucuman 955' yFechaNac: '17/11/1979' yCuil: '20-24150196-4'.
	mat1 := Matricula crearConNro: 'MP-101' yColegio: 'Sarmiento' yFechaInscr: '20/05/1990' yVigencia: '2028' yTipo: 'Nacional'.
	mat2 := Matricula crearConNro: 'MP-322' yColegio: 'Sarmiento' yFechaInscr: '21/10/2000' yVigencia: '2028' yTipo: 'Nacional'.
	v1 agregarMatricula: mat1.
	v2 agregarMatricula: mat2.
	clinica agregarMedico: v1.
	clinica agregarMedico: v2.
]

{ #category : 'carga' }
CargadorDatosPrueba >> cargarClientes [
	"--- Clientes ---"
	c1 := Cliente crearConDocumento: '40.958.663' yNombre: 'Nicolas' yApellido: 'Peña' yDomicilio: 'Av. Roca 110' yTelContacto: '2984654477' yCorreo: 'nicolaspena@gmail.com'.
	c2 := Cliente crearConDocumento: '35.951.673' yNombre: 'Ricardo' yApellido: 'Gonzalez' yDomicilio: 'Mitre 777' yTelContacto: '2984157477' yCorreo: 'ricardoG@gmail.com'.
	c3 := Cliente crearConDocumento: '25.358.663' yNombre: 'Gustavo' yApellido: 'Ramirez' yDomicilio: 'Anibal Troilo 55' yTelContacto: '298436677' yCorreo: 'Gustavo11@gmail.com'.
]

{ #category : 'carga' }
CargadorDatosPrueba >> cargarVacunas [
	"--- Vacunas ---
	DIFERENCIA con el playground: yMesesVig: recibe una cantidad de MESES (numero), no una fecha."
	vacuna1 := Vacuna crearConNombre: 'Antirrabica' yLaboratorio: 'Laboratorio 32' yEspDestino: 'Perro' yMesesVig: 12.
	vacuna2 := Vacuna crearConNombre: 'Parvovirosis' yLaboratorio: 'Laboratorio 33' yEspDestino: 'Perro' yMesesVig: 12.
	vacuna3 := Vacuna crearConNombre: 'Sextuple' yLaboratorio: 'Zoetis' yEspDestino: 'Perro' yMesesVig: 12.
]

{ #category : 'carga' }
CargadorDatosPrueba >> cargarMascotas [
	"--- Mascotas ---
	DIFERENCIA: se crean con coleccion de aplicaciones vacia; las aplicaciones se agregan despues con registrarAplicacion:"
	m1_1 := Mascota crearConId: '1.1' yNombre: 'Fito' yEspecie: 'Perro' yRaza: 'Caniche' yFechaNac: '03/05/2020' yPeso: '18kg' yColAplicaciones: OrderedCollection new.
	m2_1 := Mascota crearConId: '2.1' yNombre: 'Oscar' yEspecie: 'Perro' yRaza: 'Labrador' yFechaNac: '04/06/2021' yPeso: '45kg' yColAplicaciones: OrderedCollection new.
	m2_2 := Mascota crearConId: '2.2' yNombre: 'Tito' yEspecie: 'Perro' yRaza: 'Pitbull' yFechaNac: '05/11/2020' yPeso: '44kg' yColAplicaciones: OrderedCollection new.
	m3_1 := Mascota crearConId: '3.1' yNombre: 'Tom' yEspecie: 'Perro' yRaza: 'Golden Retriever' yFechaNac: '11/10/2018' yPeso: '35kg' yColAplicaciones: OrderedCollection new.
	c1 agregarMascota: m1_1.
	c2 agregarMascota: m2_1.
	c2 agregarMascota: m2_2.
	c3 agregarMascota: m3_1.
	clinica agregarCliente: c1.
	clinica agregarCliente: c2.
	clinica agregarCliente: c3.
]

{ #category : 'carga' }
CargadorDatosPrueba >> cargarAplicaciones [
	"--- Aplicaciones de vacunas ---"
	ap1 := Aplicacion crearConVacuna: vacuna1 yMascota: m2_1 yFecha: (Date newDay: 5 month: 6 year: 2026) yMedico: v1.
	ap2 := Aplicacion crearConVacuna: vacuna1 yMascota: m2_2 yFecha: (Date newDay: 7 month: 8 year: 2026) yMedico: v2.
	ap3 := Aplicacion crearConVacuna: vacuna2 yMascota: m2_2 yFecha: (Date newDay: 4 month: 9 year: 2024) yMedico: v2.
	ap4 := Aplicacion crearConVacuna: vacuna1 yMascota: m3_1 yFecha: (Date newDay: 5 month: 6 year: 2026) yMedico: v1.
	ap5 := Aplicacion crearConVacuna: vacuna2 yMascota: m3_1 yFecha: (Date newDay: 5 month: 6 year: 2026) yMedico: v1.
	ap6 := Aplicacion crearConVacuna: vacuna3 yMascota: m3_1 yFecha: (Date newDay: 5 month: 6 year: 2026) yMedico: v1.
	clinica registrarAplicacion: ap1.
	clinica registrarAplicacion: ap2.
	clinica registrarAplicacion: ap3.
	clinica registrarAplicacion: ap4.
	clinica registrarAplicacion: ap5.
	clinica registrarAplicacion: ap6.
]

{ #category : 'carga' }
CargadorDatosPrueba >> cargarTratamientos [
	"--- Tratamientos ---
	DIFERENCIA: estado 'pendiente' (asi lo espera Tratamiento>>verificarTratamiento).
	DIFERENCIA: tratFarma3 pasa al lunes 19/10 (el 18/10 es domingo y Meloxicam no es de venta libre).
	DIFERENCIA: tratQuir3 usa anestesia General (riesgo 2 exige General)."
	tratFarma1 := Farmacologico crearCon: (Date newDay: 5 month: 10 year: 2026) yMotivo: 'Infeccion respiratoria' yEstado: 'pendiente' yDosis: 1 yFrecuencia: 'Cada 12 hs' yMedicamento: med1.
	tratFarma2 := Farmacologico crearCon: (Date newDay: 12 month: 10 year: 2026) yMotivo: 'Fiebre y dolor agudo' yEstado: 'pendiente' yDosis: 2 yFrecuencia: 'Cada 8 hs' yMedicamento: med2.
	tratFarma3 := Farmacologico crearCon: (Date newDay: 19 month: 10 year: 2026) yMotivo: 'Inflamacion articular' yEstado: 'pendiente' yDosis: 1 yFrecuencia: 'Cada 24 hs' yMedicamento: med3.
	tratFarma4 := Farmacologico crearCon: (Date newDay: 20 month: 10 year: 2026) yMotivo: 'Desparasitacion externa' yEstado: 'pendiente' yDosis: 1 yFrecuencia: 'Unica dosis' yMedicamento: med4.
	tratFarma5 := Farmacologico crearCon: (Date newDay: 2 month: 11 year: 2026) yMotivo: 'Infeccion cutanea severa' yEstado: 'pendiente' yDosis: 2 yFrecuencia: 'Cada 12 hs' yMedicamento: med1.
	tratFarma6 := Farmacologico crearCon: (Date newDay: 5 month: 11 year: 2026) yMotivo: 'Dolor post-quirurgico' yEstado: 'pendiente' yDosis: 1 yFrecuencia: 'Cada 24 hs' yMedicamento: med3.
	tratQuir1 := Quirurgico crearCon: (Date newDay: 4 month: 9 year: 2026) yMotivo: 'Fractura' yEstado: 'pendiente' yNombre: 'Operacion' yNivel: '2' yAnestesia: 'General'.
	tratQuir2 := Quirurgico crearCon: (Date newDay: 6 month: 10 year: 2026) yMotivo: 'Fractura' yEstado: 'pendiente' yNombre: 'Operacion' yNivel: '1' yAnestesia: 'Local'.
	tratQuir3 := Quirurgico crearCon: (Date newDay: 4 month: 9 year: 2026) yMotivo: 'Fractura' yEstado: 'pendiente' yNombre: 'Operacion' yNivel: '2' yAnestesia: 'General'.
]

{ #category : 'carga' }
CargadorDatosPrueba >> cargarDiagnosticos [
	"--- Diagnosticos (DIFERENCIA: ahora tambien se registran en la clinica; el cliente 3 tiene dos) ---"
	diag1 := Diagnostico crearDiagnostico: 1 fecha: (Date newDay: 3 month: 9 year: 2026) descripcion: 'Fractura de pata' veterinario: v1 mascota: m1_1.
	diag2_1 := Diagnostico crearDiagnostico: 2 fecha: (Date newDay: 2 month: 10 year: 2026) descripcion: 'Cuadro respiratorio con fiebre' veterinario: v2 mascota: m2_1.
	diag2_2 := Diagnostico crearDiagnostico: 3 fecha: (Date newDay: 1 month: 10 year: 2026) descripcion: 'Inflamacion articular' veterinario: v2 mascota: m2_2.
	diag2_2_B := Diagnostico crearDiagnostico: 5 fecha: (Date newDay: 1 month: 10 year: 2026) descripcion: 'Fractura' veterinario: v2 mascota: m2_2.
	diag3 := Diagnostico crearDiagnostico: 4 fecha: (Date newDay: 22 month: 8 year: 2026) descripcion: 'Fractura e infeccion cutanea' veterinario: v1 mascota: m3_1.
	diag3_B := Diagnostico crearDiagnostico: 6 fecha: (Date newDay: 4 month: 11 year: 2026) descripcion: 'Dolor post-quirurgico' veterinario: v1 mascota: m3_1.
	clinica registrarDiagnostico: diag1.
	clinica registrarDiagnostico: diag2_1.
	clinica registrarDiagnostico: diag2_2.
	clinica registrarDiagnostico: diag2_2_B.
	clinica registrarDiagnostico: diag3.
	clinica registrarDiagnostico: diag3_B.

	self registrar: tratQuir1 en: diag1 nombre: 'tratQuir1'.
	self registrar: tratFarma1 en: diag2_1 nombre: 'tratFarma1'.
	self registrar: tratFarma2 en: diag2_1 nombre: 'tratFarma2'.
	self registrar: tratFarma3 en: diag2_2 nombre: 'tratFarma3'.
	self registrar: tratQuir2 en: diag2_2_B nombre: 'tratQuir2'.
	self registrar: tratQuir3 en: diag3 nombre: 'tratQuir3'.
	"tratFarma4 usa Simparica (stock 0): el sistema lo rechaza a proposito (caso de prueba de stock)."
	self registrar: tratFarma4 en: diag3 nombre: 'tratFarma4 (Simparica sin stock)'.
	self registrar: tratFarma5 en: diag3 nombre: 'tratFarma5'.
	self registrar: tratFarma6 en: diag3_B nombre: 'tratFarma6'.
]

{ #category : 'carga' }
CargadorDatosPrueba >> cargarFacturas [
	"--- Facturacion ---
	DIFERENCIA: las facturas se generan con generarFactura: (el monto lo calcula el sistema, no se escribe a mano).
	diag2_2_B (cirugia riesgo 1, anestesia local) queda pagada; diag2_2 queda con saldo pendiente."
	clinica generarFactura: diag2_2.
	clinica generarFactura: diag2_2_B.
	factura1 := clinica facturaDe: diag2_2.
	factura2 := clinica facturaDe: diag2_2_B.
	pago1 := Pago crearPagoCon: hoy monto: 5000 medioPago: 'Efectivo'.
	clinica registrarPago: pago1 enFactura: factura1.
	pago2 := Pago crearPagoCon: hoy monto: factura2 getMontoTotal medioPago: 'Efectivo'.
	clinica registrarPago: pago2 enFactura: factura2.
]

{ #category : 'carga' }
CargadorDatosPrueba >> cargarTurnos [
	"--- Turnos ---
	DIFERENCIA: estados con formato Capitalizado ('Cancelado', 'Confirmado', 'Atendido') como usa el modelo.
	turno2 se mueve al 06/10/2026 (martes) para coincidir con la fecha de su tratamiento."
	turno1 := TurnoConsulta crearConFecha: (Date newDay: 15 month: 8 year: 2026) yHora: (Time hour: 16 minute: 30 second: 0) yEstado: 'Cancelado' yMotivo: 'Consulta' yCliente: c1 yMascota: m1_1 yMedico: v1.
	turno2 := TurnoTratamiento crearConFecha: (Date newDay: 6 month: 10 year: 2026) yHora: (Time hour: 17 minute: 30 second: 0) yEstado: 'Confirmado' yMotivo: 'Tratamiento' yCliente: c2 yMascota: m2_2 yMedico: v2 yTratamiento: tratQuir2.
	turno3 := TurnoConsulta crearConFecha: (Date newDay: 10 month: 10 year: 2026) yHora: (Time hour: 17 minute: 30 second: 0) yEstado: 'Atendido' yMotivo: 'Consulta' yCliente: c3 yMascota: m3_1 yMedico: v2.
	"Dos turnos futuros (para probar cancelar y registrar atencion)"
	turno4 := TurnoConsulta crearConFecha: (Date newDay: 15 month: 12 year: 2026) yHora: (Time hour: 10 minute: 0 second: 0) yEstado: 'Confirmado' yMotivo: 'Control' yCliente: c1 yMascota: m1_1 yMedico: v1.
	turno5 := TurnoConsulta crearConFecha: (Date newDay: 16 month: 12 year: 2026) yHora: (Time hour: 9 minute: 30 second: 0) yEstado: 'Confirmado' yMotivo: 'Vacunacion' yCliente: c2 yMascota: m2_1 yMedico: v1.
	#( 1 2 3 4 5 ) with: { turno1. turno2. turno3. turno4. turno5 } do: [ :numero :unTurno |
		(clinica agendarTurno: unTurno) ifFalse: [ notas add: 'No se agendo el turno de prueba ', numero printString, '.' ] ].
]

{ #category : 'carga' }
CargadorDatosPrueba >> registrar: unTratamiento en: unDiagnostico nombre: unNombre [
	"Registra el tratamiento y, si el modelo lo rechaza, deja una nota."
	(unDiagnostico registrarTratamiento: unTratamiento)
		ifFalse: [ notas add: 'No se registro ', unNombre, ' (el modelo lo rechazo: no cumple las reglas).' ]
]
