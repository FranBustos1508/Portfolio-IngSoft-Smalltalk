!classDefinition: #CajeroTest category: #'TusLibros-TP'!
TestCase subclass: #CajeroTest
	instanceVariableNames: 'catalogo unLibroEnCatalogo otroLibroEnCatalogo unCarrito cajero merchantProcessorSimulador libroDeVentas'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TusLibros-TP'!

!CajeroTest methodsFor: 'as yet unclassified' stamp: 'spf 11/27/2025 20:31:08'!
setUp
	
	unLibroEnCatalogo := 'Extreme programming'.
	
	otroLibroEnCatalogo := 'Modern Software Engineering'.
	
	catalogo := Catalogo new.
	
	catalogo agregarLibro: unLibroEnCatalogo conPrecio: 100*peso. 
	
	catalogo agregarLibro: otroLibroEnCatalogo conPrecio: 200*peso.
	
	unCarrito := Carrito comprandoLibrosDe: catalogo .
	
	merchantProcessorSimulador := MerchantProcessorStud new.
	
	libroDeVentas := OrderedCollection new.! !

!CajeroTest methodsFor: 'as yet unclassified' stamp: 'spf 12/1/2025 08:49:26'!
tarjetaExpiradaAño

	^(Tarjeta conNumero: '00000000000' conFechaExpiracion: (GregorianMonthOfYear yearNumber: ((Date today yearNumber)-1) monthNumber: ((Date today monthIndex))) conDueño: 's').
	! !

!CajeroTest methodsFor: 'as yet unclassified' stamp: 'FB 11/30/2025 10:42:07'!
tarjetaExpiradaMes

	^(Tarjeta conNumero: '00000000000' conFechaExpiracion: (GregorianMonthOfYear yearNumber: ((Date today yearNumber)) monthNumber: ((Date today monthIndex)-1)) conDueño: 's').

	! !

!CajeroTest methodsFor: 'as yet unclassified' stamp: 'spf 12/1/2025 08:48:59'!
tarjetaValida
	
	^(Tarjeta conNumero: '00000000000' conFechaExpiracion: (GregorianMonthOfYear yearNumber: ((Date today yearNumber + 1)) monthNumber: ((Date today monthIndex))) conDueño: 's').! !

!CajeroTest methodsFor: 'as yet unclassified' stamp: 'spf 11/30/2025 13:54:20'!
test01NoSePuedeCobrarUnCarritoVacio

	cajero := Cajero paraCobrar: unCarrito conTarjeta: (self tarjetaValida) procesandoCon: merchantProcessorSimulador yLibroDeVentas: libroDeVentas.
    
       self 
        should: [ cajero cobrarCarritoDeUsuario: 'unUsuario'.  ]
        raise: Error - MessageNotUnderstood
        withExceptionDo: [ :anError |
            self assert: anError messageText equals: Cajero noSePuedeCobrarUnCarritoVacioError.
        ].

	self deny: (cajero seRealizaronVentas).! !

!CajeroTest methodsFor: 'as yet unclassified' stamp: 'spf 11/30/2025 13:54:17'!
test02NoSePuedeCobrarConUnaTarjetaExpiradaPorElAño

	unCarrito agregarCantidad: 1 deLibro: unLibroEnCatalogo.

	cajero := Cajero paraCobrar: unCarrito conTarjeta: (self tarjetaExpiradaAño) procesandoCon: merchantProcessorSimulador yLibroDeVentas: libroDeVentas.
    
	self 
        should: [ cajero cobrarCarritoDeUsuario: 'unUsuario'.  ]
        raise: Error - MessageNotUnderstood
        withExceptionDo: [ :anError |
            self assert: anError messageText equals: Cajero noSePuedeCobrarConUnaTarjetaExpiradaError.
        ].

	self deny: (cajero seRealizaronVentas).! !

!CajeroTest methodsFor: 'as yet unclassified' stamp: 'spf 11/30/2025 13:54:12'!
test03NoSePuedeCobrarConUnaTarjetaExpiradaPorElMes

	unCarrito agregarCantidad: 1 deLibro: unLibroEnCatalogo.
	
	cajero := Cajero paraCobrar: unCarrito conTarjeta: (self tarjetaExpiradaMes) procesandoCon: merchantProcessorSimulador yLibroDeVentas: libroDeVentas.
	
	self 
        should: [ cajero cobrarCarritoDeUsuario: 'unUsuario'.  ]
        raise: Error - MessageNotUnderstood
        withExceptionDo: [ :anError |
            self assert: anError messageText equals: Cajero noSePuedeCobrarConUnaTarjetaExpiradaError.
        ].

	self deny: (cajero seRealizaronVentas).! !

!CajeroTest methodsFor: 'as yet unclassified' stamp: 'spf 11/30/2025 13:53:58'!
test04AlRealizarUnaCompraConDatosValidoSeAgregaCorrectamenteAlLibroDeVentas

	unCarrito agregarCantidad: 1 deLibro: unLibroEnCatalogo.
	
	cajero := Cajero paraCobrar: unCarrito conTarjeta: (self tarjetaValida) procesandoCon: merchantProcessorSimulador yLibroDeVentas: libroDeVentas.
	
	cajero cobrarCarritoDeUsuario: 'unUsuario'. 
	
	self assert: (cajero seRealizaronVentas).
   ! !

!CajeroTest methodsFor: 'as yet unclassified' stamp: 'spf 11/27/2025 22:44:24'!
test05AlCalcularElMontoFinalDelCarritoDevuelveElValorCorrespondiente

	unCarrito agregarCantidad: 1 deLibro: unLibroEnCatalogo.
	
	cajero := Cajero paraCobrar: unCarrito conTarjeta: (self tarjetaValida) procesandoCon: merchantProcessorSimulador yLibroDeVentas: libroDeVentas.
	
	
	self assert: (cajero calcularMontoACobrar ) equals: 100 * peso.! !


!classDefinition: #CarritoTest category: #'TusLibros-TP'!
TestCase subclass: #CarritoTest
	instanceVariableNames: 'catalogo unLibroEnCatalogo otroLibroEnCatalogo unCarrito'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TusLibros-TP'!

!CarritoTest methodsFor: 'setUp' stamp: 'FB 11/26/2025 19:17:49'!
setUp
	
	unLibroEnCatalogo := 'Extreme programming'.
	
	otroLibroEnCatalogo := 'Modern Software Engineering'.
	
	catalogo := Catalogo new.
	
	catalogo agregarLibro: unLibroEnCatalogo conPrecio: 100*peso. 
	
	catalogo agregarLibro: otroLibroEnCatalogo conPrecio: 200*peso.
	
	unCarrito := Carrito comprandoLibrosDe: catalogo .! !


!CarritoTest methodsFor: 'test' stamp: 'spf 11/9/2025 20:25:05'!
test01AlCrearUnCarritoEsteIniciaVacio.
	
	self assert: unCarrito estaVacio.! !

!CarritoTest methodsFor: 'test' stamp: 'spf 12/1/2025 12:18:58'!
test02SePuedeAgregarUnLibroAlCarritoCorrectamente
	
	unCarrito agregarCantidad: 1 deLibro: unLibroEnCatalogo .
	
	self deny: unCarrito estaVacio.
	self assert: (unCarrito contieneLibro: unLibroEnCatalogo).! !

!CarritoTest methodsFor: 'test' stamp: 'spf 12/1/2025 12:18:13'!
test03SePuedeAgregarMasDeUnLibroDelMismoTipo

	unCarrito agregarCantidad: 2 deLibro: unLibroEnCatalogo .
	
	self assert: (unCarrito cantidadEnCarritoDelLibro: unLibroEnCatalogo) equals: 2.
	! !

!CarritoTest methodsFor: 'test' stamp: 'spf 12/1/2025 12:18:13'!
test04AgregarVariasVecesUnLibroDevuelveLaCantidadCorrecta

	unCarrito agregarCantidad: 2 deLibro: unLibroEnCatalogo .
	
	unCarrito agregarCantidad: 2 deLibro: unLibroEnCatalogo .
	
	self assert: (unCarrito cantidadEnCarritoDelLibro: unLibroEnCatalogo) equals: 4.
	! !

!CarritoTest methodsFor: 'test' stamp: 'spf 11/12/2025 16:45:20'!
test05SePuedeListarUnLibroDeUnCarrito

	unCarrito agregarCantidad: 1 deLibro: unLibroEnCatalogo .
	
	self assert: ((unCarrito listarLibros) includesKey: unLibroEnCatalogo).
	
	self assert: ((unCarrito listarLibros) at: unLibroEnCatalogo) equals: 1.
	! !

!CarritoTest methodsFor: 'test' stamp: 'spf 11/12/2025 16:45:26'!
test06SePuedenListarLosLibrosDeUnCarrito
	
	unCarrito agregarCantidad: 2 deLibro: unLibroEnCatalogo .
	
	unCarrito agregarCantidad: 1 deLibro: otroLibroEnCatalogo .
	
	self assert: ((unCarrito listarLibros) includesKey: unLibroEnCatalogo).
	
	self assert: ((unCarrito listarLibros) at: unLibroEnCatalogo) equals: 2.
	
	self assert: ((unCarrito listarLibros) includesKey: otroLibroEnCatalogo).
	
	self assert: ((unCarrito listarLibros) at: otroLibroEnCatalogo) equals: 1.! !

!CarritoTest methodsFor: 'test' stamp: 'FB 11/13/2025 12:42:23'!
test07NoSePuedeAgregarUnLibroQueNoSeEncuentreEnElCatalogo

	|libroQueNoEstaEnElCatalogo|
	
	libroQueNoEstaEnElCatalogo := 'Object thinking'.
	
	self should: [
		unCarrito agregarCantidad: 1 deLibro: libroQueNoEstaEnElCatalogo .
	] raise: (Error - MessageNotUnderstood )
	  withExceptionDo: [ :anException | 
		self assert: anException messageText equals: Carrito elLibroNoSeEncuentraEnElCatalogoError .
	].
	
	! !

!CarritoTest methodsFor: 'test' stamp: 'FB 11/13/2025 12:42:41'!
test08NoSePuedeAgregarUnLibroConCantidadMenorOIgualACero

	self should: [
		unCarrito agregarCantidad: -1 deLibro: unLibroEnCatalogo .
	] raise: (Error - MessageNotUnderstood )
	  withExceptionDo: [ :anException | 
		self assert: anException messageText equals: Carrito cantidadDeLibroMenorIgualACeroError .
	].
	
	self should: [
		unCarrito agregarCantidad: 0 deLibro: unLibroEnCatalogo .
	] raise: (Error - MessageNotUnderstood )
	  withExceptionDo: [ :anException | 
		self assert: anException messageText equals: Carrito cantidadDeLibroMenorIgualACeroError .
	].
	! !

!CarritoTest methodsFor: 'test' stamp: 'FB 11/13/2025 12:41:33'!
test09NoSePuedeAgregarUnLibroQueSuCantidadNoSeaUnNumero

	self should: [
		unCarrito agregarCantidad: 'a' deLibro: unLibroEnCatalogo .
	] raise: (Error - MessageNotUnderstood )
	  withExceptionDo: [ :anException | 
		self assert: anException messageText equals: Carrito cantidadDeLibroNoEsUnNumeroError .
	].
	
	self should: [
		unCarrito agregarCantidad: (Object new) deLibro: unLibroEnCatalogo .
	] raise: (Error - MessageNotUnderstood )
	  withExceptionDo: [ :anException | 
		self assert: anException messageText equals: Carrito cantidadDeLibroNoEsUnNumeroError .
	].
	! !

!CarritoTest methodsFor: 'test' stamp: 'spf 11/27/2025 22:42:00'!
test10AlPedirElMontoTotalDevuelveElValorCorrecto

	| montoTotal |
	
	unCarrito agregarCantidad: 2 deLibro: unLibroEnCatalogo .
	
	unCarrito agregarCantidad: 1 deLibro: otroLibroEnCatalogo .
	
	montoTotal := unCarrito costoTotal .
	
	self assert: (montoTotal = (400 * peso )).! !


