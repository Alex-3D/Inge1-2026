!classDefinition: #Ataque category: #'2026-2C-1erParcial'!
Object subclass: #Ataque
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-1erParcial'!

!Ataque methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 10:27:52 pm (UTC)'!
atacarAAutomovilista: automovilista

	self subclassResponsibility! !


!classDefinition: #Accidente category: #'2026-2C-1erParcial'!
Ataque subclass: #Accidente
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-1erParcial'!

!Accidente methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 9:59:38 pm (UTC)'!
atacarAAutomovilista: automovilista

	automovilista sufrirAccidente.! !


!classDefinition: #LimiteDeVelocidad category: #'2026-2C-1erParcial'!
Ataque subclass: #LimiteDeVelocidad
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-1erParcial'!

!LimiteDeVelocidad methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 10:45:57 pm (UTC)'!
atacarAAutomovilista: automovilista

	automovilista imponerLimiteVelocidad.! !


!classDefinition: #Automovilista category: #'2026-2C-1erParcial'!
Object subclass: #Automovilista
	instanceVariableNames: 'vehiculo cartaDeSeguridad'
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-1erParcial'!
!Automovilista commentStamp: '<historical>' prior: 0!
ACLARACION: En esta Version Implemente el PUNTAJE en el VEHICULO, aunque estaria mas correcto que este en el AUTOMOVILISTA.

Mi equivocacion se derivo de leer en el enunciado que el comportamiento del vehiculo modificaba el puntaje. Espesificamente en la linea que dice:
"El As del Volante  en cambio no protege contra el limite ... queda limitado y NO obtiene puntos." Interprete que no obtenia mas puntos nunca mas al estar limitado.

saludos!!!


!Automovilista methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 10:43:57 pm (UTC)'!
accidentadoNoSePuedeLimitar

	^self error: self class accidentadoNoPuedeAvanzarDescripcionDeError .! !

!Automovilista methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 10:48:26 pm (UTC)'!
imponerLimiteVelocidad

	cartaDeSeguridad imponerLimiteVelocidadAAutomovilista: self.! !

!Automovilista methodsFor: 'acciones' stamp: 'Alejandro Pontalti 23/Sep/2026, 12:28:51 am (UTC)'!
jugarCartaDe: unaCarta

	self valoresCartasValidas: unaCarta .
	
	vehiculo avanzarMillas: unaCarta conAutomovilista: self .
	! !

!Automovilista methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 10:50:31 pm (UTC)'!
limitarVelocidad

	vehiculo limitarVelocidadConAutomovilista: self .! !

!Automovilista methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 11:13:11 pm (UTC)'!
meAccidente

	vehiculo sufrirAccidente.! !

!Automovilista methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 10:27:32 pm (UTC)'!
meAtacanCon: unAtaque

	unAtaque atacarAAutomovilista: self.! !

!Automovilista methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 11:45:13 pm (UTC)'!
noLimitarVelocidad

	vehiculo noLimitarVelocidadConAutomovilista: self .! !

!Automovilista methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 11:17:46 pm (UTC)'!
noSufrirAccidente

	vehiculo noSufrirAccidente .! !

!Automovilista methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 10:00:51 pm (UTC)'!
sufrirAccidente

	cartaDeSeguridad accidenteAAutomovilista: self.! !


!Automovilista methodsFor: 'creacion' stamp: 'Alejandro Pontalti 22/Sep/2026, 10:11:16 pm (UTC)'!
conVehiculo: unVehiculo yCartaDeSeguridad: unaCarta

	vehiculo := unVehiculo .
	cartaDeSeguridad := unaCarta .
	puntos := 0.! !



!Automovilista methodsFor: 'acceso' stamp: 'Alejandro Pontalti 22/Sep/2026, 10:29:25 pm (UTC)'!
estaAccidentado

	^vehiculo accidentado.! !

!Automovilista methodsFor: 'acceso' stamp: 'Alejandro Pontalti 22/Sep/2026, 10:13:50 pm (UTC)'!
millasRecorridas

	^vehiculo millasRecorridas.! !

!Automovilista methodsFor: 'acceso' stamp: 'Alejandro Pontalti 22/Sep/2026, 10:58:48 pm (UTC)'!
puntosAcumulados

	^vehiculo puntajeAcumulado .! !


!Automovilista methodsFor: 'validacion' stamp: 'Alejandro Pontalti 23/Sep/2026, 12:28:35 am (UTC)'!
valoresCartasValidas: unaCarta

	|cartasValidas|
	
	cartasValidas :={25*milla. 50*milla. 75*milla. 100*milla. 200*milla}.
	((cartasValidas select: [:otraCarta | unaCarta = otraCarta ]) size = 0) ifTrue: [ ^self error: self class cartaDeDistanciaInvalidaDescripcionDeError ].! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'Automovilista class' category: #'2026-2C-1erParcial'!
Automovilista class
	instanceVariableNames: ''!

