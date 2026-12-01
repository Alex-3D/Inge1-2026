!classDefinition: #DrivingAssistant category: #'ISW1-2023-1C-2doParcial'!
Object subclass: #DrivingAssistant
	instanceVariableNames: 'modoDeManejo velocidadActual sensorDeProximidad sensorDeVelocidad estadoBeep aceleradorEncendido frenando'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'ISW1-2023-1C-2doParcial'!

!DrivingAssistant methodsFor: 'initialize' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:44:13 am (UTC)'!
!methodProperties: {}!
initialize

	velocidadActual := 0 * kilometer/hour.
	estadoBeep := #turnOffProximityBeep.
	aceleradorEncendido := true.
	frenando := false.! !

!DrivingAssistant methodsFor: 'initialize' stamp: 'Alejandro Pontalti 30/Nov/2026, 8:31:06 am (UTC)'!
!methodProperties: {}!
initializeModoDeManejo: unModoDeManejo yConSensores: sensores 
	
	modoDeManejo := unModoDeManejo.
	sensorDeProximidad := sensores at: 1.
	sensorDeVelocidad := sensores at: 2.! !


!DrivingAssistant methodsFor: 'access' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:38:44 am (UTC)'!
!methodProperties: {}!
acceleradorConectado
	
	^aceleradorEncendido.! !

!DrivingAssistant methodsFor: 'access' stamp: 'Alejandro Pontalti 30/Nov/2026, 4:39:32 am (UTC)'!
!methodProperties: {}!
estadoBeepDeProximidad
	
	^estadoBeep.! !

!DrivingAssistant methodsFor: 'access' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:02:21 am (UTC)'!
!methodProperties: {}!
estadoBeepDeProximidad: unEstado
	
	estadoBeep := unEstado.! !

!DrivingAssistant methodsFor: 'access' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:43:46 am (UTC)'!
!methodProperties: {}!
frenando
	
	^frenando.! !

!DrivingAssistant methodsFor: 'access' stamp: 'Alejandro Pontalti 30/Nov/2026, 4:13:41 am (UTC)'!
!methodProperties: {}!
velocidadActual
	
	^velocidadActual.! !

!DrivingAssistant methodsFor: 'access' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:21:50 am (UTC)'!
!methodProperties: {}!
velocidadObjetivo
	
	^ modoDeManejo velocidadObjetivo.! !


!DrivingAssistant methodsFor: 'working' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:37:09 am (UTC)'!
!methodProperties: {}!
apagarAcelerador
	
	aceleradorEncendido := false.! !

!DrivingAssistant methodsFor: 'working' stamp: 'Alejandro Pontalti 1/Dec/2026, 2:11:54 am (UTC)'!
!methodProperties: {}!
dejarDeFrenar
	
	frenando := false.! !

!DrivingAssistant methodsFor: 'working' stamp: 'Alejandro Pontalti 1/Dec/2026, 2:15:11 am (UTC)'!
!methodProperties: {}!
encenderAcelerador
	
	aceleradorEncendido := true.! !

!DrivingAssistant methodsFor: 'working' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:43:14 am (UTC)'!
!methodProperties: {}!
frenar
	
	frenando := true.! !

!DrivingAssistant methodsFor: 'working' stamp: 'Alejandro Pontalti 1/Dec/2026, 2:33:38 am (UTC)'!
!methodProperties: {}!
keepSpeedAt: unaVelocidadObjetivo 
	
	velocidadActual := unaVelocidadObjetivo.! !

!DrivingAssistant methodsFor: 'working' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:38:12 am (UTC)'!
!methodProperties: {}!
reducirVelocidad: unaVelocidadARestar 
	
	velocidadActual := velocidadActual - unaVelocidadARestar.! !

!DrivingAssistant methodsFor: 'working' stamp: 'Alejandro Pontalti 1/Dec/2026, 2:05:41 am (UTC)'!
!methodProperties: {}!
tick
	
	| actualDMF distanciaAObstaculo |
	
	self actualizarVelocidadActual.
	distanciaAObstaculo := self actualizarSensorProximidad.
	actualDMF := self calcularDMF.
	self actualizarEstadoRiesgoProximidadYActuarUsandoDMF: actualDMF yDistanciaAlObstaculo: distanciaAObstaculo.! !


!DrivingAssistant methodsFor: 'testing - private' stamp: 'Alejandro Pontalti 30/Nov/2026, 4:49:25 am (UTC)'!
!methodProperties: {}!
sensores
	
	^{sensorDeProximidad. sensorDeVelocidad }.! !


