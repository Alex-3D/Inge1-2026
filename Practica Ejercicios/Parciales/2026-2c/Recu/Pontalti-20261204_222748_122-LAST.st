!classDefinition: #BicicletaCompartida category: #'2026-2C-Recuperatorio'!
Object subclass: #BicicletaCompartida
	instanceVariableNames: 'tipo'
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-Recuperatorio'!

!BicicletaCompartida methodsFor: 'accessing' stamp: 'Alejandro Pontalti 4/Dec/2026, 11:26:24 pm (UTC)'!
!methodProperties: {}!
modeloACobrar: sistemaDeBicicletasCompartidas conTarjeta: unaTarjeta
	
	tipo modeloACobrar: sistemaDeBicicletasCompartidas conTarjeta: unaTarjeta.! !


!BicicletaCompartida methodsFor: 'initialize' stamp: 'Alejandro Pontalti 4/Dec/2026, 11:53:40 pm (UTC)'!
!methodProperties: {}!
initializeTipoElectrica
	
	tipo := BicicletaElectrica new.! !

!BicicletaCompartida methodsFor: 'initialize' stamp: 'Alejandro Pontalti 4/Dec/2026, 10:59:45 pm (UTC)'!
!methodProperties: {}!
initializeTipoMecanica
	
	tipo := BicicletaMecanica new.! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'BicicletaCompartida class' category: #'2026-2C-Recuperatorio'!
BicicletaCompartida class
	instanceVariableNames: ''!

!BicicletaCompartida class methodsFor: 'instance creation' stamp: 'Alejandro Pontalti 4/Dec/2026, 11:52:58 pm (UTC)'!
!methodProperties: {}!
tipoElectrica
	
	^self new initializeTipoElectrica! !

!BicicletaCompartida class methodsFor: 'instance creation' stamp: 'Alejandro Pontalti 4/Dec/2026, 10:57:27 pm (UTC)'!
!methodProperties: {}!
tipoMecanica
	
	^self new initializeTipoMecanica! !


!classDefinition: #BicicletaElectrica category: #'2026-2C-Recuperatorio'!
BicicletaCompartida subclass: #BicicletaElectrica
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-Recuperatorio'!

!BicicletaElectrica methodsFor: 'cobro' stamp: 'Alejandro Pontalti 4/Dec/2026, 11:55:04 pm (UTC)'!
!methodProperties: {}!
modeloACobrar: sistemaDeBicicletasCompartidas conTarjeta: unaTarjeta 
	
	sistemaDeBicicletasCompartidas cobrarBicicletaElectricaConTarjeta: unaTarjeta.! !


!classDefinition: #BicicletaMecanica category: #'2026-2C-Recuperatorio'!
BicicletaCompartida subclass: #BicicletaMecanica
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-Recuperatorio'!

!BicicletaMecanica methodsFor: 'accessing' stamp: 'Alejandro Pontalti 4/Dec/2026, 11:27:12 pm (UTC)'!
!methodProperties: {}!
modeloACobrar: sistemaDeBicicletasCompartidas conTarjeta: unaTarjeta
	
	sistemaDeBicicletasCompartidas cobrarBicicletaMecanicaConTarjeta: unaTarjeta.! !


!classDefinition: #BicicletasCompartidas category: #'2026-2C-Recuperatorio'!
Object subclass: #BicicletasCompartidas
	instanceVariableNames: 'reloj registroViajeTarjetas'
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-Recuperatorio'!

!BicicletasCompartidas methodsFor: 'initialize' stamp: 'Alejandro Pontalti 4/Dec/2026, 11:08:13 pm (UTC)'!
!methodProperties: {}!
initialize

	registroViajeTarjetas := Dictionary new.! !

!BicicletasCompartidas methodsFor: 'initialize' stamp: 'Alejandro Pontalti 4/Dec/2026, 11:00:49 pm (UTC)'!
!methodProperties: {}!
initializeConUnReloj: unReloj 
	
	reloj := unReloj.! !


!BicicletasCompartidas methodsFor: 'retirar' stamp: 'Alejandro Pontalti 18/Dec/2026, 7:21:35 am (UTC)'!
!methodProperties: {}!
retirarBici: unaBici usandoTarjeta: unaTarjeta enEstacion: unaEstacion 
	
	unaTarjeta tomarViaje.
	unaEstacion retirarBici: unaBici.
	registroViajeTarjetas at: unaTarjeta put: reloj horaActual.! !


!BicicletasCompartidas methodsFor: 'cobro' stamp: 'Alejandro Pontalti 5/Dec/2026, 12:01:23 am (UTC)'!
!methodProperties: {}!
cobrarBicicletaElectricaConTarjeta: unaTarjeta 
	
	| tiempoTranscurrido |
	
	tiempoTranscurrido := self calcularTiempoTrascurridoConTarjeta: unaTarjeta.
	unaTarjeta cobrarBicicletaElectricaConTimepoTranscurrido: tiempoTranscurrido.! !