!Automovilista class methodsFor: 'descripciones de error' stamp: 'ARM 21/Sep/2026, 7:12:46 pm (UTC)'!
accidentadoNoPuedeAvanzarDescripcionDeError

	^ 'Un automovilista accidentado no puede avanzar'! !

!Automovilista class methodsFor: 'descripciones de error' stamp: 'ARM 21/Sep/2026, 7:14:04 pm (UTC)'!
cartaDeDistanciaInvalidaDescripcionDeError

	^ 'Las cartas de distancia son de 25, 50, 75, 100 o 200 millas'! !


!classDefinition: #CartaSeguridad category: #'2026-2C-1erParcial'!
Object subclass: #CartaSeguridad
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-1erParcial'!

!CartaSeguridad methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 11:33:57 pm (UTC)'!
accidenteAAutomovilista: automovilista

	self subclassResponsibility! !

!CartaSeguridad methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 11:34:04 pm (UTC)'!
imponerLimiteVelocidadAAutomovilista: automovilista

	self subclassResponsibility! !


!classDefinition: #AsAlVolante category: #'2026-2C-1erParcial'!
CartaSeguridad subclass: #AsAlVolante
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-1erParcial'!

!AsAlVolante methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 10:01:38 pm (UTC)'!
accidenteAAutomovilista: automovilista

	automovilista noSufrirAccidente! !

!AsAlVolante methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 11:21:27 pm (UTC)'!
imponerLimiteVelocidadAAutomovilista: automovilista

	automovilista limitarVelocidad ! !


!classDefinition: #ViaLibre category: #'2026-2C-1erParcial'!
CartaSeguridad subclass: #ViaLibre
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-1erParcial'!

!ViaLibre methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 11:35:37 pm (UTC)'!
accidenteAAutomovilista: automovilista

	automovilista meAccidente ! !

!ViaLibre methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 11:44:42 pm (UTC)'!
imponerLimiteVelocidadAAutomovilista: automovilista

	automovilista noLimitarVelocidad. ! !


!classDefinition: #EstadoVehiculo category: #'2026-2C-1erParcial'!
Object subclass: #EstadoVehiculo
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-1erParcial'!

!EstadoVehiculo methodsFor: 'creacion' stamp: 'Alejandro Pontalti 22/Sep/2026, 9:50:19 pm (UTC)'!
initialize

	milla ! !


!EstadoVehiculo methodsFor: 'acciones' stamp: 'Alejandro Pontalti 23/Sep/2026, 12:09:51 am (UTC)'!
avanzarEnVehiculo: vehiculo conMillas: millas yConAutomovilista: dueño 

	self subclassResponsibility! !

!EstadoVehiculo methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 11:04:14 pm (UTC)'!
ejecutarContraataqueEnVehiculo: vehiculo conPuntaje: unPuntaje

	self subclassResponsibility! !

!EstadoVehiculo methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 10:42:13 pm (UTC)'!
limitarVelocidadAVehiculo: vehiculo deAutomovilista: dueño

	self subclassResponsibility! !


!EstadoVehiculo methodsFor: 'acceso' stamp: 'Alejandro Pontalti 22/Sep/2026, 10:30:33 pm (UTC)'!
accidentado

	self subclassResponsibility! !


!classDefinition: #Accidentado category: #'2026-2C-1erParcial'!
EstadoVehiculo subclass: #Accidentado
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-1erParcial'!

!Accidentado methodsFor: 'acciones' stamp: 'Alejandro Pontalti 23/Sep/2026, 12:11:56 am (UTC)'!
avanzarEnVehiculo: vehiculo conMillas: millas yConAutomovilista: dueño 

	vehiculo accidentadoNoPuedeAvanzarAAutomovilista: dueño! !

!Accidentado methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 11:05:04 pm (UTC)'!
ejecutarContraataqueEnVehiculo: vehiculo conPuntaje: unPuntaje

	! !

!Accidentado methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 10:44:54 pm (UTC)'!
limitarVelocidadAVehiculo: vehiculo deAutomovilista: dueño

	vehiculo accidentadoNoPuedeLimitarAAutomovilista: dueño .! !

!Accidentado methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 11:42:44 pm (UTC)'!
retrocederEnVehiculo: vehiculo conMillas: millas

	vehiculo retrocediendoMillas: millas.! !


!Accidentado methodsFor: 'acceso' stamp: 'Alejandro Pontalti 22/Sep/2026, 10:33:41 pm (UTC)'!
accidentado

	^true.! !


!classDefinition: #Limitado category: #'2026-2C-1erParcial'!
EstadoVehiculo subclass: #Limitado
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-1erParcial'!

!Limitado methodsFor: 'acciones' stamp: 'Alejandro Pontalti 23/Sep/2026, 12:09:51 am (UTC)'!
avanzarEnVehiculo: vehiculo conMillas: millas yConAutomovilista: dueño 

	vehiculo avanzaLimitadoEstasMillas: millas.! !

