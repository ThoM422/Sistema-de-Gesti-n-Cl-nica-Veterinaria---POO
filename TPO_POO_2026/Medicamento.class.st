Class {
	#name : 'Medicamento',
	#superclass : 'Object',
	#instVars : [
		'nomDroga',
		'precio',
		'ventaLibre',
		'stock'
	],
	#category : 'TPO_POO_2026',
	#package : 'TPO_POO_2026'
}

{ #category : 'initialize' }
Medicamento class >> crearMedicamentoCon:nombre precio:unPrecio ventaLibre:esLibre stock:unStock [
	|unMedicamento|
		unMedicamento := self new.
		unMedicamento inicializarMedicamentoCon:nombre  precio:unPrecio  ventaLibre:esLibre  stock: unStock.
	^unMedicamento.
]

{ #category : 'operations' }
Medicamento >> actualizarStock:unaDosis [
	stock := stock - unaDosis.
]

{ #category : 'accessing' }
Medicamento >> getNomDroga [

	^ nomDroga
]

{ #category : 'accessing' }
Medicamento >> getPrecio [

	^ precio
]

{ #category : 'accessing' }
Medicamento >> getStock [

	^ stock
]

{ #category : 'accessing' }
Medicamento >> getVentaLibre [

	^ ventaLibre
]

{ #category : 'initialize' }
Medicamento >> inicializarMedicamentoCon:unNombre precio:unPrecio ventaLibre:esLibre stock:unStock [
	nomDroga := unNombre.
	precio := unPrecio.
	ventaLibre := esLibre.
	stock := unStock.
]

{ #category : 'accessing' }
Medicamento >> nomDroga: anObject [

	nomDroga := anObject
]

{ #category : 'accessing' }
Medicamento >> precio: anObject [

	precio := anObject
]

{ #category : 'accessing' }
Medicamento >> stock: anObject [

	stock := anObject
]

{ #category : 'accessing' }
Medicamento >> ventaLibre: anObject [

	ventaLibre := anObject
]

{ #category : 'operations' }
Medicamento >> verificarStock [
	|verif|
		verif := false.
		(stock>1) ifTrue:[verif := true].
	^verif.
]
