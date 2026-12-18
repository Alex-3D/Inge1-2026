!classDefinition: #BicicletaCompartida category: #'2026-2C-Recuperatorio'!
Object subclass: #BicicletaCompartida
	instanceVariableNames: 'tipo'
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-Recuperatorio'!

!BicicletaCompartida methodsFor: 'accessing' stamp: 'Alejandro Pontalti 4/Dec/2026, 11:26:24 pm (UTC)'!
modeloACobrar: sistemaDeBicicletasCompartidas conTarjeta: unaTarjeta
	
	tipo modeloACobrar: sistemaDeBicicletasCompartidas conTarjeta: unaTarjeta.! !


!BicicletaCompartida methodsFor: 'initialize' stamp: 'Alejandro Pontalti 4/Dec/2026, 11:53:40 pm (UTC)'!
initializeTipoElectrica
	
	tipo := BicicletaElectrica new.! !

!BicicletaCompartida methodsFor: 'initialize' stamp: 'Alejandro Pontalti 4/Dec/2026, 10:59:45 pm (UTC)'!
initializeTipoMecanica
	
	tipo := BicicletaMecanica new.! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'BicicletaCompartida class' category: #'2026-2C-Recuperatorio'!
BicicletaCompartida class
	instanceVariableNames: ''!

!BicicletaCompartida class methodsFor: 'instance creation' stamp: 'Alejandro Pontalti 4/Dec/2026, 11:52:58 pm (UTC)'!
tipoElectrica
	
	^self new initializeTipoElectrica! !

!BicicletaCompartida class methodsFor: 'instance creation' stamp: 'Alejandro Pontalti 4/Dec/2026, 10:57:27 pm (UTC)'!
tipoMecanica
	
	^self new initializeTipoMecanica! !


!classDefinition: #BicicletaElectrica category: #'2026-2C-Recuperatorio'!
BicicletaCompartida subclass: #BicicletaElectrica
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-Recuperatorio'!

!BicicletaElectrica methodsFor: 'cobro' stamp: 'Alejandro Pontalti 4/Dec/2026, 11:55:04 pm (UTC)'!
modeloACobrar: sistemaDeBicicletasCompartidas conTarjeta: unaTarjeta 
	
	sistemaDeBicicletasCompartidas cobrarBicicletaElectricaConTarjeta: unaTarjeta.! !


!classDefinition: #BicicletaMecanica category: #'2026-2C-Recuperatorio'!
BicicletaCompartida subclass: #BicicletaMecanica
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-Recuperatorio'!

!BicicletaMecanica methodsFor: 'accessing' stamp: 'Alejandro Pontalti 4/Dec/2026, 11:27:12 pm (UTC)'!
modeloACobrar: sistemaDeBicicletasCompartidas conTarjeta: unaTarjeta
	
	sistemaDeBicicletasCompartidas cobrarBicicletaMecanicaConTarjeta: unaTarjeta.! !


!classDefinition: #BicicletasCompartidas category: #'2026-2C-Recuperatorio'!
Object subclass: #BicicletasCompartidas
	instanceVariableNames: 'reloj registroViajeTarjetas'
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-Recuperatorio'!

!BicicletasCompartidas methodsFor: 'initialize' stamp: 'Alejandro Pontalti 4/Dec/2026, 11:08:13 pm (UTC)'!
initialize

	registroViajeTarjetas := Dictionary new.! !

!BicicletasCompartidas methodsFor: 'initialize' stamp: 'Alejandro Pontalti 4/Dec/2026, 9:57:03 pm (UTC)'!
initializeConEstaciones: estacionesIniciales 

	estaciones := estacionesIniciales.! !

!BicicletasCompartidas methodsFor: 'initialize' stamp: 'Alejandro Pontalti 4/Dec/2026, 11:00:49 pm (UTC)'!
initializeConUnReloj: unReloj 
	
	reloj := unReloj.! !


!BicicletasCompartidas methodsFor: 'retirar' stamp: 'Alejandro Pontalti 5/Dec/2026, 12:03:04 am (UTC)'!
retirarBici: unaBici usandoTarjeta: unaTarjeta enEstacion: unaEstacion 
	
	unaTarjeta tomarViaje.
	unaEstacion retirarBici: unaBici usandoTarjeta: unaTarjeta.
	registroViajeTarjetas at: unaTarjeta put: reloj horaActual.! !


!BicicletasCompartidas methodsFor: 'cobro' stamp: 'Alejandro Pontalti 5/Dec/2026, 12:01:23 am (UTC)'!
cobrarBicicletaElectricaConTarjeta: unaTarjeta 
	
	| tiempoTranscurrido |
	
	tiempoTranscurrido := self calcularTiempoTrascurridoConTarjeta: unaTarjeta.
	unaTarjeta cobrarBicicletaElectricaConTimepoTranscurrido: tiempoTranscurrido.! !

