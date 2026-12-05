"
Please describe the package using the class comment of the included manifest class. The manifest class also includes other additional metadata for the package. These meta data are used by other tools such as the SmalllintManifestChecker and the critics Browser
"
Class {
	#name : 'ManifestTPOPOO2026',
	#superclass : 'PackageManifest',
	#category : 'TPO_POO_2026-Manifest',
	#package : 'TPO_POO_2026',
	#tag : 'Manifest'
}

{ #category : 'code-critics' }
ManifestTPOPOO2026 class >> ruleCollectionProtocolRuleV1FalsePositive [

	<ignoreForCoverage>
	^ #(#(#(#RGMethodDefinition #(#Veterinaria #mascotasConVacunasVencidas #false)) #'2026-12-03T02:24:20.556-03:00') #(#(#RGMethodDefinition #(#Veterinaria #tratamientosRealizadosPor: #false)) #'2026-12-04T22:34:22.714-03:00') #(#(#RGMethodDefinition #(#Veterinaria #tratamientosPendientesDe: #false)) #'2026-12-04T22:36:40.205-03:00') #(#(#RGMethodDefinition #(#VentanaVeterinaria #accionFacturasPendientes #false)) #'2026-12-05T00:34:35.603-03:00') #(#(#RGMethodDefinition #(#VentanaVeterinaria #accionFaltantes #false)) #'2026-12-05T00:34:45.52-03:00') #(#(#RGMethodDefinition #(#VentanaVeterinaria #accionHistorialClinico #false)) #'2026-12-05T00:34:50.266-03:00') )
]
