local AceLocale = LibStub('AceLocale-3.0')
local L = AceLocale:NewLocale('Scrap2_Config', 'esES') or AceLocale:NewLocale('Scrap2_Config', 'esMX')
if not L then return end

L.About = 'Por João L. Cardoso|nVersión |cffffffff%s|r | Limpiando bolsas desde |cffffffff2007|r'
L.AskQuestions = 'Haz preguntas y comparte ideas'
L.ExternalLinks = 'Enlaces externos'
L.FAQ = 'Preguntas frecuentes'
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
	'La |cnPASSIVE_SPELL_FONT_COLOR:venta segura|r limita cada venta a 12 montones para que el último lote quepa en la pestaña |cnPASSIVE_SPELL_FONT_COLOR:Recuperar|r del comerciante. Pulsa |cnPASSIVE_SPELL_FONT_COLOR:Vender chatarra|r otra vez para vender el siguiente lote. Para vender todos los montones de una vez, haz clic derecho en la etiqueta |cnPASSIVE_SPELL_FONT_COLOR:Chatarra|r de la ventana de Scrap y desactiva la |cnPASSIVE_SPELL_FONT_COLOR:venta segura|r.',
	'Las etiquetas de Scrap no se muestran correctamente en Bagnon/Bagnonium.',
	'Instala |cnPASSIVE_SPELL_FONT_COLOR:Bagnon - Scrap Support|r para mostrar las etiquetas de Scrap en las ventanas basadas en BagBrother.'
}