!Limitado methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 11:04:08 pm (UTC)'!
ejecutarContraataqueEnVehiculo: vehiculo conPuntaje: unPuntaje

	vehiculo sumarPuntajeLimitado: unPuntaje .! !

!Limitado methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 10:51:57 pm (UTC)'!
limitarVelocidadAVehiculo: vehiculo deAutomovilista: dueño

	vehiculo accidentadoNoPuedeLimitarAAutomovilista: dueño .! !

!Limitado methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 11:42:11 pm (UTC)'!
retrocederEnVehiculo: vehiculo conMillas: millas

	vehiculo retrocediendoMillas: millas.! !


!Limitado methodsFor: 'acceso' stamp: 'Alejandro Pontalti 22/Sep/2026, 10:51:57 pm (UTC)'!
accidentado

	^false.! !


!classDefinition: #Normal category: #'2026-2C-1erParcial'!
EstadoVehiculo subclass: #Normal
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-1erParcial'!

!Normal methodsFor: 'acciones' stamp: 'Alejandro Pontalti 23/Sep/2026, 12:09:51 am (UTC)'!
avanzarEnVehiculo: vehiculo conMillas: millas yConAutomovilista: dueño 

	vehiculo avanzaNormalEstasMillas: millas.! !

!Normal methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 11:15:37 pm (UTC)'!
ejecutarContraataqueEnVehiculo: vehiculo conPuntaje: unPuntaje

	vehiculo sumarPuntajeNormal: unPuntaje .! !

!Normal methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 11:23:41 pm (UTC)'!
limitarVelocidadAVehiculo: vehiculo deAutomovilista: dueño

	vehiculo estoyLimitado.! !

!Normal methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 11:41:56 pm (UTC)'!
retrocederEnVehiculo: vehiculo conMillas: millas

	vehiculo retrocediendoMillas: millas.! !


!Normal methodsFor: 'acceso' stamp: 'Alejandro Pontalti 22/Sep/2026, 10:30:15 pm (UTC)'!
accidentado

	^false.! !


!classDefinition: #Vehiculo category: #'2026-2C-1erParcial'!
Object subclass: #Vehiculo
	instanceVariableNames: 'estadoVehiculo puntos millas'
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-1erParcial'!

!Vehiculo methodsFor: 'creacion' stamp: 'Alejandro Pontalti 22/Sep/2026, 10:17:22 pm (UTC)'!
initialize

	millas := 0 * milla .
	puntos := 0.
	estadoVehiculo := Normal new! !


!Vehiculo methodsFor: 'acceso' stamp: 'Alejandro Pontalti 22/Sep/2026, 10:29:50 pm (UTC)'!
accidentado

	^estadoVehiculo accidentado.! !

!Vehiculo methodsFor: 'acceso' stamp: 'Alejandro Pontalti 22/Sep/2026, 10:14:11 pm (UTC)'!
millasRecorridas

	^millas .! !

!Vehiculo methodsFor: 'acceso' stamp: 'Alejandro Pontalti 22/Sep/2026, 10:58:34 pm (UTC)'!
puntajeAcumulado

	^puntos ! !


!Vehiculo methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 11:16:49 pm (UTC)'!
noSufrirAccidente

	self subclassResponsibility! !

!Vehiculo methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 11:16:45 pm (UTC)'!
sufrirAccidente

	self subclassResponsibility! !

!Vehiculo methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 11:16:31 pm (UTC)'!
sumarPuntajeLimitado: unPuntaje

	self subclassResponsibility! !

!Vehiculo methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 11:16:37 pm (UTC)'!
sumarPuntajeNormal: unPuntaje

	self subclassResponsibility! !


!classDefinition: #Camion category: #'2026-2C-1erParcial'!
Vehiculo subclass: #Camion
	instanceVariableNames: 'limite'
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-1erParcial'!

!Camion methodsFor: 'privado' stamp: 'Alejandro Pontalti 23/Sep/2026, 12:13:22 am (UTC)'!
aplicarLimiteCamion! !

!Camion methodsFor: 'privado' stamp: 'Alejandro Pontalti 23/Sep/2026, 12:30:53 am (UTC)'!
avanzandoMillas: cantidadMillas
	
	millas := millas + ((cantidadMillas)min:(100 * milla))! !

!Camion methodsFor: 'privado' stamp: 'Alejandro Pontalti 23/Sep/2026, 12:15:26 am (UTC)'!
avanzarMillasLimitado: cantidadMillas

	self avanzandoMillas: cantidadMillas ! !

!Camion methodsFor: 'privado' stamp: 'Alejandro Pontalti 23/Sep/2026, 12:12:30 am (UTC)'!
ejecutarContraataque: unPuntaje

	estadoVehiculo ejecutarContraataqueEnVehiculo: self conPuntaje: unPuntaje .! !

!Camion methodsFor: 'privado' stamp: 'Alejandro Pontalti 23/Sep/2026, 12:12:30 am (UTC)'!
restarPuntaje: unPuntaje

	puntos := (puntos - unPuntaje) min:0.! !