!BicicletasCompartidas methodsFor: 'cobro' stamp: 'Alejandro Pontalti 5/Dec/2026, 12:01:43 am (UTC)'!
!methodProperties: {}!
cobrarBicicletaMecanicaConTarjeta: unaTarjeta

	| tiempoTranscurrido |
	
	tiempoTranscurrido := self calcularTiempoTrascurridoConTarjeta: unaTarjeta.
	unaTarjeta cobrarBicicletaMecanciaConTimepoTranscurrido: tiempoTranscurrido.! !


!BicicletasCompartidas methodsFor: 'private' stamp: 'Alejandro Pontalti 18/Dec/2026, 7:06:12 am (UTC)'!
!methodProperties: {}!
calcularTiempoTrascurridoConTarjeta: unaTarjeta

	| tiempoDeInicio tiempoTranscurrido |
	
	tiempoDeInicio := (registroViajeTarjetas at: unaTarjeta).
	tiempoDeInicio := tiempoDeInicio minutes amount + ((tiempoDeInicio hours amount )* 60).
	tiempoTranscurrido := reloj horaActual.
	tiempoTranscurrido := tiempoTranscurrido minutes amount + (((tiempoTranscurrido hours) amount )* 60).
	tiempoTranscurrido := tiempoTranscurrido - tiempoDeInicio.
	
	^tiempoTranscurrido * minute.! !

!BicicletasCompartidas methodsFor: 'private' stamp: 'Alejandro Pontalti 18/Dec/2026, 7:04:23 am (UTC)'!
!methodProperties: {}!
condicionDevolucionTarjeta: unaTarjeta yCondicionDevolucionEstacion: unaEstacion

	unaTarjeta puedeDevolverBicicleta.
	unaEstacion tieneAnclajesDisponibles! !


!BicicletasCompartidas methodsFor: 'devolucion' stamp: 'Alejandro Pontalti 18/Dec/2026, 7:04:23 am (UTC)'!
!methodProperties: {}!
devolverBici: unaBici usandoTarjeta: unaTarjeta enEstacion: unaEstacion 
	
	self condicionDevolucionTarjeta: unaTarjeta yCondicionDevolucionEstacion: unaEstacion.
	unaEstacion devolverBici: unaBici.
	unaTarjeta terminarViaje.
	unaBici modeloACobrar: self conTarjeta: unaTarjeta.! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'BicicletasCompartidas class' category: #'2026-2C-Recuperatorio'!
BicicletasCompartidas class
	instanceVariableNames: ''!

!BicicletasCompartidas class methodsFor: 'instance creation' stamp: 'Alejandro Pontalti 4/Dec/2026, 11:00:28 pm (UTC)'!
!methodProperties: {}!
conUnReloj: unReloj 
	
	^self new initializeConUnReloj: unReloj ! !


!classDefinition: #EstacionBicisCompartidas category: #'2026-2C-Recuperatorio'!
Object subclass: #EstacionBicisCompartidas
	instanceVariableNames: 'cantidadDeAnclajesTotales bicicletasAncladas'
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-Recuperatorio'!

!EstacionBicisCompartidas methodsFor: 'initialize' stamp: 'Alejandro Pontalti 4/Dec/2026, 10:10:10 pm (UTC)'!
!methodProperties: {}!
initializeConCantidadDeAnclajes: cantidadDeAnclajes yBicicletasAncladas: bicicletasAncladasIniciales 
	
	cantidadDeAnclajesTotales := cantidadDeAnclajes.
	bicicletasAncladas := bicicletasAncladasIniciales asOrderedCollection.! !


!EstacionBicisCompartidas methodsFor: 'retirar' stamp: 'Alejandro Pontalti 18/Dec/2026, 7:21:18 am (UTC)'!
!methodProperties: {}!
retirarBici: unaBici  
	
	bicicletasAncladas := bicicletasAncladas reject: [:bici| bici = unaBici].! !


!EstacionBicisCompartidas methodsFor: 'accessing' stamp: 'Alejandro Pontalti 18/Dec/2026, 6:59:37 am (UTC)'!
!methodProperties: {}!
cantidadAnclajesDisponibles

	^ cantidadDeAnclajesTotales - bicicletasAncladas size! !

!EstacionBicisCompartidas methodsFor: 'accessing' stamp: 'Alejandro Pontalti 4/Dec/2026, 9:02:51 pm (UTC)'!
!methodProperties: {}!
estaAnclada: unaBici 
	
	^bicicletasAncladas includes: unaBici.! !

!EstacionBicisCompartidas methodsFor: 'accessing' stamp: 'Alejandro Pontalti 18/Dec/2026, 6:59:44 am (UTC)'!
!methodProperties: {}!
tieneAnclajesDisponibles

	^(self cantidadAnclajesDisponibles > 0 ) ifFalse: [self error: self class noHayAnclajesDisponiblesDescripcion].! !