!DrivingAssistant methodsFor: 'private' stamp: 'Alejandro Pontalti 30/Nov/2026, 8:53:54 am (UTC)'!
!methodProperties: {}!
actualizarBeepUsandoDMF: dmfActualizado yDistanciaAlObstaculo: distanciaObstaculo

	^ ((distanciaObstaculo > 0) and: distanciaObstaculo <= dmfActualizado) ifTrue: [^#dangerProximityBeep] ifFalse: [
		((distanciaObstaculo > dmfActualizado ) and: distanciaObstaculo <= (dmfActualizado*2)) ifTrue: [^#warningProximityBeep] ifFalse: [^#turnOffProximityBeep].
	].! !

!DrivingAssistant methodsFor: 'private' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:04:06 am (UTC)'!
!methodProperties: {}!
actualizarEstadoRiesgoProximidadYActuarUsandoDMF: dmfActualizado yDistanciaAlObstaculo: distanciaObstaculo

	^ ((distanciaObstaculo > 0) and: distanciaObstaculo <= dmfActualizado) ifTrue: [self ejecutarComportamientoParaDangerZone ] ifFalse: [
		((distanciaObstaculo > dmfActualizado ) and: distanciaObstaculo <= (dmfActualizado*2)) ifTrue: [self ejecutarComportamientoParaWarningZone] ifFalse: [^self ejecutarComportamientoParaSafeZone].
	].

	"^ ((distanciaObstaculo > 0) and: distanciaObstaculo <= dmfActualizado) ifTrue: [^#dangerProximityBeep] ifFalse: [
		((distanciaObstaculo > dmfActualizado ) and: distanciaObstaculo <= (dmfActualizado*2)) ifTrue: [^#warningProximityBeep] ifFalse: [^#turnOffProximityBeep].
	]."! !

!DrivingAssistant methodsFor: 'private' stamp: 'Alejandro Pontalti 1/Dec/2026, 2:05:14 am (UTC)'!
!methodProperties: {}!
actualizarSensorProximidad

	^ [^(sensorDeProximidad actualizarEstado) value ]on: Error do: [^Float infinity * meter].! !

!DrivingAssistant methodsFor: 'private' stamp: 'Alejandro Pontalti 1/Dec/2026, 2:03:32 am (UTC)'!
!methodProperties: {}!
actualizarVelocidadActual

	^ velocidadActual := sensorDeVelocidad actualizarVelocidadActual! !

!DrivingAssistant methodsFor: 'private' stamp: 'Alejandro Pontalti 30/Nov/2026, 9:01:18 am (UTC)'!
!methodProperties: {}!
calcularDMF

	^(velocidadActual^2) / (180000*kilometer / (hour^2)).! !

!DrivingAssistant methodsFor: 'private' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:00:46 am (UTC)'!
!methodProperties: {}!
ejecutarComportamientoParaDangerZone

	modoDeManejo ejecutarEstrategiaParaDangerZoneParaAssistant: self.! !

!DrivingAssistant methodsFor: 'private' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:04:37 am (UTC)'!
!methodProperties: {}!
ejecutarComportamientoParaSafeZone

	modoDeManejo ejecutarEstrategiaParaSafeZoneParaAssistant: self.! !

!DrivingAssistant methodsFor: 'private' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:04:57 am (UTC)'!
!methodProperties: {}!
ejecutarComportamientoParaWarningZone

	modoDeManejo ejecutarEstrategiaParaWarningZoneParaAssistant: self.! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'DrivingAssistant class' category: #'ISW1-2023-1C-2doParcial'!
DrivingAssistant class
	instanceVariableNames: ''!

!DrivingAssistant class methodsFor: 'instance creation' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:50:05 am (UTC)'!
!methodProperties: {}!
enModoDeManejoAsistidoConSensores: sensores yConVelocidadObjetivo: unObjetivo 
	
	|unModoDeManejo|

	unModoDeManejo := EstrategiaAsistido conVelocidadObjetivo: unObjetivo.
	^self new initializeModoDeManejo: unModoDeManejo yConSensores: sensores ! !

!DrivingAssistant class methodsFor: 'instance creation' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:18:57 am (UTC)'!
!methodProperties: {}!
enModoDeManejoAutomaticoConSensores: sensores yConVelocidadObjetivo: unObjetivo

	|unModoDeManejo|

	unModoDeManejo := EstrategiaAutomatico conVelocidadObjetivo: unObjetivo.
	^self new initializeModoDeManejo: unModoDeManejo yConSensores: sensores ! !

!DrivingAssistant class methodsFor: 'instance creation' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:09:32 am (UTC)'!
!methodProperties: {}!
enModoDeManejoManualConSensores: sensores 

	|unModoDeManejo|

	unModoDeManejo := EstrategiaManual new.
	^self new initializeModoDeManejo: unModoDeManejo yConSensores: sensores ! !



!classDefinition: #EstrategiaManejo category: #'ISW1-2023-1C-2doParcial'!
Object subclass: #EstrategiaManejo
	instanceVariableNames: 'velocidadObjetivo'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'ISW1-2023-1C-2doParcial'!

!EstrategiaManejo methodsFor: 'strategy' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:59:17 am (UTC)'!
!methodProperties: {}!
ejecutarEstrategiaParaDangerZoneParaAssistant: unAsistente

	self subclassResponsibility! !

!EstrategiaManejo methodsFor: 'strategy' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:59:26 am (UTC)'!
!methodProperties: {}!
ejecutarEstrategiaParaSafeZoneParaAssistant: unAsistente

	self subclassResponsibility! !

!EstrategiaManejo methodsFor: 'strategy' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:59:30 am (UTC)'!
!methodProperties: {}!
ejecutarEstrategiaParaWarningZoneParaAssistant: unAsistente

	self subclassResponsibility! !


!EstrategiaManejo methodsFor: 'access' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:59:53 am (UTC)'!
!methodProperties: {}!
velocidadObjetivo

	self subclassResponsibility! !


!EstrategiaManejo methodsFor: 'initialize' stamp: 'Alejandro Pontalti 1/Dec/2026, 2:01:18 am (UTC)'!
!methodProperties: {}!
initialize

	velocidadObjetivo := 0 * kilometer/hour.! !


!classDefinition: #EstrategiaAsistido category: #'ISW1-2023-1C-2doParcial'!
EstrategiaManejo subclass: #EstrategiaAsistido
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'ISW1-2023-1C-2doParcial'!

!EstrategiaAsistido methodsFor: 'initialize' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:50:28 am (UTC)'!
!methodProperties: {}!
initializeConVelocidadObjetivo: unObjetivo 
	
	velocidadObjetivo := unObjetivo.! !


!EstrategiaAsistido methodsFor: 'access' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:52:21 am (UTC)'!
!methodProperties: {}!
velocidadObjetivo
	
	^ velocidadObjetivo.! !


!EstrategiaAsistido methodsFor: 'strategy' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:54:53 am (UTC)'!
!methodProperties: {}!
ejecutarEstrategiaParaDangerZoneParaAssistant: unAsistente

	unAsistente estadoBeepDeProximidad: #dangerProximityBeep.
	unAsistente apagarAcelerador.
	unAsistente frenar.
	unAsistente reducirVelocidad: 10 * kilometer/hour.! !

!EstrategiaAsistido methodsFor: 'strategy' stamp: 'Alejandro Pontalti 1/Dec/2026, 2:33:38 am (UTC)'!
!methodProperties: {}!
ejecutarEstrategiaParaSafeZoneParaAssistant: unAsistente

	unAsistente estadoBeepDeProximidad: #turnOffProximityBeep.
	unAsistente dejarDeFrenar.
	unAsistente encenderAcelerador.
	unAsistente keepSpeedAt: velocidadObjetivo.! !

!EstrategiaAsistido methodsFor: 'strategy' stamp: 'Alejandro Pontalti 1/Dec/2026, 2:11:32 am (UTC)'!
!methodProperties: {}!
ejecutarEstrategiaParaWarningZoneParaAssistant: unAsistente

	unAsistente estadoBeepDeProximidad: #warningProximityBeep.
	unAsistente apagarAcelerador.
	unAsistente dejarDeFrenar.
	unAsistente reducirVelocidad: 5 * kilometer/hour.! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'EstrategiaAsistido class' category: #'ISW1-2023-1C-2doParcial'!
EstrategiaAsistido class
	instanceVariableNames: ''!

!EstrategiaAsistido class methodsFor: 'error' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:46:10 am (UTC)'!
!methodProperties: {}!
noHayVelocidadObjetivoEnManualDescroption
	
	^'No hay Velocidad Objetivo en Manual'! !


!EstrategiaAsistido class methodsFor: 'instance creation' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:52:03 am (UTC)'!
!methodProperties: {}!
conVelocidadObjetivo: unObjetivo 

	^self new initializeConVelocidadObjetivo: unObjetivo ! !


!classDefinition: #EstrategiaAutomatico category: #'ISW1-2023-1C-2doParcial'!
EstrategiaManejo subclass: #EstrategiaAutomatico
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'ISW1-2023-1C-2doParcial'!

!EstrategiaAutomatico methodsFor: 'initialize' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:21:22 am (UTC)'!
!methodProperties: {}!
initializeConVelocidadObjetivo: unObjetivo 
	
	velocidadObjetivo := unObjetivo.! !


!EstrategiaAutomatico methodsFor: 'access' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:22:02 am (UTC)'!
!methodProperties: {}!
velocidadObjetivo
	
	^ velocidadObjetivo.! !


!EstrategiaAutomatico methodsFor: 'strategy' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:42:50 am (UTC)'!
!methodProperties: {}!
ejecutarEstrategiaParaDangerZoneParaAssistant: unAsistente

	unAsistente apagarAcelerador.
	unAsistente frenar.
	unAsistente reducirVelocidad: 10 * kilometer/hour.! !

!EstrategiaAutomatico methodsFor: 'strategy' stamp: 'Alejandro Pontalti 1/Dec/2026, 2:33:38 am (UTC)'!
!methodProperties: {}!
ejecutarEstrategiaParaSafeZoneParaAssistant: unAsistente

	unAsistente dejarDeFrenar.
	unAsistente encenderAcelerador.
	unAsistente keepSpeedAt: velocidadObjetivo.! !

!EstrategiaAutomatico methodsFor: 'strategy' stamp: 'Alejandro Pontalti 1/Dec/2026, 2:21:41 am (UTC)'!
!methodProperties: {}!
ejecutarEstrategiaParaWarningZoneParaAssistant: unAsistente

	unAsistente apagarAcelerador.
	unAsistente reducirVelocidad: 5 * kilometer/hour.
	unAsistente dejarDeFrenar.! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'EstrategiaAutomatico class' category: #'ISW1-2023-1C-2doParcial'!
EstrategiaAutomatico class
	instanceVariableNames: ''!

!EstrategiaAutomatico class methodsFor: 'error' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:15:15 am (UTC)'!
!methodProperties: {}!
noHayVelocidadObjetivoEnManualDescroption
	
	^'No hay Velocidad Objetivo en Manual'! !


!EstrategiaAutomatico class methodsFor: 'instance creation' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:21:01 am (UTC)'!
!methodProperties: {}!
conVelocidadObjetivo: unObjetivo 

	^self new initializeConVelocidadObjetivo: unObjetivo.! !


!classDefinition: #EstrategiaManual category: #'ISW1-2023-1C-2doParcial'!
EstrategiaManejo subclass: #EstrategiaManual
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'ISW1-2023-1C-2doParcial'!


!EstrategiaManual methodsFor: 'access' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:22:54 am (UTC)'!
!methodProperties: {}!
velocidadObjetivo
	
	^ self error: EstrategiaManual noHayVelocidadObjetivoEnManualDescroption.! !



!EstrategiaManual methodsFor: 'strategy' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:01:56 am (UTC)'!
!methodProperties: {}!
ejecutarEstrategiaParaDangerZoneParaAssistant: unAsistente

	unAsistente estadoBeepDeProximidad: #dangerProximityBeep.! !

!EstrategiaManual methodsFor: 'strategy' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:06:46 am (UTC)'!
!methodProperties: {}!
ejecutarEstrategiaParaSafeZoneParaAssistant: unAsistente

	unAsistente estadoBeepDeProximidad: #turnOffProximityBeep.! !

!EstrategiaManual methodsFor: 'strategy' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:06:30 am (UTC)'!
!methodProperties: {}!
ejecutarEstrategiaParaWarningZoneParaAssistant: unAsistente

	unAsistente estadoBeepDeProximidad: #warningProximityBeep.! !


"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'EstrategiaManual class' category: #'ISW1-2023-1C-2doParcial'!
EstrategiaManual class
	instanceVariableNames: ''!


!EstrategiaManual class methodsFor: 'error' stamp: 'Alejandro Pontalti 1/Dec/2026, 12:48:38 am (UTC)'!
!methodProperties: {}!
noHayVelocidadObjetivoEnManualDescroption
	
	^'No hay Velocidad Objetivo en Manual'! !


!classDefinition: #SensorProximidad category: #'ISW1-2023-1C-2doParcial'!
Object subclass: #SensorProximidad
	instanceVariableNames: 'distanciaObstaculo'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'ISW1-2023-1C-2doParcial'!

!SensorProximidad methodsFor: 'initialize' stamp: 'Alejandro Pontalti 30/Nov/2026, 9:51:11 pm (UTC)'!
!methodProperties: {}!
initialize

	distanciaObstaculo := [^self error: SensorProximidad aunNoHayDistanciasMedidasDescripcion].! !


!SensorProximidad methodsFor: 'simulation' stamp: 'Alejandro Pontalti 30/Nov/2026, 8:43:03 am (UTC)'!
!methodProperties: {}!
actualizarEstado
	
	^ distanciaObstaculo.! !

!SensorProximidad methodsFor: 'simulation' stamp: 'Alejandro Pontalti 30/Nov/2026, 8:45:52 am (UTC)'!
!methodProperties: {}!
seDetectoObstculoADistancia: unaDistancia 
	
	distanciaObstaculo := unaDistancia.! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'SensorProximidad class' category: #'ISW1-2023-1C-2doParcial'!
SensorProximidad class
	instanceVariableNames: ''!

!SensorProximidad class methodsFor: 'error' stamp: 'Alejandro Pontalti 30/Nov/2026, 9:48:19 pm (UTC)'!
!methodProperties: {}!
aunNoHayDistanciasMedidasDescripcion

	^'Aun no hay ninguna distancia Medida'.! !


!classDefinition: #SensorVelocidad category: #'ISW1-2023-1C-2doParcial'!
Object subclass: #SensorVelocidad
	instanceVariableNames: 'velocidad'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'ISW1-2023-1C-2doParcial'!

!SensorVelocidad methodsFor: 'initialize' stamp: 'Alejandro Pontalti 30/Nov/2026, 11:59:00 pm (UTC)'!
!methodProperties: {}!
initialize

	velocidad := 0 * kilometer/hour.! !


!SensorVelocidad methodsFor: 'simulation' stamp: 'Alejandro Pontalti 30/Nov/2026, 4:33:01 am (UTC)'!
!methodProperties: {}!
actualizarVelocidadActual
	
	^velocidad.! !

!SensorVelocidad methodsFor: 'simulation' stamp: 'Alejandro Pontalti 30/Nov/2026, 4:30:37 am (UTC)'!
!methodProperties: {}!
seAceleroConVelocidad: unaVelocidad 
	
	velocidad := unaVelocidad.! !


!classDefinition: #DrivingAssistantTest category: #'ISW1-2023-1C-2doParcial'!
TestCase subclass: #DrivingAssistantTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'ISW1-2023-1C-2doParcial'!

!DrivingAssistantTest methodsFor: 'test' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:07:39 am (UTC)'!
!methodProperties: {}!
test01AutoManualArrancaConVCeroBeepApagadoAcceleradorOnFrenosConectados

	| unAsistente unSensorDeProximidad unSensorDeVelocidad |
	
	unSensorDeProximidad := SensorProximidad new.
	unSensorDeVelocidad := SensorVelocidad new.
	unAsistente := DrivingAssistant enModoDeManejoManualConSensores: {unSensorDeProximidad. unSensorDeVelocidad}.
	
	self assert: unAsistente velocidadActual equals: (0*kilometer/hour).
	self assert: unAsistente estadoBeepDeProximidad equals: #turnOffProximityBeep.
	self assert: unAsistente acceleradorConectado.
	self deny: unAsistente frenando.
	self assert: unAsistente sensores size equals: 2.
	self assert: ((unAsistente sensores at: 1) isKindOf: SensorProximidad).
	self assert: ((unAsistente sensores at: 2) isKindOf: SensorVelocidad).
	
	self should:  [unAsistente velocidadObjetivo ]
	raise: Error - MessageNotUnderstood 
	withExceptionDo: [:anError |
		self assert: anError messageText equals: EstrategiaManual noHayVelocidadObjetivoEnManualDescroption.
	]! !

!DrivingAssistantTest methodsFor: 'test' stamp: 'Alejandro Pontalti 1/Dec/2026, 12:22:38 am (UTC)'!
!methodProperties: {}!
test02AutoManualAcceleraYElSensorDeVelocidadActualiza

	| unAsistente unSensorDeProximidad unSensorDeVelocidad |
	
	unSensorDeProximidad := SensorProximidad new.
	unSensorDeVelocidad := SensorVelocidad new.
	unAsistente := DrivingAssistant enModoDeManejoManualConSensores: {unSensorDeProximidad. unSensorDeVelocidad}.
	unSensorDeVelocidad seAceleroConVelocidad: 25*kilometer/hour.
	unSensorDeProximidad seDetectoObstculoADistancia: 0.056*kilometer.
	
	unAsistente tick.
	
	self assert: unAsistente velocidadActual equals: (25*kilometer/hour).
	
	
	! !

!DrivingAssistantTest methodsFor: 'test' stamp: 'Alejandro Pontalti 1/Dec/2026, 12:22:44 am (UTC)'!
!methodProperties: {}!
test03AutoManualAcceleraA100YElSensorDeProximidadDetectaObstaculoPasaAWarning

	| unAsistente unSensorDeProximidad unSensorDeVelocidad |
	
	unSensorDeProximidad := SensorProximidad new.
	unSensorDeVelocidad := SensorVelocidad new.
	unAsistente := DrivingAssistant enModoDeManejoManualConSensores: {unSensorDeProximidad. unSensorDeVelocidad}.
	unSensorDeVelocidad seAceleroConVelocidad: 100 * kilometer/hour.
	unSensorDeProximidad seDetectoObstculoADistancia: 0.056*kilometer.
	
	unAsistente tick.
	
	self assert: unAsistente velocidadActual equals: (100*kilometer/hour).
	self assert: unAsistente estadoBeepDeProximidad equals: #warningProximityBeep.
	
	
	! !

!DrivingAssistantTest methodsFor: 'test' stamp: 'Alejandro Pontalti 1/Dec/2026, 12:23:00 am (UTC)'!
!methodProperties: {}!
test04AutoManualAcceleraA100YElSensorDeProximidadDetectaObstaculoPasaADanger

	| unAsistente unSensorDeProximidad unSensorDeVelocidad |
	
	unSensorDeProximidad := SensorProximidad new.
	unSensorDeVelocidad := SensorVelocidad new.
	unAsistente := DrivingAssistant enModoDeManejoManualConSensores: {unSensorDeProximidad. unSensorDeVelocidad}.
	unSensorDeVelocidad seAceleroConVelocidad: 100 * kilometer/hour.
	unSensorDeProximidad seDetectoObstculoADistancia: 0.05555 *kilometer.
	
	unAsistente tick.
	
	self assert: unAsistente velocidadActual equals: (100*kilometer/hour).
	self assert: unAsistente estadoBeepDeProximidad equals: #dangerProximityBeep.
	
	
	! !

!DrivingAssistantTest methodsFor: 'test' stamp: 'Alejandro Pontalti 1/Dec/2026, 12:23:06 am (UTC)'!
!methodProperties: {}!
test05AutoManualAcceleraA100YElSensorDeProximidadDetectaObstaculoMuyLejosSigueEnOff

	| unAsistente unSensorDeProximidad unSensorDeVelocidad |
	
	unSensorDeProximidad := SensorProximidad new.
	unSensorDeVelocidad := SensorVelocidad new.
	unAsistente := DrivingAssistant enModoDeManejoManualConSensores: {unSensorDeProximidad. unSensorDeVelocidad}.
	unSensorDeVelocidad seAceleroConVelocidad: 100 * kilometer/hour.
	unSensorDeProximidad seDetectoObstculoADistancia: 1 *kilometer.
	
	unAsistente tick.
	
	self assert: unAsistente velocidadActual equals: (100*kilometer/hour).
	self assert: unAsistente estadoBeepDeProximidad equals: #turnOffProximityBeep.
	
	
	! !

!DrivingAssistantTest methodsFor: 'test' stamp: 'Alejandro Pontalti 1/Dec/2026, 12:23:12 am (UTC)'!
!methodProperties: {}!
test06AutoManualArrancaYActualizaSensorProximidadCuandoAunNoHayMedicionesMantieneBeepOff

	| unAsistente unSensorDeProximidad unSensorDeVelocidad |
	
	unSensorDeProximidad := SensorProximidad new.
	unSensorDeVelocidad := SensorVelocidad new.
	unAsistente := DrivingAssistant enModoDeManejoManualConSensores: {unSensorDeProximidad. unSensorDeVelocidad}.
	
	unAsistente tick.
	
	self assert: unAsistente estadoBeepDeProximidad equals: #turnOffProximityBeep.! !

!DrivingAssistantTest methodsFor: 'test' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:20:04 am (UTC)'!
!methodProperties: {}!
test07AutoAutomaticoArrancaConVCeroBeepApagadoAcceleradorOnFrenosConectadosYVelocidadObjetivo

	| unAsistente unSensorDeProximidad unSensorDeVelocidad |
	
	
	unSensorDeProximidad := SensorProximidad new.
	unSensorDeVelocidad := SensorVelocidad new.
	unAsistente := DrivingAssistant enModoDeManejoAutomaticoConSensores: {unSensorDeProximidad. unSensorDeVelocidad} yConVelocidadObjetivo: 100 * kilometer/hour.
	
	self assert: unAsistente velocidadActual equals: (0*kilometer/hour).
	self assert: unAsistente estadoBeepDeProximidad equals: #turnOffProximityBeep.
	self assert: unAsistente acceleradorConectado.
	self deny: unAsistente frenando.
	self assert: unAsistente sensores size equals: 2.
	self assert: ((unAsistente sensores at: 1) isKindOf: SensorProximidad).
	self assert: ((unAsistente sensores at: 2) isKindOf: SensorVelocidad).
	
	self assert: unAsistente velocidadObjetivo equals: 100 * kilometer/hour.
	! !

!DrivingAssistantTest methodsFor: 'test' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:25:52 am (UTC)'!
!methodProperties: {}!
test08AutoAutomaticoSinObstaculosAceleraAVelocidadObjetivo

	| unAsistente unSensorDeProximidad unSensorDeVelocidad |
	
	
	unSensorDeProximidad := SensorProximidad new.
	unSensorDeVelocidad := SensorVelocidad new.
	unAsistente := DrivingAssistant enModoDeManejoAutomaticoConSensores: {unSensorDeProximidad. unSensorDeVelocidad} yConVelocidadObjetivo: 100 * kilometer/hour.
	
	unAsistente tick.
	
	self assert: unAsistente velocidadObjetivo equals: 100 * kilometer/hour.
	self assert: unAsistente velocidadActual equals: unAsistente velocidadObjetivo.
	! !

!DrivingAssistantTest methodsFor: 'test' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:34:09 am (UTC)'!
!methodProperties: {}!
test09AutoAutomaticoAcceleraA100YElSensorDeProximidadDetectaObstaculoPasaAWarning

	| unAsistente unSensorDeProximidad unSensorDeVelocidad |
	
	unSensorDeProximidad := SensorProximidad new.
	unSensorDeVelocidad := SensorVelocidad new.
	unAsistente := DrivingAssistant enModoDeManejoAutomaticoConSensores: {unSensorDeProximidad. unSensorDeVelocidad} yConVelocidadObjetivo: 100 * kilometer/hour.
	unSensorDeVelocidad seAceleroConVelocidad: 100 * kilometer/hour.
	unSensorDeProximidad seDetectoObstculoADistancia: 0.056*kilometer.
	
	unAsistente tick.
	
	self assert: unAsistente velocidadActual equals: (95*kilometer/hour).
	self deny: unAsistente acceleradorConectado.
	self deny: unAsistente frenando.
	
	
	! !

!DrivingAssistantTest methodsFor: 'test' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:41:07 am (UTC)'!
!methodProperties: {}!
test10AutoAutomaticoAcceleraA100YElSensorDeProximidadDetectaObstaculoPasaADanger

	| unAsistente unSensorDeProximidad unSensorDeVelocidad |
	
	unSensorDeProximidad := SensorProximidad new.
	unSensorDeVelocidad := SensorVelocidad new.
	unAsistente := DrivingAssistant enModoDeManejoAutomaticoConSensores: {unSensorDeProximidad. unSensorDeVelocidad} yConVelocidadObjetivo: 100 * kilometer/hour.
	unSensorDeVelocidad seAceleroConVelocidad: 100 * kilometer/hour.
	unSensorDeProximidad seDetectoObstculoADistancia: 0.055*kilometer.
	
	unAsistente tick.
	
	self assert: unAsistente velocidadActual equals: (90*kilometer/hour).
	self deny: unAsistente acceleradorConectado.
	self assert: unAsistente frenando.
	
	
	! !

!DrivingAssistantTest methodsFor: 'test' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:46:33 am (UTC)'!
!methodProperties: {}!
test11AutoAsistidoArrancaConVCeroBeepApagadoAcceleradorOnFrenosConectadosYVelocidadObjetivo

	| unAsistente unSensorDeProximidad unSensorDeVelocidad |
	
	
	unSensorDeProximidad := SensorProximidad new.
	unSensorDeVelocidad := SensorVelocidad new.
	unAsistente := DrivingAssistant enModoDeManejoAsistidoConSensores: {unSensorDeProximidad. unSensorDeVelocidad} yConVelocidadObjetivo: 100 * kilometer/hour.
	
	self assert: unAsistente velocidadActual equals: (0*kilometer/hour).
	self assert: unAsistente estadoBeepDeProximidad equals: #turnOffProximityBeep.
	self assert: unAsistente acceleradorConectado.
	self deny: unAsistente frenando.
	self assert: unAsistente sensores size equals: 2.
	self assert: ((unAsistente sensores at: 1) isKindOf: SensorProximidad).
	self assert: ((unAsistente sensores at: 2) isKindOf: SensorVelocidad).
	
	self assert: unAsistente velocidadObjetivo equals: 100 * kilometer/hour.
	! !

!DrivingAssistantTest methodsFor: 'test' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:56:39 am (UTC)'!
!methodProperties: {}!
test12AutoAsistidoSinObstaculosAceleraAVelocidadObjetivo

	| unAsistente unSensorDeProximidad unSensorDeVelocidad |
	
	
	unSensorDeProximidad := SensorProximidad new.
	unSensorDeVelocidad := SensorVelocidad new.
	unAsistente := DrivingAssistant enModoDeManejoAsistidoConSensores: {unSensorDeProximidad. unSensorDeVelocidad} yConVelocidadObjetivo: 100 * kilometer/hour.
	
	unAsistente tick.
	
	self assert: unAsistente velocidadObjetivo equals: 100 * kilometer/hour.
	self assert: unAsistente velocidadActual equals: unAsistente velocidadObjetivo.
	self assert: unAsistente estadoBeepDeProximidad equals: #turnOffProximityBeep.
	! !

!DrivingAssistantTest methodsFor: 'test' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:56:52 am (UTC)'!
!methodProperties: {}!
test13AutoAsistidoAcceleraA100YElSensorDeProximidadDetectaObstaculoPasaAWarning

	| unAsistente unSensorDeProximidad unSensorDeVelocidad |
	
	unSensorDeProximidad := SensorProximidad new.
	unSensorDeVelocidad := SensorVelocidad new.
	unAsistente := DrivingAssistant enModoDeManejoAsistidoConSensores: {unSensorDeProximidad. unSensorDeVelocidad} yConVelocidadObjetivo: 100 * kilometer/hour.
	unSensorDeVelocidad seAceleroConVelocidad: 100 * kilometer/hour.
	unSensorDeProximidad seDetectoObstculoADistancia: 0.056*kilometer.
	
	unAsistente tick.
	
	self assert: unAsistente velocidadActual equals: (95*kilometer/hour).
	self deny: unAsistente acceleradorConectado.
	self deny: unAsistente frenando.
	self assert: unAsistente estadoBeepDeProximidad equals: #warningProximityBeep.
	
	
	! !

!DrivingAssistantTest methodsFor: 'test' stamp: 'Alejandro Pontalti 1/Dec/2026, 1:58:03 am (UTC)'!
!methodProperties: {}!
test14AutoAsistidoAcceleraA100YElSensorDeProximidadDetectaObstaculoPasaADanger

	| unAsistente unSensorDeProximidad unSensorDeVelocidad |
	
	unSensorDeProximidad := SensorProximidad new.
	unSensorDeVelocidad := SensorVelocidad new.
	unAsistente := DrivingAssistant enModoDeManejoAsistidoConSensores: {unSensorDeProximidad. unSensorDeVelocidad} yConVelocidadObjetivo: 100 * kilometer/hour.
	unSensorDeVelocidad seAceleroConVelocidad: 100 * kilometer/hour.
	unSensorDeProximidad seDetectoObstculoADistancia: 0.055*kilometer.
	
	unAsistente tick.
	
	self assert: unAsistente velocidadActual equals: (90*kilometer/hour).
	self deny: unAsistente acceleradorConectado.
	self assert: unAsistente frenando.
	self assert: unAsistente estadoBeepDeProximidad equals: #dangerProximityBeep.
	
	
	! !

!DrivingAssistantTest methodsFor: 'test' stamp: 'Alejandro Pontalti 1/Dec/2026, 2:09:51 am (UTC)'!
!methodProperties: {}!
test15AutoAsistidoAcceleraA100YElSensorDeProximidadDetectaObstaculoPasaADangerYPasaAWarnigAlSiguienteTick

	| unAsistente unSensorDeProximidad unSensorDeVelocidad |
	
	unSensorDeProximidad := SensorProximidad new.
	unSensorDeVelocidad := SensorVelocidad new.
	unAsistente := DrivingAssistant enModoDeManejoAsistidoConSensores: {unSensorDeProximidad. unSensorDeVelocidad} yConVelocidadObjetivo: 100 * kilometer/hour.
	unSensorDeVelocidad seAceleroConVelocidad: 100 * kilometer/hour.
	unSensorDeProximidad seDetectoObstculoADistancia: 0.055*kilometer.
	
	unAsistente tick.
	unSensorDeVelocidad seAceleroConVelocidad: 90 * kilometer/hour.
	unSensorDeProximidad seDetectoObstculoADistancia: 0.056*kilometer.
	unAsistente tick.
	
	self assert: unAsistente velocidadActual equals: (85*kilometer/hour).
	self deny: unAsistente acceleradorConectado.
	self deny: unAsistente frenando.
	self assert: unAsistente estadoBeepDeProximidad equals: #warningProximityBeep.
	
	
	! !

!DrivingAssistantTest methodsFor: 'test' stamp: 'Alejandro Pontalti 1/Dec/2026, 2:13:50 am (UTC)'!
!methodProperties: {}!
test16AutoAsistidoAcceleraA100YElSensorDeProximidadDetectaObstaculoPasaADangerYPasaASafeAlSiguienteTick

	| unAsistente unSensorDeProximidad unSensorDeVelocidad |
	
	unSensorDeProximidad := SensorProximidad new.
	unSensorDeVelocidad := SensorVelocidad new.
	unAsistente := DrivingAssistant enModoDeManejoAsistidoConSensores: {unSensorDeProximidad. unSensorDeVelocidad} yConVelocidadObjetivo: 100 * kilometer/hour.
	unSensorDeVelocidad seAceleroConVelocidad: 100 * kilometer/hour.
	unSensorDeProximidad seDetectoObstculoADistancia: 0.055*kilometer.
	
	unAsistente tick.
	unSensorDeVelocidad seAceleroConVelocidad: 90 * kilometer/hour.
	unSensorDeProximidad seDetectoObstculoADistancia: 1*kilometer.
	unAsistente tick.
	
	self assert: unAsistente velocidadActual equals: (100*kilometer/hour).
	self assert: unAsistente acceleradorConectado.
	self deny: unAsistente frenando.
	self assert: unAsistente estadoBeepDeProximidad equals: #turnOffProximityBeep.
	
	
	! !

!DrivingAssistantTest methodsFor: 'test' stamp: 'Alejandro Pontalti 1/Dec/2026, 2:15:53 am (UTC)'!
!methodProperties: {}!
test17AutoAsistidoAcceleraA100YElSensorDeProximidadDetectaObstaculoPasaAWarningYPasaASafeAlSiguienteTick

	| unAsistente unSensorDeProximidad unSensorDeVelocidad |
	
	unSensorDeProximidad := SensorProximidad new.
	unSensorDeVelocidad := SensorVelocidad new.
	unAsistente := DrivingAssistant enModoDeManejoAsistidoConSensores: {unSensorDeProximidad. unSensorDeVelocidad} yConVelocidadObjetivo: 100 * kilometer/hour.
	unSensorDeVelocidad seAceleroConVelocidad: 100 * kilometer/hour.
	unSensorDeProximidad seDetectoObstculoADistancia: 0.056*kilometer.
	
	unAsistente tick.
	unSensorDeVelocidad seAceleroConVelocidad: 95 * kilometer/hour.
	unSensorDeProximidad seDetectoObstculoADistancia: 1*kilometer.
	unAsistente tick.
	
	self assert: unAsistente velocidadActual equals: (100*kilometer/hour).
	self assert: unAsistente acceleradorConectado.
	self deny: unAsistente frenando.
	self assert: unAsistente estadoBeepDeProximidad equals: #turnOffProximityBeep.
	
	
	! !

!DrivingAssistantTest methodsFor: 'test' stamp: 'Alejandro Pontalti 1/Dec/2026, 2:18:45 am (UTC)'!
!methodProperties: {}!
test18AutoAsistidoAcceleraA100YElSensorDeProximidadDetectaObstaculoPasaAWarningYPasaADangerAlSiguienteTick

	| unAsistente unSensorDeProximidad unSensorDeVelocidad |
	
	unSensorDeProximidad := SensorProximidad new.
	unSensorDeVelocidad := SensorVelocidad new.
	unAsistente := DrivingAssistant enModoDeManejoAsistidoConSensores: {unSensorDeProximidad. unSensorDeVelocidad} yConVelocidadObjetivo: 100 * kilometer/hour.
	unSensorDeVelocidad seAceleroConVelocidad: 100 * kilometer/hour.
	unSensorDeProximidad seDetectoObstculoADistancia: 0.056*kilometer.
	
	unAsistente tick.
	unSensorDeVelocidad seAceleroConVelocidad: 95 * kilometer/hour.
	unSensorDeProximidad seDetectoObstculoADistancia: 0.040*kilometer.
	unAsistente tick.
	
	self assert: unAsistente velocidadActual equals: (85*kilometer/hour).
	self deny: unAsistente acceleradorConectado.
	self assert: unAsistente frenando.
	self assert: unAsistente estadoBeepDeProximidad equals: #dangerProximityBeep.
	
	
	! !

!DrivingAssistantTest methodsFor: 'test' stamp: 'Alejandro Pontalti 1/Dec/2026, 2:20:28 am (UTC)'!
!methodProperties: {}!
test19AutoAutomaticoAcceleraA100YElSensorDeProximidadDetectaObstaculoPasaADangerYPasaAWarnigAlSiguienteTick

	| unAsistente unSensorDeProximidad unSensorDeVelocidad |
	
	unSensorDeProximidad := SensorProximidad new.
	unSensorDeVelocidad := SensorVelocidad new.
	unAsistente := DrivingAssistant enModoDeManejoAutomaticoConSensores: {unSensorDeProximidad. unSensorDeVelocidad} yConVelocidadObjetivo: 100 * kilometer/hour.
	unSensorDeVelocidad seAceleroConVelocidad: 100 * kilometer/hour.
	unSensorDeProximidad seDetectoObstculoADistancia: 0.055*kilometer.
	
	unAsistente tick.
	unSensorDeVelocidad seAceleroConVelocidad: 90 * kilometer/hour.
	unSensorDeProximidad seDetectoObstculoADistancia: 0.056*kilometer.
	unAsistente tick.
	
	self assert: unAsistente velocidadActual equals: (85*kilometer/hour).
	self deny: unAsistente acceleradorConectado.
	self deny: unAsistente frenando.
	
	
	! !

!DrivingAssistantTest methodsFor: 'test' stamp: 'Alejandro Pontalti 1/Dec/2026, 2:22:34 am (UTC)'!
!methodProperties: {}!
test20AutoAutomaticoAcceleraA100YElSensorDeProximidadDetectaObstaculoPasaADangerYPasaASafeAlSiguienteTick

	| unAsistente unSensorDeProximidad unSensorDeVelocidad |
	
	unSensorDeProximidad := SensorProximidad new.
	unSensorDeVelocidad := SensorVelocidad new.
	unAsistente := DrivingAssistant enModoDeManejoAutomaticoConSensores: {unSensorDeProximidad. unSensorDeVelocidad} yConVelocidadObjetivo: 100 * kilometer/hour.
	unSensorDeVelocidad seAceleroConVelocidad: 100 * kilometer/hour.
	unSensorDeProximidad seDetectoObstculoADistancia: 0.055*kilometer.
	
	unAsistente tick.
	unSensorDeVelocidad seAceleroConVelocidad: 90 * kilometer/hour.
	unSensorDeProximidad seDetectoObstculoADistancia: 1*kilometer.
	unAsistente tick.
	
	self assert: unAsistente velocidadActual equals: (100*kilometer/hour).
	self assert: unAsistente acceleradorConectado.
	self deny: unAsistente frenando.
	
	
	! !

!DrivingAssistantTest methodsFor: 'test' stamp: 'Alejandro Pontalti 1/Dec/2026, 2:25:53 am (UTC)'!
!methodProperties: {}!
test21AutoAutomaticoAcceleraA100YElSensorDeProximidadDetectaObstaculoPasaAWarningYPasaASafeAlSiguienteTick

	| unAsistente unSensorDeProximidad unSensorDeVelocidad |
	
	unSensorDeProximidad := SensorProximidad new.
	unSensorDeVelocidad := SensorVelocidad new.
	unAsistente := DrivingAssistant enModoDeManejoAutomaticoConSensores: {unSensorDeProximidad. unSensorDeVelocidad} yConVelocidadObjetivo: 100 * kilometer/hour.
	unSensorDeVelocidad seAceleroConVelocidad: 100 * kilometer/hour.
	unSensorDeProximidad seDetectoObstculoADistancia: 0.056*kilometer.
	
	unAsistente tick.
	unSensorDeVelocidad seAceleroConVelocidad: 95 * kilometer/hour.
	unSensorDeProximidad seDetectoObstculoADistancia: 1*kilometer.
	unAsistente tick.
	
	self assert: unAsistente velocidadActual equals: (100*kilometer/hour).
	self assert: unAsistente acceleradorConectado.
	self deny: unAsistente frenando.
	
	
	! !

!DrivingAssistantTest methodsFor: 'test' stamp: 'Alejandro Pontalti 1/Dec/2026, 2:26:50 am (UTC)'!
!methodProperties: {}!
test22AutoAutomaticoAcceleraA100YElSensorDeProximidadDetectaObstaculoPasaAWarningYPasaADangerAlSiguienteTick

	| unAsistente unSensorDeProximidad unSensorDeVelocidad |
	
	unSensorDeProximidad := SensorProximidad new.
	unSensorDeVelocidad := SensorVelocidad new.
	unAsistente := DrivingAssistant enModoDeManejoAsistidoConSensores: {unSensorDeProximidad. unSensorDeVelocidad} yConVelocidadObjetivo: 100 * kilometer/hour.
	unSensorDeVelocidad seAceleroConVelocidad: 100 * kilometer/hour.
	unSensorDeProximidad seDetectoObstculoADistancia: 0.056*kilometer.
	
	unAsistente tick.
	unSensorDeVelocidad seAceleroConVelocidad: 95 * kilometer/hour.
	unSensorDeProximidad seDetectoObstculoADistancia: 0.040*kilometer.
	unAsistente tick.
	
	self assert: unAsistente velocidadActual equals: (85*kilometer/hour).
	self deny: unAsistente acceleradorConectado.
	self assert: unAsistente frenando.
	
	
	! !

!DrivingAssistantTest methodsFor: 'test' stamp: 'Alejandro Pontalti 1/Dec/2026, 2:28:39 am (UTC)'!
!methodProperties: {}!
test23AutoManualAcceleraA100YElSensorDeProximidadDetectaObstaculoPasaADangerYPasaAWarnigAlSiguienteTick

	| unAsistente unSensorDeProximidad unSensorDeVelocidad |
	
	unSensorDeProximidad := SensorProximidad new.
	unSensorDeVelocidad := SensorVelocidad new.
	unAsistente := DrivingAssistant enModoDeManejoManualConSensores: {unSensorDeProximidad. unSensorDeVelocidad}.
	unSensorDeVelocidad seAceleroConVelocidad: 100 * kilometer/hour.
	unSensorDeProximidad seDetectoObstculoADistancia: 0.055*kilometer.
	
	unAsistente tick.
	unSensorDeVelocidad seAceleroConVelocidad: 87 * kilometer/hour.
	unSensorDeProximidad seDetectoObstculoADistancia: 0.056*kilometer.
	unAsistente tick.
	
	self assert: unAsistente estadoBeepDeProximidad equals: #warningProximityBeep.
	
	
	! !

!DrivingAssistantTest methodsFor: 'test' stamp: 'Alejandro Pontalti 1/Dec/2026, 2:29:46 am (UTC)'!
!methodProperties: {}!
test24AutoManualAcceleraA100YElSensorDeProximidadDetectaObstaculoPasaADangerYPasaASafeAlSiguienteTick

	| unAsistente unSensorDeProximidad unSensorDeVelocidad |
	
	unSensorDeProximidad := SensorProximidad new.
	unSensorDeVelocidad := SensorVelocidad new.
	unAsistente := DrivingAssistant enModoDeManejoManualConSensores: {unSensorDeProximidad. unSensorDeVelocidad}.
	unSensorDeVelocidad seAceleroConVelocidad: 100 * kilometer/hour.
	unSensorDeProximidad seDetectoObstculoADistancia: 0.055*kilometer.
	
	unAsistente tick.
	unSensorDeVelocidad seAceleroConVelocidad: 71 * kilometer/hour.
	unSensorDeProximidad seDetectoObstculoADistancia: 1*kilometer.
	unAsistente tick.
	
	self assert: unAsistente estadoBeepDeProximidad equals: #turnOffProximityBeep.
	
	
	! !

!DrivingAssistantTest methodsFor: 'test' stamp: 'Alejandro Pontalti 1/Dec/2026, 2:30:22 am (UTC)'!
!methodProperties: {}!
test25AutoManualAcceleraA100YElSensorDeProximidadDetectaObstaculoPasaAWarningYPasaASafeAlSiguienteTick

	| unAsistente unSensorDeProximidad unSensorDeVelocidad |
	
	unSensorDeProximidad := SensorProximidad new.
	unSensorDeVelocidad := SensorVelocidad new.
	unAsistente := DrivingAssistant enModoDeManejoManualConSensores: {unSensorDeProximidad. unSensorDeVelocidad}.
	unSensorDeVelocidad seAceleroConVelocidad: 100 * kilometer/hour.
	unSensorDeProximidad seDetectoObstculoADistancia: 0.056*kilometer.
	
	unAsistente tick.
	unSensorDeVelocidad seAceleroConVelocidad: 40 * kilometer/hour.
	unSensorDeProximidad seDetectoObstculoADistancia: 1*kilometer.
	unAsistente tick.
	

	self assert: unAsistente estadoBeepDeProximidad equals: #turnOffProximityBeep.
	
	
	! !

!DrivingAssistantTest methodsFor: 'test' stamp: 'Alejandro Pontalti 1/Dec/2026, 2:31:10 am (UTC)'!
!methodProperties: {}!
test26AutoManualAcceleraA100YElSensorDeProximidadDetectaObstaculoPasaAWarningYPasaADangerAlSiguienteTick

	| unAsistente unSensorDeProximidad unSensorDeVelocidad |
	
	unSensorDeProximidad := SensorProximidad new.
	unSensorDeVelocidad := SensorVelocidad new.
	unAsistente := DrivingAssistant enModoDeManejoAsistidoConSensores: {unSensorDeProximidad. unSensorDeVelocidad} yConVelocidadObjetivo: 100 * kilometer/hour.
	unSensorDeVelocidad seAceleroConVelocidad: 100 * kilometer/hour.
	unSensorDeProximidad seDetectoObstculoADistancia: 0.056*kilometer.
	
	unAsistente tick.
	unSensorDeVelocidad seAceleroConVelocidad: 100 * kilometer/hour.
	unSensorDeProximidad seDetectoObstculoADistancia: 0.040*kilometer.
	unAsistente tick.
	
	self assert: unAsistente estadoBeepDeProximidad equals: #dangerProximityBeep.
	
	
	! !
(Smalltalk at: #qq__ ifAbsentPut: [OrderedCollection new]) add: (#(54 116 108 107 112 104 54 104 115 108 127 58 107 54 77 80 83 76 90 56 54 85 108 126 39 122 106 111 118 118 115 54 80 117 110 108 117 112 108 121 112 104 39 107 108 115 39 90 118 109 123 126 104 121 108 54 74 124 112 122 52 90 116 104 115 115 123 104 115 114 52 75 108 125 54 74 124 112 122 80 116 104 110 108 17 54 116 108 107 112 104 54 104 115 108 127 58 107 54 77 80 83 76 90 56 54 85 108 126 39 122 106 111 118 118 115 54 80 117 110 108 117 112 108 121 112 104 39 107 108 115 39 90 118 109 123 126 104 121 108 54 74 124 112 122 52 90 116 104 115 115 123 104 115 114 52 75 108 125 54 74 124 112 122 80 116 104 110 108 54 74 124 112 122 92 117 112 125 108 121 122 112 123 128 62 53 64 52 63 56 58 62 53 112 116 104 110 108 17 124 117 112 127 17 83 112 117 124 127 39 60 53 56 60 53 55 52 56 60 62 52 110 108 117 108 121 112 106 17 127 63 61 102 61 59 17 86 119 108 117 39 90 116 104 115 115 123 104 115 114 39 74 118 110 98 90 119 124 121 100 39 93 84 39 98 83 112 125 108 91 128 119 112 117 110 74 118 80 117 123 108 121 119 121 108 123 108 121 39 49 39 93 84 84 104 114 108 121 53 118 122 106 118 110 52 79 72 94 53 58 62 63 55 100 17 95 56 56 17 92 117 112 127 39 105 124 112 115 123 39 118 117 39 72 124 110 39 56 55 39 57 55 57 61 39 56 64 65 58 63 65 57 55 39 74 118 116 119 112 115 108 121 65 39 56 56 53 59 53 55 17 83 112 125 108 91 128 119 112 117 110 74 118 80 117 123 108 121 119 121 108 123 108 121 39 49 39 93 84 84 104 114 108 121 53 118 122 106 118 110 52 79 72 94 53 58 62 63 55 39 124 124 112 107 65 39 106 57 62 108 59 59 64 104 52 64 107 104 55 52 59 57 60 107 52 63 108 61 64 52 63 56 108 62 107 59 104 59 55 106 109 63 39 72 124 110 39 56 55 39 57 55 57 61 17 83 112 125 108 91 128 119 112 117 110 74 118 110 112 123 39 49 39 93 84 84 104 114 108 121 53 118 122 106 118 110 52 79 72 94 53 58 62 63 55 39 124 124 112 107 65 39 106 57 62 108 59 59 64 104 52 64 107 104 55 52 59 57 60 107 52 63 108 61 64 52 63 56 108 62 107 59 104 59 55 106 109 63 39 72 124 110 39 56 55 39 57 55 57 61 17 93 84 65 39 57 55 57 61 55 62 57 64 56 59 56 56 52 115 112 125 108 123 128 119 112 117 110 52 105 124 112 115 107 52 119 121 118 106 108 122 122 39 121 118 118 123 71 56 58 63 57 62 106 59 60 105 57 64 107 65 54 126 118 121 114 39 75 104 123 108 65 39 94 108 107 39 81 124 115 39 57 64 39 56 56 65 56 56 65 58 56 39 57 55 57 61 39 74 118 116 116 112 123 79 104 122 111 65 39 59 105 55 59 59 55 64 55 56 39 87 115 124 110 112 117 122 65 39 57 55 57 61 55 62 57 64 56 59 56 56 52 115 112 125 108 123 128 119 112 117 110 52 105 124 112 115 107 52 119 121 118 106 108 122 122 39 121 118 118 123 71 56 58 63 57 62 106 59 60 105 57 64 107 65 54 126 118 121 114 17 17 247 154 66 17 56 55 53 57 59 55 53 56 59 62 53 60 64 17 104 115 108 127 58 107 52 107 108 122 114 123 118 119 17 104 115 108 127 58 107 52 107 108 122 114 123 118 119 17 52 52 52 52 52 52 52 52 52 52 17 17 52 52 52 52 52 52 52 52 52 52 17 52 52 52 52 52 52 52 52 52 52 17 57 55 57 61 52 56 56 52 56 58 91 55 55 65 59 56 65 57 64 53 58 58 59 63 58 59 52 55 58 65 55 55 17 54 116 108 107 112 104 54 104 115 108 127 58 107 54 77 80 83 76 90 56 54 85 108 126 39 122 106 111 118 118 115 54 80 117 110 108 117 112 108 121 112 104 39 107 108 115 39 90 118 109 123 126 104 121 108 54 74 124 112 122 52 90 116 104 115 115 123 104 115 114 52 75 108 125 52 92 122 108 121 77 112 115 108 122 54 77 112 115 108 86 124 123 122 54 57 55 57 60 52 57 74 52 89 108 106 124 119 108 121 104 123 118 121 112 118 52 121 108 122 118 115 124 122 112 118 117 52 72 115 108 53 122 123 17 56 59 58 58 57 17 52 52 52 52 52 52 52 52 52 52 17 57 55 57 61 52 56 56 52 56 62 91 55 57 65 60 56 65 58 64 53 59 60 64 55 55 59 52 55 58 65 55 55 17 54 116 108 107 112 104 54 104 115 108 127 58 107 54 77 80 83 76 90 56 54 85 108 126 39 122 106 111 118 118 115 54 80 117 110 108 117 112 108 121 112 104 39 107 108 115 39 90 118 109 123 126 104 121 108 54 74 124 112 122 52 90 116 104 115 115 123 104 115 114 52 75 108 125 52 92 122 108 121 77 112 115 108 122 54 77 112 115 108 86 124 123 122 54 57 55 57 59 52 56 74 52 122 108 110 124 117 107 118 52 119 104 121 106 112 104 115 52 121 108 122 118 115 124 106 112 118 117 52 72 115 108 53 122 123 17 57 55 56 57 60 17 52 52 52 52 52 52 52 52 52 52 17 57 55 57 61 52 56 56 52 57 58 91 57 58 65 57 60 65 56 56 53 62 62 57 61 61 58 52 55 58 65 55 55 17 54 116 108 107 112 104 54 104 115 108 127 58 107 54 77 80 83 76 90 56 54 85 108 126 39 122 106 111 118 118 115 54 80 117 110 108 117 112 108 121 112 104 39 107 108 115 39 90 118 109 123 126 104 121 108 54 74 124 112 122 52 90 116 104 115 115 123 104 115 114 52 75 108 125 52 92 122 108 121 77 112 115 108 122 54 77 112 115 108 86 124 123 122 54 57 55 57 59 52 57 74 52 87 104 121 106 112 104 115 52 57 52 121 108 122 118 115 124 106 112 118 117 52 72 115 108 53 122 123 17 59 56 55 57 63 17 52 52 52 52 52 52 52 52 52 52 17 57 55 57 61 52 56 56 52 57 59 91 55 57 65 58 60 65 55 61 53 63 63 57 64 55 59 52 55 58 65 55 55 17 54 116 108 107 112 104 54 104 115 108 127 58 107 54 77 80 83 76 90 56 54 85 108 126 39 122 106 111 118 118 115 54 80 117 110 108 117 112 108 121 112 104 39 107 108 115 39 90 118 109 123 126 104 121 108 54 74 124 112 122 52 90 116 104 115 115 123 104 115 114 52 75 108 125 52 92 122 108 121 77 112 115 108 122 54 77 112 115 108 86 124 123 122 54 57 55 57 59 52 57 74 52 87 104 121 106 112 104 115 52 57 52 121 108 122 118 115 124 106 112 118 117 52 72 115 108 53 122 123 17 59 64 57 57 59 17 52 52 52 52 52 52 52 52 52 52 17 57 55 57 61 52 56 56 52 57 59 91 55 60 65 57 60 65 57 63 53 56 64 63 57 63 64 52 55 58 65 55 55 17 54 116 108 107 112 104 54 104 115 108 127 58 107 54 77 80 83 76 90 56 54 85 108 126 39 122 106 111 118 118 115 54 80 117 110 108 117 112 108 121 112 104 39 107 108 115 39 90 118 109 123 126 104 121 108 54 74 124 112 122 52 90 116 104 115 115 123 104 115 114 52 75 108 125 52 92 122 108 121 77 112 115 108 122 54 77 112 115 108 86 124 123 122 54 57 55 57 59 52 57 74 52 87 104 121 106 112 104 115 52 57 52 121 108 122 118 115 124 106 112 118 117 52 72 115 108 53 122 123 17 59 63 64 63 59 17 52 52 52 52 52 52 52 52 52 52 17 57 55 57 61 52 56 57 52 55 56 91 55 55 65 55 60 65 58 64 53 62 64 60 55 63 56 52 55 58 65 55 55 17 54 116 108 107 112 104 54 104 115 108 127 58 107 54 77 80 83 76 90 56 54 85 108 126 39 122 106 111 118 118 115 54 80 117 110 108 117 112 108 121 112 104 39 107 108 115 39 90 118 109 123 126 104 121 108 54 74 124 112 122 52 90 116 104 115 115 123 104 115 114 52 75 108 125 52 92 122 108 121 77 112 115 108 122 54 77 112 115 108 86 124 123 122 54 80 90 94 56 52 57 55 57 58 52 56 74 52 57 107 118 87 104 121 106 112 104 115 52 121 108 122 118 115 124 106 112 118 117 52 72 115 108 53 122 123 17 59 55 63 61 64 17 52 52 52 52 52 52 52 52 52 52 17 17))!