!Camion methodsFor: 'privado' stamp: 'Alejandro Pontalti 23/Sep/2026, 12:12:30 am (UTC)'!
sumarPuntaje: unPuntaje

	puntos := puntos + unPuntaje.! !


!Camion methodsFor: 'acciones' stamp: 'Alejandro Pontalti 23/Sep/2026, 12:12:30 am (UTC)'!
accidentadoNoPuedeAvanzarAAutomovilista: dueño

	dueño accidentadoNoSePuedeLimitar.

	! !

!Camion methodsFor: 'acciones' stamp: 'Alejandro Pontalti 23/Sep/2026, 12:12:30 am (UTC)'!
accidentadoNoPuedeLimitarAAutomovilista: dueño

	dueño accidentadoNoSePuedeLimitar.

	! !

!Camion methodsFor: 'acciones' stamp: 'Alejandro Pontalti 23/Sep/2026, 12:12:30 am (UTC)'!
avanzaLimitadoEstasMillas: cantidadMillas

	self avanzarMillasLimitado: cantidadMillas.! !

!Camion methodsFor: 'acciones' stamp: 'Alejandro Pontalti 23/Sep/2026, 12:12:30 am (UTC)'!
avanzaNormalEstasMillas: cantidadMillas

	self avanzandoMillas: cantidadMillas.! !

!Camion methodsFor: 'acciones' stamp: 'Alejandro Pontalti 23/Sep/2026, 12:12:30 am (UTC)'!
avanzarMillas: cantidadMillas conAutomovilista: dueño 

	estadoVehiculo avanzarEnVehiculo: self conMillas: cantidadMillas yConAutomovilista: dueño .! !

!Camion methodsFor: 'acciones' stamp: 'Alejandro Pontalti 23/Sep/2026, 12:19:54 am (UTC)'!
estoyLimitado

	! !

!Camion methodsFor: 'acciones' stamp: 'Alejandro Pontalti 23/Sep/2026, 12:12:30 am (UTC)'!
limitarVelocidadConAutomovilista: dueño

	estadoVehiculo limitarVelocidadAVehiculo: self deAutomovilista: dueño .! !

!Camion methodsFor: 'acciones' stamp: 'Alejandro Pontalti 23/Sep/2026, 12:19:20 am (UTC)'!
noLimitarVelocidadConAutomovilista: dueño

	! !

!Camion methodsFor: 'acciones' stamp: 'Alejandro Pontalti 23/Sep/2026, 12:12:30 am (UTC)'!
noSufrirAccidente

	estadoVehiculo ejecutarContraataqueEnVehiculo: self conPuntaje: 300! !

!Camion methodsFor: 'acciones' stamp: 'Alejandro Pontalti 23/Sep/2026, 12:12:30 am (UTC)'!
retrocederMillas: cantidadMillas

	estadoVehiculo retrocederEnVehiculo: self conMillas: cantidadMillas .! !

!Camion methodsFor: 'acciones' stamp: 'Alejandro Pontalti 23/Sep/2026, 12:12:30 am (UTC)'!
retrocediendoMillas: cantidadMillas

	millas := (millas - cantidadMillas) min:(0*milla).! !

!Camion methodsFor: 'acciones' stamp: 'Alejandro Pontalti 23/Sep/2026, 12:20:48 am (UTC)'!
sufrirAccidente


	estadoVehiculo := Accidentado new.! !

!Camion methodsFor: 'acciones' stamp: 'Alejandro Pontalti 23/Sep/2026, 12:12:30 am (UTC)'!
sumarPuntajeLimitado: unPuntaje
	
	self sumarPuntaje: unPuntaje 
	! !

!Camion methodsFor: 'acciones' stamp: 'Alejandro Pontalti 23/Sep/2026, 12:12:30 am (UTC)'!
sumarPuntajeNormal: unPuntaje

	self sumarPuntaje: unPuntaje .! !


!classDefinition: #Deportivo category: #'2026-2C-1erParcial'!
Vehiculo subclass: #Deportivo
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-1erParcial'!

!Deportivo methodsFor: 'privado' stamp: 'Alejandro Pontalti 22/Sep/2026, 9:47:44 pm (UTC)'!
avanzandoMillas: cantidadMillas
	
	millas := millas + (cantidadMillas *2)! !

!Deportivo methodsFor: 'privado' stamp: 'Alejandro Pontalti 22/Sep/2026, 10:54:59 pm (UTC)'!
avanzarMillasLimitado: cantidadMillas

	millas := millas + (25 * milla)! !

!Deportivo methodsFor: 'privado' stamp: 'Alejandro Pontalti 22/Sep/2026, 11:02:35 pm (UTC)'!
ejecutarContraataque: unPuntaje

	estadoVehiculo ejecutarContraataqueEnVehiculo: self conPuntaje: unPuntaje .! !