!classDefinition: #CatalogoTest category: #'TusLibros-TP'!
TestCase subclass: #CatalogoTest
	instanceVariableNames: 'unLibroEnCatalogo otroLibroEnCatalogo catalogo libroInexistente'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TusLibros-TP'!

!CatalogoTest methodsFor: 'as yet unclassified' stamp: 'FB 11/26/2025 20:46:05'!
setUp
	
	unLibroEnCatalogo := 'Extreme programming'.
	
	otroLibroEnCatalogo := 'Modern Software Engineering'.
	
	libroInexistente := 'Libro Inexistente'.
	
	catalogo := Catalogo new.
	
! !

!CatalogoTest methodsFor: 'as yet unclassified' stamp: 'FB 11/26/2025 20:42:18'!
test01PuedoAgregarUnLibroAlCatalogo

	catalogo agregarLibro: unLibroEnCatalogo conPrecio: 100*peso.
	
	self deny: (catalogo estaVacio)! !

!CatalogoTest methodsFor: 'as yet unclassified' stamp: 'FB 11/26/2025 20:46:11'!
test02SiBuscoUnLibroInexistenteEnElCatalogoEsteDevuelveFalso

	catalogo agregarLibro: unLibroEnCatalogo conPrecio: 100*peso.
	
	self deny: (catalogo incluyeElLibro: libroInexistente).
! !

!CatalogoTest methodsFor: 'as yet unclassified' stamp: 'FB 11/26/2025 20:47:02'!
test03SiBuscoUnLibroExistenteEnElCatalogoEsteDevuelveTrue

	catalogo agregarLibro: unLibroEnCatalogo conPrecio: 100*peso.
	
	self assert: (catalogo incluyeElLibro: unLibroEnCatalogo).
! !

!CatalogoTest methodsFor: 'as yet unclassified' stamp: 'FB 11/26/2025 20:50:52'!
test04SiConsultoElPrecioDeUnLibroInexistenteEnElCatalogoEsteDevuelveError

	catalogo agregarLibro: unLibroEnCatalogo conPrecio: 100*peso.
	
	self should: [
		catalogo precioDe: libroInexistente
	] raise: (Error - MessageNotUnderstood )
	  withExceptionDo: [ :anException | 
		self assert: anException messageText equals: Catalogo noExisteElLibroSolicitado .
	].
	
	
! !

!CatalogoTest methodsFor: 'as yet unclassified' stamp: 'FB 11/26/2025 20:56:31'!
test05SiConsultoElPrecioDeUnLibroExistenteEnElCatalogoEsteDevuelveElPrecioCorrespondiente

	| precioLibro |
	
	catalogo agregarLibro: unLibroEnCatalogo conPrecio: 100*peso.

	precioLibro := catalogo precioDe: unLibroEnCatalogo.
	
	self assert: (precioLibro = (100*peso))
	
	
	
! !

!CatalogoTest methodsFor: 'as yet unclassified' stamp: 'spf 11/27/2025 22:48:16'!
test06PuedoVaciarElCatalogoCorrectamente

	
	catalogo agregarLibro: unLibroEnCatalogo conPrecio: 100*peso.
	
	catalogo eliminarContenido .
	
	self assert: (catalogo estaVacio ).! !


!classDefinition: #ServicioInternoTusLibrosTest category: #'TusLibros-TP'!
TestCase subclass: #ServicioInternoTusLibrosTest
	instanceVariableNames: 'solicitudCrearCarrito servicios respuestaListar otraRespuesta solicitudAgregarLibroACarrito1 solicitudListarCarrito1 catalogo solicitudUsuarioInvalido unLibroEnCatalogo otroLibroEnCatalogo solicitudListarCompras'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TusLibros-TP'!

