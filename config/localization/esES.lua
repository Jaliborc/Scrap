local AceLocale = LibStub('AceLocale-3.0')
local L = AceLocale:NewLocale('Scrap2_Config', 'esES') or AceLocale:NewLocale('Scrap2_Config', 'esMX')
if not L then return end

L.About = 'Por João L. Cardoso|nVersión |cffffffff%s|r | Limpiando bolsas desde 2007'
L.AskQuestions = 'Haz preguntas y comparte ideas'
L.ExternalLinks = 'Enlaces externos'
L.FAQ = 'Preguntas frecuentes'

L.FAQs = {
	'¿Cómo abro la ventana de Scrap?',
	'Escribe |cnPASSIVE_SPELL_FONT_COLOR:/scrap|r en el chat o pulsa el botón de arriba.'
		.. (AddonCompartmentFrame and ' También puedes abrir el |cnPASSIVE_SPELL_FONT_COLOR:menú de addons|r junto al minimapa y elegir Scrap.' or ''),
	'¿Cómo etiqueto un objeto manualmente?',
	'Hay tres formas de etiquetar un objeto:|n'
		.. '• En la ventana de Scrap, selecciona una etiqueta y arrastra el objeto a la ventana.|n'
		.. '• En |cnPASSIVE_SPELL_FONT_COLOR:Ajustes del juego -> Asignación de teclas|r, configura un atajo para abrir el selector de etiquetas o para asignar una etiqueta concreta. Coloca el cursor sobre el objeto y pulsa el atajo. Si se abre el selector, elige una etiqueta.|n'
		.. '• Suelta el objeto sobre el botón correspondiente a la etiqueta, como |cnPASSIVE_SPELL_FONT_COLOR:Vender chatarra|r en un comerciante o |cnPASSIVE_SPELL_FONT_COLOR:Depositar objetos|r en el banco.',
	'¿Cómo cambio los objetos que Scrap etiqueta automáticamente?',
	'Abre |cnPASSIVE_SPELL_FONT_COLOR:Filtros de objetos|r en la parte superior derecha de la ventana de Scrap. Elige una etiqueta para cada categoría que quieras filtrar. Usa los controles deslizantes para ajustar qué objetos se consideran de nivel bajo.',
	'¿Por qué Scrap no ha vendido todos mis montones de chatarra?',
	'La |cnPASSIVE_SPELL_FONT_COLOR:venta segura|r limita cada venta a 12 montones para que el último lote quepa en la pestaña |cnPASSIVE_SPELL_FONT_COLOR:Recuperar|r del comerciante. Pulsa |cnPASSIVE_SPELL_FONT_COLOR:Vender chatarra|r otra vez para vender el siguiente lote. Para vender todos los montones aptos de una vez, haz clic derecho en la etiqueta |cnPASSIVE_SPELL_FONT_COLOR:Mercader|r de la ventana de Scrap y desactiva la |cnPASSIVE_SPELL_FONT_COLOR:venta segura|r.',
	'Las etiquetas de Scrap no se muestran correctamente en Bagnon/Bagnonium.',
	'Instala |cnPASSIVE_SPELL_FONT_COLOR:Bagnon - Scrap Support|r para mostrar las etiquetas de Scrap en las ventanas basadas en BagBrother.'
}

L.JoinDiscord = 'Únete a Discord'
L.KeybindingsDescription = 'Configura atajos para etiquetar o destruir objetos.'
L.Monthly = 'Mensual'
L.OneTime = 'Pago único'
L.Patrons = 'Mecenas'
L.ThankPatrons = 'Desarrollo Scrap por mi cuenta. Gracias a todos los que me apoyan para que pueda seguir haciéndolo.'
L.WelcomeDescription = 'Descubre cómo funciona Scrap y cambia los ajustes básicos.'
L.WelcomeScreen = 'Pantalla de bienvenida'
L.Window = 'Ventana'
L.WindowDescription = 'Configura las acciones automáticas, los filtros de objetos, las listas y las etiquetas.|n|cff808080Escribe |cffa0ff00/scrap|r para abrirla.|r'

L.WelcomeSettingsTitle = 'Bienvenido a Scrap2'
L.WelcomeSettingsSubtitle = '¿Qué quieres que haga el addon por ti?'
L.WelcomeAtMerchant = 'En el mercader'
L.WelcomeAutoSell = 'Venta automática'
L.WelcomeAutoSellTip = 'Vende los objetos con la etiqueta %s cuando visites a un mercader.'
L.WelcomeSafeSell = 'Venta segura'
L.WelcomeSafeSellTip = 'Vende hasta 12 pilas con la etiqueta %s a la vez para que quepan en la pestaña Recompra del mercader.'
L.WelcomeAutoRepair = 'Reparación automática'
L.WelcomeAutoRepairTip = 'Repara tu equipo cuando visites a un mercader.'
L.WelcomeCleanup = 'Avisos de limpieza'
L.WelcomeCleanupTip = 'Cuando se llenen las bolsas, pregunta si quieres eliminar la pila más barata con la etiqueta %s.'
L.WelcomeAtBank = 'En el banco'
L.WelcomeAutoBank = 'Depósito automático'
L.WelcomeAutoWarbank = 'Banco de banda auto.'
L.WelcomeAutoGuildBank = 'Banco de hermandad auto.'
L.WelcomeAutoDepositTip = 'Deposita automáticamente los objetos con la etiqueta %s en %s.'
L.WelcomeCharacterBank = 'el banco de tu personaje'
L.WelcomeWarbandBank = 'tu banco de banda guerrera'
L.WelcomeGuildBank = 'el banco de tu hermandad'

L.WelcomeWindowTitle = 'La ventana'
L.WelcomeWindowSubtitle = 'Gestiona la automatización, las etiquetas y los filtros de objetos. Desde aquí puedes configurar todo el addon.'
L.WelcomeTagItem = 'Etiquetar un objeto'
L.WelcomeTagItemText = 'Selecciona una etiqueta y arrastra un objeto a la lista.'
L.WelcomeChangeOptions = 'Cambiar opciones'
L.WelcomeChangeOptionsText = 'Haz clic derecho en una etiqueta para ver los ajustes de esa ubicación.'
L.WelcomeAutomaticTags = 'Etiquetado automático'
L.WelcomeAutomaticTagsText = 'Abre Filtros de objetos para elegir qué objetos etiqueta Scrap2 automáticamente.'
L.WelcomeOpenAnytime = 'Abrir en cualquier momento'
L.WelcomeOpenAnytimeText = 'Escribe |cffa0ff00/scrap|r en el chat.'

L.WelcomeTaggingTitle = 'Formas rápidas de etiquetar'
L.WelcomeTaggingSubtitle = 'Prueba un atajo o arrastra objetos a un botón de Scrap2.'
L.WelcomeTryKeybinding = 'Prueba un atajo de teclado'
L.WelcomeTryKeybindingText = 'Configura un atajo abajo. Pon el cursor sobre un objeto y pulsa el atajo para abrir el selector de etiquetas o aplicar una etiqueta directamente.'
L.WelcomeDropItem = 'Suelta un objeto en un botón'
L.WelcomeDropItemText = 'Arrastra un objeto de tus bolsas a Vender chatarra para asignarle la etiqueta %s o al botón de depósito del banco de tu personaje para asignarle la etiqueta %s.'
