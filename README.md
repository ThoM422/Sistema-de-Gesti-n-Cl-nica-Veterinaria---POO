# 🐾 Sistema de Gestión de Clínica Veterinaria — Pharo 13 (Smalltalk)

![Pharo](https://img.shields.io/badge/Pharo-13-3297D3?style=flat-square&logo=smalltalk&logoColor=white)
![Paradigma](https://img.shields.io/badge/Paradigma-POO%20%7C%20Morphic-2EA44F?style=flat-square)
![QA](https://img.shields.io/badge/QA-Pruebas%20Funcionales%20%26%20Exploratorias-F59E0B?style=flat-square)
![Estado](https://img.shields.io/badge/Estado-Completado-success?style=flat-square)

Aplicación de escritorio desarrollada en **Pharo 13** para la gestión integral de una clínica veterinaria, aplicando principios de **Programación Orientada a Objetos**, desacoplamiento mediante el patrón **Observer**, interfaz gráfica nativa en **Morphic** y un proceso formal de **Aseguramiento de Calidad (QA)**.

---

## 📋 Tabla de contenidos

- [Características principales](#-características-principales)
- [Arquitectura y diseño OO](#-arquitectura-y-diseño-oo)
- [Modelo de clases](#-modelo-de-clases)
- [Cómo ejecutar el proyecto en Pharo 13](#-cómo-ejecutar-el-proyecto-en-pharo-13)
- [Aseguramiento de Calidad (QA & Testing)](#-aseguramiento-de-calidad-qa--testing)
- [Estructura del repositorio](#-estructura-del-repositorio)
- [Autor](#-autor)

---

## 🚀 Características principales

### 1. Gestión de Pacientes y Profesionales (`Registro`)
* **Clientes y Mascotas:** Alta manual con validación de documento único (DNI), control de formatos de fecha (`dd/mm/aaaa`) y validación de peso positivo (`> 0`).
* **Veterinarios:** Registro manual de profesionales con datos personales, CUIL y matrículas habilitantes.
* **Diagnósticos y Tratamientos:** Creación de diagnósticos correlativos (`Dx`) asociados a un paciente y un veterinario, con asignación polimórfica de tratamientos:
  * **Quirúrgicos:** Validación automática de días hábiles (lunes a viernes) y compatibilidad entre nivel de riesgo (`1` o `2`) y tipo de anestesia (`Local`, `Regional`, `General`).
  * **Farmacológicos:** Control de stock disponible en tiempo real con descuento automático al asignar, y restricción de medicamentos bajo receta exclusivamente a días hábiles.

### 2. Facturación y Caja (`Facturación`)
* **Emisión controlada:** Generación de una única factura por diagnóstico con tratamientos asignados.
* **Pagos parciales y totales:** Soporte para múltiples abonos sobre una misma factura y cálculo automático de recargos según el medio de pago seleccionado (`Efectivo`, `Tarjeta de débito`, `Tarjeta de crédito`, `Transferencia`, `Billetera virtual`).
* **Reportes financieros:** Consulta de facturas pendientes por cliente y cálculo de recaudación total (incluyendo recargos aplicados) dentro de un rango de fechas.

### 3. Consultas Clínicas y Stock (`Consultas`)
* **Historial clínico integrado:** Visualización unificada de diagnósticos, tratamientos realizados/pendientes y libreta sanitaria de vacunas con detección automática de estado (`vigente` o `VENCIDA`).
* **Seguimiento operativo:** Listado de tratamientos realizados por cada veterinario, reporte de medicamentos sin stock (`stock = 0`) y alerta de mascotas con vacunas vencidas.

### 4. Agenda y Gestión de Turnos (`Turnos`)
* **Turnos de Consulta y Tratamiento:** Reserva validando disponibilidad horaria del profesional (sin superposición de fecha y hora) y existencia de tratamientos pendientes cuando corresponde.
* **Control de asistencia y penalizaciones:** Registro de atención (`Atendido`), cancelación (`Cancelado`) y contabilización de inasistencias (`Ausente`), aplicando un bloqueo automático de **1 mes** para nuevos turnos al alcanzar **4 ausencias** en consulta.
* **Consultas de agenda:** Listado cronológico de turnos por fecha, historial completo por cliente y filtro de turnos cancelados.

---

## 🏛️ Arquitectura y diseño OO

* **Separación Modelo – Vista (Patrón Observer):**
  * `Veterinaria` actúa como sujeto observable (`changed:` / `notificarCambio`).
  * `VentanaVeterinaria` (`BorderedMorph`) se suscribe como dependiente (`addDependent:` / `update:`), refrescando en vivo el panel lateral de clientes y el contador global de mascotas sin acoplar reglas de negocio a la capa visual.
* **Herencia y Polimorfismo:**
  * Jerarquía `Persona` (`Cliente`, `Medico`) para compartir identidad y datos de contacto.
  * Jerarquía `Tratamiento` (`Quirurgico`, `Farmacologico`) para delegar el cálculo de costos y la validación de reglas clínicas (`esValido`, `calcularValor`).
  * Jerarquía `Turno` (`TurnoConsulta`, `TurnoTratamiento`) para encapsular comportamiento específico según el motivo de atención.
* **Resiliencia de Interfaz (Morphic):**
  * Protección contra colecciones vacías antes de inicializar el sistema, validación de entradas en diálogos modales (`UIManager`) y manejo seguro de cancelaciones (`nil` / tecla `Esc`).

---

## 📦 Modelo de clases

| Capa | Clases principales | Responsabilidad |
| :--- | :--- | :--- |
| **Núcleo y Carga** | `Veterinaria`, `CargadorDatosPrueba` | Coordinación del dominio, reglas de negocio, notificaciones Observer e inicialización de escenario de prueba. |
| **Actores** | `Persona`, `Cliente`, `Medico`, `Matricula` | Representación de dueños, profesionales y sus credenciales habilitantes. |
| **Clínica** | `Mascota`, `Diagnostico`, `Vacuna`, `Aplicacion`, `Medicamento` | Historia clínica, control de inmunizaciones e inventario farmacéutico. |
| **Tratamientos** | `Tratamiento`, `Quirurgico`, `Farmacologico` | Lógica polimórfica de validación médica, stock y cálculo de aranceles. |
| **Agenda** | `Turno`, `TurnoConsulta`, `TurnoTratamiento` | Gestión de disponibilidad, estados de atención y reglas de penalización. |
| **Facturación** | `Factura`, `Pago` | Control de saldos, estados de pago (`Pendiente` / `Pagado`) y recargos financieros. |
| **Interfaz Gráfica** | `VentanaVeterinaria`, `BotonAccionVet` | Ventana principal en Morphic, paneles dinámicos y componentes de acción. |

---

## ▶️ Cómo ejecutar el proyecto en Pharo 13

1. Abrir **Pharo 13** e ir al menú superior **Browse → Iceberg**.
2. Hacer clic en **Clone repository**, pegar la URL de este repositorio y confirmar:
   ```text
   [https://github.com/ThoM422/Sistema-de-Gesti-n-Cl-nica-Veterinaria---POO.git](https://github.com/ThoM422/Sistema-de-Gesti-n-Cl-nica-Veterinaria---POO.git)
   ```
3. En la ventana del repositorio dentro de Iceberg, hacer clic derecho sobre el paquete **`TPO_POO_2026`** y seleccionar **Load**.
4. Abrir un **Playground** (`Ctrl + O`, `Ctrl + W`) y evaluar la siguiente expresión:
   ```smalltalk
   VentanaVeterinaria abrir.
   ```
5. Dentro de la ventana, presionar **Inicializar con datos de prueba** para cargar clientes, mascotas, veterinarios, medicamentos, vacunas, facturas y turnos de ejemplo, o bien operar el sistema desde cero mediante el panel **Registro**.

---

## 🧪 Aseguramiento de Calidad (QA & Testing)

El sistema fue sometido a un plan de pruebas funcionales y exploratorias estructurado bajo los lineamientos de *Introducción a las Pruebas de Sistemas de Información* (Federico Toledo):

* **Técnicas de caja negra aplicadas:**
  * *Partición de equivalencia:* Entradas válidas, vacías, mal formateadas y cancelación de diálogos (`nil`) en formularios modales.
  * *Análisis de valores límite:* Prueba de frontera exacta en stock de medicamentos (`dosis = stock` vs. `dosis = stock + 1`), umbral de penalización de turnos (`3` ausencias permitidas vs. `4` ausencias bloqueadas) y rangos de fechas (`desde = hasta` vs. rango invertido).
  * *Tablas de decisión:* Combinaciones de día hábil/fin de semana, nivel de riesgo quirúrgico y tipo de anestesia.
* **Trazabilidad y resolución de defectos:**
  * **DEF-01 (Facturación):** Durante la ejecución del caso de prueba de pago total con recargo, se detectó que `Factura >> obtenerPago` acumulaba el monto con recargo financiero (`obtenerMontoPago`) como amortización de deuda base, provocando saldos negativos. Se corrigió desacoplando el capital amortizado (`getMonto`) del ingreso total con recargo utilizado en `recaudacionEntre:y:`.

---

## 📁 Estructura del repositorio

```text
├── TPO_POO_2026/           # Código fuente en formato Tonel (Modelo, Datos de Prueba e Interfaz Morphic)
├── .project                # Metadatos de proyecto para carga directa desde Pharo Iceberg
├── .properties             # Configuración de formato Tonel
├── docs/                   # Diagrama de clases del dominio y diagramas de secuencia.
└── README.md               # Documentación principal del proyecto
```

---

## 👤 Autor

**Thomas Agustín Sanchez Ortiz** — [@ThoM422](https://github.com/ThoM422)  
Estudiante de Licenciatura en Sistemas de Información — Universidad Nacional del Comahue (UNCo)
