--[[
	Italian Localization
--]]

local L = LibStub('AceLocale-3.0'):NewLocale('Scrap2_Config', 'itIT')
if not L then return end

L.About = 'Di João L. Cardoso|nVersione |cffffffff%s|r | Faccio ordine nelle borse dal 2007'
L.AskQuestions = 'Fai domande e condividi idee'
L.AutoBank = 'Deposito automatico'
L.AutoDepositTip = 'Deposita automaticamente gli oggetti con il contrassegno %s nella banca corrispondente.'
L.AutoGuildBank = 'Deposito gilda auto.'
L.AutomaticTagging = 'Configura i contrassegni automatici'
L.AutomaticTaggingText = 'Apri i filtri degli oggetti per scegliere quali oggetti Scrap2 contrassegna automaticamente.'
L.AutomationQuestion = 'Cosa vuoi che faccia l’addon per te?'
L.AutoRepairTip = 'Ripara il tuo equipaggiamento quando visiti un mercante.'
L.AutoSellTip = 'Vendi gli oggetti con il contrassegno %s quando visiti un mercante.'
L.AutoWarbank = 'Deposito Brigata auto.'
L.Bank = 'In banca'
L.ChangeOptions = 'Cambia le opzioni'
L.ChangeOptionsText = 'Fai clic destro su un contrassegno per vedere le impostazioni relative a quel luogo.'
L.DropItem = 'Trascina un oggetto qualsiasi su un pulsante'
L.DropItemText = 'Trascina un oggetto dalle borse su Vendi cianfrusaglie per assegnargli il contrassegno %s, o sul pulsante di deposito della banca del personaggio per assegnargli il contrassegno %s.'
L.ExternalLinks = 'Collegamenti esterni'
L.FAQ = 'Domande frequenti'
L.FAQs = {
	'Come apro la finestra di Scrap2?',
	'Scrivi |cffa0ff00/scrap|r in chat, configura una scorciatoia o fai clic su |cnPASSIVE_SPELL_FONT_COLOR:Finestra|r qui sopra.'
		.. (AddonCompartmentFrame and ' Puoi anche scegliere Scrap2 dal |cnPASSIVE_SPELL_FONT_COLOR:menu degli addon|r accanto alla minimappa.' or ''),
	'Come contrassegno manualmente un oggetto?',
	'Puoi farlo in tre modi.|n'
		.. '• Seleziona un contrassegno nella finestra di Scrap2 e trascina l’oggetto nell’elenco.|n'
		.. '• Apri |cnPASSIVE_SPELL_FONT_COLOR:Assegnazione tasti|r qui sopra e assegna una scorciatoia al selettore o a un contrassegno specifico. Passa il puntatore sull’oggetto e usa la scorciatoia.|n'
		.. '• Trascina l’oggetto su |cnPASSIVE_SPELL_FONT_COLOR:Vendi cianfrusaglie|r da un mercante o su |cnPASSIVE_SPELL_FONT_COLOR:Deposita oggetti|r in banca per applicare il relativo contrassegno.',
	'Come scelgo gli oggetti che Scrap2 contrassegna automaticamente?',
	'Apri |cnPASSIVE_SPELL_FONT_COLOR:Filtri degli oggetti|r in alto a destra nella finestra di Scrap2. Scegli un contrassegno per ogni categoria e usa i cursori per stabilire quali oggetti sono di basso livello.',
	'Perché Scrap2 ha venduto solo 12 pile?',
	'|cnPASSIVE_SPELL_FONT_COLOR:Vendita sicura|r limita ogni vendita a 12 pile in modo che tu possa riacquistarle tutte. Fai di nuovo clic su |cnPASSIVE_SPELL_FONT_COLOR:Vendi cianfrusaglie|r per vendere il lotto successivo.|n|nPer vendere tutte le pile idonee in una volta, fai clic destro sul contrassegno |cnPASSIVE_SPELL_FONT_COLOR:Mercante|r nella finestra di Scrap2 e disattiva |cnPASSIVE_SPELL_FONT_COLOR:Vendita sicura|r.',
	'Come visualizzo i contrassegni in Bagnon o Bagnonium?',
	'Installa |cnPASSIVE_SPELL_FONT_COLOR:Bagnon - Scrap Support|r. Tra le altre funzioni, mostra i contrassegni in entrambi gli addon.'
}
L.JoinDiscord = 'Unisciti al server Discord'
L.KeybindingsDescription = 'Imposta scorciatoie per contrassegnare o distruggere oggetti.'
L.Merchant = 'Dal mercante'
L.Monthly = 'Mensile'
L.OneTime = 'Una tantum'
L.OpenAnytime = 'Apri quando vuoi'
L.OpenAnytimeText = 'Digita |cffa0ff00/scrap|r in chat.'
L.Patrons = 'Sostenitori'
L.QuickTagging = 'Modi pratici per contrassegnare gli oggetti'
L.QuickTaggingSubtitle = 'Ti consiglio vivamente di provare una scorciatoia o di trascinare gli oggetti su un pulsante di Scrap2.'
L.TagItem = 'Contrassegna un oggetto'
L.TagItemText = 'Seleziona un contrassegno, poi trascina un oggetto nell’elenco.'
L.ThankPatrons = 'Sviluppo Scrap2 da solo. Grazie a chiunque lo renda possibile con il proprio sostegno.'
L.TryKeybinding = 'Prova una scorciatoia da tastiera!'
L.TryKeybindingText = 'Imposta una scorciatoia qui sotto. Poi passa il puntatore su un oggetto qualsiasi e usa la scorciatoia per aprire il selettore dei contrassegni o applicarne direttamente uno specifico.'
L.WelcomeScrap2 = 'Benvenuto in Scrap2'
L.WelcomeScreen = 'Schermata di benvenuto'
L.WelcomeScreenDescription = 'Impara le basi o modifica le impostazioni essenziali.'
L.Window = 'Finestra'
L.WindowDescription = 'Gestisci contrassegni, elenchi, filtri e azioni automatiche. |cffa0ff00/scrap|r'
L.WindowSubtitle = 'Gestisci le azioni automatiche, i contrassegni e i filtri degli oggetti. Da qui puoi configurare tutto l’addon.'
L.WindowTitle = 'La finestra'