!BicicletasCompartidas methodsFor: 'cobro' stamp: 'Alejandro Pontalti 5/Dec/2026, 12:01:43 am (UTC)'!
cobrarBicicletaMecanicaConTarjeta: unaTarjeta

	| tiempoTranscurrido |
	
	tiempoTranscurrido := self calcularTiempoTrascurridoConTarjeta: unaTarjeta.
	unaTarjeta cobrarBicicletaMecanciaConTimepoTranscurrido: tiempoTranscurrido.! !


!BicicletasCompartidas methodsFor: 'private' stamp: 'Alejandro Pontalti 5/Dec/2026, 12:58:12 am (UTC)'!
calcularTiempoTrascurridoConTarjeta: unaTarjeta

	| tiempoDeInicio tiempoTranscurrido |
	
	tiempoDeInicio := (registroViajeTarjetas at: unaTarjeta).
	tiempoDeInicio := tiempoDeInicio minutes + ((tiempoDeInicio hours amount )* 60)*minute.
	tiempoTranscurrido := reloj horaActual.
	tiempoTranscurrido := tiempoTranscurrido minutes + (((tiempoTranscurrido hours) amount )* 60).
	tiempoTranscurrido := tiempoTranscurrido - tiempoDeInicio.
	
	^tiempoTranscurrido.! !


!BicicletasCompartidas methodsFor: 'devolucion' stamp: 'Alejandro Pontalti 5/Dec/2026, 12:02:39 am (UTC)'!
devolverBici: unaBici usandoTarjeta: unaTarjeta enEstacion: unaEstacion 
	
	unaTarjeta terminarViaje.
	unaEstacion devolverBici: unaBici usandoTarjeta: unaTarjeta.
	unaBici modeloACobrar: self conTarjeta: unaTarjeta.! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'BicicletasCompartidas class' category: #'2026-2C-Recuperatorio'!
BicicletasCompartidas class
	instanceVariableNames: ''!

!BicicletasCompartidas class methodsFor: 'instance creation' stamp: 'Alejandro Pontalti 4/Dec/2026, 11:00:28 pm (UTC)'!
conUnReloj: unReloj 
	
	^self new initializeConUnReloj: unReloj ! !


!classDefinition: #EstacionBicisCompartidas category: #'2026-2C-Recuperatorio'!
Object subclass: #EstacionBicisCompartidas
	instanceVariableNames: 'cantidadDeAnclajesTotales bicicletasAncladas'
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-Recuperatorio'!

!EstacionBicisCompartidas methodsFor: 'initialize' stamp: 'Alejandro Pontalti 4/Dec/2026, 10:10:10 pm (UTC)'!
initializeConCantidadDeAnclajes: cantidadDeAnclajes yBicicletasAncladas: bicicletasAncladasIniciales 
	
	cantidadDeAnclajesTotales := cantidadDeAnclajes.
	bicicletasAncladas := bicicletasAncladasIniciales asOrderedCollection.! !


!EstacionBicisCompartidas methodsFor: 'retirar' stamp: 'Alejandro Pontalti 5/Dec/2026, 12:02:57 am (UTC)'!
retirarBici: unaBici usandoTarjeta: unaTarjeta 
	
	bicicletasAncladas := bicicletasAncladas reject: [:bici| bici = unaBici].! !


!EstacionBicisCompartidas methodsFor: 'accessing' stamp: 'Alejandro Pontalti 4/Dec/2026, 9:02:51 pm (UTC)'!
estaAnclada: unaBici 
	
	^bicicletasAncladas includes: unaBici.! !


!EstacionBicisCompartidas methodsFor: 'devolver' stamp: 'Alejandro Pontalti 5/Dec/2026, 12:02:19 am (UTC)'!
devolverBici: unaBici usandoTarjeta: unaTarjeta 
	
	bicicletasAncladas addLast: unaBici.! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'EstacionBicisCompartidas class' category: #'2026-2C-Recuperatorio'!
EstacionBicisCompartidas class
	instanceVariableNames: ''!

!EstacionBicisCompartidas class methodsFor: 'instance creation' stamp: 'Alejandro Pontalti 4/Dec/2026, 9:12:04 pm (UTC)'!
conCantidadDeAnclajes: cantidadDeAnclajes yBicicletasAncladas: bicicletasAncladas 

	(cantidadDeAnclajes <= 0) ifTrue: [^self error: self noSePuedeCrearSinCapacidadDeAnclajeDescripcion].
	^self new initializeConCantidadDeAnclajes: cantidadDeAnclajes yBicicletasAncladas: bicicletasAncladas ! !


!EstacionBicisCompartidas class methodsFor: 'error' stamp: 'Alejandro Pontalti 4/Dec/2026, 9:12:57 pm (UTC)'!
noSePuedeCrearSinCapacidadDeAnclajeDescripcion

	^'La capacidad de anclaje debe ser > que 0.'.! !


