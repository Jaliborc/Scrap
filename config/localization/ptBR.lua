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
L.AutoRepair = 'Reparação automática'
L.AutoRepairTip = 'Repara o teu equipamento quando visitas um comerciante.'
L.AutoSell = 'Venda automática'
L.AutoSellTip = 'Vende os objetos com a etiqueta %s quando visitas um comerciante.'
L.AutoWarbank = 'Depósito automático na tropa'
L.Bank = 'No banco'
L.ChangeOptions = 'Alterar opções'
L.ChangeOptionsText = 'Clica com o botão direito numa etiqueta para veres as definições desse local.'
L.CleanupPrompts = 'Avisos de limpeza'
L.CleanupPromptsTip = 'Quando os teus sacos estiverem cheios, o Scrap2 pergunta se queres eliminar a pilha de menor valor com a etiqueta %s.'
L.DropItem = 'Larga qualquer objeto num botão'
L.DropItemText = 'Arrasta um objeto dos teus sacos para Vender sucata para lhe atribuíres a etiqueta %s, ou para o botão de depósito do banco da tua personagem para lhe atribuíres a etiqueta %s.'
L.ExternalLinks = 'Ligações externas'
L.FAQ = 'Perguntas frequentes'
L.FAQs = {
	'Como abro a janela do Scrap?',
	'Escreve |cnPASSIVE_SPELL_FONT_COLOR:/scrap|r no chat ou clica no botão acima.'
		.. (AddonCompartmentFrame and ' Também podes abrir o |cnPASSIVE_SPELL_FONT_COLOR:menu de addons|r junto ao minimapa e escolher Scrap.' or ''),
	'Como etiqueto um objeto manualmente?',
	'Há três formas de etiquetar um objeto:|n'
		.. '• Na janela do Scrap, seleciona uma etiqueta e arrasta o objeto para a janela.|n'
		.. '• Em |cnPASSIVE_SPELL_FONT_COLOR:Definições do jogo -> Atalhos de teclado|r, define um atalho para abrir o seletor de etiquetas ou atribuir uma etiqueta específica. Passa o cursor sobre o objeto e prime o atalho. Se o seletor abrir, escolhe uma etiqueta.|n'
		.. '• Larga o objeto sobre o botão correspondente à etiqueta, como |cnPASSIVE_SPELL_FONT_COLOR:Vender sucata|r num comerciante ou |cnPASSIVE_SPELL_FONT_COLOR:Depositar objetos|r no banco.',
	'Como altero os objetos que o Scrap etiqueta automaticamente?',
	'Abre |cnPASSIVE_SPELL_FONT_COLOR:Filtros de objetos|r no canto superior direito da janela do Scrap. Escolhe uma etiqueta para cada categoria que pretendas filtrar. Usa os controlos deslizantes para ajustar o que conta como objeto de nível baixo.',
	'Porque é que o Scrap não vendeu todas as minhas pilhas de sucata?',
	'A |cnPASSIVE_SPELL_FONT_COLOR:venda segura|r limita cada venda a 12 pilhas para que o último lote caiba no separador |cnPASSIVE_SPELL_FONT_COLOR:Recomprar|r do comerciante. Clica novamente em |cnPASSIVE_SPELL_FONT_COLOR:Vender sucata|r para vender o lote seguinte. Para vender todas as pilhas elegíveis de uma vez, clica com o botão direito na etiqueta |cnPASSIVE_SPELL_FONT_COLOR:Comerciante|r na janela do Scrap e desativa a |cnPASSIVE_SPELL_FONT_COLOR:venda segura|r.',
	'As etiquetas do Scrap não aparecem corretamente no Bagnon/Bagnonium.',
	'Instala |cnPASSIVE_SPELL_FONT_COLOR:Bagnon - Scrap Support|r para mostrar as etiquetas do Scrap nas janelas baseadas no BagBrother.'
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
L.SafeSell = 'Venda segura'
L.SafeSellTip = 'Vende até 12 pilhas com a etiqueta %s de cada vez para caberem no separador Recomprar do comerciante.'
L.TagItem = 'Etiquetar um objeto'
L.TagItemText = 'Escolhe uma etiqueta e arrasta um objeto para a lista.'
L.ThankPatrons = 'Desenvolvo o Scrap por conta própria. Agradeço a todos os que me apoiam e me permitem continuar.'
L.TryKeybinding = 'Experimenta um atalho de teclado!'
L.TryKeybindingText = 'Define um atalho abaixo. Depois, passa o cursor sobre qualquer objeto e prime o atalho para abrir o seletor de etiquetas ou aplicar diretamente uma etiqueta específica.'
L.WelcomeScrap2 = 'Bem-vindo ao Scrap2'
L.WelcomeScreen = 'Ecrã de boas-vindas'
L.WelcomeScreenDescription = 'Descobre como funciona o Scrap e altera as definições básicas.'
L.Window = 'Janela'
L.WindowDescription = 'Configura as ações automáticas, os filtros de objetos, as listas e as etiquetas.|n|cff808080Escreve |cffa0ff00/scrap|r para abrir a janela.|r'
L.WindowSubtitle = 'Gere as ações automáticas, as etiquetas e os filtros de objetos. Podes configurar todo o addon aqui.'
L.WindowTitle = 'A janela'