!Deportivo methodsFor: 'privado' stamp: 'Alejandro Pontalti 22/Sep/2026, 11:56:46 pm (UTC)'!
restarPuntaje: unPuntaje

	puntos := (puntos - unPuntaje) min:0.! !

!Deportivo methodsFor: 'privado' stamp: 'Alejandro Pontalti 22/Sep/2026, 10:59:34 pm (UTC)'!
sumarPuntaje: unPuntaje

	puntos := puntos + unPuntaje.! !


!Deportivo methodsFor: 'acciones' stamp: 'Alejandro Pontalti 23/Sep/2026, 12:05:32 am (UTC)'!
accidentadoNoPuedeAvanzarAAutomovilista: dueño

	dueño accidentadoNoSePuedeLimitar.

	! !

!Deportivo methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 10:44:54 pm (UTC)'!
accidentadoNoPuedeLimitarAAutomovilista: dueño

	dueño accidentadoNoSePuedeLimitar.

	! !

!Deportivo methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 11:07:34 pm (UTC)'!
avanzaLimitadoEstasMillas: cantidadMillas

	self avanzarMillasLimitado: cantidadMillas.! !

!Deportivo methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 10:21:07 pm (UTC)'!
avanzaNormalEstasMillas: cantidadMillas

	self avanzandoMillas: cantidadMillas.! !

!Deportivo methodsFor: 'acciones' stamp: 'Alejandro Pontalti 23/Sep/2026, 12:09:51 am (UTC)'!
avanzarMillas: cantidadMillas conAutomovilista: dueño 

	estadoVehiculo avanzarEnVehiculo: self conMillas: cantidadMillas yConAutomovilista: dueño .! !

!Deportivo methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 10:52:29 pm (UTC)'!
estoyLimitado

	estadoVehiculo := Limitado new.! !

!Deportivo methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 10:41:19 pm (UTC)'!
limitarVelocidadConAutomovilista: dueño

	estadoVehiculo limitarVelocidadAVehiculo: self deAutomovilista: dueño .! !

!Deportivo methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 11:53:40 pm (UTC)'!
noLimitarVelocidadConAutomovilista: dueño

	self sumarPuntaje: 300! !

!Deportivo methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 11:14:29 pm (UTC)'!
noSufrirAccidente

	estadoVehiculo ejecutarContraataqueEnVehiculo: self conPuntaje: 300! !

!Deportivo methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 11:37:33 pm (UTC)'!
retrocederMillas: cantidadMillas

	estadoVehiculo retrocederEnVehiculo: self conMillas: cantidadMillas .! !

!Deportivo methodsFor: 'acciones' stamp: 'Alejandro Pontalti 23/Sep/2026, 12:34:16 am (UTC)'!
retrocediendoMillas: cantidadMillas

	millas := (millas - cantidadMillas) max:(0*milla).! !

!Deportivo methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 11:58:12 pm (UTC)'!
sufrirAccidente

	self retrocederMillas: 100*milla.

	estadoVehiculo := Accidentado new.! !

!Deportivo methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 11:32:30 pm (UTC)'!
sumarPuntajeLimitado: unPuntaje
	
	self sumarPuntaje: unPuntaje 
	! !

!Deportivo methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 11:15:37 pm (UTC)'!
sumarPuntajeNormal: unPuntaje

	self sumarPuntaje: unPuntaje .! !


!classDefinition: #MilMillasTest category: #'2026-2C-1erParcial'!
TestCase subclass: #MilMillasTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: '2026-2C-1erParcial'!

!MilMillasTest methodsFor: 'tests' stamp: 'ARM 22/Sep/2026, 3:46:57 pm (UTC)'!
test01ElDeportivoAvanzaElDobleDeLaCarta

	| automovilista |
	
	automovilista := self nuevoAutomovilistaAlVolanteDe: self deportivo conCartaDeSeguridad: self asDelVolante.

	self assert: 0 * milla equals: (self millasRecorridasPor: automovilista).
	self assert: 0 equals: (self puntosAcumuladosPor: automovilista).
	
	self jugarCartaDe: 100 * milla para: automovilista.
	
	self assert: 200 * milla equals: (self millasRecorridasPor: automovilista)! !

!MilMillasTest methodsFor: 'tests' stamp: 'ARM 22/Sep/2026, 3:49:10 pm (UTC)'!
test02AlCamionNingunaCartaLeValeMasDe100

	| automovilista |
	
	automovilista := self nuevoAutomovilistaAlVolanteDe: self camion conCartaDeSeguridad: self viaLibre.

	self jugarCartaDe: 200 * milla para: automovilista.

	self assert: 100 * milla equals: (self millasRecorridasPor: automovilista).
	
	self jugarCartaDe: 50 * milla para: automovilista.
	self assert: 150 * milla equals: (self millasRecorridasPor: automovilista)! !