!EstacionBicisCompartidas methodsFor: 'devolver' stamp: 'Alejandro Pontalti 18/Dec/2026, 7:02:09 am (UTC)'!
!methodProperties: {}!
devolverBici: unaBici  
	
	bicicletasAncladas addLast: unaBici.! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'EstacionBicisCompartidas class' category: #'2026-2C-Recuperatorio'!
EstacionBicisCompartidas class
	instanceVariableNames: ''!

!EstacionBicisCompartidas class methodsFor: 'instance creation' stamp: 'Alejandro Pontalti 4/Dec/2026, 9:12:04 pm (UTC)'!
!methodProperties: {}!
conCantidadDeAnclajes: cantidadDeAnclajes yBicicletasAncladas: bicicletasAncladas 

	(cantidadDeAnclajes <= 0) ifTrue: [^self error: self noSePuedeCrearSinCapacidadDeAnclajeDescripcion].
	^self new initializeConCantidadDeAnclajes: cantidadDeAnclajes yBicicletasAncladas: bicicletasAncladas ! !


!EstacionBicisCompartidas class methodsFor: 'error' stamp: 'Alejandro Pontalti 18/Dec/2026, 7:01:12 am (UTC)'!
!methodProperties: {}!
noHayAnclajesDisponiblesDescripcion
	
	^'No hay anclajes Disponibles en esta estacion.'! !

!EstacionBicisCompartidas class methodsFor: 'error' stamp: 'Alejandro Pontalti 4/Dec/2026, 9:12:57 pm (UTC)'!
!methodProperties: {}!
noSePuedeCrearSinCapacidadDeAnclajeDescripcion

	^'La capacidad de anclaje debe ser > que 0.'.! !


!classDefinition: #Plan category: #'2026-2C-Recuperatorio'!
Object subclass: #Plan
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-Recuperatorio'!

!Plan methodsFor: 'cobro' stamp: 'Alejandro Pontalti 5/Dec/2026, 1:11:44 am (UTC)'!
!methodProperties: {}!
cobrarBicicletaElectricaConTiempoTranscurrido: tiempoTranscurrido

	self subclassResponsibility! !

!Plan methodsFor: 'cobro' stamp: 'Alejandro Pontalti 5/Dec/2026, 1:11:50 am (UTC)'!
!methodProperties: {}!
cobrarBicicletaMecanicaConTiempoTranscurrido: tiempoTranscurrido

	self subclassResponsibility! !


!classDefinition: #PlanAbono category: #'2026-2C-Recuperatorio'!
Plan subclass: #PlanAbono
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-Recuperatorio'!

!PlanAbono methodsFor: 'cobro' stamp: 'Alejandro Pontalti 5/Dec/2026, 12:11:06 am (UTC)'!
!methodProperties: {}!
cobrarBicicletaElectricaConTiempoTranscurrido: tiempoTranscurrido 
	
	^(50 * ((tiempoTranscurrido amount /15) ceiling ) ) * peso.! !

!PlanAbono methodsFor: 'cobro' stamp: 'Alejandro Pontalti 5/Dec/2026, 12:15:08 am (UTC)'!
!methodProperties: {}!
cobrarBicicletaMecanicaConTiempoTranscurrido: tiempoTranscurrido 
	
	^(tiempoTranscurrido amount > 30 ) ifTrue: [(10 * (tiempoTranscurrido amount - 30 )) * peso.] ifFalse: [0*peso].! !


!classDefinition: #PlanOcacional category: #'2026-2C-Recuperatorio'!
Plan subclass: #PlanOcacional
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-Recuperatorio'!

!PlanOcacional methodsFor: 'cobro' stamp: 'Alejandro Pontalti 4/Dec/2026, 11:57:39 pm (UTC)'!
!methodProperties: {}!
cobrarBicicletaElectricaConTiempoTranscurrido: tiempoTranscurrido 
	
	^(25 * tiempoTranscurrido amount ) * peso.! !

!PlanOcacional methodsFor: 'cobro' stamp: 'Alejandro Pontalti 4/Dec/2026, 11:41:19 pm (UTC)'!
!methodProperties: {}!
cobrarBicicletaMecanicaConTiempoTranscurrido: tiempoTranscurrido 
	
	^(10 * tiempoTranscurrido amount ) * peso.! !


!classDefinition: #RelojSimulado category: #'2026-2C-Recuperatorio'!
Object subclass: #RelojSimulado
	instanceVariableNames: 'tiempoActual'
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-Recuperatorio'!

!RelojSimulado methodsFor: 'as yet unclassified' stamp: 'Alejandro Pontalti 4/Dec/2026, 11:16:50 pm (UTC)'!
!methodProperties: {}!
aumentarMinutos: cantidad

	tiempoActual := tiempoActual next: cantidad * minute.! !

!RelojSimulado methodsFor: 'as yet unclassified' stamp: 'Alejandro Pontalti 4/Dec/2026, 11:10:06 pm (UTC)'!
!methodProperties: {}!
horaActual

	^tiempoActual.! !


