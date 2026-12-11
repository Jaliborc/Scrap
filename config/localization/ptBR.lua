local L = LibStub('AceLocale-3.0'):NewLocale('Scrap2_Config', 'ptBR')
if not L then return end

L.About = 'Por João L. Cardoso|nVersão |cffffffff%s|r | A limpar sacos desde 2007'
L.AskQuestions = 'Faz perguntas e partilha ideias'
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
L.Monthly = 'Mensal'
L.OneTime = 'Pagamento único'
L.Patrons = 'Mecenas'
L.ThankPatrons = 'Desenvolvo o Scrap por conta própria. Agradeço a todos os que me apoiam e me permitem continuar.'
L.WelcomeDescription = 'Descobre como funciona o Scrap e altera as definições básicas.'
L.WelcomeScreen = 'Ecrã de boas-vindas'
L.Window = 'Janela'
L.WindowDescription = 'Configura as ações automáticas, os filtros de objetos, as listas e as etiquetas.|n|cff808080Escreve |cffa0ff00/scrap|r para abrir a janela.|r'

L.WelcomeSettingsTitle = 'Bem-vindo ao Scrap2'
L.WelcomeSettingsSubtitle = 'O que queres que o addon faça por ti?'
L.WelcomeAtMerchant = 'No comerciante'
L.WelcomeAutoSell = 'Venda automática'
L.WelcomeAutoSellTip = 'Vende os objetos com a etiqueta %s quando visitas um comerciante.'
L.WelcomeSafeSell = 'Venda segura'
L.WelcomeSafeSellTip = 'Vende até 12 pilhas com a etiqueta %s de cada vez para caberem no separador Recomprar do comerciante.'
L.WelcomeAutoRepair = 'Reparação automática'
L.WelcomeAutoRepairTip = 'Repara o teu equipamento quando visitas um comerciante.'
L.WelcomeCleanup = 'Avisos de limpeza'
L.WelcomeCleanupTip = 'Quando os teus sacos estiverem cheios, pergunta se queres eliminar a pilha mais barata com a etiqueta %s.'
L.WelcomeAtBank = 'No banco'
L.WelcomeAutoBank = 'Depósito automático'
L.WelcomeAutoWarbank = 'Auto banco da tropa'
L.WelcomeAutoGuildBank = 'Auto banco de guilda'
L.WelcomeAutoDepositTip = 'Guarda automaticamente os objetos com a etiqueta %s %s.'
L.WelcomeCharacterBank = 'no banco da tua personagem'
L.WelcomeWarbandBank = 'no banco da tua tropa'
L.WelcomeGuildBank = 'no banco da tua guilda'

L.WelcomeWindowTitle = 'A janela'
L.WelcomeWindowSubtitle = 'Gere as ações automáticas, as etiquetas e os filtros de objetos. Podes configurar todo o addon aqui.'
L.WelcomeTagItem = 'Etiquetar um objeto'
L.WelcomeTagItemText = 'Escolhe uma etiqueta e arrasta um objeto para a lista.'
L.WelcomeChangeOptions = 'Alterar opções'
L.WelcomeChangeOptionsText = 'Clica com o botão direito numa etiqueta para veres as definições desse local.'
L.WelcomeAutomaticTags = 'Etiquetagem automática'
L.WelcomeAutomaticTagsText = 'Abre Filtros de objetos para escolher os objetos que o Scrap2 etiqueta automaticamente.'
L.WelcomeOpenAnytime = 'Abrir a qualquer altura'
L.WelcomeOpenAnytimeText = 'Escreve |cffa0ff00/scrap|r no chat.'

L.WelcomeTaggingTitle = 'Formas rápidas de etiquetar'
L.WelcomeTaggingSubtitle = 'Experimenta um atalho ou arrasta objetos para um botão do Scrap2.'
L.WelcomeTryKeybinding = 'Experimenta um atalho'
L.WelcomeTryKeybindingText = 'Define um atalho abaixo. Passa o cursor sobre um objeto e prime o atalho para abrir o seletor de etiquetas ou aplicar diretamente uma etiqueta.'
L.WelcomeDropItem = 'Larga um objeto num botão'
L.WelcomeDropItemText = 'Arrasta um objeto dos teus sacos para Vender sucata para lhe atribuíres a etiqueta %s, ou para o botão de depósito do banco da tua personagem para lhe atribuíres a etiqueta %s.'