!MilMillasTest methodsFor: 'tests' stamp: 'ARM 22/Sep/2026, 3:50:17 pm (UTC)'!
test03SoloExistenCartasDe25De50De75De100YDe200

	| automovilista |
	
	automovilista := self nuevoAutomovilistaAlVolanteDe: self deportivo conCartaDeSeguridad: self asDelVolante.
	
	self 
		should: [ self jugarCartaDe: 30 * milla para: automovilista ]
		raise: Error - MessageNotUnderstood
		withExceptionDo: [ :error |
			self assert: Automovilista cartaDeDistanciaInvalidaDescripcionDeError equals: error messageText.
			self assert: 0 * milla equals: (self millasRecorridasPor: automovilista) ]! !

!MilMillasTest methodsFor: 'tests' stamp: 'ARM 22/Sep/2026, 3:52:05 pm (UTC)'!
test04ElAsDelVolanteAnulaElAccidente

	| automovilista |
	
	automovilista := self nuevoAutomovilistaAlVolanteDe: self deportivo conCartaDeSeguridad: self asDelVolante.
	
	self atacarCon: self accidente a: automovilista.
	
	self deny: (self estaAccidentado: automovilista).
	self assert: 300 equals: (self puntosAcumuladosPor: automovilista).
	
	self jugarCartaDe: 100 * milla para: automovilista.
	self assert: 200 * milla equals: (self millasRecorridasPor: automovilista)! !

!MilMillasTest methodsFor: 'tests' stamp: 'ARM 22/Sep/2026, 3:52:38 pm (UTC)'!
test05ElAccidenteRompeAlDeportivo

	| automovilista |
	
	"La vía libre no sirve contra el accidente. El deportivo queda accidentado y pierde 100 millas."
	
	automovilista := self nuevoAutomovilistaAlVolanteDe: self deportivo conCartaDeSeguridad: self viaLibre.
	
	self jugarCartaDe: 100 * milla para: automovilista.
	
	self atacarCon: self accidente a: automovilista.
	
	self assert: (self estaAccidentado: automovilista).
	self assert: 100 * milla equals: (self millasRecorridasPor: automovilista).
	self assert: 0 equals: (self puntosAcumuladosPor: automovilista).
	
	self 
		should: [ self jugarCartaDe: 25 * milla para: automovilista. ]
		raise: Error - MessageNotUnderstood
		withExceptionDo: [ :error |
			self assert: Automovilista accidentadoNoPuedeAvanzarDescripcionDeError equals: error messageText.
			self assert: 100 * milla equals: (self millasRecorridasPor: automovilista) ]! !

!MilMillasTest methodsFor: 'tests' stamp: 'ARM 22/Sep/2026, 3:54:27 pm (UTC)'!
test06ElDeportivoAccidentadoNoQuedaConMillasNegativas

	| automovilista |

	automovilista := self nuevoAutomovilistaAlVolanteDe: self deportivo conCartaDeSeguridad: self viaLibre.

	self jugarCartaDe: 25 * milla para: automovilista.

	self atacarCon: self accidente a: automovilista.
	
	self assert: 0 * milla equals: (self millasRecorridasPor: automovilista)! !

!MilMillasTest methodsFor: 'tests' stamp: 'ARM 22/Sep/2026, 3:56:20 pm (UTC)'!
test07ElCamionAguantaElAccidente

	| automovilista |
	
	"Queda accidentado pero no pierde millas"
	
	automovilista := self nuevoAutomovilistaAlVolanteDe: self camion conCartaDeSeguridad: self viaLibre.
	self jugarCartaDe: 100 * milla para: automovilista.
	
	self atacarCon: self accidente a: automovilista.
	
	self assert: (self estaAccidentado: automovilista).
	self assert: 100 * milla equals: (self millasRecorridasPor: automovilista).
	self 
		should: [ self jugarCartaDe: 100 * milla para: automovilista ]
		raise: Error - MessageNotUnderstood
		withMessageText: Automovilista accidentadoNoPuedeAvanzarDescripcionDeError! !

!MilMillasTest methodsFor: 'tests' stamp: 'ARM 22/Sep/2026, 3:58:35 pm (UTC)'!
test08ElAsDelVolanteTambienSirveEnElCamion

	| automovilista |
	
	automovilista := self nuevoAutomovilistaAlVolanteDe: self camion conCartaDeSeguridad: self asDelVolante.

	self atacarCon: self accidente a: automovilista.

	self jugarCartaDe: 200 * milla para: automovilista.

	self deny: (self estaAccidentado: automovilista).
	self assert: 300 equals: (self puntosAcumuladosPor: automovilista).
	self assert: 100 * milla equals: (self millasRecorridasPor: automovilista)! !

!MilMillasTest methodsFor: 'tests' stamp: 'ARM 22/Sep/2026, 3:59:31 pm (UTC)'!
test09LaViaLibreAnulaElLimiteDeVelocidad

	| automovilista |
	
	automovilista := self nuevoAutomovilistaAlVolanteDe: self deportivo conCartaDeSeguridad: self viaLibre.

	self atacarCon: self limiteDeVelocidad a: automovilista.
	
	self jugarCartaDe: 100 * milla para: automovilista.
	
	self assert: 300 equals: (self puntosAcumuladosPor: automovilista).
	self assert: 200 * milla equals: (self millasRecorridasPor: automovilista)! !