!classDefinition: #Plan category: #'2026-2C-Recuperatorio'!
Object subclass: #Plan
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-Recuperatorio'!

!Plan methodsFor: 'cobro' stamp: 'Alejandro Pontalti 5/Dec/2026, 1:11:44 am (UTC)'!
cobrarBicicletaElectricaConTiempoTranscurrido: tiempoTranscurrido

	self subclassResponsibility! !

!Plan methodsFor: 'cobro' stamp: 'Alejandro Pontalti 5/Dec/2026, 1:11:50 am (UTC)'!
cobrarBicicletaMecanicaConTiempoTranscurrido: tiempoTranscurrido

	self subclassResponsibility! !


!classDefinition: #PlanAbono category: #'2026-2C-Recuperatorio'!
Plan subclass: #PlanAbono
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-Recuperatorio'!

!PlanAbono methodsFor: 'cobro' stamp: 'Alejandro Pontalti 5/Dec/2026, 12:11:06 am (UTC)'!
cobrarBicicletaElectricaConTiempoTranscurrido: tiempoTranscurrido 
	
	^(50 * ((tiempoTranscurrido amount /15) ceiling ) ) * peso.! !

!PlanAbono methodsFor: 'cobro' stamp: 'Alejandro Pontalti 5/Dec/2026, 12:15:08 am (UTC)'!
cobrarBicicletaMecanicaConTiempoTranscurrido: tiempoTranscurrido 
	
	^(tiempoTranscurrido amount > 30 ) ifTrue: [(10 * (tiempoTranscurrido amount - 30 )) * peso.] ifFalse: [0*peso].! !


!classDefinition: #PlanOcacional category: #'2026-2C-Recuperatorio'!
Plan subclass: #PlanOcacional
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-Recuperatorio'!


!PlanOcacional methodsFor: 'cobro' stamp: 'Alejandro Pontalti 4/Dec/2026, 11:57:39 pm (UTC)'!
cobrarBicicletaElectricaConTiempoTranscurrido: tiempoTranscurrido 
	
	^(25 * tiempoTranscurrido amount ) * peso.! !

!PlanOcacional methodsFor: 'cobro' stamp: 'Alejandro Pontalti 4/Dec/2026, 11:41:19 pm (UTC)'!
cobrarBicicletaMecanicaConTiempoTranscurrido: tiempoTranscurrido 
	
	^(10 * tiempoTranscurrido amount ) * peso.! !


!classDefinition: #RelojSimulado category: #'2026-2C-Recuperatorio'!
Object subclass: #RelojSimulado
	instanceVariableNames: 'tiempoActual'
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-Recuperatorio'!

!RelojSimulado methodsFor: 'as yet unclassified' stamp: 'Alejandro Pontalti 4/Dec/2026, 11:16:50 pm (UTC)'!
aumentarMinutos: cantidad

	tiempoActual := tiempoActual next: cantidad * minute.! !

!RelojSimulado methodsFor: 'as yet unclassified' stamp: 'Alejandro Pontalti 4/Dec/2026, 11:10:06 pm (UTC)'!
horaActual

	^tiempoActual.! !


!RelojSimulado methodsFor: 'initialize' stamp: 'Alejandro Pontalti 4/Dec/2026, 11:11:34 pm (UTC)'!
initialize
	
	tiempoActual := 00:00.! !


!classDefinition: #Tarjeta category: #'2026-2C-Recuperatorio'!
Object subclass: #Tarjeta
	instanceVariableNames: 'viajeEnCurso plan'
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-Recuperatorio'!

!Tarjeta methodsFor: 'accessing' stamp: 'Alejandro Pontalti 5/Dec/2026, 1:19:50 am (UTC)'!
conViajeEnCurso
	
	^viajeEnCurso.! !


!Tarjeta methodsFor: 'viaje' stamp: 'Alejandro Pontalti 5/Dec/2026, 1:25:02 am (UTC)'!
puedeDevolverBicicleta

	(self conViajeEnCurso) ifFalse: [^self error: TarjetaPrincipal noSePuedeDevolverSinViajeEnCursoDescripcion].! !

!Tarjeta methodsFor: 'viaje' stamp: 'Alejandro Pontalti 5/Dec/2026, 1:25:39 am (UTC)'!
terminarViaje
	
	self puedeDevolverBicicleta.
	viajeEnCurso := false.! !


!classDefinition: #TarjetaAdicional category: #'2026-2C-Recuperatorio'!
Tarjeta subclass: #TarjetaAdicional
	instanceVariableNames: 'adicionalDe'
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-Recuperatorio'!

!TarjetaAdicional methodsFor: 'initialize' stamp: 'Alejandro Pontalti 5/Dec/2026, 12:24:18 am (UTC)'!
initialize

	viajeEnCurso := false.! !

