--[[
	European Portuguese Localization
--]]

local L = LibStub('AceLocale-3.0'):NewLocale('Scrap2_Config', 'ptBR')
if not L then return end

L.About = 'Por João L. Cardoso|nVersão |cffffffff%s|r | A limpar sacos desde 2007'
L.AskQuestions = 'Faz perguntas e partilha ideias'
L.AutoBank = 'Depósito automático'
L.AutoDepositTip = 'Deposita automaticamente os objetos com a etiqueta %s no banco correspondente.'
L.AutoGuildBank = 'Depósito automático na guilda'
L.AutomaticTagging = 'Configurar a etiquetagem automática'
L.AutomaticTaggingText = 'Abre Filtros de objetos para escolher os objetos que o Scrap2 etiqueta automaticamente.'
L.AutomationQuestion = 'O que queres que o addon faça por ti?'
L.AutoRepairTip = 'Repara o teu equipamento quando visitas um comerciante.'
L.AutoSellTip = 'Vende os objetos com a etiqueta %s quando visitas um comerciante.'
L.AutoWarbank = 'Depósito automático na tropa'
L.Bank = 'No banco'
L.ChangeOptions = 'Alterar opções'
L.ChangeOptionsText = 'Clica com o botão direito numa etiqueta para veres as definições desse local.'
L.DropItem = 'Larga qualquer objeto num botão'
L.DropItemText = 'Arrasta um objeto dos teus sacos para Vender sucata para lhe atribuíres a etiqueta %s, ou para o botão de depósito do banco da tua personagem para lhe atribuíres a etiqueta %s.'
L.ExternalLinks = 'Ligações externas'
L.FAQ = 'Perguntas frequentes'
L.FAQs = {
	'Como abro a janela do Scrap2?',
	'Escreve |cffa0ff00/scrap|r no chat, define um atalho de teclado ou clica em |cnPASSIVE_SPELL_FONT_COLOR:Janela|r acima.'
		.. (AddonCompartmentFrame and ' Também podes escolher o Scrap2 no |cnPASSIVE_SPELL_FONT_COLOR:menu de addons|r junto ao minimapa.' or ''),
	'Como etiqueto um objeto manualmente?',
	'Podes fazê-lo de três formas.|n'
		.. '• Seleciona uma etiqueta na janela do Scrap2 e arrasta o objeto para a lista.|n'
		.. '• Abre |cnPASSIVE_SPELL_FONT_COLOR:Atalhos de teclado|r acima e atribui um atalho ao seletor de etiquetas ou a uma etiqueta específica. Passa o cursor sobre o objeto e prime o atalho.|n'
		.. '• Arrasta o objeto para |cnPASSIVE_SPELL_FONT_COLOR:Vender sucata|r num comerciante ou para |cnPASSIVE_SPELL_FONT_COLOR:Depositar objetos|r num banco para aplicares a etiqueta correspondente.',
	'Como altero os objetos que o Scrap2 etiqueta automaticamente?',
	'Abre |cnPASSIVE_SPELL_FONT_COLOR:Filtros de objetos|r no canto superior direito da janela do Scrap2. Escolhe uma etiqueta para cada categoria e usa os controlos deslizantes para definir quais os objetos de nível baixo.',
	'Porque é que o Scrap2 só vendeu 12 pilhas?',
	'|cnPASSIVE_SPELL_FONT_COLOR:Venda segura|r limita cada venda a 12 pilhas para que as possas recomprar todas. Clica novamente em |cnPASSIVE_SPELL_FONT_COLOR:Vender sucata|r para venderes o lote seguinte.|n|nPara venderes todas as pilhas elegíveis de uma vez, clica com o botão direito na etiqueta |cnPASSIVE_SPELL_FONT_COLOR:Comerciante|r na janela do Scrap2 e desativa |cnPASSIVE_SPELL_FONT_COLOR:Venda segura|r.',
	'Como mostro as etiquetas no Bagnon ou no Bagnonium?',
	'Instala |cnPASSIVE_SPELL_FONT_COLOR:Bagnon - Scrap Support|r. Entre outras funcionalidades, mostra as etiquetas nos dois addons.'
}
L.JoinDiscord = 'Junta-te ao Discord'
L.KeybindingsDescription = 'Define atalhos para etiquetar ou destruir objetos.'
L.Merchant = 'No comerciante'
L.Monthly = 'Mensal'
L.OneTime = 'Pagamento único'
L.OpenAnytime = 'Abrir a qualquer altura'
L.OpenAnytimeText = 'Escreve |cffa0ff00/scrap|r no chat.'
L.Patrons = 'Mecenas'
L.QuickTagging = 'Formas práticas de etiquetar'
L.QuickTaggingSubtitle = 'Recomendo vivamente que experimentes um atalho ou que arrastes objetos para um botão do Scrap2.'
L.TagItem = 'Etiquetar um objeto'
L.TagItemText = 'Escolhe uma etiqueta e arrasta um objeto para a lista.'
L.ThankPatrons = 'Desenvolvo o Scrap2 por conta própria. Agradeço a todos os que tornam isso possível com o seu apoio.'
L.TryKeybinding = 'Experimenta um atalho de teclado!'
L.TryKeybindingText = 'Define um atalho abaixo. Depois, passa o cursor sobre qualquer objeto e prime o atalho para abrir o seletor de etiquetas ou aplicar diretamente uma etiqueta específica.'
L.WelcomeScrap2 = 'Bem-vindo ao Scrap2'
L.WelcomeScreen = 'Ecrã de boas-vindas'
L.WelcomeScreenDescription = 'Aprende o essencial ou altera as definições principais.'
L.Window = 'Janela'
L.WindowDescription = 'Gere etiquetas, listas, filtros e ações automáticas. |cffa0ff00/scrap|r'
L.WindowSubtitle = 'Gere as ações automáticas, as etiquetas e os filtros de objetos. Podes configurar todo o addon aqui.'
L.WindowTitle = 'A janela'
