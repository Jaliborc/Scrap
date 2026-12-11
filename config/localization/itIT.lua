local L = LibStub('AceLocale-3.0'):NewLocale('Scrap2_Config', 'itIT')
if not L then return end

L.About = 'Di João L. Cardoso|nVersione |cffffffff%s|r | Faccio ordine nelle borse dal 2007'
L.AskQuestions = 'Fai domande e condividi idee'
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
L.Monthly = 'Mensile'
L.OneTime = 'Una tantum'
L.Patrons = 'Sostenitori'
L.ThankPatrons = 'Sviluppo Scrap da solo. Grazie a tutte le persone che con il loro sostegno mi permettono di continuare.'
L.WelcomeDescription = 'Scopri come funziona Scrap e modifica le impostazioni di base.'
L.WelcomeScreen = 'Schermata di benvenuto'
L.Window = 'Finestra'
L.WindowDescription = 'Configura azioni automatiche, filtri degli oggetti, elenchi e contrassegni.|n|cff808080Digita |cffa0ff00/scrap|r per aprire la finestra.|r'

L.WelcomeSettingsTitle = 'Benvenuto in Scrap2'
L.WelcomeSettingsSubtitle = 'Cosa vuoi che faccia l’addon per te?'
L.WelcomeAtMerchant = 'Dal mercante'
L.WelcomeAutoSell = 'Vendita automatica'
L.WelcomeAutoSellTip = 'Vendi gli oggetti con il contrassegno %s quando visiti un mercante.'
L.WelcomeSafeSell = 'Vendita sicura'
L.WelcomeSafeSellTip = 'Vendi al massimo 12 pile con il contrassegno %s alla volta, così da farle rientrare nella scheda Riacquisto del mercante.'
L.WelcomeAutoRepair = 'Riparazione automatica'
L.WelcomeAutoRepairTip = 'Ripara il tuo equipaggiamento quando visiti un mercante.'
L.WelcomeCleanup = 'Avvisi di pulizia'
L.WelcomeCleanupTip = 'Quando le borse sono piene, chiedi se vuoi eliminare la pila meno preziosa con il contrassegno %s.'
L.WelcomeAtBank = 'In banca'
L.WelcomeAutoBank = 'Deposito automatico'
L.WelcomeAutoWarbank = 'Deposito Brigata auto.'
L.WelcomeAutoGuildBank = 'Deposito gilda auto.'
L.WelcomeAutoDepositTip = 'Deposita automaticamente gli oggetti con il contrassegno %s in %s.'
L.WelcomeCharacterBank = 'la banca del tuo personaggio'
L.WelcomeWarbandBank = 'la tua banca della Brigata'
L.WelcomeGuildBank = 'la tua banca di gilda'

L.WelcomeWindowTitle = 'La finestra'
L.WelcomeWindowSubtitle = 'Gestisci le azioni automatiche, i contrassegni e i filtri degli oggetti. Da qui puoi configurare tutto l’addon.'
L.WelcomeTagItem = 'Contrassegna un oggetto'
L.WelcomeTagItemText = 'Seleziona un contrassegno, poi trascina un oggetto nell’elenco.'
L.WelcomeChangeOptions = 'Cambia le opzioni'
L.WelcomeChangeOptionsText = 'Fai clic destro su un contrassegno per vedere le impostazioni relative a quel luogo.'
L.WelcomeAutomaticTags = 'Contrassegni automatici'
L.WelcomeAutomaticTagsText = 'Apri i filtri degli oggetti per scegliere quali oggetti Scrap2 contrassegna automaticamente.'
L.WelcomeOpenAnytime = 'Apri quando vuoi'
L.WelcomeOpenAnytimeText = 'Digita |cffa0ff00/scrap|r in chat.'

L.WelcomeTaggingTitle = 'Contrassegna rapidamente'
L.WelcomeTaggingSubtitle = 'Prova una scorciatoia o trascina gli oggetti su un pulsante di Scrap2.'
L.WelcomeTryKeybinding = 'Prova una scorciatoia'
L.WelcomeTryKeybindingText = 'Imposta una scorciatoia qui sotto. Passa poi il puntatore su un oggetto e premi il tasto per aprire il selettore o applicare direttamente un contrassegno.'
L.WelcomeDropItem = 'Trascina un oggetto su un pulsante'
L.WelcomeDropItemText = 'Trascina un oggetto dalle borse su Vendi cianfrusaglie per assegnargli il contrassegno %s, o sul pulsante di deposito della banca del personaggio per assegnargli il contrassegno %s.'