!TarjetaAdicional methodsFor: 'initialize' stamp: 'Alejandro Pontalti 5/Dec/2026, 12:34:53 am (UTC)'!
initializeadicionalDe: unaTarjeta yPlan: unPlan 
	
	adicionalDe := unaTarjeta.
	plan := unPlan.! !


!TarjetaAdicional methodsFor: 'accessing' stamp: 'Alejandro Pontalti 5/Dec/2026, 12:26:47 am (UTC)'!
saldo
	
	^adicionalDe saldo.! !


!TarjetaAdicional methodsFor: 'viaje' stamp: 'Alejandro Pontalti 5/Dec/2026, 1:13:57 am (UTC)'!
puedeRetirarBicicleta
	
	(self saldo <= 0) ifTrue: [^self error: TarjetaPrincipal noPoseSaldoSuficienteDescripcion.].
	(self conViajeEnCurso ) ifTrue: [^self error: TarjetaPrincipal hayUnViajeEnCursoDescripcion ].
	! !

!TarjetaAdicional methodsFor: 'viaje' stamp: 'Alejandro Pontalti 5/Dec/2026, 12:24:18 am (UTC)'!
tomarViaje
	
	self puedeRetirarBicicleta.
	viajeEnCurso := true.! !


!TarjetaAdicional methodsFor: 'cobro' stamp: 'Alejandro Pontalti 5/Dec/2026, 12:29:10 am (UTC)'!
cobrarBicicletaElectricaConTimepoTranscurrido: tiempoTranscurrido 
	
	adicionalDe cobrarSaldoTarjetaAdicionalConCosto: (plan cobrarBicicletaElectricaConTiempoTranscurrido: tiempoTranscurrido).! !

!TarjetaAdicional methodsFor: 'cobro' stamp: 'Alejandro Pontalti 5/Dec/2026, 1:02:32 am (UTC)'!
cobrarBicicletaMecanciaConTimepoTranscurrido: tiempoTranscurrido 
	
	adicionalDe cobrarSaldoTarjetaAdicionalConCosto: (plan cobrarBicicletaMecanicaConTiempoTranscurrido: tiempoTranscurrido).! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'TarjetaAdicional class' category: #'2026-2C-Recuperatorio'!
TarjetaAdicional class
	instanceVariableNames: ''!

!TarjetaAdicional class methodsFor: 'instance creation' stamp: 'Alejandro Pontalti 5/Dec/2026, 12:26:01 am (UTC)'!
adicionalDe: unaTarjeta yPlan: unPlan
	
	^self new initializeadicionalDe: unaTarjeta yPlan: unPlan ! !



!classDefinition: #TarjetaPrincipal category: #'2026-2C-Recuperatorio'!
Tarjeta subclass: #TarjetaPrincipal
	instanceVariableNames: 'saldo'
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-Recuperatorio'!

!TarjetaPrincipal methodsFor: 'initialize' stamp: 'Alejandro Pontalti 4/Dec/2026, 9:23:50 pm (UTC)'!
initialize

	viajeEnCurso := false.! !

!TarjetaPrincipal methodsFor: 'initialize' stamp: 'Alejandro Pontalti 4/Dec/2026, 11:42:01 pm (UTC)'!
initializeConSaldo: saldoInicial yPlan: unPlan 
	
	saldo := saldoInicial * peso.
	plan := unPlan.! !


!TarjetaPrincipal methodsFor: 'accessing' stamp: 'Alejandro Pontalti 4/Dec/2026, 9:03:03 pm (UTC)'!
saldo
	
	^saldo! !


!TarjetaPrincipal methodsFor: 'viaje' stamp: 'Alejandro Pontalti 5/Dec/2026, 1:13:57 am (UTC)'!
puedeRetirarBicicleta
	
	(self saldo <= 0) ifTrue: [^self error: TarjetaPrincipal noPoseSaldoSuficienteDescripcion.].
	(self conViajeEnCurso ) ifTrue: [^self error: TarjetaPrincipal hayUnViajeEnCursoDescripcion ].
	! !

!TarjetaPrincipal methodsFor: 'viaje' stamp: 'Alejandro Pontalti 4/Dec/2026, 10:34:38 pm (UTC)'!
tomarViaje
	
	self puedeRetirarBicicleta.
	viajeEnCurso := true.! !


!TarjetaPrincipal methodsFor: 'cobro' stamp: 'Alejandro Pontalti 4/Dec/2026, 11:57:05 pm (UTC)'!
cobrarBicicletaElectricaConTimepoTranscurrido: tiempoTranscurrido 
	
	saldo := saldo - (plan cobrarBicicletaElectricaConTiempoTranscurrido: tiempoTranscurrido).! !

!TarjetaPrincipal methodsFor: 'cobro' stamp: 'Alejandro Pontalti 4/Dec/2026, 11:43:22 pm (UTC)'!
cobrarBicicletaMecanciaConTimepoTranscurrido: tiempoTranscurrido 
	
	saldo := saldo - (plan cobrarBicicletaMecanicaConTiempoTranscurrido: tiempoTranscurrido).! !

