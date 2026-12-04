local AceLocale = LibStub('AceLocale-3.0')
local L = AceLocale:NewLocale('Scrap2_Config', 'esES') or AceLocale:NewLocale('Scrap2_Config', 'esMX')
if not L then return end

L.About = 'Por João L. Cardoso|nVersión |cffffffff%s|r. Limpiando bolsas desde |cffffffff2007|r.'
L.AskQuestions = 'Haz preguntas y comparte ideas'
L.Donations = 'Donaciones'
L.ExternalLinks = 'Enlaces externos'
L.FAQ = 'Preguntas frecuentes'
L.JoinDiscord = 'Únete a Discord'
L.KeybindingsDescription = 'Configura atajos para etiquetar o destruir objetos.'
L.Patrons = 'Mecenas'
L.Pledges = 'Aportaciones'
L.ThankPatrons = 'Desarrollo Scrap por mi cuenta. Gracias a todos los que me apoyan para que pueda seguir haciéndolo.'
L.WelcomeDescription = 'Descubre cómo funciona Scrap y cambia los ajustes básicos.'
L.WelcomeScreen = 'Pantalla de bienvenida'
L.Window = 'Ventana'
L.WindowDescription = 'Configura las acciones automáticas, los filtros de objetos, las listas y las etiquetas.|n|cff808080Escribe |cffa0ff00/scrap|r para abrirla.|r'

L.FAQs = {
	'¿Cómo impido que Scrap venda un objeto?',
	'Abre la ventana de Scrap, selecciona Ninguno y arrastra el objeto a la lista. Tu elección tiene prioridad sobre los filtros automáticos.',
	'¿Cómo cambio los objetos que Scrap etiqueta automáticamente?',
	'Abre Filtros de objetos en la ventana de Scrap. Elige una etiqueta para cada tipo de objeto o ajusta los límites de nivel del equipo y los consumibles.',
	'¿Por qué Scrap solo ha vendido 12 montones?',
	'La venta segura limita cada venta a 12 montones. Pulsa Vender chatarra de nuevo para vender el siguiente lote. Puedes cambiar la venta segura haciendo clic derecho en la etiqueta Chatarra de la ventana de Scrap.',
}