!MilMillasTest methodsFor: 'tests' stamp: 'ARM 22/Sep/2026, 4:00:33 pm (UTC)'!
test10ElDeportivoBajoLimiteDeVelocidadAvanzaDeA25

	| automovilista |
	
	"El as del volante no sirve contra el límite"
	
	automovilista := self nuevoAutomovilistaAlVolanteDe: self deportivo conCartaDeSeguridad: self asDelVolante.
	
	self atacarCon: self limiteDeVelocidad a: automovilista.
	self assert: 0 equals: (self puntosAcumuladosPor: automovilista).
	
	self jugarCartaDe: 100 * milla para: automovilista.
	self assert: 25 * milla equals: (self millasRecorridasPor: automovilista).
	
	self jugarCartaDe: 25 * milla para: automovilista.
	self assert: 50 * milla equals: (self millasRecorridasPor: automovilista)! !

!MilMillasTest methodsFor: 'tests' stamp: 'ARM 22/Sep/2026, 4:01:09 pm (UTC)'!
test11AlCamionElLimiteDeVelocidadNoLeCambiaNada

	| automovilista |
	
	automovilista := self nuevoAutomovilistaAlVolanteDe: self camion conCartaDeSeguridad: self asDelVolante.

	self atacarCon: self limiteDeVelocidad a: automovilista.
	self assert: 0 equals: (self puntosAcumuladosPor: automovilista).
	
	self jugarCartaDe: 200 * milla para: automovilista.
	self jugarCartaDe: 100 * milla para: automovilista.

	self assert: 200 * milla equals: (self millasRecorridasPor: automovilista)! !

!MilMillasTest methodsFor: 'tests' stamp: 'ARM 22/Sep/2026, 4:02:29 pm (UTC)'!
test12EnElCamionLaViaLibreNoTieneNadaQueAnular

	| automovilista |
	
	"Como el límite no le cambia nada al camión, tampoco hay contraataque"
	
	automovilista := self nuevoAutomovilistaAlVolanteDe: self camion conCartaDeSeguridad: self viaLibre.

	self atacarCon: self limiteDeVelocidad a: automovilista.
	self assert: 0 equals: (self puntosAcumuladosPor: automovilista).
	
	self jugarCartaDe: 200 * milla para: automovilista.
	self assert: 100 * milla equals: (self millasRecorridasPor: automovilista)! !

!MilMillasTest methodsFor: 'tests' stamp: 'ARM 22/Sep/2026, 4:03:47 pm (UTC)'!
test13LimiteYDespuesAccidente

	| automovilista |
	
	automovilista := self nuevoAutomovilistaAlVolanteDe: self deportivo conCartaDeSeguridad: self asDelVolante.
	
	self atacarCon: self limiteDeVelocidad a: automovilista.
	self atacarCon: self accidente a: automovilista.
	
	self deny: (self estaAccidentado: automovilista).
	self assert: 300 equals: (self puntosAcumuladosPor: automovilista).
	
	self jugarCartaDe: 100 * milla para: automovilista.
	self assert: 25 * milla equals: (self millasRecorridasPor: automovilista)! !

!MilMillasTest methodsFor: 'tests' stamp: 'ARM 22/Sep/2026, 4:05:39 pm (UTC)'!
test14AccidenteYDespuesLimite

	| automovilista |
	
	automovilista := self nuevoAutomovilistaAlVolanteDe: self deportivo conCartaDeSeguridad: self viaLibre.

	self atacarCon: self accidente a: automovilista.
	self atacarCon: self limiteDeVelocidad a: automovilista.

	self assert: (self estaAccidentado: automovilista).
	self assert: 300 equals: (self puntosAcumuladosPor: automovilista).
	self 
		should: [ self jugarCartaDe: 25 * milla para: automovilista ]
		raise: Error - MessageNotUnderstood
		withExceptionDo: [ :error |
			self assert: Automovilista accidentadoNoPuedeAvanzarDescripcionDeError equals: error messageText.
			self assert: 0 * milla equals: (self millasRecorridasPor: automovilista) ]! !

!MilMillasTest methodsFor: 'tests' stamp: 'ARM 22/Sep/2026, 4:06:26 pm (UTC)'!
test15AlCamionAccidentadoElLimiteDeVelocidadTampocoLeProduceNada

	| automovilista |
	
	automovilista := self nuevoAutomovilistaAlVolanteDe: self camion conCartaDeSeguridad: self viaLibre.
	self jugarCartaDe: 100 * milla para: automovilista.
	
	self atacarCon: self accidente a: automovilista.
	self atacarCon: self limiteDeVelocidad a: automovilista.
	
	self assert: (self estaAccidentado: automovilista).
	self assert: 100 * milla equals: (self millasRecorridasPor: automovilista).
	self assert: 0 equals: (self puntosAcumuladosPor: automovilista).
	
	self 
		should: [ self jugarCartaDe: 25 * milla para: automovilista ]
		raise: Error - MessageNotUnderstood
		withExceptionDo: [ :error |
			self assert: Automovilista accidentadoNoPuedeAvanzarDescripcionDeError equals: error messageText.
			self assert: 100 * milla equals: (self millasRecorridasPor: automovilista) ]! !