!TarjetaPrincipal methodsFor: 'cobro' stamp: 'Alejandro Pontalti 5/Dec/2026, 12:37:45 am (UTC)'!
cobrarSaldoTarjetaAdicionalConCosto: unCosto 
	
	saldo := saldo - unCosto.! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'TarjetaPrincipal class' category: #'2026-2C-Recuperatorio'!
TarjetaPrincipal class
	instanceVariableNames: ''!

!TarjetaPrincipal class methodsFor: 'instance creation' stamp: 'Alejandro Pontalti 4/Dec/2026, 8:56:28 pm (UTC)'!
conSaldo: saldoInicial yPlan: unPlan 
	
	^self new initializeConSaldo: saldoInicial yPlan: unPlan ! !


!TarjetaPrincipal class methodsFor: 'error' stamp: 'Alejandro Pontalti 4/Dec/2026, 9:38:46 pm (UTC)'!
hayUnViajeEnCursoDescripcion

	^'No se puede tener mas de un viaje en curso.'! !

!TarjetaPrincipal class methodsFor: 'error' stamp: 'Alejandro Pontalti 4/Dec/2026, 9:15:56 pm (UTC)'!
noPoseSaldoSuficienteDescripcion
	
	^'No posee saldo suficiente.'! !

!TarjetaPrincipal class methodsFor: 'error' stamp: 'Alejandro Pontalti 4/Dec/2026, 10:38:28 pm (UTC)'!
noSePuedeDevolverSinViajeEnCursoDescripcion
	
	^'No se puede devolver si no hay viaje en curso.'! !


!classDefinition: #BicicletasCompartidasTest category: #'2026-2C-Recuperatorio'!
TestCase subclass: #BicicletasCompartidasTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-Recuperatorio'!

!BicicletasCompartidasTest methodsFor: 'test' stamp: 'Alejandro Pontalti 5/Dec/2026, 1:13:57 am (UTC)'!
test01RetirarUnaBiciSinSaldoEnTarjeta

	| unaEstacion unPlan unaBici unaTarjeta bicisCompartidas |
	
	unaBici := #bici1.
	unaEstacion := EstacionBicisCompartidas conCantidadDeAnclajes: 10 yBicicletasAncladas: {unaBici }.
	bicisCompartidas := BicicletasCompartidas new.
	unPlan := #ocacional.
	unaTarjeta := TarjetaPrincipal conSaldo: -1 yPlan: unPlan.
	
	self should: [bicisCompartidas retirarBici: unaBici usandoTarjeta: unaTarjeta enEstacion: unaEstacion .] 
	raise: Error - MessageNotUnderstood 
	withExceptionDo: [:anError|
		self assert: anError messageText equals: TarjetaPrincipal noPoseSaldoSuficienteDescripcion.
		self assert: (unaEstacion estaAnclada: unaBici).
		self assert: unaTarjeta saldo equals: -1 *peso.
		self deny: (unaTarjeta conViajeEnCurso).
	]
! !

!BicicletasCompartidasTest methodsFor: 'test' stamp: 'Alejandro Pontalti 4/Dec/2026, 9:34:54 pm (UTC)'!
test02NoSePuedeCrearBicisCompartidasSinCapacidadDeAnclaje

	| unaEstacion |
	
	self should: [unaEstacion := EstacionBicisCompartidas conCantidadDeAnclajes: 0 yBicicletasAncladas: {}.] 
	raise: Error - MessageNotUnderstood 
	withExceptionDo: [:anError|
		self assert: anError messageText equals: EstacionBicisCompartidas noSePuedeCrearSinCapacidadDeAnclajeDescripcion.
	]
! !

!BicicletasCompartidasTest methodsFor: 'test' stamp: 'Alejandro Pontalti 5/Dec/2026, 1:13:57 am (UTC)'!
test03RetirarUnaBiciConSaldoRemueveLaBiciDeLaEstacion

	| unaEstacion unPlan unaBici unaTarjeta bicisCompartidas unReloj |
	
	unaBici := #bici1.
	unaEstacion := EstacionBicisCompartidas conCantidadDeAnclajes: 10 yBicicletasAncladas: {unaBici }.
	unReloj := RelojSimulado new.
	bicisCompartidas := BicicletasCompartidas conUnReloj: unReloj.
	unPlan := #ocacional.
	unaTarjeta := TarjetaPrincipal conSaldo: 100000 yPlan: unPlan.
	
	bicisCompartidas retirarBici: unaBici usandoTarjeta: unaTarjeta enEstacion: unaEstacion.
	
	self deny: (unaEstacion estaAnclada: unaBici).
	self assert: (unaTarjeta conViajeEnCurso).
	
! !