!RelojSimulado methodsFor: 'initialize' stamp: 'Alejandro Pontalti 4/Dec/2026, 11:11:34 pm (UTC)'!
!methodProperties: {}!
initialize
	
	tiempoActual := 00:00.! !


!classDefinition: #Tarjeta category: #'2026-2C-Recuperatorio'!
Object subclass: #Tarjeta
	instanceVariableNames: 'viajeEnCurso plan'
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-Recuperatorio'!

!Tarjeta methodsFor: 'accessing' stamp: 'Alejandro Pontalti 5/Dec/2026, 1:19:50 am (UTC)'!
!methodProperties: {}!
conViajeEnCurso
	
	^viajeEnCurso.! !


!Tarjeta methodsFor: 'viaje' stamp: 'Alejandro Pontalti 5/Dec/2026, 1:25:02 am (UTC)'!
!methodProperties: {}!
puedeDevolverBicicleta

	(self conViajeEnCurso) ifFalse: [^self error: TarjetaPrincipal noSePuedeDevolverSinViajeEnCursoDescripcion].! !

!Tarjeta methodsFor: 'viaje' stamp: 'Alejandro Pontalti 18/Dec/2026, 7:00:31 am (UTC)'!
!methodProperties: {}!
terminarViaje
	
	viajeEnCurso := false.! !

!Tarjeta methodsFor: 'viaje' stamp: 'Alejandro Pontalti 18/Dec/2026, 7:13:15 am (UTC)'!
!methodProperties: {}!
tomarViaje
	
	self puedeRetirarBicicleta.
	viajeEnCurso := true.! !


!Tarjeta methodsFor: 'private' stamp: 'Alejandro Pontalti 18/Dec/2026, 7:19:15 am (UTC)'!
!methodProperties: {}!
puedeRetirarBicicleta
	
	(self saldo <= 0) ifTrue: [^self error: TarjetaPrincipal noPoseSaldoSuficienteDescripcion.].
	(self conViajeEnCurso ) ifTrue: [^self error: TarjetaPrincipal hayUnViajeEnCursoDescripcion ].! !


!Tarjeta methodsFor: 'initialize' stamp: 'Alejandro Pontalti 18/Dec/2026, 7:13:46 am (UTC)'!
!methodProperties: {}!
initialize

	viajeEnCurso := false.! !


!classDefinition: #TarjetaAdicional category: #'2026-2C-Recuperatorio'!
Tarjeta subclass: #TarjetaAdicional
	instanceVariableNames: 'adicionalDe'
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-Recuperatorio'!

!TarjetaAdicional methodsFor: 'initialize' stamp: 'Alejandro Pontalti 5/Dec/2026, 12:34:53 am (UTC)'!
!methodProperties: {}!
initializeadicionalDe: unaTarjeta yPlan: unPlan 
	
	adicionalDe := unaTarjeta.
	plan := unPlan.! !


!TarjetaAdicional methodsFor: 'accessing' stamp: 'Alejandro Pontalti 5/Dec/2026, 12:26:47 am (UTC)'!
!methodProperties: {}!
saldo
	
	^adicionalDe saldo.! !



!TarjetaAdicional methodsFor: 'cobro' stamp: 'Alejandro Pontalti 5/Dec/2026, 12:29:10 am (UTC)'!
!methodProperties: {}!
cobrarBicicletaElectricaConTimepoTranscurrido: tiempoTranscurrido 
	
	adicionalDe cobrarSaldoTarjetaAdicionalConCosto: (plan cobrarBicicletaElectricaConTiempoTranscurrido: tiempoTranscurrido).! !

!TarjetaAdicional methodsFor: 'cobro' stamp: 'Alejandro Pontalti 5/Dec/2026, 1:02:32 am (UTC)'!
!methodProperties: {}!
cobrarBicicletaMecanciaConTimepoTranscurrido: tiempoTranscurrido 
	
	adicionalDe cobrarSaldoTarjetaAdicionalConCosto: (plan cobrarBicicletaMecanicaConTiempoTranscurrido: tiempoTranscurrido).! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'TarjetaAdicional class' category: #'2026-2C-Recuperatorio'!
TarjetaAdicional class
	instanceVariableNames: ''!

!TarjetaAdicional class methodsFor: 'instance creation' stamp: 'Alejandro Pontalti 5/Dec/2026, 12:26:01 am (UTC)'!
!methodProperties: {}!
adicionalDe: unaTarjeta yPlan: unPlan
	
	^self new initializeadicionalDe: unaTarjeta yPlan: unPlan ! !


!classDefinition: #TarjetaPrincipal category: #'2026-2C-Recuperatorio'!
Tarjeta subclass: #TarjetaPrincipal
	instanceVariableNames: 'saldo'
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-Recuperatorio'!

!TarjetaPrincipal methodsFor: 'initialize' stamp: 'Alejandro Pontalti 4/Dec/2026, 11:42:01 pm (UTC)'!
!methodProperties: {}!
initializeConSaldo: saldoInicial yPlan: unPlan 
	
	saldo := saldoInicial * peso.
	plan := unPlan.! !


