local L = LibStub('AceLocale-3.0'):NewLocale('Scrap2_Config', 'ptBR')
if not L then return end

L.About = 'Por João L. Cardoso|nVersão |cffffffff%s|r. A limpar sacos desde |cffffffff2007|r.'
L.AskQuestions = 'Faz perguntas e partilha ideias'
L.Donations = 'Donativos'
L.ExternalLinks = 'Ligações externas'
L.FAQ = 'Perguntas frequentes'
L.JoinDiscord = 'Junta-te ao Discord'
L.KeybindingsDescription = 'Define atalhos para etiquetar ou destruir objetos.'
L.Patrons = 'Mecenas'
L.Pledges = 'Contribuições'
L.ThankPatrons = 'Desenvolvo o Scrap por conta própria. Agradeço a todos os que me apoiam e me permitem continuar.'
L.WelcomeDescription = 'Descobre como funciona o Scrap e altera as definições básicas.'
L.WelcomeScreen = 'Ecrã de boas-vindas'
L.Window = 'Janela'
L.WindowDescription = 'Configura as ações automáticas, os filtros de objetos, as listas e as etiquetas.|n|cff808080Escreve |cffa0ff00/scrap|r para abrir a janela.|r'

L.FAQs = {
	'Como impeço o Scrap de vender um objeto?',
	'Abre a janela do Scrap, seleciona Nenhum e arrasta o objeto para a lista. A tua escolha tem prioridade sobre os filtros automáticos.',
	'Como altero os objetos que o Scrap etiqueta automaticamente?',
	'Abre Filtros de objetos na janela do Scrap. Escolhe uma etiqueta para cada tipo de objeto ou ajusta os limites de nível do equipamento e dos consumíveis.',
	'Porque é que o Scrap só vendeu 12 pilhas?',
	'A venda segura limita cada venda a 12 pilhas. Clica novamente em Vender sucata para vender o lote seguinte. Podes alterar a venda segura com um clique direito na etiqueta Sucata na janela do Scrap.',
}