!BicicletasCompartidasTest methodsFor: 'test' stamp: 'Alejandro Pontalti 5/Dec/2026, 1:13:57 am (UTC)'!
test04NoSePuedeRetirarUnaBiciSiYaHayUnViajeEnCurso

	| unaEstacion unPlan unaBici unaTarjeta otraBici bicisCompartidas unReloj |
	
	unaBici := #bici1.
	otraBici := #bici2.
	unaEstacion := EstacionBicisCompartidas conCantidadDeAnclajes: 10 yBicicletasAncladas: {unaBici. otraBici }.
	unReloj := RelojSimulado new.
	bicisCompartidas := BicicletasCompartidas conUnReloj: unReloj.
	unPlan := #ocacional.
	unaTarjeta := TarjetaPrincipal conSaldo: 100000 yPlan: unPlan.
	
	bicisCompartidas retirarBici: unaBici usandoTarjeta: unaTarjeta enEstacion: unaEstacion.
	
	self should: [bicisCompartidas retirarBici: otraBici usandoTarjeta: unaTarjeta enEstacion: unaEstacion.] 
	raise: Error - MessageNotUnderstood 
	withExceptionDo: [:anError|
		self assert: anError messageText equals: TarjetaPrincipal hayUnViajeEnCursoDescripcion.
		self assert: unaTarjeta saldo equals: 100000*peso.
		self assert: (unaTarjeta conViajeEnCurso).
		self deny: (unaEstacion estaAnclada: unaBici).
		self assert: (unaEstacion estaAnclada: otraBici).
	].
	
	
	
! !

!BicicletasCompartidasTest methodsFor: 'test' stamp: 'Alejandro Pontalti 5/Dec/2026, 1:13:57 am (UTC)'!
test05RetirarUnaBiciYLaDevuelveEnOtraEstacion

	| unaEstacion unPlan unaBici unaTarjeta otraEstacion bicisCompartidas unReloj |
	
	unaBici := BicicletaCompartida tipoMecanica.
	unaEstacion := EstacionBicisCompartidas conCantidadDeAnclajes: 10 yBicicletasAncladas: {unaBici }.
	otraEstacion := EstacionBicisCompartidas conCantidadDeAnclajes: 10 yBicicletasAncladas: {}.
	unReloj := RelojSimulado new.
	bicisCompartidas := BicicletasCompartidas conUnReloj: unReloj.
	unPlan := PlanOcacional new.
	unaTarjeta := TarjetaPrincipal conSaldo: 100000 yPlan: unPlan.
	
	bicisCompartidas retirarBici: unaBici usandoTarjeta: unaTarjeta enEstacion: unaEstacion.
	bicisCompartidas devolverBici: unaBici usandoTarjeta: unaTarjeta enEstacion: otraEstacion.
	
	self deny: (unaEstacion estaAnclada: unaBici).
	self assert: (otraEstacion estaAnclada: unaBici).
	self deny: (unaTarjeta conViajeEnCurso).
	
! !

!BicicletasCompartidasTest methodsFor: 'test' stamp: 'Alejandro Pontalti 5/Dec/2026, 1:13:57 am (UTC)'!
test06NoSePuedeDevolverUnaBiciSiLaTarjetaNoEstaEnViaje

	| unaEstacion unPlan unaBici unaTarjeta bicisCompartidas |
	
	unaBici := #bici1.
	unaEstacion := EstacionBicisCompartidas conCantidadDeAnclajes: 10 yBicicletasAncladas: { }.
	bicisCompartidas := BicicletasCompartidas new.
	unPlan := #ocacional.
	unaTarjeta := TarjetaPrincipal conSaldo: 100000 yPlan: unPlan.
	
	self should: [bicisCompartidas devolverBici: unaBici usandoTarjeta: unaTarjeta enEstacion: unaEstacion.] 
	raise: Error - MessageNotUnderstood 
	withExceptionDo: [:anError |
		self assert: anError messageText equals: TarjetaPrincipal noSePuedeDevolverSinViajeEnCursoDescripcion.
		self deny: (unaEstacion estaAnclada: unaBici).
		self deny: (unaTarjeta conViajeEnCurso).
	]
	
! !

!BicicletasCompartidasTest methodsFor: 'test' stamp: 'Alejandro Pontalti 5/Dec/2026, 1:13:57 am (UTC)'!
test07RetirarUnaBiciMecanicaConTarjetaOcacionalSeDevuelveYElCostoSeCalculaCorrectamente

	"Simulamos 10 minutos."
	| unaEstacion unPlan unaBiciMecanica unaTarjeta otraEstacion bicisCompartidas unReloj |
	
	unaBiciMecanica := BicicletaCompartida tipoMecanica.
	unaEstacion := EstacionBicisCompartidas conCantidadDeAnclajes: 10 yBicicletasAncladas: {unaBiciMecanica }.
	otraEstacion := EstacionBicisCompartidas conCantidadDeAnclajes: 10 yBicicletasAncladas: {}.
	unReloj := RelojSimulado new.
	bicisCompartidas := BicicletasCompartidas conUnReloj: unReloj.
	unPlan := PlanOcacional new.
	unaTarjeta := TarjetaPrincipal conSaldo: 100000 yPlan: unPlan.
	
	bicisCompartidas retirarBici: unaBiciMecanica usandoTarjeta: unaTarjeta enEstacion: unaEstacion.
	unReloj aumentarMinutos: 10.
	bicisCompartidas devolverBici: unaBiciMecanica usandoTarjeta: unaTarjeta enEstacion: otraEstacion.
	
	self assert: unaTarjeta saldo equals: (100000 - 100)*peso.
	