!TarjetaPrincipal methodsFor: 'accessing' stamp: 'Alejandro Pontalti 4/Dec/2026, 9:03:03 pm (UTC)'!
!methodProperties: {}!
saldo
	
	^saldo! !



!TarjetaPrincipal methodsFor: 'cobro' stamp: 'Alejandro Pontalti 4/Dec/2026, 11:57:05 pm (UTC)'!
!methodProperties: {}!
cobrarBicicletaElectricaConTimepoTranscurrido: tiempoTranscurrido 
	
	saldo := saldo - (plan cobrarBicicletaElectricaConTiempoTranscurrido: tiempoTranscurrido).! !

!TarjetaPrincipal methodsFor: 'cobro' stamp: 'Alejandro Pontalti 4/Dec/2026, 11:43:22 pm (UTC)'!
!methodProperties: {}!
cobrarBicicletaMecanciaConTimepoTranscurrido: tiempoTranscurrido 
	
	saldo := saldo - (plan cobrarBicicletaMecanicaConTiempoTranscurrido: tiempoTranscurrido).! !

!TarjetaPrincipal methodsFor: 'cobro' stamp: 'Alejandro Pontalti 5/Dec/2026, 12:37:45 am (UTC)'!
!methodProperties: {}!
cobrarSaldoTarjetaAdicionalConCosto: unCosto 
	
	saldo := saldo - unCosto.! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'TarjetaPrincipal class' category: #'2026-2C-Recuperatorio'!
TarjetaPrincipal class
	instanceVariableNames: ''!

!TarjetaPrincipal class methodsFor: 'instance creation' stamp: 'Alejandro Pontalti 4/Dec/2026, 8:56:28 pm (UTC)'!
!methodProperties: {}!
conSaldo: saldoInicial yPlan: unPlan 
	
	^self new initializeConSaldo: saldoInicial yPlan: unPlan ! !


!TarjetaPrincipal class methodsFor: 'error' stamp: 'Alejandro Pontalti 4/Dec/2026, 9:38:46 pm (UTC)'!
!methodProperties: {}!
hayUnViajeEnCursoDescripcion

	^'No se puede tener mas de un viaje en curso.'! !

!TarjetaPrincipal class methodsFor: 'error' stamp: 'Alejandro Pontalti 4/Dec/2026, 9:15:56 pm (UTC)'!
!methodProperties: {}!
noPoseSaldoSuficienteDescripcion
	
	^'No posee saldo suficiente.'! !

!TarjetaPrincipal class methodsFor: 'error' stamp: 'Alejandro Pontalti 4/Dec/2026, 10:38:28 pm (UTC)'!
!methodProperties: {}!
noSePuedeDevolverSinViajeEnCursoDescripcion
	
	^'No se puede devolver si no hay viaje en curso.'! !


!classDefinition: #BicicletasCompartidasTest category: #'2026-2C-Recuperatorio'!
TestCase subclass: #BicicletasCompartidasTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-Recuperatorio'!

!BicicletasCompartidasTest methodsFor: 'test' stamp: 'Alejandro Pontalti 5/Dec/2026, 1:13:57 am (UTC)'!
!methodProperties: {}!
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
!methodProperties: {}!
test02NoSePuedeCrearBicisCompartidasSinCapacidadDeAnclaje

	| unaEstacion |
	
	self should: [unaEstacion := EstacionBicisCompartidas conCantidadDeAnclajes: 0 yBicicletasAncladas: {}.] 
	raise: Error - MessageNotUnderstood 
	withExceptionDo: [:anError|
		self assert: anError messageText equals: EstacionBicisCompartidas noSePuedeCrearSinCapacidadDeAnclajeDescripcion.
	]
! !

!BicicletasCompartidasTest methodsFor: 'test' stamp: 'Alejandro Pontalti 5/Dec/2026, 1:13:57 am (UTC)'!
!methodProperties: {}!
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
!methodProperties: {}!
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
!methodProperties: {}!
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
!methodProperties: {}!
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
!methodProperties: {}!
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
!methodProperties: {}!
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
!methodProperties: {}!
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
!methodProperties: {}!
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
!methodProperties: {}!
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
!methodProperties: {}!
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