!ServicioInternoTusLibrosTest methodsFor: 'asserts' stamp: 'spf 11/14/2025 17:45:10'!
assertarNoSePuedeAgregarLibroACarrito.
	
	self assert: (otraRespuesta at: #status) equals: 422.
	self assert: (otraRespuesta at: #body) equals: '1|No existe un carrito asociado al id recibido'.
! !

!ServicioInternoTusLibrosTest methodsFor: 'asserts' stamp: 'spf 11/14/2025 17:45:10'!
assertarSeAgregoExitosamenteElLibro
	
	self assert: (respuestaListar at: #body) equals: '0|Extreme Programming|1'.
	self assert: (otraRespuesta at: #status) equals: 200.
	self assert: (otraRespuesta at: #body) equals: '0|OK'.! !

!ServicioInternoTusLibrosTest methodsFor: 'asserts' stamp: 'spf 11/14/2025 17:45:10'!
assertarSeCreoExitosamenteElCarrito
	
	self assert: (respuestaListar at: #body) equals: '0|'.
	self assert: (otraRespuesta at: #status) equals: 200.
	self assert: (otraRespuesta at: #body) equals: '0|OK'.! !

!ServicioInternoTusLibrosTest methodsFor: 'asserts' stamp: 'spf 11/14/2025 17:44:54'!
assertarSeListoExitosamenteElCarrito.
	
	self assert: (respuestaListar at: #status) equals: 200.
	self assert: (respuestaListar at: #body) equals: '0|Extreme Programming|1'.! !


!ServicioInternoTusLibrosTest methodsFor: 'actions' stamp: 'spf 12/1/2025 12:21:02'!
agregarLibroACarrito
	
	otraRespuesta := servicios agregarLibroACarritoDesdeSolicitud: solicitudAgregarLibroACarrito1 .
	respuestaListar := servicios listarCarritoConSolicitud: solicitudCrearCarrito .
! !

!ServicioInternoTusLibrosTest methodsFor: 'actions' stamp: 'spf 11/14/2025 17:45:10'!
crearCarrito

	otraRespuesta := servicios crearCarritoDesde: solicitudCrearCarrito .
! !

!ServicioInternoTusLibrosTest methodsFor: 'actions' stamp: 'spf 11/14/2025 17:45:10'!
crearCarritoSolicitudInvalida

	otraRespuesta := servicios crearCarritoDesde: solicitudUsuarioInvalido .
! !

!ServicioInternoTusLibrosTest methodsFor: 'actions' stamp: 'spf 11/14/2025 17:44:54'!
listarCarrito

	respuestaListar := servicios listarCarritoConSolicitud: solicitudListarCarrito1.
! !


!ServicioInternoTusLibrosTest methodsFor: 'crear-solicitud' stamp: 'FB 11/13/2025 18:41:30'!
crearSolicitudAgregarLibroConUsuario: unUserId conLibro: unLibro yCantidad: unaCantidad
	
	solicitudAgregarLibroACarrito1 := Dictionary new.
	solicitudAgregarLibroACarrito1 at: #userId put: unUserId.
	solicitudAgregarLibroACarrito1 at: #bookIsbn put: unLibro.
	solicitudAgregarLibroACarrito1 at: #bookQuantity put: unaCantidad.! !

!ServicioInternoTusLibrosTest methodsFor: 'crear-solicitud' stamp: 'spf 12/1/2025 11:35:34'!
crearSolicitudDePagoConTarjetaExpirada

	^ (self crearSolicitudDePagoDeUsuario: 'userId' yNumeroDeTarjeta: '500000'  yVencimiento: '122024' yDuenioDeTarjeta: 'unDuenioDeTarjeta').! !

!ServicioInternoTusLibrosTest methodsFor: 'crear-solicitud' stamp: 'spf 12/1/2025 11:34:29'!
crearSolicitudDePagoConTarjetaInvalida

	^ (self crearSolicitudDePagoDeUsuario: 'userId' yNumeroDeTarjeta: '500000'  yVencimiento: '132025' yDuenioDeTarjeta: 'unDuenioDeTarjeta').! !

!ServicioInternoTusLibrosTest methodsFor: 'crear-solicitud' stamp: 'spf 12/1/2025 11:36:15'!
crearSolicitudDePagoConTarjetaValidaNoAceptada

	^ (self crearSolicitudDePagoDeUsuario: 'userId' yNumeroDeTarjeta: '0'  yVencimiento: '122026' yDuenioDeTarjeta: 'unDuenioDeTarjeta').! !

!ServicioInternoTusLibrosTest methodsFor: 'crear-solicitud' stamp: 'spf 12/1/2025 11:30:00'!
crearSolicitudDePagoDeUsuario: unUserId yNumeroDeTarjeta: unNumeroDeTarjeta yVencimiento: unaFechaDeVencimiento yDuenioDeTarjeta: unDuenioDeTarjeta

	| solicitudDePago |
	
	solicitudDePago := Dictionary new.
	
	solicitudDePago at: #userId put: unUserId .
	solicitudDePago at: #ccn put:  unNumeroDeTarjeta .
	solicitudDePago at: #cced put: unaFechaDeVencimiento .
	solicitudDePago at: #cco put: unDuenioDeTarjeta .
	
	^ solicitudDePago .! !

!ServicioInternoTusLibrosTest methodsFor: 'crear-solicitud' stamp: 'spf 12/1/2025 11:31:53'!
crearSolicitudDePagoValida

	^ (self crearSolicitudDePagoDeUsuario: 'userId' yNumeroDeTarjeta: '500000'  yVencimiento: '122025' yDuenioDeTarjeta: 'unDuenioDeTarjeta').! !


!ServicioInternoTusLibrosTest methodsFor: 'test' stamp: 'FB 11/13/2025 18:37:35'!
test01ElServicioPuedeCrearUnCarritoConUnUsuarioValido

	self crearCarrito.
	self listarCarrito.
	
	self assertarSeCreoExitosamenteElCarrito.! !

!ServicioInternoTusLibrosTest methodsFor: 'test' stamp: 'FB 11/13/2025 18:51:51'!
test02ElServicioPuedenAgregarLibrosAUnCarrito

	self crearCarrito.
	self crearSolicitudAgregarLibroConUsuario: 'userId' conLibro: 'Extreme Programming' yCantidad: 1.
	self agregarLibroACarrito.
	
	self assertarSeAgregoExitosamenteElLibro.
	
	
	
	
	! !

!ServicioInternoTusLibrosTest methodsFor: 'test' stamp: 'FB 11/13/2025 19:24:14'!
test03ElServicioPuedenListarLosCarritosCreados

	self crearCarrito.
	self crearSolicitudAgregarLibroConUsuario: 'userId' conLibro: 'Extreme Programming' yCantidad: 1.
	self agregarLibroACarrito.
	self listarCarrito.
	
	self assertarSeListoExitosamenteElCarrito.! !

!ServicioInternoTusLibrosTest methodsFor: 'test' stamp: 'FB 11/13/2025 20:28:04'!
test04ElServicioAlIntententarAgregarUnLibroConUnUsuarioSinCarritoDevuelveError

	self crearSolicitudAgregarLibroConUsuario: 'userId' conLibro: 'Extreme Programming' yCantidad: 1.
	self agregarLibroACarrito.
	
	self assertarNoSePuedeAgregarLibroACarrito.
	! !

!ServicioInternoTusLibrosTest methodsFor: 'test' stamp: 'spf 12/1/2025 12:21:02'!
test05ElServicioAlIntententarAgregarUnLibroQueNoEstaEnElCatalogoDevuelveError

	| respuesta solicitudAgregarLibroACarrito |
	
	servicios crearCarritoDesde: solicitudCrearCarrito.
	
	solicitudAgregarLibroACarrito := Dictionary new.
	solicitudAgregarLibroACarrito at: #userId put: 'userId'.
	solicitudAgregarLibroACarrito at: #bookIsbn put: 'Crazy Programming'.
	solicitudAgregarLibroACarrito at: #bookQuantity put: 1.
	
      respuesta := servicios agregarLibroACarritoDesdeSolicitud: solicitudAgregarLibroACarrito .
	
	self assert: (respuesta at: #status) equals: 422.
	self assert: (respuesta at: #body) equals: '1|No existe el libro en el catalogo'.! !

!ServicioInternoTusLibrosTest methodsFor: 'test' stamp: 'spf 12/1/2025 12:21:02'!
test06ElServicioAlIntententarAgregarUnaCantidadMenorIgualACeroDeUnLibroDevuelveError

	| respuesta solicitudAgregarLibroACarrito |
	
	servicios crearCarritoDesde: solicitudCrearCarrito.
	
	solicitudAgregarLibroACarrito := Dictionary new.
	solicitudAgregarLibroACarrito at: #userId put: 'userId'.
	solicitudAgregarLibroACarrito at: #bookIsbn put: 'Extreme Programming'.
	solicitudAgregarLibroACarrito at: #bookQuantity put: -100.
	
      respuesta := servicios agregarLibroACarritoDesdeSolicitud: solicitudAgregarLibroACarrito .
	
	self assert: (respuesta at: #status) equals: 422.
	self assert: (respuesta at: #body) equals: '1|No se puede agregar una cantidad menor o igual a 0 de un libro'.! !

!ServicioInternoTusLibrosTest methodsFor: 'test' stamp: 'spf 12/1/2025 12:21:02'!
test07ElServicioAlIntententarAgregarUnaCantidadQueNoEsUnNumeroDeUnLibroDevuelveError

	| respuesta solicitudAgregarLibroACarrito |
	
	servicios crearCarritoDesde: solicitudCrearCarrito.
	
	solicitudAgregarLibroACarrito := Dictionary new.
	solicitudAgregarLibroACarrito at: #userId put: 'userId'.
	solicitudAgregarLibroACarrito at: #bookIsbn put: 'Extreme Programming'.
	solicitudAgregarLibroACarrito at: #bookQuantity put: 'X'.
	
      respuesta := servicios agregarLibroACarritoDesdeSolicitud: solicitudAgregarLibroACarrito .
	
	self assert: (respuesta at: #status) equals: 400.
	self assert: (respuesta at: #body) equals: '1|Datos ingresados inválidos'.! !

!ServicioInternoTusLibrosTest methodsFor: 'test' stamp: 'FB 11/13/2025 17:35:47'!
test08ElServicioAlIntententarListarUnCarritoConUnUsuarioSinUnCarritoDevuelveError

	| respuesta solicitudListarCarrito |
	
	solicitudListarCarrito := Dictionary new.
	solicitudListarCarrito at: #userId put: 'userId'.
	
      respuesta := servicios listarCarritoConSolicitud: solicitudListarCarrito .
	
	self assert: (respuesta at: #status) equals: 422.
	self assert: (respuesta at: #body) equals: '1|No existe carrito asociado al usuario para listar'.! !

!ServicioInternoTusLibrosTest methodsFor: 'test' stamp: 'spf 11/14/2025 17:45:10'!
test09ElServicioNoPuedeCrearUnCarritoConUnUsuarioInvalido

	self crearCarritoSolicitudInvalida .
	
	self assert: (otraRespuesta at: #status) equals: 422.
	self assert: (otraRespuesta at: #body) equals: '1|El usuario no se encuentra autenticado'.! !

!ServicioInternoTusLibrosTest methodsFor: 'test' stamp: 'spf 12/1/2025 11:32:51'!
test10ElServicioDevuelveErrorSiInicioUnPagoConCarritoVacio

	self crearCarrito .
	otraRespuesta := servicios procesarSolicitudIniciarPago: (self crearSolicitudDePagoValida ) .
	
	self assert: (otraRespuesta at: #status) equals: 422.
	self assert: (otraRespuesta at: #body) equals: '1|El carrito está vacio, no puede cobrarse nada'.
	! !

!ServicioInternoTusLibrosTest methodsFor: 'test' stamp: 'spf 12/1/2025 11:34:52'!
test11ElServicioDevuelveErrorSiInicioUnPagoConUnaTarjetaConFechaDeExpiracionInvalida

	self crearCarrito.
	self crearSolicitudAgregarLibroConUsuario: 'userId' conLibro: 'Extreme Programming' yCantidad: 1.
	self agregarLibroACarrito.
	
	otraRespuesta := servicios procesarSolicitudIniciarPago: (self crearSolicitudDePagoConTarjetaInvalida ) .
	
	self assert: (otraRespuesta at: #status) equals: 400.
	self assert: (otraRespuesta at: #body) equals: '1|Datos ingresados inválidos'.
	! !

!ServicioInternoTusLibrosTest methodsFor: 'test' stamp: 'spf 12/1/2025 11:35:50'!
test12ElServicioDevuelveErrorSiInicioUnPagoConUnaTarjetaExpirada

	self crearCarrito.
	self crearSolicitudAgregarLibroConUsuario: 'userId' conLibro: 'Extreme Programming' yCantidad: 1.
	self agregarLibroACarrito.
	
	otraRespuesta := servicios procesarSolicitudIniciarPago: (self crearSolicitudDePagoConTarjetaExpirada ) .
	
	self assert: (otraRespuesta at: #status) equals: 422.
	self assert: (otraRespuesta at: #body) equals: '1|La tarjeta recibida se encuentra vencida'.
	! !

!ServicioInternoTusLibrosTest methodsFor: 'test' stamp: 'spf 12/1/2025 11:33:19'!
test13ElServicioAlRealizarUnaCompraConDatosValidosDevuelveLaRespuestaEsperada

	self crearCarrito.
	self crearSolicitudAgregarLibroConUsuario: 'userId' conLibro: 'Extreme Programming' yCantidad: 1.
	self agregarLibroACarrito.
	
	otraRespuesta := servicios procesarSolicitudIniciarPago: (self crearSolicitudDePagoValida ) .
	
	self assert: (otraRespuesta at: #status) equals: 200.
	self assert: (otraRespuesta at: #body) equals: '0|1'.
	! !

!ServicioInternoTusLibrosTest methodsFor: 'test' stamp: 'spf 12/1/2025 11:36:33'!
test14ElServicioAlRealizarUnaCompraYFallaElMPDevuelveError

	self crearCarrito.
	self crearSolicitudAgregarLibroConUsuario: 'userId' conLibro: 'Extreme Programming' yCantidad: 1.
	self agregarLibroACarrito.
	
	otraRespuesta := servicios procesarSolicitudIniciarPago: (self crearSolicitudDePagoConTarjetaValidaNoAceptada ) .
	
	self assert: (otraRespuesta at: #status) equals: 422.
	self assert: (otraRespuesta at: #body) equals: '1|No se pudo procesar el pago'.
	! !

!ServicioInternoTusLibrosTest methodsFor: 'test' stamp: 'spf 12/1/2025 21:07:04'!
test15AlListarLasComprasDevuelveLaRespuestaEsperada

	self crearCarrito.
	self crearSolicitudAgregarLibroConUsuario: 'userId' conLibro: 'Extreme Programming' yCantidad: 1.
	self agregarLibroACarrito.
	
	servicios procesarSolicitudIniciarPago: (self crearSolicitudDePagoValida) .
	
	otraRespuesta := servicios procesarSolicitudListarComprasPasadasDeUsuario: solicitudListarCompras .
	
	self assert: (otraRespuesta at: #status) equals: 200.
	self assert: (otraRespuesta at: #body) equals: '0|Extreme Programming|1|100 * pesos'.
	! !


!ServicioInternoTusLibrosTest methodsFor: 'setUp' stamp: 'spf 12/1/2025 11:36:22'!
setUp

	unLibroEnCatalogo := 'Extreme Programming'.
	
	otroLibroEnCatalogo := 'Modern Software Engineering'.
	
	catalogo := Catalogo new.
	
	catalogo agregarLibro: unLibroEnCatalogo conPrecio: 100*peso. 
	
	catalogo agregarLibro: otroLibroEnCatalogo conPrecio: 200*peso.
	
	solicitudCrearCarrito := Dictionary new.
	solicitudCrearCarrito at: #userId put: 'userId'.
	solicitudCrearCarrito at: #userPass put: 'pass'.
	
	solicitudListarCompras := Dictionary new.
	solicitudListarCompras at: #userId put: 'userId'.
	solicitudListarCompras at: #password put: 'pass'.
	
	solicitudUsuarioInvalido := Dictionary new.
	solicitudUsuarioInvalido at: #userId put: 'pruebaFallar'.
	solicitudUsuarioInvalido at: #userPass put: 'pass'.
	
	solicitudListarCarrito1 := Dictionary new.
	solicitudListarCarrito1 at: #userId put: 'userId'.
	
	servicios := ServicioInternoTusLibros conValidador: (AutenticadorUsuariosStud new) yCatalogo: catalogo yMerchantProcessor: (MerchantProcessorStud new) yReloj: (RelojSistema new) yTiempoMaxDeSesion: 30.
! !


!classDefinition: #SistemaTusLibrosTest category: #'TusLibros-TP'!
TestCase subclass: #SistemaTusLibrosTest
	instanceVariableNames: 'sistema unUsuario otroUsuario unLibroEnCatalogo otroLibroEnCatalogo libroQueNoEstaEnElCatalogo unaContrasenia catalogo reloj'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TusLibros-TP'!

!SistemaTusLibrosTest methodsFor: 'setUp' stamp: 'spf 11/30/2025 13:32:35'!
setUp
	
	reloj := RelojSistema new.
	
	libroQueNoEstaEnElCatalogo := 'Object thinking'.
	
	unLibroEnCatalogo := 'Extreme programming'.
	
	otroLibroEnCatalogo := 'Modern Software Engineering'.
	
	catalogo := Catalogo new.
	
	catalogo agregarLibro: unLibroEnCatalogo conPrecio: 100*peso. 
	
	catalogo agregarLibro: otroLibroEnCatalogo conPrecio: 200*peso.

	sistema := SistemaTusLibros conCatalogo: catalogo yReloj: (reloj) yTiempoMaxDeSesion: 30. 
	
	unUsuario := 'Pepito'.
	
	unaContrasenia := 'contraseniaPepito'.
	
	otroUsuario := 'Manolito'.
	! !


!SistemaTusLibrosTest methodsFor: 'test' stamp: 'FB 11/26/2025 19:06:07'!
test01ElSistemaCreaUnCarritoVacio

	| unCarrito |
	
	unCarrito := sistema crearCarritoAsociadoA: unUsuario yContrasenia: unaContrasenia.
	
	self assert: (sistema estaVacioElCarritoDelUsuario: unUsuario).! !

!SistemaTusLibrosTest methodsFor: 'test' stamp: 'spf 11/12/2025 16:58:49'!
test02ElSistemaCuandoIntentaAgregarUnLibroAUnCarritoDeUnUsuarioExistenteDevuelveError
	
	self should: [
		sistema agregarAlCarritoDelUsuario: unUsuario ElLibro: unLibroEnCatalogo conCantidad: 1.
	] raise: (Error - MessageNotUnderstood )
	  withExceptionDo: [ :anException | 
		self assert: anException messageText equals: SistemaTusLibros usuarioInexistenteError .
	].
	
	
	! !

!SistemaTusLibrosTest methodsFor: 'test' stamp: 'FB 11/26/2025 19:06:20'!
test03ElSistemaAgregaUnLibroAlCarrito

	sistema crearCarritoAsociadoA: unUsuario yContrasenia: unaContrasenia.
	
	sistema agregarAlCarritoDelUsuario: unUsuario ElLibro: unLibroEnCatalogo conCantidad: 1.
	
	self assert: (sistema elCarritoDelUsuario: unUsuario ContieneAlLibro: unLibroEnCatalogo)! !

!SistemaTusLibrosTest methodsFor: 'test' stamp: 'spf 11/12/2025 17:01:56'!
test04ElSistemaAlListarSinUnCarritoCreadoDevuelveError

	self should: [
		sistema listarCarritoDelUsuario: unUsuario. 
	] raise: (Error - MessageNotUnderstood )
	  withExceptionDo: [ :anException | 
		self assert: anException messageText equals: SistemaTusLibros listarCarritoNoCreadoError .
	].

! !

!SistemaTusLibrosTest methodsFor: 'test' stamp: 'FB 11/26/2025 19:06:30'!
test05ElSistemaAlListarUnCarroVacioDevuelveUnaColeccionVacia

	sistema crearCarritoAsociadoA: unUsuario yContrasenia: unaContrasenia.
	
	self assert: ((sistema listarCarritoDelUsuario: unUsuario) isEmpty).
! !

!SistemaTusLibrosTest methodsFor: 'test' stamp: 'FB 11/26/2025 19:06:35'!
test06ElSistemaAlListarUnCarroConLibrosDevuelveUnaColeccionConLosLibros

	sistema crearCarritoAsociadoA: unUsuario yContrasenia: unaContrasenia.
	
	sistema agregarAlCarritoDelUsuario: unUsuario ElLibro: unLibroEnCatalogo  conCantidad: 1.
	
	sistema agregarAlCarritoDelUsuario: unUsuario ElLibro: otroLibroEnCatalogo conCantidad: 1.
	
	self assert: ((sistema listarCarritoDelUsuario: unUsuario) includesKey: unLibroEnCatalogo).
	
	self assert: ((sistema listarCarritoDelUsuario: unUsuario) includesKey: otroLibroEnCatalogo).
! !

!SistemaTusLibrosTest methodsFor: 'test' stamp: 'spf 11/12/2025 16:50:27'!
test07ElSistemaAlVaciarElCatalogoEsteQuedaVacio
	
	sistema vaciarCatalogo.
	
	self assert: (sistema catalogoEstaVacio)
	
	
	
	! !

!SistemaTusLibrosTest methodsFor: 'test' stamp: 'FB 11/26/2025 19:06:52'!
test08ElSistemaPermiteObtenerLosLibrosDeCadaUsuarioPorSeparado

	sistema crearCarritoAsociadoA: unUsuario yContrasenia: unaContrasenia.
	
	sistema crearCarritoAsociadoA: otroUsuario yContrasenia: unaContrasenia.
	
	
	sistema agregarAlCarritoDelUsuario: unUsuario ElLibro: unLibroEnCatalogo conCantidad: 1.
	
	sistema agregarAlCarritoDelUsuario: otroUsuario ElLibro: otroLibroEnCatalogo conCantidad: 1.
	
	
	self assert: ((sistema listarCarritoDelUsuario: unUsuario) includesKey: unLibroEnCatalogo).
	
	self deny: ((sistema listarCarritoDelUsuario: unUsuario) includesKey: otroLibroEnCatalogo ).
	
	
	self assert: ((sistema listarCarritoDelUsuario: otroUsuario) includesKey: otroLibroEnCatalogo ).
	
	self deny: ((sistema listarCarritoDelUsuario: otroUsuario) includesKey: unLibroEnCatalogo ).
! !

!SistemaTusLibrosTest methodsFor: 'test' stamp: 'spf 11/12/2025 17:05:18'!
test09ElSistemaAlConsultarSiUnCarroEstaVacioDeUnUsuarioInexistenteDevuelveError

	self should: [
		sistema estaVacioElCarritoDelUsuario: unUsuario . 
	] raise: (Error - MessageNotUnderstood )
	  withExceptionDo: [ :anException | 
		self assert: anException messageText equals: SistemaTusLibros consultarCarritoVacioNoCreadoError .
	].

! !

!SistemaTusLibrosTest methodsFor: 'test' stamp: 'FB 11/30/2025 12:39:51'!
test10AlIntentarAgregarUnLibroConLaSesionExpiradaDevuelveError
		
		sistema crearCarritoAsociadoA: unUsuario yContrasenia: unaContrasenia .
		
		reloj avanzarTiempoEnMinutos: 30.
		
		self should: [sistema agregarAlCarritoDelUsuario: unUsuario ElLibro: unLibroEnCatalogo conCantidad: 1]
		raise: Error
		withExceptionDo:  [:anError |
			self assert: (anError messageText ) equals: 'La sesion expiro'.
			]! !

!SistemaTusLibrosTest methodsFor: 'test' stamp: 'FB 11/30/2025 12:39:51'!
test11AlIntentarListarUnCarritoConLaSesionExpiradaDevuelveError
		
		sistema crearCarritoAsociadoA: unUsuario yContrasenia: unaContrasenia .
		
		reloj avanzarTiempoEnMinutos: 30.
		
		self should: [sistema listarCarritoDelUsuario: unUsuario ]
		raise: Error
		withExceptionDo:  [:anError |
			self assert: (anError messageText ) equals: 'La sesion expiro'.
			]! !

!SistemaTusLibrosTest methodsFor: 'test' stamp: 'spf 11/30/2025 13:01:53'!
test12AlIntentarHacerCheckOutDeUnCarritoConLaSesionExpiradaDevuelveError
		
		sistema crearCarritoAsociadoA: unUsuario yContrasenia: unaContrasenia .
		
		reloj avanzarTiempoEnMinutos: 30.
		
		self should: [sistema procesarPagoDe: ( unUsuario ) conNombre: unUsuario  conNumeroDeTarjeta: '50000' conFechaDeExpiracion:  (FixedGregorianDate today ) yMerchantProcessor: (MerchantProcessorStud new)]
		raise: Error
		withExceptionDo:  [:anError |
			self assert: (anError messageText ) equals: 'La sesion expiro'.
			]! !

!SistemaTusLibrosTest methodsFor: 'test' stamp: 'spf 12/1/2025 10:52:22'!
test13SiNoTengoComprasElSistemaDevuelveUnaColeccionConCeros

	| resultadoEsperado |
	
	sistema crearCarritoAsociadoA: unUsuario yContrasenia: unaContrasenia .
	
	resultadoEsperado := OrderedCollection with: 0.
	
	self assert: ( sistema listarComprasDeUsuario: unUsuario conContrasenia: unaContrasenia ) equals: resultadoEsperado .! !

!SistemaTusLibrosTest methodsFor: 'test' stamp: 'spf 12/1/2025 11:47:26'!
test14SiRealizoUnaCompraPuedoVerElResumenCorrectamente

	| resultadoEsperado |
	
	sistema crearCarritoAsociadoA: unUsuario yContrasenia: unaContrasenia .
	
	self procesoDeAgregarLibroAlCarroYCompraDeLibroConCantidad: 1.
	
	resultadoEsperado := OrderedCollection new.
	
	resultadoEsperado add: unLibroEnCatalogo .
	resultadoEsperado add: 1 .
	resultadoEsperado add: 100 *  peso .
	
	self assert: ( sistema listarComprasDeUsuario: unUsuario conContrasenia: unaContrasenia ) equals: resultadoEsperado.! !

!SistemaTusLibrosTest methodsFor: 'test' stamp: 'spf 12/1/2025 11:47:00'!
test15PuedoListarVariasComprasDeUnUsuario

	| resultadoEsperado |
	
	sistema crearCarritoAsociadoA: unUsuario yContrasenia: unaContrasenia .
	
	self procesoDeAgregarLibroAlCarroYCompraDeLibroConCantidad: 1.
	
	self procesoDeAgregarLibroAlCarroYCompraDeLibroConCantidad: 4.
	
	resultadoEsperado := OrderedCollection new.
	
	resultadoEsperado add: unLibroEnCatalogo .
	resultadoEsperado add: 5 .
	resultadoEsperado add: 500 *  peso .
	
	self assert: ( sistema listarComprasDeUsuario: unUsuario conContrasenia: unaContrasenia ) equals: resultadoEsperado.! !

!SistemaTusLibrosTest methodsFor: 'test' stamp: 'spf 12/1/2025 11:47:18'!
test16NoPuedoListarLasComprasDeUnUsuarioInvalido

	sistema crearCarritoAsociadoA: unUsuario yContrasenia: unaContrasenia .
	
	self should: [sistema listarComprasDeUsuario: 'pruebaFallar' conContrasenia: unaContrasenia ]
	raise: Error
	withExceptionDo: [:anError |
		self assert: anError messageText equals: SistemaTusLibros usuarioInexistenteError .
		].! !


!SistemaTusLibrosTest methodsFor: 'private' stamp: 'spf 12/1/2025 11:46:36'!
procesoDeAgregarLibroAlCarroYCompraDeLibroConCantidad: unaCantidad

	sistema agregarAlCarritoDelUsuario: unUsuario ElLibro: unLibroEnCatalogo conCantidad: unaCantidad .
	
	sistema procesarPagoDe: unUsuario conNombre: 'duenioDeTarjeta' conNumeroDeTarjeta: '500000' conFechaDeExpiracion: (GregorianMonthOfYear yearNumber: (Date today yearNumber + 1) monthNumber: (Date today monthIndex)) yMerchantProcessor: (MerchantProcessorStud new).! !


!classDefinition: #TarjetaTest category: #'TusLibros-TP'!
TestCase subclass: #TarjetaTest
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TusLibros-TP'!

!TarjetaTest methodsFor: 'as yet unclassified' stamp: 'spf 12/1/2025 08:51:00'!
crearTarjetaConNombreMayorA30Caracteres

	^(Tarjeta conNumero: '00000000' conMesDeExpiracion: (Date today monthIndex) yAnioDeExpiracion: (Date today yearNumber + 1) conDueño: 'unDueniounDueniounDueniounDueniounDueniounDueniounDuenio').! !

!TarjetaTest methodsFor: 'as yet unclassified' stamp: 'spf 12/1/2025 08:50:31'!
crearTarjetaValida

	^(Tarjeta conNumero: '00000000'  conMesDeExpiracion: (Date today monthIndex) yAnioDeExpiracion: (Date today yearNumber + 1) conDueño: 'unDuenio').! !

!TarjetaTest methodsFor: 'as yet unclassified' stamp: 'spf 11/23/2025 10:49:44'!
nombreMayorA30Caracteres

	^('AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA')! !

!TarjetaTest methodsFor: 'as yet unclassified' stamp: 'spf 11/30/2025 13:29:19'!
test01AlIngresarUnaTrajetaConNombreMayorA30CaracteresDevuelveError

	self should: [
		self crearTarjetaConNombreMayorA30Caracteres.
	] raise: (Error - MessageNotUnderstood )
	  withExceptionDo: [ :anException | 
		self assert: anException messageText equals: Tarjeta nombreMayorA30CaracteresError .
	].! !

!TarjetaTest methodsFor: 'as yet unclassified' stamp: 'spf 11/30/2025 13:29:24'!
test02AlCrearCorrectamenteUnaTarjetaPuedoObtenerElNombreDelDuenio

	| tarjeta |
	
	tarjeta := self crearTarjetaValida .
	
	self assert: (tarjeta usuarioAsociado ) equals: 'unDuenio'.! !

!TarjetaTest methodsFor: 'as yet unclassified' stamp: 'spf 11/30/2025 13:29:29'!
test03AlCrearCorrectamenteUnaTarjetaPuedoObtenerElNumeroDeLaMisma

	| tarjeta |
	
	tarjeta := self crearTarjetaValida .
	
	self assert: (tarjeta obtenerNumeroDeTarjeta ) equals: '00000000'.! !


!classDefinition: #AutenticadorUsuarios category: #'TusLibros-TP'!
Object subclass: #AutenticadorUsuarios
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TusLibros-TP'!

!AutenticadorUsuarios methodsFor: 'validar-usuario-contrasena' stamp: 'spf 11/14/2025 16:08:46'!
validarUsuario: unIdUsuario yContrasena: contrasenaUsuario

	self subclassResponsibility .! !


!classDefinition: #AutenticadorUsuariosStud category: #'TusLibros-TP'!
AutenticadorUsuarios subclass: #AutenticadorUsuariosStud
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TusLibros-TP'!

!AutenticadorUsuariosStud methodsFor: 'validar-usuario-contrasena' stamp: 'spf 11/14/2025 15:56:05'!
validarUsuario: unIdUsuario yContrasena: contrasenaUsuario

	(unIdUsuario = 'pruebaFallar') ifTrue: [^ false].
	
	^ true.! !


!classDefinition: #AutenticadorUsuariosTusLibros category: #'TusLibros-TP'!
AutenticadorUsuarios subclass: #AutenticadorUsuariosTusLibros
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TusLibros-TP'!

!AutenticadorUsuariosTusLibros methodsFor: 'validar-usuario-contrasena' stamp: 'spf 11/14/2025 17:50:18'!
validarUsuario: unIdUsuario yContrasena: contrasenaUsuario

	| request response json |

	[
		json := String streamContents: [:s |
		    s nextPutAll: '{"userName": "'.
		    s nextPutAll: unIdUsuario asString.
		    s nextPutAll: '", "password": "'.
		    s nextPutAll: contrasenaUsuario asString.
		    s nextPutAll: '"}'.
		].

	    request := WebRequest new.
	
	    request
	        rawUrl: 'https://tus-libros.free.beeceptor.com/login';
	        method: 'POST';
	        headerAt: 'Content-Type' put: 'application/json';
	        content: json.

	    response := WebClient sendRequest: request.
	
	    ^ (response at: 'authenticated').

	] on: Error do: [:unError | 
		 self error: 'El servicio de validacion no responde'.
	].
! !


!classDefinition: #Cajero category: #'TusLibros-TP'!
Object subclass: #Cajero
	instanceVariableNames: 'carritoACobrar tarjetaAPagar procesadorDePago libroDeVentas'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TusLibros-TP'!

!Cajero methodsFor: 'inicializacion' stamp: 'spf 11/27/2025 20:30:28'!
inicializarConCarrito: unCarrito ConTarjeta: unaTarjeta procesandoCon: unMerchantProcessor yLibroDeVentas: unLibroDeVentas

	carritoACobrar := unCarrito.
	
	tarjetaAPagar := unaTarjeta.
	
	procesadorDePago := unMerchantProcessor.
	
	libroDeVentas := unLibroDeVentas.
	
	! !


!Cajero methodsFor: 'cobrar-carrito' stamp: 'spf 12/1/2025 09:50:07'!
cobrarCarritoDeUsuario: unUsuarioId

	| totalACobrar ticket |
	
	self chequearCarritoVacio.
	
	self validarVencimientoTarjeta.
	
	totalACobrar := self calcularMontoACobrar.
	
	self intentarDebitarPagoConMonto: totalACobrar.
	
	ticket := self registrarVentaConMonto: totalACobrar deUsuario: unUsuarioId .
	
	carritoACobrar limpiarCarrito .

    ^ ticket.! !


!Cajero methodsFor: 'validaciones' stamp: 'spf 11/23/2025 11:53:02'!
chequearCarritoVacio

	(carritoACobrar estaVacio) ifTrue: [self error: self class noSePuedeCobrarUnCarritoVacioError].
	! !

!Cajero methodsFor: 'validaciones' stamp: 'FB 11/30/2025 10:59:14'!
validarVencimientoTarjeta

	(tarjetaAPagar estaVencidaEnFecha: (GregorianMonthOfYear yearNumber: (Date today yearNumber) monthNumber: (Date today monthIndex))) ifTrue: [self error: self class noSePuedeCobrarConUnaTarjetaExpiradaError].
	! !


!Cajero methodsFor: 'private' stamp: 'spf 11/27/2025 22:23:40'!
calcularMontoACobrar
	
	^ (carritoACobrar costoTotal).! !

!Cajero methodsFor: 'private' stamp: 'FB 11/26/2025 20:31:18'!
seRealizaronVentas

	^(libroDeVentas isEmpty) not! !


!Cajero methodsFor: 'debitar-pago' stamp: 'FB 11/26/2025 18:29:10'!
intentarDebitarPagoConMonto: unMonto 
	
	procesadorDePago debitarMonto: unMonto deTarjeta: tarjetaAPagar.! !


!Cajero methodsFor: 'registrar-venta' stamp: 'spf 12/1/2025 09:02:27'!
registrarVentaConMonto: totalACobrar deUsuario: idUsuario

	| ticket  usuario |
	
	usuario := idUsuario .

	ticket := Ticket deUsuario: usuario conMonto: totalACobrar conLibrosYCantidades: (carritoACobrar listarLibros ).
	
	libroDeVentas add: ticket.

	^ ticket.! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'Cajero class' category: #'TusLibros-TP'!
Cajero class
	instanceVariableNames: ''!

!Cajero class methodsFor: 'instance creation' stamp: 'spf 11/27/2025 20:29:59'!
paraCobrar: unCarrito conTarjeta: unaTarjeta procesandoCon: unMerchantProcessor yLibroDeVentas: unLibroDeVentas 

	^(Cajero new inicializarConCarrito: unCarrito ConTarjeta: unaTarjeta procesandoCon: unMerchantProcessor yLibroDeVentas: unLibroDeVentas ).! !


!Cajero class methodsFor: 'Error' stamp: 'spf 11/23/2025 11:50:19'!
noSePuedeCobrarConUnMontoInvalidoError

	^'El monto es invalido, no puede hacer el cobro'! !

!Cajero class methodsFor: 'Error' stamp: 'spf 11/23/2025 10:47:58'!
noSePuedeCobrarConUnaTarjetaExpiradaError

	^'La tarjeta recibida se encuentra vencida'! !

!Cajero class methodsFor: 'Error' stamp: 'spf 11/23/2025 10:47:54'!
noSePuedeCobrarUnCarritoVacioError

	^'El carrito está vacio, no puede cobrarse nada'! !


!classDefinition: #Carrito category: #'TusLibros-TP'!
Object subclass: #Carrito
	instanceVariableNames: 'contenido catalogo'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TusLibros-TP'!

!Carrito methodsFor: 'comprobacion' stamp: 'spf 12/1/2025 12:18:13'!
cantidadEnCarritoDelLibro: unLibro 
	
	^(contenido at: unLibro ).! !

!Carrito methodsFor: 'comprobacion' stamp: 'spf 12/1/2025 12:18:58'!
contieneLibro: unLibro 
	
	^ (contenido includesKey: unLibro).! !

!Carrito methodsFor: 'comprobacion' stamp: 'spf 11/7/2025 21:51:54'!
estaVacio
	
	^ (contenido isEmpty ).! !


!Carrito methodsFor: 'private' stamp: 'FB 11/26/2025 19:28:55'!
comprobarValidezDe: unLibro yCantidad: unaCantidad

	(unaCantidad isInteger) ifFalse: [self error: self class cantidadDeLibroNoEsUnNumeroError ].
	
	(unaCantidad <= 0) ifTrue: [self error: self class cantidadDeLibroMenorIgualACeroError ].
	
	(catalogo incluyeElLibro: unLibro) ifFalse: [self error: self class elLibroNoSeEncuentraEnElCatalogoError]. ! !


!Carrito methodsFor: 'agregar' stamp: 'spf 12/1/2025 12:18:13'!
agregarCantidad: unaCantidad deLibro: unLibro 

	| cantidadActualLibro |
	
	cantidadActualLibro := 0.
	
	self comprobarValidezDe: unLibro yCantidad: unaCantidad .
	
	(contenido includesKey: unLibro) ifTrue: [cantidadActualLibro := self cantidadEnCarritoDelLibro: unLibro].
	
	contenido at: unLibro put: (cantidadActualLibro + unaCantidad ).! !


!Carrito methodsFor: 'contenido' stamp: 'FB 11/26/2025 19:36:16'!
costoTotal
   
	| total |
    
	total := 0.
	    
	contenido keysAndValuesDo: [ :isbn :cantidad | 
	        
		| precioUnitario |
	        
	        precioUnitario := catalogo precioDe: isbn.
	        
	        total := total + (precioUnitario * cantidad).
	].

	^ total.! !

!Carrito methodsFor: 'contenido' stamp: 'spf 12/1/2025 09:49:50'!
limpiarCarrito

	contenido := Dictionary new.! !

!Carrito methodsFor: 'contenido' stamp: 'spf 11/12/2025 15:57:41'!
listarLibros
	
	^ contenido copy.! !


!Carrito methodsFor: 'initialization' stamp: 'spf 11/14/2025 17:43:12'!
initializeWith: unCatalogo

	catalogo := unCatalogo.
	contenido := Dictionary new.! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'Carrito class' category: #'TusLibros-TP'!
Carrito class
	instanceVariableNames: ''!

!Carrito class methodsFor: 'Error' stamp: 'FB 11/13/2025 12:38:20'!
cantidadDeLibroMenorIgualACeroError

	^ 'No se puede agregar una cantidad menor o igual a 0 de un libro'.! !

!Carrito class methodsFor: 'Error' stamp: 'FB 11/13/2025 12:38:05'!
cantidadDeLibroNoEsUnNumeroError

	^ 'La cantidad del libro a agregar debe ser un número'.! !

!Carrito class methodsFor: 'Error' stamp: 'spf 11/12/2025 16:37:05'!
elLibroNoSeEncuentraEnElCatalogoError

	^'No existe el libro en el catalogo'.! !


!Carrito class methodsFor: 'instance creation' stamp: 'spf 11/12/2025 15:59:34'!
comprandoLibrosDe: unCatalogo

	^ Carrito new initializeWith: unCatalogo.! !


!classDefinition: #Catalogo category: #'TusLibros-TP'!
Object subclass: #Catalogo
	instanceVariableNames: 'catalogo'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TusLibros-TP'!

!Catalogo methodsFor: 'agregar-libro' stamp: 'FB 11/26/2025 19:15:28'!
agregarLibro: unISBN conPrecio: unPrecio

	catalogo at: unISBN put: unPrecio.! !


!Catalogo methodsFor: 'eliminar-contenido' stamp: 'FB 11/26/2025 20:00:35'!
eliminarContenido

	catalogo removeAll.! !


!Catalogo methodsFor: 'private' stamp: 'FB 11/26/2025 20:01:19'!
estaVacio

	^(catalogo isEmpty)! !


!Catalogo methodsFor: 'incluye-ibro' stamp: 'FB 11/26/2025 19:29:26'!
incluyeElLibro: unLibro
	
	^(catalogo includesKey: unLibro).! !


!Catalogo methodsFor: 'inicializacion' stamp: 'FB 11/26/2025 19:27:24'!
initialize

	catalogo := Dictionary new.! !


!Catalogo methodsFor: 'precio-de-libro' stamp: 'FB 11/26/2025 20:54:45'!
precioDe: unProducto

	^ catalogo at: unProducto ifAbsent: [self error: self class noExisteElLibroSolicitado.].! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'Catalogo class' category: #'TusLibros-TP'!
Catalogo class
	instanceVariableNames: ''!

!Catalogo class methodsFor: 'as yet unclassified' stamp: 'FB 11/26/2025 20:51:48'!
noExisteElLibroSolicitado

	^'El libro ingresado no existe en el catalogo'.! !


!classDefinition: #MerchantProcessorStud category: #'TusLibros-TP'!
Object subclass: #MerchantProcessorStud
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TusLibros-TP'!

!MerchantProcessorStud methodsFor: 'cobrar-de-tarjeta' stamp: 'FB 11/30/2025 11:02:51'!
debitarMonto: unMonto deTarjeta: unaTarjeta

	(unaTarjeta obtenerNumeroDeTarjeta = 0) ifTrue: [
			self error: self class noSePudoProcesarElPagoError .
		].
	
	! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'MerchantProcessorStud class' category: #'TusLibros-TP'!
MerchantProcessorStud class
	instanceVariableNames: ''!

!MerchantProcessorStud class methodsFor: 'Error' stamp: 'spf 11/27/2025 21:21:12'!
noSePudoProcesarElPagoError

	^'No se pudo procesar el pago'.! !


!classDefinition: #RelojSistema category: #'TusLibros-TP'!
Object subclass: #RelojSistema
	instanceVariableNames: 'tiempoAdelantado'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TusLibros-TP'!

!RelojSistema methodsFor: 'category-name' stamp: 'FB 11/30/2025 11:55:01'!
avanzarTiempoEnMinutos: tiempoEnMinutos
 

	tiempoAdelantado := tiempoAdelantado + tiempoEnMinutos.
	! !

!RelojSistema methodsFor: 'category-name' stamp: 'spf 11/30/2025 13:06:46'!
horaActual

	^(DateAndTime now + (Duration minutes: tiempoAdelantado )).! !

!RelojSistema methodsFor: 'category-name' stamp: 'FB 11/30/2025 11:55:01'!
initialize

	tiempoAdelantado := 0.! !


!classDefinition: #ServicioInternoTusLibros category: #'TusLibros-TP'!
Object subclass: #ServicioInternoTusLibros
	instanceVariableNames: 'sistemaTusLibros validador catalogo merchantProcessor'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TusLibros-TP'!

!ServicioInternoTusLibros methodsFor: 'solicitudes' stamp: 'spf 12/1/2025 12:21:02'!
agregarLibroACarritoDesdeSolicitud: solicitudAgregarLibroACarrito 
	
	| idUsuario idLibro cantidadLibro |
	
	idUsuario := solicitudAgregarLibroACarrito at: #userId.
	idLibro := solicitudAgregarLibroACarrito at: #bookIsbn.
	cantidadLibro := solicitudAgregarLibroACarrito at: #bookQuantity.
	
	^ self procesarSolicitudAgregarLibroConUsuario: idUsuario conLibro: idLibro yConCantidad: cantidadLibro.! !

!ServicioInternoTusLibros methodsFor: 'solicitudes' stamp: 'spf 11/30/2025 13:37:04'!
crearCarritoDesde: solicitudHttp

	|idUsuario contrasenaUsuario |
	
	idUsuario := solicitudHttp at: #userId.
	contrasenaUsuario := solicitudHttp at: #userPass.
	
	^self procesarSolicitudCrearCarritoConUsuario: idUsuario yContrasena: contrasenaUsuario .! !

!ServicioInternoTusLibros methodsFor: 'solicitudes' stamp: 'FB 11/13/2025 18:16:33'!
listarCarritoConSolicitud: solicitudListarCarritoDeUsuario 

	| idUsuario |
    
	idUsuario := solicitudListarCarritoDeUsuario at: #userId.
       
	^ self procesarListarCarritoDeUsuario: idUsuario.! !


!ServicioInternoTusLibros methodsFor: 'procesamiento-solicitudes' stamp: 'FB 11/30/2025 10:46:52'!
chequearDatosVacios: unosDatosAValidar

	unosDatosAValidar do: [:dato | (dato isEmpty) ifTrue: [^true]].
	
	^false.	 ! !

!ServicioInternoTusLibros methodsFor: 'procesamiento-solicitudes' stamp: 'FB 11/30/2025 09:48:05'!
procesarListarCarritoDeUsuario: idUsuario

	| contenidoCarrito body |
	
	(idUsuario isEmpty) ifTrue: [^self respuestaErrorSintaxis.].
    
	[ contenidoCarrito := sistemaTusLibros listarCarritoDelUsuario: idUsuario.
		body := self formatearContenidoCarrito: contenidoCarrito.
		^self respuestaOKConBody: body.
		]
	       on: Error
		do: [:unError | ^ self respuestaError: unError ].
! !

!ServicioInternoTusLibros methodsFor: 'procesamiento-solicitudes' stamp: 'spf 12/1/2025 09:18:49'!
procesarSolicitudAgregarLibroConUsuario: unIdUsuario conLibro: unIdLibro yConCantidad: unaCantidadLibro

	| cantidadDeLibro |
	
	((unIdUsuario isEmpty) or: (unIdLibro isEmpty)) ifTrue: [^self respuestaErrorSintaxis].
	
	[cantidadDeLibro := unaCantidadLibro asNumber]
	on: Error
		do: [:unError | ^ self respuestaErrorSintaxis].
	
	[ sistemaTusLibros agregarAlCarritoDelUsuario: unIdUsuario ElLibro: unIdLibro conCantidad: cantidadDeLibro.
	  ^ self respuestaOK ]
		on: Error
		do: [:unError | ^ self respuestaError: unError ].
	! !

!ServicioInternoTusLibros methodsFor: 'procesamiento-solicitudes' stamp: 'spf 11/30/2025 13:37:47'!
procesarSolicitudCrearCarritoConUsuario: unIdUsuario yContrasena: contrasenaUsuario

	(self chequearDatosVacios: {unIdUsuario . contrasenaUsuario }) ifTrue: [^self respuestaErrorSintaxis].

	[(sistemaTusLibros crearCarritoAsociadoA: unIdUsuario yContrasenia: contrasenaUsuario ) ifTrue: [
			^ self respuestaOK .
		] ifFalse: [
			self error: (self class usuarioNoAutenticadoError )].
	] 
		on: Error
		do: [:unError |
				^ self respuestaError: unError ].! !

!ServicioInternoTusLibros methodsFor: 'procesamiento-solicitudes' stamp: 'spf 12/1/2025 12:24:57'!
procesarSolicitudIniciarPago: unaSolicitudParaIniciarUnPago
 
	| usuarioId fechaDeExpiracion nombreDuenioDeLaTarjeta numeroDeTarjeta transactionId |
	
	usuarioId := unaSolicitudParaIniciarUnPago at: #userId.
	numeroDeTarjeta := unaSolicitudParaIniciarUnPago at: #ccn.
	fechaDeExpiracion := unaSolicitudParaIniciarUnPago at: #cced.
	nombreDuenioDeLaTarjeta := unaSolicitudParaIniciarUnPago at: #cco.
	
	(self chequearDatosVacios: {usuarioId. numeroDeTarjeta. fechaDeExpiracion. nombreDuenioDeLaTarjeta.}) ifTrue: [^self respuestaErrorSintaxis].
	
	[
		numeroDeTarjeta := numeroDeTarjeta asNumber. 
		fechaDeExpiracion := self parsearFechaSolicitud: fechaDeExpiracion .]
		on: Error
			do: [:anError |
				^ self respuestaErrorSintaxis].
	

	[transactionId := sistemaTusLibros procesarPagoDe: usuarioId conNombre: nombreDuenioDeLaTarjeta 
		conNumeroDeTarjeta: numeroDeTarjeta conFechaDeExpiracion: fechaDeExpiracion yMerchantProcessor: merchantProcessor
		]
			on: Error
			do: [:anError |
				^ self respuestaError: anError].
		
	^ (self respuestaOKConBody: '0|', transactionId asString).
	 ! !

!ServicioInternoTusLibros methodsFor: 'procesamiento-solicitudes' stamp: 'spf 12/1/2025 21:54:28'!
procesarSolicitudListarComprasPasadasDeUsuario: solicitudListarCompras

	    | userId contrasenia compras listadoDeCompras |

	    userId := solicitudListarCompras at: #userId.
	    contrasenia := solicitudListarCompras at: #password.

	    [compras := sistemaTusLibros
	                    listarComprasDeUsuario: userId
	                    conContrasenia: contrasenia.]
	on: Error
	do: [ :anError |
		^ self respuestaError: anError ].

	    listadoDeCompras := String streamContents: [:stream |
	        compras
	            do: [:detalle | stream nextPutAll: detalle asString ]
	            separatedBy: [ stream nextPut: $| ].
	    ].

	    ^ self respuestaOKConBody: '0|',listadoDeCompras.
! !


!ServicioInternoTusLibros methodsFor: 'respuestas' stamp: 'FB 11/13/2025 17:56:17'!
respuestaError: unError

	^ Dictionary new at: #status put: 422; at: #body put: '1|', unError messageText; yourself.! !

!ServicioInternoTusLibros methodsFor: 'respuestas' stamp: 'FB 11/30/2025 10:25:58'!
respuestaErrorSintaxis

	^ Dictionary new at: #status put: 400; at: #body put: '1|Datos ingresados inválidos';yourself.
! !

!ServicioInternoTusLibros methodsFor: 'respuestas' stamp: 'FB 11/13/2025 17:55:32'!
respuestaOK

	^ Dictionary new at: #status put: 200; at: #body put: '0|OK'; yourself.! !

!ServicioInternoTusLibros methodsFor: 'respuestas' stamp: 'FB 11/13/2025 18:15:42'!
respuestaOKConBody: unBody
	
	| respuesta |
	
	respuesta := Dictionary new. respuesta at: #status put: 200. respuesta at: #body put: unBody.
	
	^ respuesta.
! !


!ServicioInternoTusLibros methodsFor: 'initialize' stamp: 'FB 11/30/2025 12:25:56'!
initializeWith: unValidador yCatalogo: unCatalogo yMerchantProcessor: unMerchantProcessor yReloj: unReloj yTiempoMaxDeSesion: unTiempoMax
	
	sistemaTusLibros := SistemaTusLibros conCatalogo: (unCatalogo) yReloj: unReloj yTiempoMaxDeSesion: unTiempoMax.
	validador := unValidador .
	catalogo := unCatalogo .
	merchantProcessor := unMerchantProcessor .! !


!ServicioInternoTusLibros methodsFor: 'private' stamp: 'spf 11/27/2025 22:48:51'!
formatearContenidoCarrito: contenidoCarrito
	
	| resultado |
    
	(contenidoCarrito isEmpty) ifTrue: [ ^ '0|' ].
    
	resultado := '0'.
    
	contenidoCarrito keysAndValuesDo: [:unISBN :unaCantidad |
	       resultado := resultado, '|', unISBN asString, '|', unaCantidad asString.].
    
	^ resultado
	! !

!ServicioInternoTusLibros methodsFor: 'private' stamp: 'spf 12/1/2025 12:24:38'!
parsearFechaSolicitud: fechaSolicitud

	|mesFecha anoFecha|
		
	mesFecha := (fechaSolicitud copyFrom: 1 to: 2) asNumber .
	anoFecha := (fechaSolicitud copyFrom: 3 to: (fechaSolicitud size)) asNumber.
	
	^ GregorianMonthOfYear yearNumber: anoFecha  monthNumber: mesFecha.
		! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'ServicioInternoTusLibros class' category: #'TusLibros-TP'!
ServicioInternoTusLibros class
	instanceVariableNames: ''!

!ServicioInternoTusLibros class methodsFor: 'instance creation' stamp: 'FB 11/30/2025 12:36:17'!
conValidador: unValidador yCatalogo: unCatalogo yMerchantProcessor: unMerchantProcessor yReloj: unReloj yTiempoMaxDeSesion: unTiempoMax

	^ ServicioInternoTusLibros new initializeWith: unValidador yCatalogo: unCatalogo yMerchantProcessor: unMerchantProcessor yReloj: unReloj yTiempoMaxDeSesion: unTiempoMax.! !


!ServicioInternoTusLibros class methodsFor: 'Error' stamp: 'spf 11/27/2025 18:28:57'!
elCarritoDelUsuarioSeEncuentraVacioError

	^ 'No se puede iniciar un pago con un carrito vacio'.! !

!ServicioInternoTusLibros class methodsFor: 'Error' stamp: 'spf 11/14/2025 15:32:50'!
usuarioNoAutenticadoError

	^ 'El usuario no se encuentra autenticado'.! !


!classDefinition: #ServidorExternoTusLibros category: #'TusLibros-TP'!
Object subclass: #ServidorExternoTusLibros
	instanceVariableNames: 'server servicioTusLibros catalogo'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TusLibros-TP'!

!ServidorExternoTusLibros methodsFor: 'private' stamp: 'spf 11/27/2025 22:51:36'!
crearCatalogo

	catalogo := Catalogo new.
	
	catalogo agregarLibro: '9780137314942' conPrecio: 100*peso.
	catalogo agregarLibro: '9780321278654' conPrecio: 200*peso.
	catalogo agregarLibro: '9780201710915' conPrecio: 300*peso.
	catalogo agregarLibro: '9780321125217' conPrecio: 400*peso.
	catalogo agregarLibro: '9780735619654' conPrecio: 500*peso.
	catalogo agregarLibro: '9780321146533' conPrecio: 600*peso.! !

!ServidorExternoTusLibros methodsFor: 'private' stamp: 'spf 11/27/2025 22:58:41'!
parsearRequestDesdeAddToCartRequest: request

	| parsedRequest requestFields |
	
	requestFields := request fields.
		
	parsedRequest := Dictionary new.
	parsedRequest at: #userId put: (requestFields at: 'userId').
	parsedRequest at: #bookIsbn put: (requestFields at: 'bookIsbn').
	parsedRequest at: #bookQuantity put: (((requestFields at: 'bookQuantity')asString ) asNumber ) .
		
	^ parsedRequest .! !

!ServidorExternoTusLibros methodsFor: 'private' stamp: 'spf 11/27/2025 23:01:23'!
parsearRequestDesdeCheckOutCartRequest: request

	| parsedRequest requestFields userId cced ccn cco |
	
	requestFields :=  request fields.
		
	userId := requestFields at: 'userId'.
	ccn := requestFields at: 'ccn'.
	cced := requestFields at: 'cced'.
	cco := requestFields at: 'cco'.
	
	parsedRequest := Dictionary new.
	parsedRequest at: #userId put: userId .
	parsedRequest at: #ccn put: ccn .
	parsedRequest at: #cced put: cced .
	parsedRequest at: #cco put: cco .
	
	^ parsedRequest .! !

!ServidorExternoTusLibros methodsFor: 'private' stamp: 'spf 11/27/2025 22:55:13'!
parsearRequestDesdeCreateCartRequest: request

	| parsedRequest requestFields userId userPass |
	
	requestFields :=  request fields.
		
	userId := requestFields at: 'userId'.
	
	userPass := requestFields at: 'password'.
	
	parsedRequest := Dictionary new.
	parsedRequest at: #userId put: userId .
	parsedRequest at: #userPass put: userPass .
	
	^ parsedRequest .! !

!ServidorExternoTusLibros methodsFor: 'private' stamp: 'spf 12/1/2025 20:59:16'!
parsearRequestDesdeListPurchasesRequest: request

	| parsedRequest requestFields |
	
	requestFields := request fields.
		
	parsedRequest := Dictionary new.
	parsedRequest at: #userId put: (requestFields at: 'userId').
	parsedRequest at: #password put: (requestFields at: 'password').
		
	^ parsedRequest .! !


!ServidorExternoTusLibros methodsFor: 'inicializacion' stamp: 'spf 12/1/2025 21:10:10'!
initialize

	server := WebServer reset default.
	
	self crearCatalogo.
	
	servicioTusLibros := ServicioInternoTusLibros conValidador: (AutenticadorUsuariosStud new) yCatalogo: (catalogo) yMerchantProcessor: (MerchantProcessorStud new) yReloj: (RelojSistema new) yTiempoMaxDeSesion: 1.

	server addService: '/createCart' action: [ :request | 
		
		|response parsedRequest |
		
		parsedRequest  := self parsearRequestDesdeCreateCartRequest: request.
		
		response := servicioTusLibros crearCarritoDesde: (parsedRequest) .
		
		request
			sendResponseCode: (response at: #status)
			content: (response at: #body) 
			type:  'text/plain; charset=utf-8'
			do: [ :responseStream | ].
	].


	server addService: '/addToCart' action: [ :request |
		
		|response parsedRequest|
		
		parsedRequest := self parsearRequestDesdeAddToCartRequest: request.
		
		response := servicioTusLibros agregarLibroACarritoDesdeSolicitud: parsedRequest .
		
		request
			sendResponseCode: (response at: #status)
			content: (response at: #body) 
			type:  'text/plain; charset=utf-8'
			do: [ :responseStream | ].
		].
	
	server addService: '/listCart' action: [ :request |
			
		|response userId requestFields|
		
		requestFields :=  request fields.
		
		userId := requestFields at: 'userId'.
		
		response := servicioTusLibros listarCarritoConSolicitud: (Dictionary newFrom: {#userId -> userId }) .
		
		request
			sendResponseCode: (response at: #status)
			content: (response at: #body) 
			type:  'text/plain; charset=utf-8'
			do: [ :responseStream | ].
		].
	
	server addService: '/checkOutCart' action: [ :request | 
		
		|response parsedRequest |
		
		parsedRequest := self parsearRequestDesdeCheckOutCartRequest: request.
		
		response := servicioTusLibros procesarSolicitudIniciarPago: (parsedRequest) .
		
		request
			sendResponseCode: (response at: #status)
			content: (response at: #body) 
			type:  'text/plain; charset=utf-8'
			do: [ :responseStream | ].
	].
	
	server addService: '/listPurchases' action: [ :request | 
		
		|response parsedRequest |
		
		parsedRequest := self parsearRequestDesdeListPurchasesRequest: request.
		
		response := servicioTusLibros procesarSolicitudListarComprasPasadasDeUsuario: (parsedRequest) .
		
		request
			sendResponseCode: (response at: #status)
			content: (response at: #body) 
			type:  'text/plain; charset=utf-8'
			do: [ :responseStream | ].
	].! !


!ServidorExternoTusLibros methodsFor: 'start-server' stamp: 'spf 11/13/2025 23:32:53'!
startServerOn: aPort
	server listenOn: aPort.
	server useDebugErrorHandler! !


!ServidorExternoTusLibros methodsFor: 'stop-server' stamp: 'spf 11/13/2025 23:33:02'!
stop

	server destroy! !


!classDefinition: #Sesion category: #'TusLibros-TP'!
Object subclass: #Sesion
	instanceVariableNames: 'horarioCreacion tiempoMaximoSesion'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TusLibros-TP'!

!Sesion methodsFor: 'as yet unclassified' stamp: 'FB 11/30/2025 12:12:29'!
inicializarConHora: unHorario yTiempoMaxDeSesion: unTiempoMax

	horarioCreacion := unHorario.
	
	tiempoMaximoSesion := unTiempoMax.! !

!Sesion methodsFor: 'as yet unclassified' stamp: 'spf 11/30/2025 13:09:55'!
validarTiempoDeSesionActual: unHorario

	|tiempoTranscurridoEnMinutos|

	tiempoTranscurridoEnMinutos := (unHorario - horarioCreacion) minutes.
	
	(tiempoMaximoSesion <= tiempoTranscurridoEnMinutos) ifTrue: [self error: self class tiempoDeSesionAgotado].! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'Sesion class' category: #'TusLibros-TP'!
Sesion class
	instanceVariableNames: ''!

!Sesion class methodsFor: 'as yet unclassified' stamp: 'FB 11/30/2025 12:14:04'!
conHoraDeCreacion: unHorario yTiempoMaxDeSesion: unTiempoMax

	^(Sesion new inicializarConHora: unHorario yTiempoMaxDeSesion: unTiempoMax).! !

!Sesion class methodsFor: 'as yet unclassified' stamp: 'FB 11/30/2025 12:44:52'!
tiempoDeSesionAgotado

	^'La sesion expiro'! !


!classDefinition: #SistemaTusLibros category: #'TusLibros-TP'!
Object subclass: #SistemaTusLibros
	instanceVariableNames: 'catalogo carritos autenticadorUsuario libroDeVentas relojSistema sesionesUsuarios tiempoMaxSesion'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TusLibros-TP'!

!SistemaTusLibros methodsFor: 'carritos' stamp: 'FB 11/30/2025 12:43:05'!
agregarAlCarritoDelUsuario: unUsuario ElLibro: unLibro conCantidad: unaCantidad

	|unCarrito|

	(carritos includesKey: unUsuario) ifFalse: [self error: self class usuarioInexistenteError ].
	
	self validarSesionDeUsuario: unUsuario.
	
	unCarrito := carritos at: unUsuario.

	unCarrito agregarCantidad: unaCantidad deLibro: unLibro.! !

!SistemaTusLibros methodsFor: 'carritos' stamp: 'spf 11/30/2025 13:36:36'!
crearCarritoAsociadoA: unUsuario yContrasenia: unaContrasenia

	(autenticadorUsuario validarUsuario: unUsuario yContrasena: unaContrasenia) ifTrue: [ 
		carritos at: unUsuario put: (Carrito comprandoLibrosDe: catalogo).
		sesionesUsuarios at: unUsuario put: (self crearNuevaSesionUsuario).
		^ true.
		].
	
	^false.
! !

!SistemaTusLibros methodsFor: 'carritos' stamp: 'FB 11/30/2025 12:15:48'!
crearNuevaSesionUsuario

	^Sesion conHoraDeCreacion: (relojSistema horaActual) yTiempoMaxDeSesion: tiempoMaxSesion.! !

!SistemaTusLibros methodsFor: 'carritos' stamp: 'FB 11/30/2025 12:48:22'!
listarCarritoDelUsuario: unUsuario

	(carritos includesKey: unUsuario) ifTrue: [
			self validarSesionDeUsuario: unUsuario.
			^((carritos at: unUsuario) listarLibros )] ifFalse: [
		self error: self class listarCarritoNoCreadoError ]

! !

!SistemaTusLibros methodsFor: 'carritos' stamp: 'spf 11/27/2025 19:12:02'!
obtenerCarritoDeUsuario: unUsuarioId

	^ (carritos at: unUsuarioId ).! !


!SistemaTusLibros methodsFor: 'private' stamp: 'FB 11/30/2025 10:40:10'!
crearCajeroParaCobrarA: idUsuario deNombre: nombreDuenioTarjeta conDatosDeTarjeta: unNumeroDeTarjeta conFechaDeExpiracion: unaFechaDeExpiracion yMerchantProcessor: unMerchantProcessor

	| tarjetaNueva carritoDeUsuario |
	
	tarjetaNueva := Tarjeta conNumero: unNumeroDeTarjeta conFechaExpiracion: unaFechaDeExpiracion conDueño: nombreDuenioTarjeta.
	
	carritoDeUsuario := self obtenerCarritoDeUsuario: idUsuario .
	
	^ (Cajero paraCobrar: carritoDeUsuario conTarjeta: tarjetaNueva procesandoCon: unMerchantProcessor yLibroDeVentas: libroDeVentas ).! !

!SistemaTusLibros methodsFor: 'private' stamp: 'spf 12/1/2025 12:07:41'!
generarResumenDeComprasDesde: comprasDelUsuario yMonto: unMonto

	| resumenFinal |
	
	resumenFinal := OrderedCollection new.

	comprasDelUsuario keysAndValuesDo: [:key :value |
		resumenFinal add: key;
					  add: value.
		].
	
	resumenFinal add: unMonto .
	
	^ resumenFinal .! !

!SistemaTusLibros methodsFor: 'private' stamp: 'spf 12/2/2025 16:07:32'!
listarComprasDeUsuario: unUsuario conContrasenia: unaContrasenia

	|ticketsDelUsuario comprasDelUsuario |
	
	(autenticadorUsuario validarUsuario: unUsuario yContrasena: unaContrasenia) ifFalse: [self error: self class usuarioInexistenteError ].
	
	[self obtenerCarritoDeUsuario: unUsuario ]
		on: Error
		do:  [:anError | self error: (self class usuarioInexistenteError) ].
	
	ticketsDelUsuario := self obtenerTodosLosTickesDelUsuario: unUsuario .
	
	comprasDelUsuario := self obtenerResumenDeLibrosCompradosDesdeTickets: ticketsDelUsuario .
	
	
	^ (self generarResumenDeComprasDesde: comprasDelUsuario yMonto: (self obtenerMontoTotalDesdeTickets: ticketsDelUsuario)).! !

!SistemaTusLibros methodsFor: 'private' stamp: 'spf 12/1/2025 12:01:41'!
obtenerMontoTotalDesdeTickets: ticketsDelUsuario

	|montoFinal|
	
	montoFinal := 0.
	
	ticketsDelUsuario do: [:ticket | montoFinal := montoFinal + ticket montoTotal ].
	
	^montoFinal .! !

!SistemaTusLibros methodsFor: 'private' stamp: 'spf 12/1/2025 11:59:51'!
obtenerResumenDeLibrosCompradosDesdeTickets: ticketsDelUsuario

	|comprasDelUsuario|
	
	comprasDelUsuario := Dictionary new.

	ticketsDelUsuario do: [:ticket |
		        ticket obtenerDetalleVenta keysAndValuesDo: [:codigo :cantidad |
		            comprasDelUsuario
		                at: codigo
		                put: ((comprasDelUsuario at: codigo ifAbsent: [0]) + cantidad).
		        ].
		    ].
	
	^comprasDelUsuario .! !

!SistemaTusLibros methodsFor: 'private' stamp: 'spf 12/1/2025 12:03:13'!
obtenerTodosLosTickesDelUsuario: unUsuarioId

	^ (libroDeVentas select: [:unTicket | unTicket esMiUsuario: unUsuarioId ]).! !

!SistemaTusLibros methodsFor: 'private' stamp: 'FB 11/30/2025 12:06:28'!
validarSesionDeUsuario: unUsuario

	|sesion|

	sesion := sesionesUsuarios at: unUsuario.
	
	sesion validarTiempoDeSesionActual: (relojSistema horaActual).! !


!SistemaTusLibros methodsFor: 'pago' stamp: 'spf 11/30/2025 13:53:15'!
procesarPagoDe: unUsuarioId conNombre: nombreDuenioTarjeta conNumeroDeTarjeta: unNumeroDeTarjeta conFechaDeExpiracion: unaFechaDeExpiracion yMerchantProcessor: unMerchantProcessor

	|cajero|
	
	self validarSesionDeUsuario: unUsuarioId.
	
	cajero := 
		self crearCajeroParaCobrarA: unUsuarioId deNombre: nombreDuenioTarjeta
			conDatosDeTarjeta: unNumeroDeTarjeta conFechaDeExpiracion: unaFechaDeExpiracion
			yMerchantProcessor: unMerchantProcessor.
	
	cajero cobrarCarritoDeUsuario: unUsuarioId .
	
	^ (self cantidadDeVentas)
	! !


!SistemaTusLibros methodsFor: 'catalogo' stamp: 'FB 11/26/2025 20:00:18'!
vaciarCatalogo

	catalogo eliminarContenido.! !


!SistemaTusLibros methodsFor: 'initialization' stamp: 'FB 11/30/2025 12:16:56'!
inicializarConCatalogo: unCatalogo yReloj: unReloj yTiempoMaxDeSesion: unTiempoMax

	catalogo := unCatalogo.
	
	carritos := Dictionary new.
	
	autenticadorUsuario := AutenticadorUsuariosStud new.
	
	libroDeVentas := OrderedCollection new.
	
	relojSistema := unReloj.
	
	sesionesUsuarios := Dictionary new.
	
	tiempoMaxSesion := unTiempoMax. ! !


!SistemaTusLibros methodsFor: 'comprobaciones' stamp: 'spf 11/27/2025 20:32:19'!
cantidadDeVentas

	^ (libroDeVentas size).! !

!SistemaTusLibros methodsFor: 'comprobaciones' stamp: 'FB 11/26/2025 20:01:04'!
catalogoEstaVacio

	^catalogo estaVacio.! !

!SistemaTusLibros methodsFor: 'comprobaciones' stamp: 'spf 12/1/2025 12:18:58'!
elCarritoDelUsuario: unUsuario ContieneAlLibro: unLibro

	^((carritos at: unUsuario) contieneLibro: unLibro).! !

!SistemaTusLibros methodsFor: 'comprobaciones' stamp: 'spf 11/12/2025 17:05:13'!
estaVacioElCarritoDelUsuario: unUsuario
	
	(carritos includesKey: unUsuario) ifTrue: [^((carritos at: unUsuario) estaVacio)].
	
	self error: self class consultarCarritoVacioNoCreadoError .
	
	! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'SistemaTusLibros class' category: #'TusLibros-TP'!
SistemaTusLibros class
	instanceVariableNames: ''!

!SistemaTusLibros class methodsFor: 'Error' stamp: 'spf 11/12/2025 17:05:01'!
consultarCarritoVacioNoCreadoError

	^ 'No se puede verificar el carrito de un usuario inexistente'.! !

!SistemaTusLibros class methodsFor: 'Error' stamp: 'spf 11/27/2025 22:21:42'!
elCarritoDelUsuarioSeEncuentraVacioError

	^'No se puede iniciar un pago con un carrito vacio'.! !

!SistemaTusLibros class methodsFor: 'Error' stamp: 'spf 11/12/2025 17:00:37'!
listarCarritoNoCreadoError

	^ 'No existe carrito asociado al usuario para listar'.! !

!SistemaTusLibros class methodsFor: 'Error' stamp: 'FB 11/13/2025 12:23:36'!
usuarioInexistenteError

	^'No existe un carrito asociado al id recibido'.! !


!SistemaTusLibros class methodsFor: 'category-name' stamp: 'FB 11/30/2025 12:17:35'!
conCatalogo: unCatalogo yReloj: unReloj yTiempoMaxDeSesion: unTiempoMax
	
	
	^SistemaTusLibros new inicializarConCatalogo: unCatalogo yReloj: unReloj yTiempoMaxDeSesion: unTiempoMax! !


!classDefinition: #Tarjeta category: #'TusLibros-TP'!
Object subclass: #Tarjeta
	instanceVariableNames: 'numeroDeTarjeta dueñoDeTarjeta mesExpiracion anioExpiracion'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TusLibros-TP'!

!Tarjeta methodsFor: 'verificacion-fecha' stamp: 'FB 11/30/2025 10:57:54'!
estaVencidaEnFecha: unaFecha
    
	((unaFecha year) > anioExpiracion ) ifTrue: [ ^true ].
       ((unaFecha year) < anioExpiracion ) ifTrue: [ ^false ].

	^ ((unaFecha month) > mesExpiracion ).! !

!Tarjeta methodsFor: 'verificacion-fecha' stamp: 'FB 11/26/2025 18:48:55'!
usuarioAsociado

	^dueñoDeTarjeta.! !


!Tarjeta methodsFor: 'inicializacion' stamp: 'FB 11/30/2025 10:58:08'!
inicializarConNumero: unNumeroDeTarjeta conFechaExpiracion: unaFechaDeExpiracion conDueño: unDueñoDeTarjeta
	
	numeroDeTarjeta := unNumeroDeTarjeta.
	
	dueñoDeTarjeta := unDueñoDeTarjeta.
	
	mesExpiracion := unaFechaDeExpiracion month.
    
	anioExpiracion := unaFechaDeExpiracion year.! !

!Tarjeta methodsFor: 'inicializacion' stamp: 'spf 11/27/2025 19:34:37'!
obtenerNumeroDeTarjeta

	^ numeroDeTarjeta .! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'Tarjeta class' category: #'TusLibros-TP'!
Tarjeta class
	instanceVariableNames: ''!

!Tarjeta class methodsFor: 'creacion-instancia' stamp: 'FB 11/30/2025 10:32:54'!
conNumero: unNumeroDeTarjeta conFechaExpiracion: unaFechaDeExpiracion conDueño: unDueñoDeTarjeta
	
	(unDueñoDeTarjeta size > 30) ifTrue: [self error: self nombreMayorA30CaracteresError].
	
	^(Tarjeta new inicializarConNumero: unNumeroDeTarjeta conFechaExpiracion: unaFechaDeExpiracion conDueño: unDueñoDeTarjeta)
	! !

!Tarjeta class methodsFor: 'creacion-instancia' stamp: 'spf 11/28/2025 18:33:26'!
conNumero: unNumeroDeTarjeta conMesDeExpiracion: unMesDeExpiracion  yAnioDeExpiracion: unAnio conDueño: unDueñoDeTarjeta
"La fecha ya tiene que llegar como un objeto GregorianMonthOfYear"
	| unaFechaDeExpiracion|
	
	[unaFechaDeExpiracion := (FixedGregorianDate yearNumber: unAnio monthNumber: unMesDeExpiracion dayNumber: 1)]
		on: (Error)
		do: [self error: self fechaDeExpiracionInvalidaError].

	(unNumeroDeTarjeta isEmpty ) ifTrue: [self error: self class numeroDeTarjetaInvalidoError].
	
	(unDueñoDeTarjeta size <= 0) ifTrue: [self error: self class nombreMenorOIgualACeroCaracteresError].
	
	(unDueñoDeTarjeta size > 30) ifTrue: [self error: self nombreMayorA30CaracteresError].
	
	^(Tarjeta new inicializarConNumero: unNumeroDeTarjeta conFechaExpiracion: unaFechaDeExpiracion conDueño: unDueñoDeTarjeta)
	! !

!Tarjeta class methodsFor: 'creacion-instancia' stamp: 'spf 11/27/2025 17:27:44'!
fechaDeExpiracionInvalidaError

	^ 'La fecha de expiracion es invalida'.! !

!Tarjeta class methodsFor: 'creacion-instancia' stamp: 'spf 11/27/2025 17:30:32'!
nombreMenorOIgualACeroCaracteresError

	^'El nombre tiene cero o menos caracteres'.! !

!Tarjeta class methodsFor: 'creacion-instancia' stamp: 'spf 11/27/2025 17:31:47'!
numeroDeTarjetaInvalidoError

	^ 'El numero de tarjeta es invalido'.! !


!Tarjeta class methodsFor: 'Error' stamp: 'spf 11/23/2025 10:48:57'!
nombreMayorA30CaracteresError

	^'El nombre ingresado de la tarjeta excede los 30 caracteres'! !


!classDefinition: #Ticket category: #'TusLibros-TP'!
Object subclass: #Ticket
	instanceVariableNames: 'usuario monto librosYCantidades'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'TusLibros-TP'!

!Ticket methodsFor: 'inicializacion' stamp: 'spf 11/30/2025 13:41:30'!
esMiUsuario: unIdUsuario

	^(usuario = unIdUsuario ).! !

!Ticket methodsFor: 'inicializacion' stamp: 'spf 12/1/2025 09:03:35'!
inicializarConUsuario: unUsuario yMonto: unMonto conLibrosYCantidades: detalleLibrosYCantidades

	usuario := unUsuario.
	
	monto := unMonto.
	
	librosYCantidades := detalleLibrosYCantidades .! !

!Ticket methodsFor: 'inicializacion' stamp: 'spf 12/1/2025 08:54:37'!
montoTotal

	^ monto .! !

!Ticket methodsFor: 'inicializacion' stamp: 'spf 12/1/2025 08:54:26'!
obtenerDetalleVenta

	^ librosYCantidades copy.! !

"-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- "!

!classDefinition: 'Ticket class' category: #'TusLibros-TP'!
Ticket class
	instanceVariableNames: ''!

!Ticket class methodsFor: 'as yet unclassified' stamp: 'spf 12/1/2025 09:03:06'!
deUsuario: unUsuario conMonto: unMonto conLibrosYCantidades: librosYCantidades

	^(Ticket new inicializarConUsuario: unUsuario yMonto: unMonto conLibrosYCantidades: librosYCantidades).! !