! !

!BicicletasCompartidasTest methodsFor: 'test' stamp: 'Alejandro Pontalti 5/Dec/2026, 1:13:57 am (UTC)'!
test08RetirarUnaBiciElectricaConTarjetaOcacionalSeDevuelveYElCostoSeCalculaCorrectamente

	"Simulamos 10 minutos."
	| unaEstacion unPlan unaBiciElectrica unaTarjeta otraEstacion bicisCompartidas unReloj |
	
	unaBiciElectrica := BicicletaCompartida tipoElectrica.
	unaEstacion := EstacionBicisCompartidas conCantidadDeAnclajes: 10 yBicicletasAncladas: {unaBiciElectrica }.
	otraEstacion := EstacionBicisCompartidas conCantidadDeAnclajes: 10 yBicicletasAncladas: {}.
	unReloj := RelojSimulado new.
	bicisCompartidas := BicicletasCompartidas conUnReloj: unReloj.
	unPlan := PlanOcacional new.
	unaTarjeta := TarjetaPrincipal conSaldo: 100000 yPlan: unPlan.
	
	bicisCompartidas retirarBici: unaBiciElectrica usandoTarjeta: unaTarjeta enEstacion: unaEstacion.
	unReloj aumentarMinutos: 10.
	bicisCompartidas devolverBici: unaBiciElectrica usandoTarjeta: unaTarjeta enEstacion: otraEstacion.
	
	self assert: unaTarjeta saldo equals: (100000 - 250)*peso.
	
! !

!BicicletasCompartidasTest methodsFor: 'test' stamp: 'Alejandro Pontalti 5/Dec/2026, 1:13:57 am (UTC)'!
test09RetirarUnaBiciElectricaConTarjetaAbonoSeDevuelveYElCostoSeCalculaCorrectamente

	| unaEstacion unPlan unaBiciElectrica unaTarjeta otraEstacion bicisCompartidas unReloj |
	
	unaBiciElectrica := BicicletaCompartida tipoElectrica.
	unaEstacion := EstacionBicisCompartidas conCantidadDeAnclajes: 10 yBicicletasAncladas: {unaBiciElectrica }.
	otraEstacion := EstacionBicisCompartidas conCantidadDeAnclajes: 10 yBicicletasAncladas: {}.
	unReloj := RelojSimulado new.
	bicisCompartidas := BicicletasCompartidas conUnReloj: unReloj.
	unPlan := PlanAbono new.
	unaTarjeta := TarjetaPrincipal conSaldo: 100000 yPlan: unPlan.
	
	bicisCompartidas retirarBici: unaBiciElectrica usandoTarjeta: unaTarjeta enEstacion: unaEstacion.
	unReloj aumentarMinutos: 20.
	bicisCompartidas devolverBici: unaBiciElectrica usandoTarjeta: unaTarjeta enEstacion: otraEstacion.
	
	self assert: unaTarjeta saldo equals: (100000 - 100)*peso.
	
! !

!BicicletasCompartidasTest methodsFor: 'test' stamp: 'Alejandro Pontalti 5/Dec/2026, 1:13:57 am (UTC)'!
test10RetirarUnaBiciMecanicaConTarjetaAbonoSeDevuelveYElCostoSeCalculaCorrectamente

	| unaEstacion unPlan unaBiciMecanica unaTarjeta otraEstacion bicisCompartidas unReloj |
	
	unaBiciMecanica := BicicletaCompartida tipoMecanica.
	unaEstacion := EstacionBicisCompartidas conCantidadDeAnclajes: 10 yBicicletasAncladas: {unaBiciMecanica }.
	otraEstacion := EstacionBicisCompartidas conCantidadDeAnclajes: 10 yBicicletasAncladas: {}.
	unReloj := RelojSimulado new.
	bicisCompartidas := BicicletasCompartidas conUnReloj: unReloj.
	unPlan := PlanAbono new.
	unaTarjeta := TarjetaPrincipal conSaldo: 100000 yPlan: unPlan.
	
	bicisCompartidas retirarBici: unaBiciMecanica usandoTarjeta: unaTarjeta enEstacion: unaEstacion.
	unReloj aumentarMinutos: 50.
	bicisCompartidas devolverBici: unaBiciMecanica usandoTarjeta: unaTarjeta enEstacion: otraEstacion.
	
	self assert: unaTarjeta saldo equals: (100000 - 200)*peso.
	