!BicicletasCompartidasTest methodsFor: 'test' stamp: 'Alejandro Pontalti 18/Dec/2026, 6:19:38 am (UTC)'!
!methodProperties: {}!
test13RetirarUnaBiciMecanicaConTarjetaOcacionalYSeRetiraOtraMecanicaConTarjetaAdicionalAbonoDosVecesYCalculaBIenTiempo

	| unaEstacion unPlanAbono unaBiciMecanica unaTarjeta otraEstacion bicisCompartidas unReloj otraBiciMecanica planOcacional unaTarjetaAdicional unaMasBiciMecanica |
	
	unaBiciMecanica := BicicletaCompartida tipoMecanica.
	otraBiciMecanica := BicicletaCompartida tipoMecanica.
	unaMasBiciMecanica := BicicletaCompartida tipoMecanica.
	unaEstacion := EstacionBicisCompartidas conCantidadDeAnclajes: 10 yBicicletasAncladas: {unaBiciMecanica. otraBiciMecanica. unaMasBiciMecanica }.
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
	unReloj aumentarMinutos: 20.
	bicisCompartidas retirarBici: unaMasBiciMecanica usandoTarjeta: unaTarjetaAdicional enEstacion: unaEstacion.
	unReloj aumentarMinutos: 20.
	bicisCompartidas devolverBici: unaBiciMecanica usandoTarjeta: unaTarjeta enEstacion: otraEstacion.
	bicisCompartidas devolverBici: unaMasBiciMecanica usandoTarjeta: unaTarjetaAdicional enEstacion: otraEstacion.
	
	self assert: unaTarjeta saldo equals: (100000 - 600)*peso.
	
! !

!BicicletasCompartidasTest methodsFor: 'test' stamp: 'Alejandro Pontalti 18/Dec/2026, 6:50:27 am (UTC)'!
!methodProperties: {}!
test14NoSePuedeDevolverBiciSiNoHayAnclajesDisponibles

	| unaEstacion unPlanAbono unaBiciMecanica unaTarjeta otraEstacion bicisCompartidas unReloj otraBiciMecanica planOcacional unaTarjetaAdicional unaMasBiciMecanica |
	
	unaBiciMecanica := BicicletaCompartida tipoMecanica.
	otraBiciMecanica := BicicletaCompartida tipoMecanica.
	unaMasBiciMecanica := BicicletaCompartida tipoMecanica.
	unaEstacion := EstacionBicisCompartidas conCantidadDeAnclajes: 10 yBicicletasAncladas: {unaBiciMecanica. otraBiciMecanica. unaMasBiciMecanica }.
	otraEstacion := EstacionBicisCompartidas conCantidadDeAnclajes: 2 yBicicletasAncladas: {}.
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
	unReloj aumentarMinutos: 20.
	bicisCompartidas retirarBici: unaMasBiciMecanica usandoTarjeta: unaTarjetaAdicional enEstacion: unaEstacion.
	unReloj aumentarMinutos: 20.
	bicisCompartidas devolverBici: unaBiciMecanica usandoTarjeta: unaTarjeta enEstacion: otraEstacion.
	
	
	self should: [bicisCompartidas devolverBici: unaMasBiciMecanica usandoTarjeta: unaTarjetaAdicional enEstacion: otraEstacion.]
	raise:  Error - MessageNotUnderstood 
	withExceptionDo: [:anError|
		self assert: anError messageText equals: EstacionBicisCompartidas noHayAnclajesDisponiblesDescripcion.
		self assert: unaTarjeta saldo equals: (100000 - 600)*peso.
		self assert: unaTarjetaAdicional conViajeEnCurso.
		self assert: (otraEstacion estaAnclada: unaBiciMecanica).
		self assert: (otraEstacion estaAnclada: otraBiciMecanica).
		self deny: (otraEstacion estaAnclada: unaMasBiciMecanica).
	].
	
	