!MilMillasTest methodsFor: 'tests' stamp: 'ARM 22/Sep/2026, 4:07:06 pm (UTC)'!
test16LosContraataquesSeSuman

	| automovilista |
	
	automovilista := self nuevoAutomovilistaAlVolanteDe: self deportivo conCartaDeSeguridad: self asDelVolante.
	
	self atacarCon: self accidente a: automovilista.
	self atacarCon: self accidente a: automovilista.
	
	self assert: 600 equals: (self puntosAcumuladosPor: automovilista)! !

!MilMillasTest methodsFor: 'tests' stamp: 'ARM 22/Sep/2026, 4:08:35 pm (UTC)'!
test17DosAccidentesSeguidosLeHacenPerder200MillasAlDeportivo

	| automovilista |
	
	automovilista := self nuevoAutomovilistaAlVolanteDe: self deportivo conCartaDeSeguridad: self viaLibre.
	self jugarCartaDe: 200 * milla para: automovilista.
	
	self atacarCon: self accidente a: automovilista.
	self atacarCon: self accidente a: automovilista.
	
	self assert: (self estaAccidentado: automovilista).
	self assert: 200 * milla equals: (self millasRecorridasPor: automovilista).
	self assert: 0 equals: (self puntosAcumuladosPor: automovilista)! !


!MilMillasTest methodsFor: 'vehiculos' stamp: 'Alejandro Pontalti 23/Sep/2026, 12:22:12 am (UTC)'!
camion

	^Camion new.! !

!MilMillasTest methodsFor: 'vehiculos' stamp: 'Alejandro Pontalti 22/Sep/2026, 10:12:54 pm (UTC)'!
deportivo

	^Deportivo new .! !


!MilMillasTest methodsFor: 'seguridades' stamp: 'Alejandro Pontalti 22/Sep/2026, 10:12:26 pm (UTC)'!
asDelVolante

	^AsAlVolante new.! !

!MilMillasTest methodsFor: 'seguridades' stamp: 'Alejandro Pontalti 22/Sep/2026, 11:49:11 pm (UTC)'!
viaLibre

	^ViaLibre new.! !


!MilMillasTest methodsFor: 'creacion' stamp: 'Alejandro Pontalti 22/Sep/2026, 10:11:43 pm (UTC)'!
nuevoAutomovilistaAlVolanteDe: unVehiculo conCartaDeSeguridad: unaCartaDeSeguridad 

	^Automovilista new conVehiculo: unVehiculo yCartaDeSeguridad: unaCartaDeSeguridad ! !


!MilMillasTest methodsFor: 'ataques' stamp: 'Alejandro Pontalti 22/Sep/2026, 10:24:55 pm (UTC)'!
accidente

	^Accidente new.! !

!MilMillasTest methodsFor: 'ataques' stamp: 'Alejandro Pontalti 22/Sep/2026, 11:19:24 pm (UTC)'!
limiteDeVelocidad

	^LimiteDeVelocidad new.! !


!MilMillasTest methodsFor: 'consultas' stamp: 'Alejandro Pontalti 22/Sep/2026, 10:30:59 pm (UTC)'!
estaAccidentado: unAutomovilista

	^unAutomovilista estaAccidentado .! !

!MilMillasTest methodsFor: 'consultas' stamp: 'Alejandro Pontalti 22/Sep/2026, 10:15:41 pm (UTC)'!
millasRecorridasPor: unAutomovilista

	^unAutomovilista millasRecorridas .! !

!MilMillasTest methodsFor: 'consultas' stamp: 'Alejandro Pontalti 22/Sep/2026, 10:16:01 pm (UTC)'!
puntosAcumuladosPor: unAutomovilista

	^unAutomovilista puntosAcumulados .! !


!MilMillasTest methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 10:28:30 pm (UTC)'!
atacarCon: unAtaque a: unAutomovilista

	unAutomovilista meAtacanCon: unAtaque .! !

!MilMillasTest methodsFor: 'acciones' stamp: 'Alejandro Pontalti 22/Sep/2026, 9:32:09 pm (UTC)'!
jugarCartaDe: unaCarta para: unAutomovilista

	unAutomovilista jugarCartaDe: unaCarta.! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'MilMillasTest class' category: #'2026-2C-1erParcial'!
MilMillasTest class
	instanceVariableNames: ''!

!MilMillasTest class methodsFor: 'class initialization' stamp: 'ARM 22/Sep/2026, 2:07:26 pm (UTC)'!
initialize

	Smalltalk at: #milla put: (BaseUnit named: 'milla')! !

MilMillasTest initialize!