! !

!BicicletasCompartidasTest methodsFor: 'test' stamp: 'Alejandro Pontalti 5/Dec/2026, 1:13:57 am (UTC)'!
test11RetirarUnaBiciMecanicaConTarjetaAbonoSeYSeRetiraUnaElectricaConTarjetaAdicional

	| unaEstacion unPlan unaBiciMecanica unaTarjeta otraEstacion bicisCompartidas unReloj unaBiciElectrica planOcacional unaTarjetaAdicional |
	
	unaBiciMecanica := BicicletaCompartida tipoMecanica.
	unaBiciElectrica := BicicletaCompartida tipoElectrica.
	unaEstacion := EstacionBicisCompartidas conCantidadDeAnclajes: 10 yBicicletasAncladas: {unaBiciMecanica. unaBiciElectrica }.
	otraEstacion := EstacionBicisCompartidas conCantidadDeAnclajes: 10 yBicicletasAncladas: {}.
	unReloj := RelojSimulado new.
	bicisCompartidas := BicicletasCompartidas conUnReloj: unReloj.
	unPlan := PlanAbono new.
	planOcacional := PlanOcacional new.
	unaTarjeta := TarjetaPrincipal conSaldo: 100000 yPlan: unPlan.
	unaTarjetaAdicional := TarjetaAdicional adicionalDe: unaTarjeta yPlan: planOcacional.
	
	bicisCompartidas retirarBici: unaBiciMecanica usandoTarjeta: unaTarjeta enEstacion: unaEstacion.
	bicisCompartidas retirarBici: unaBiciElectrica usandoTarjeta: unaTarjetaAdicional enEstacion: unaEstacion.
	unReloj aumentarMinutos: 20.
	bicisCompartidas devolverBici: unaBiciElectrica usandoTarjeta: unaTarjetaAdicional enEstacion: otraEstacion.
	unReloj aumentarMinutos: 100.
	bicisCompartidas devolverBici: unaBiciMecanica usandoTarjeta: unaTarjeta enEstacion: otraEstacion.
	
	self assert: unaTarjeta saldo equals: (100000 - 1400)*peso.
	self deny: (unaEstacion estaAnclada: unaBiciMecanica).
	self deny: (unaEstacion estaAnclada: unaBiciElectrica).
	self assert: (otraEstacion estaAnclada: unaBiciMecanica).
	self assert: (otraEstacion estaAnclada: unaBiciElectrica).
	self deny: (unaTarjeta conViajeEnCurso).
	self deny: (unaTarjetaAdicional conViajeEnCurso).
	
! !

!BicicletasCompartidasTest methodsFor: 'test' stamp: 'Alejandro Pontalti 5/Dec/2026, 1:13:57 am (UTC)'!
test12RetirarUnaBiciMecanicaConTarjetaOcacionalSeYSeRetiraOtraMecanicaConTarjetaAdicionalAbono

	| unaEstacion unPlanAbono unaBiciMecanica unaTarjeta otraEstacion bicisCompartidas unReloj otraBiciMecanica planOcacional unaTarjetaAdicional |
	
	unaBiciMecanica := BicicletaCompartida tipoMecanica.
	otraBiciMecanica := BicicletaCompartida tipoMecanica.
	unaEstacion := EstacionBicisCompartidas conCantidadDeAnclajes: 10 yBicicletasAncladas: {unaBiciMecanica. otraBiciMecanica }.
	otraEstacion := EstacionBicisCompartidas conCantidadDeAnclajes: 10 yBicicletasAncladas: {}.
	unReloj := RelojSimulado new.
	bicisCompartidas := BicicletasCompartidas conUnReloj: unReloj.
	unPlanAbono := PlanAbono new.
	planOcacional := PlanOcacional new.
	unaTarjeta := TarjetaPrincipal conSaldo: 100000 yPlan: planOcacional.
	unaTarjetaAdicional := TarjetaAdicional adicionalDe: unaTarjeta yPlan: unPlanAbono.
	
	bicisCompartidas retirarBici: unaBiciMecanica usandoTarjeta: unaTarjeta enEstacion: unaEstacion.
	bicisCompartidas retirarBici: otraBiciMecanica usandoTarjeta: unaTarjetaAdicional enEstacion: unaEstacion.
	unReloj aumentarMinutos: 20.
	bicisCompartidas devolverBici: otraBiciMecanica usandoTarjeta: unaTarjetaAdicional enEstacion: otraEstacion.
	unReloj aumentarMinutos: 40.
	bicisCompartidas devolverBici: unaBiciMecanica usandoTarjeta: unaTarjeta enEstacion: otraEstacion.
	
	self assert: unaTarjeta saldo equals: (100000 - 600)*peso.
	
! !
