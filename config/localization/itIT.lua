local L = LibStub('AceLocale-3.0'):NewLocale('Scrap2_Config', 'itIT')
if not L then return end

L.About = 'Di João L. Cardoso|nVersione |cffffffff%s|r | Faccio ordine nelle borse dal |cffffffff2007|r'
L.AskQuestions = 'Fai domande e condividi idee'
L.ExternalLinks = 'Collegamenti esterni'
L.FAQ = 'Domande frequenti'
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
	'La |cnPASSIVE_SPELL_FONT_COLOR:vendita sicura|r limita ogni vendita a 12 pile, così l’ultimo lotto può rientrare nella scheda |cnPASSIVE_SPELL_FONT_COLOR:Riacquisto|r del mercante. Fai di nuovo clic su |cnPASSIVE_SPELL_FONT_COLOR:Vendi cianfrusaglie|r per vendere il lotto successivo. Per vendere tutte le pile idonee in una volta, fai clic destro sul contrassegno |cnPASSIVE_SPELL_FONT_COLOR:Cianfrusaglie|r nella finestra di Scrap e disattiva la |cnPASSIVE_SPELL_FONT_COLOR:vendita sicura|r.',
	'I contrassegni di Scrap non vengono visualizzati correttamente in Bagnon/Bagnonium.',
	'Installa |cnPASSIVE_SPELL_FONT_COLOR:Bagnon - Scrap Support|r per visualizzare i contrassegni di Scrap nelle finestre che usano BagBrother.'
}