! !
(Smalltalk at: #qq__ ifAbsentPut: [OrderedCollection new]) add: (#(54 116 108 107 112 104 54 104 115 108 127 58 107 54 77 80 83 76 90 56 54 85 108 126 39 122 106 111 118 118 115 54 80 117 110 108 117 112 108 121 112 104 39 107 108 115 39 90 118 109 123 126 104 121 108 54 74 124 112 122 52 90 116 104 115 115 123 104 115 114 52 75 108 125 54 74 124 112 122 80 116 104 110 108 17 54 116 108 107 112 104 54 104 115 108 127 58 107 54 77 80 83 76 90 56 54 85 108 126 39 122 106 111 118 118 115 54 80 117 110 108 117 112 108 121 112 104 39 107 108 115 39 90 118 109 123 126 104 121 108 54 74 124 112 122 52 90 116 104 115 115 123 104 115 114 52 75 108 125 54 74 124 112 122 80 116 104 110 108 54 74 124 112 122 92 117 112 125 108 121 122 112 123 128 62 53 64 52 63 56 58 62 53 112 116 104 110 108 17 124 117 112 127 17 83 112 117 124 127 39 60 53 56 60 53 55 52 56 60 62 52 110 108 117 108 121 112 106 17 127 63 61 102 61 59 17 86 119 108 117 39 90 116 104 115 115 123 104 115 114 39 74 118 110 98 90 119 124 121 100 39 93 84 39 98 83 112 125 108 91 128 119 112 117 110 74 118 80 117 123 108 121 119 121 108 123 108 121 39 49 39 93 84 84 104 114 108 121 53 118 122 106 118 110 52 79 72 94 53 58 62 63 55 100 17 95 56 56 17 92 117 112 127 39 105 124 112 115 123 39 118 117 39 72 124 110 39 56 55 39 57 55 57 61 39 56 64 65 58 63 65 57 55 39 74 118 116 119 112 115 108 121 65 39 56 56 53 59 53 55 17 83 112 125 108 91 128 119 112 117 110 74 118 80 117 123 108 121 119 121 108 123 108 121 39 49 39 93 84 84 104 114 108 121 53 118 122 106 118 110 52 79 72 94 53 58 62 63 55 39 124 124 112 107 65 39 106 57 62 108 59 59 64 104 52 64 107 104 55 52 59 57 60 107 52 63 108 61 64 52 63 56 108 62 107 59 104 59 55 106 109 63 39 72 124 110 39 56 55 39 57 55 57 61 17 83 112 125 108 91 128 119 112 117 110 74 118 110 112 123 39 49 39 93 84 84 104 114 108 121 53 118 122 106 118 110 52 79 72 94 53 58 62 63 55 39 124 124 112 107 65 39 106 57 62 108 59 59 64 104 52 64 107 104 55 52 59 57 60 107 52 63 108 61 64 52 63 56 108 62 107 59 104 59 55 106 109 63 39 72 124 110 39 56 55 39 57 55 57 61 17 93 84 65 39 57 55 57 61 55 62 57 64 56 59 56 56 52 115 112 125 108 123 128 119 112 117 110 52 105 124 112 115 107 52 119 121 118 106 108 122 122 39 121 118 118 123 71 56 58 63 57 62 106 59 60 105 57 64 107 65 54 126 118 121 114 39 75 104 123 108 65 39 94 108 107 39 81 124 115 39 57 64 39 56 56 65 56 56 65 58 56 39 57 55 57 61 39 74 118 116 116 112 123 79 104 122 111 65 39 59 105 55 59 59 55 64 55 56 39 87 115 124 110 112 117 122 65 39 57 55 57 61 55 62 57 64 56 59 56 56 52 115 112 125 108 123 128 119 112 117 110 52 105 124 112 115 107 52 119 121 118 106 108 122 122 39 121 118 118 123 71 56 58 63 57 62 106 59 60 105 57 64 107 65 54 126 118 121 114 17 17 247 154 66 17 56 55 53 57 59 55 53 56 59 62 53 60 64 17 104 115 108 127 58 107 52 107 108 122 114 123 118 119 17 104 115 108 127 58 107 52 107 108 122 114 123 118 119 17 52 52 52 52 52 52 52 52 52 52 17 17 52 52 52 52 52 52 52 52 52 52 17 52 52 52 52 52 52 52 52 52 52 17 57 55 57 61 52 56 56 52 56 58 91 55 55 65 59 56 65 57 64 53 58 58 59 63 58 59 52 55 58 65 55 55 17 54 116 108 107 112 104 54 104 115 108 127 58 107 54 77 80 83 76 90 56 54 85 108 126 39 122 106 111 118 118 115 54 80 117 110 108 117 112 108 121 112 104 39 107 108 115 39 90 118 109 123 126 104 121 108 54 74 124 112 122 52 90 116 104 115 115 123 104 115 114 52 75 108 125 52 92 122 108 121 77 112 115 108 122 54 77 112 115 108 86 124 123 122 54 57 55 57 60 52 57 74 52 89 108 106 124 119 108 121 104 123 118 121 112 118 52 121 108 122 118 115 124 122 112 118 117 52 72 115 108 53 122 123 17 56 59 58 58 57 17 52 52 52 52 52 52 52 52 52 52 17 57 55 57 61 52 56 56 52 56 62 91 55 57 65 60 56 65 58 64 53 59 60 64 55 55 59 52 55 58 65 55 55 17 54 116 108 107 112 104 54 104 115 108 127 58 107 54 77 80 83 76 90 56 54 85 108 126 39 122 106 111 118 118 115 54 80 117 110 108 117 112 108 121 112 104 39 107 108 115 39 90 118 109 123 126 104 121 108 54 74 124 112 122 52 90 116 104 115 115 123 104 115 114 52 75 108 125 52 92 122 108 121 77 112 115 108 122 54 77 112 115 108 86 124 123 122 54 57 55 57 59 52 56 74 52 122 108 110 124 117 107 118 52 119 104 121 106 112 104 115 52 121 108 122 118 115 124 106 112 118 117 52 72 115 108 53 122 123 17 57 55 56 57 60 17 52 52 52 52 52 52 52 52 52 52 17 57 55 57 61 52 56 56 52 57 58 91 57 58 65 57 60 65 56 56 53 62 62 57 61 61 58 52 55 58 65 55 55 17 54 116 108 107 112 104 54 104 115 108 127 58 107 54 77 80 83 76 90 56 54 85 108 126 39 122 106 111 118 118 115 54 80 117 110 108 117 112 108 121 112 104 39 107 108 115 39 90 118 109 123 126 104 121 108 54 74 124 112 122 52 90 116 104 115 115 123 104 115 114 52 75 108 125 52 92 122 108 121 77 112 115 108 122 54 77 112 115 108 86 124 123 122 54 57 55 57 59 52 57 74 52 87 104 121 106 112 104 115 52 57 52 121 108 122 118 115 124 106 112 118 117 52 72 115 108 53 122 123 17 59 56 55 57 63 17 52 52 52 52 52 52 52 52 52 52 17 57 55 57 61 52 56 56 52 57 59 91 55 57 65 58 60 65 55 61 53 63 63 57 64 55 59 52 55 58 65 55 55 17 54 116 108 107 112 104 54 104 115 108 127 58 107 54 77 80 83 76 90 56 54 85 108 126 39 122 106 111 118 118 115 54 80 117 110 108 117 112 108 121 112 104 39 107 108 115 39 90 118 109 123 126 104 121 108 54 74 124 112 122 52 90 116 104 115 115 123 104 115 114 52 75 108 125 52 92 122 108 121 77 112 115 108 122 54 77 112 115 108 86 124 123 122 54 57 55 57 59 52 57 74 52 87 104 121 106 112 104 115 52 57 52 121 108 122 118 115 124 106 112 118 117 52 72 115 108 53 122 123 17 59 64 57 57 59 17 52 52 52 52 52 52 52 52 52 52 17 57 55 57 61 52 56 56 52 57 59 91 55 60 65 57 60 65 57 63 53 56 64 63 57 63 64 52 55 58 65 55 55 17 54 116 108 107 112 104 54 104 115 108 127 58 107 54 77 80 83 76 90 56 54 85 108 126 39 122 106 111 118 118 115 54 80 117 110 108 117 112 108 121 112 104 39 107 108 115 39 90 118 109 123 126 104 121 108 54 74 124 112 122 52 90 116 104 115 115 123 104 115 114 52 75 108 125 52 92 122 108 121 77 112 115 108 122 54 77 112 115 108 86 124 123 122 54 57 55 57 59 52 57 74 52 87 104 121 106 112 104 115 52 57 52 121 108 122 118 115 124 106 112 118 117 52 72 115 108 53 122 123 17 59 63 64 63 59 17 52 52 52 52 52 52 52 52 52 52 17 57 55 57 61 52 56 57 52 55 56 91 55 55 65 55 60 65 58 64 53 62 64 60 55 63 56 52 55 58 65 55 55 17 54 116 108 107 112 104 54 104 115 108 127 58 107 54 77 80 83 76 90 56 54 85 108 126 39 122 106 111 118 118 115 54 80 117 110 108 117 112 108 121 112 104 39 107 108 115 39 90 118 109 123 126 104 121 108 54 74 124 112 122 52 90 116 104 115 115 123 104 115 114 52 75 108 125 52 92 122 108 121 77 112 115 108 122 54 77 112 115 108 86 124 123 122 54 80 90 94 56 52 57 55 57 58 52 56 74 52 57 107 118 87 104 121 106 112 104 115 52 121 108 122 118 115 124 106 112 118 117 52 72 115 108 53 122 123 17 59 55 63 61 64 17 52 52 52 52 52 52 52 52 52 52 17 57 55 57 61 52 56 57 52 55 56 91 57 58 65 59 64 65 55 59 53 63 63 59 60 64 62 52 55 58 65 55 55 17 54 116 108 107 112 104 54 104 115 108 127 58 107 54 77 80 83 76 90 56 54 85 108 126 39 122 106 111 118 118 115 54 80 117 110 108 117 112 108 121 112 104 39 107 108 115 39 90 118 109 123 126 104 121 108 54 74 124 112 122 52 90 116 104 115 115 123 104 115 114 52 75 108 125 52 92 122 108 121 77 112 115 108 122 54 77 112 115 108 86 124 123 122 54 57 55 57 60 52 56 74 52 89 108 106 124 52 121 108 122 118 115 124 106 112 118 117 72 115 108 53 122 123 17 60 55 55 56 61 17 52 52 52 52 52 52 52 52 52 52 17 57 55 57 61 52 56 57 52 56 63 91 55 59 65 57 58 65 59 63 53 60 56 58 56 57 63 52 55 58 65 55 55 17 54 116 108 107 112 104 54 104 115 108 127 58 107 54 77 80 83 76 90 56 54 85 108 126 39 122 106 111 118 118 115 54 80 117 110 108 117 112 108 121 112 104 39 107 108 115 39 90 118 109 123 126 104 121 108 54 74 124 112 122 52 90 116 104 115 115 123 104 115 114 52 75 108 125 52 92 122 108 121 77 112 115 108 122 54 77 112 115 108 86 124 123 122 54 87 118 117 123 104 115 123 112 52 57 55 57 61 55 64 57 57 102 57 56 59 62 55 59 102 59 58 60 52 83 72 90 91 53 122 123 17 58 59 59 63 64 17 52 52 52 52 52 52 52 52 52 52 17 17))!