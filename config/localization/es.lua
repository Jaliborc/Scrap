--[[
	Spanish Localization
--]]

local AceLocale = LibStub('AceLocale-3.0')
local L = AceLocale:NewLocale('Scrap2_Config', 'esES') or AceLocale:NewLocale('Scrap2_Config', 'esMX')
if not L then return end

L.About = 'Por João L. Cardoso|nVersión |cffffffff%s|r | Limpiando bolsas desde 2007'
L.AskQuestions = 'Haz preguntas y comparte ideas'
L.AutoBank = 'Depósito automático'
L.AutoDepositTip = 'Deposita automáticamente los objetos con la etiqueta %s en el banco correspondiente.'
L.AutoGuildBank = 'Banco de hermandad auto.'
L.AutomaticTagging = 'Configurar el etiquetado automático'
L.AutomaticTaggingText = 'Abre Filtros de objetos para elegir qué objetos etiqueta Scrap2 automáticamente.'
L.AutomationQuestion = '¿Qué quieres que haga el addon por ti?'
L.AutoRepairTip = 'Repara tu equipo cuando visites a un mercader.'
L.AutoSellTip = 'Vende los objetos con la etiqueta %s cuando visites a un mercader.'
L.AutoWarbank = 'Banco de banda auto.'
L.Bank = 'En el banco'
L.ChangeOptions = 'Cambiar opciones'
L.ChangeOptionsText = 'Haz clic derecho en una etiqueta para ver los ajustes de esa ubicación.'
L.DropItem = 'Suelta cualquier objeto en un botón'
L.DropItemText = 'Arrastra un objeto de tus bolsas a Vender chatarra para asignarle la etiqueta %s o al botón de depósito del banco de tu personaje para asignarle la etiqueta %s.'
L.ExternalLinks = 'Enlaces externos'
L.FAQ = 'Preguntas frecuentes'
L.FAQs = {
	'¿Cómo abro la ventana de Scrap2?',
	'Escribe |cffa0ff00/scrap|r en el chat, configura un atajo o haz clic en |cnPASSIVE_SPELL_FONT_COLOR:Ventana|r arriba.'
		.. (AddonCompartmentFrame and ' También puedes elegir Scrap2 en el |cnPASSIVE_SPELL_FONT_COLOR:menú de addons|r junto al minimapa.' or ''),
	'¿Cómo etiqueto un objeto manualmente?',
	'Puedes hacerlo de tres formas.|n'
		.. '• Selecciona una etiqueta en la ventana de Scrap2 y arrastra el objeto a la lista.|n'
		.. '• Abre |cnPASSIVE_SPELL_FONT_COLOR:Asignación de teclas|r arriba y asigna un atajo al selector de etiquetas o a una etiqueta concreta. Coloca el cursor sobre el objeto y pulsa el atajo.|n'
		.. '• Arrastra el objeto a |cnPASSIVE_SPELL_FONT_COLOR:Vender chatarra|r en un mercader o a |cnPASSIVE_SPELL_FONT_COLOR:Depositar objetos|r en un banco para aplicarle la etiqueta correspondiente.',
	'¿Cómo cambio los objetos que Scrap2 etiqueta automáticamente?',
	'Abre |cnPASSIVE_SPELL_FONT_COLOR:Filtros de objetos|r en la parte superior derecha de la ventana de Scrap2. Elige una etiqueta para cada categoría y ajusta con los deslizadores qué objetos se consideran de nivel bajo.',
	'¿Por qué Scrap2 solo vendió 12 pilas?',
	'|cnPASSIVE_SPELL_FONT_COLOR:Venta segura|r limita cada venta a 12 pilas para que puedas recomprarlas todas. Vuelve a pulsar |cnPASSIVE_SPELL_FONT_COLOR:Vender chatarra|r para vender el siguiente lote.|n|nPara vender todas las pilas válidas de una vez, haz clic derecho en la etiqueta |cnPASSIVE_SPELL_FONT_COLOR:Mercader|r en la ventana de Scrap2 y desactiva |cnPASSIVE_SPELL_FONT_COLOR:Venta segura|r.',
	'¿Cómo muestro las etiquetas en Bagnon o Bagnonium?',
	'Instala |cnPASSIVE_SPELL_FONT_COLOR:Bagnon - Scrap Support|r. Entre otras funciones, muestra las etiquetas en ambos addons.'
}
L.JoinDiscord = 'Únete a Discord'
L.KeybindingsDescription = 'Configura atajos para etiquetar o destruir objetos.'
L.Merchant = 'En el mercader'
L.Monthly = 'Mensual'
L.OneTime = 'Pago único'
L.OpenAnytime = 'Abrir en cualquier momento'
L.OpenAnytimeText = 'Escribe |cffa0ff00/scrap|r en el chat.'
L.Patrons = 'Mecenas'
L.QuickTagging = 'Formas prácticas de etiquetar'
L.QuickTaggingSubtitle = 'Te recomiendo que pruebes un atajo o que arrastres objetos a un botón de Scrap2.'
L.TagItem = 'Etiquetar un objeto'
L.TagItemText = 'Selecciona una etiqueta y arrastra un objeto a la lista.'
L.ThankPatrons = 'Desarrollo Scrap2 por mi cuenta. Gracias a todos los que lo hacen posible con su apoyo.'
L.TryKeybinding = '¡Prueba un atajo de teclado!'
L.TryKeybindingText = 'Configura un atajo abajo. Luego, coloca el cursor sobre cualquier objeto y pulsa el atajo para abrir el selector de etiquetas o aplicar directamente una etiqueta concreta.'
L.WelcomeScrap2 = 'Bienvenido a Scrap2'
L.WelcomeScreen = 'Pantalla de bienvenida'
L.WelcomeScreenDescription = 'Aprende lo básico o cambia los ajustes esenciales.'
L.Window = 'Ventana'
L.WindowDescription = 'Gestiona etiquetas, listas, filtros y acciones automáticas. |cffa0ff00/scrap|r'
L.WindowSubtitle = 'Gestiona la automatización, las etiquetas y los filtros de objetos. Desde aquí puedes configurar todo el addon.'
L.WindowTitle = 'La ventana'
