local L = LibStub('AceLocale-3.0'):NewLocale('Scrap2_Config', 'itIT')
if not L then return end

L.About = 'Di João L. Cardoso|nVersione |cffffffff%s|r. Faccio ordine nelle borse dal |cffffffff2007|r.'
L.AskQuestions = 'Fai domande e condividi idee'
L.Donations = 'Donazioni'
L.ExternalLinks = 'Collegamenti esterni'
L.FAQ = 'Domande frequenti'
L.JoinDiscord = 'Unisciti al server Discord'
L.KeybindingsDescription = 'Imposta scorciatoie per contrassegnare o distruggere oggetti.'
L.Patrons = 'Sostenitori'
L.Pledges = 'Contributi'
L.ThankPatrons = 'Sviluppo Scrap da solo. Grazie a tutte le persone che con il loro sostegno mi permettono di continuare.'
L.WelcomeDescription = 'Scopri come funziona Scrap e modifica le impostazioni di base.'
L.WelcomeScreen = 'Schermata di benvenuto'
L.Window = 'Finestra'
L.WindowDescription = 'Configura azioni automatiche, filtri degli oggetti, elenchi e contrassegni.|n|cff808080Digita |cffa0ff00/scrap|r per aprire la finestra.|r'

L.FAQs = {
	'Come impedisco a Scrap di vendere un oggetto?',
	'Apri la finestra di Scrap, seleziona Nessuno e trascina l’oggetto nell’elenco. La tua scelta ha la precedenza sui filtri automatici.',
	'Come cambio gli oggetti che Scrap contrassegna automaticamente?',
	'Apri Filtri degli oggetti nella finestra di Scrap. Scegli un contrassegno per ogni tipo di oggetto oppure regola le soglie di livello per equipaggiamento e consumabili.',
	'Perché Scrap ha venduto solo 12 pile?',
	'La vendita sicura limita ogni vendita a 12 pile. Fai di nuovo clic su Vendi cianfrusaglie per vendere il lotto successivo. Puoi cambiare questa impostazione facendo clic destro sul contrassegno Cianfrusaglie nella finestra di Scrap.',
}
