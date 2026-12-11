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
L.AutoRepair = 'Riparazione automatica'
L.AutoRepairTip = 'Ripara il tuo equipaggiamento quando visiti un mercante.'
L.AutoSell = 'Vendita automatica'
L.AutoSellTip = 'Vendi gli oggetti con il contrassegno %s quando visiti un mercante.'
L.AutoWarbank = 'Deposito Brigata auto.'
L.Bank = 'In banca'
L.ChangeOptions = 'Cambia le opzioni'
L.ChangeOptionsText = 'Fai clic destro su un contrassegno per vedere le impostazioni relative a quel luogo.'
L.CleanupPrompts = 'Avvisi di pulizia'
L.CleanupPromptsTip = 'Quando le borse sono piene, chiedi se vuoi eliminare la pila meno preziosa con il contrassegno %s.'
L.DropItem = 'Trascina un oggetto qualsiasi su un pulsante'
L.DropItemText = 'Trascina un oggetto dalle borse su Vendi cianfrusaglie per assegnargli il contrassegno %s, o sul pulsante di deposito della banca del personaggio per assegnargli il contrassegno %s.'
L.ExternalLinks = 'Collegamenti esterni'
L.FAQ = 'Domande frequenti'
L.FAQs = {
	'Come apro la finestra di Scrap?',
	'Digita |cnPASSIVE_SPELL_FONT_COLOR:/scrap|r in chat o fai clic sul pulsante qui sopra.'
		.. (AddonCompartmentFrame and ' Puoi anche aprire il |cnPASSIVE_SPELL_FONT_COLOR:menu degli addon|r accanto alla minimappa e scegliere Scrap.' or ''),
	'Come contrassegno un oggetto manualmente?',
	'Ci sono tre modi per contrassegnare un oggetto:|n'
		.. '• Nella finestra di Scrap, seleziona un contrassegno e trascina l’oggetto nella finestra.|n'
		.. '• In |cnPASSIVE_SPELL_FONT_COLOR:Impostazioni di gioco -> Assegnazione tasti|r, imposta una scorciatoia per aprire il selettore dei contrassegni o assegnarne uno specifico. Passa il puntatore sull’oggetto e premi la scorciatoia. Se si apre il selettore, scegli un contrassegno.|n'
		.. '• Trascina l’oggetto sul pulsante associato al contrassegno, ad esempio |cnPASSIVE_SPELL_FONT_COLOR:Vendi cianfrusaglie|r da un mercante o |cnPASSIVE_SPELL_FONT_COLOR:Deposita oggetti|r in banca.',
	'Come cambio gli oggetti che Scrap contrassegna automaticamente?',
	'Apri i |cnPASSIVE_SPELL_FONT_COLOR:filtri degli oggetti|r nell’angolo in alto a destra della finestra di Scrap. Scegli un contrassegno per ogni categoria da filtrare. Usa i cursori per stabilire quali oggetti considerare di basso livello.',
	'Perché Scrap non ha venduto tutte le mie pile di cianfrusaglie?',
	'La |cnPASSIVE_SPELL_FONT_COLOR:vendita sicura|r limita ogni vendita a 12 pile, così l’ultimo lotto può rientrare nella scheda |cnPASSIVE_SPELL_FONT_COLOR:Riacquisto|r del mercante. Fai di nuovo clic su |cnPASSIVE_SPELL_FONT_COLOR:Vendi cianfrusaglie|r per vendere il lotto successivo. Per vendere tutte le pile idonee in una volta, fai clic destro sul contrassegno |cnPASSIVE_SPELL_FONT_COLOR:Mercante|r nella finestra di Scrap e disattiva la |cnPASSIVE_SPELL_FONT_COLOR:vendita sicura|r.',
	'I contrassegni di Scrap non vengono visualizzati correttamente in Bagnon/Bagnonium.',
	'Installa |cnPASSIVE_SPELL_FONT_COLOR:Bagnon - Scrap Support|r per visualizzare i contrassegni di Scrap nelle finestre che usano BagBrother.'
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
L.SafeSell = 'Vendita sicura'
L.SafeSellTip = 'Vendi al massimo 12 pile con il contrassegno %s alla volta, così da farle rientrare nella scheda Riacquisto del mercante.'
L.TagItem = 'Contrassegna un oggetto'
L.TagItemText = 'Seleziona un contrassegno, poi trascina un oggetto nell’elenco.'
L.ThankPatrons = 'Sviluppo Scrap da solo. Grazie a tutte le persone che con il loro sostegno mi permettono di continuare.'
L.TryKeybinding = 'Prova una scorciatoia da tastiera!'
L.TryKeybindingText = 'Imposta una scorciatoia qui sotto. Poi passa il puntatore su un oggetto qualsiasi e usa la scorciatoia per aprire il selettore dei contrassegni o applicarne direttamente uno specifico.'
L.WelcomeScrap2 = 'Benvenuto in Scrap2'
L.WelcomeScreen = 'Schermata di benvenuto'
L.WelcomeScreenDescription = 'Scopri come funziona Scrap e modifica le impostazioni di base.'
L.Window = 'Finestra'
L.WindowDescription = 'Configura azioni automatiche, filtri degli oggetti, elenchi e contrassegni.|n|cff808080Digita |cffa0ff00/scrap|r per aprire la finestra.|r'
L.WindowSubtitle = 'Gestisci le azioni automatiche, i contrassegni e i filtri degli oggetti. Da qui puoi configurare tutto l’addon.'
L.WindowTitle = 'La finestra'
