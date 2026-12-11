local L = LibStub('AceLocale-3.0'):NewLocale('Scrap2_Config', 'deDE')
if not L then return end

L.About = 'Von João L. Cardoso|nVersion |cffffffff%s|r | Räumt seit 2007 Taschen auf'
L.AskQuestions = 'Stell Fragen und teile Ideen'
L.ExternalLinks = 'Externe Links'
L.FAQ = 'Häufig gestellte Fragen'

L.FAQs = {
	'Wie öffne ich das Scrap-Fenster?',
	'Gib |cnPASSIVE_SPELL_FONT_COLOR:/scrap|r im Chat ein oder klicke auf die Schaltfläche oben.'
		.. (AddonCompartmentFrame and ' Du kannst auch das |cnPASSIVE_SPELL_FONT_COLOR:AddOn-Menü|r neben der Minikarte öffnen und Scrap auswählen.' or ''),
	'Wie markiere ich einen Gegenstand von Hand?',
	'Es gibt drei Möglichkeiten, einen Gegenstand zu markieren:|n'
		.. '• Wähle im Scrap-Fenster eine Markierung aus und ziehe den Gegenstand in das Fenster.|n'
		.. '• Lege unter |cnPASSIVE_SPELL_FONT_COLOR:Spieleinstellungen -> Tastaturbelegung|r ein Kürzel fest, das die Markierungsauswahl öffnet oder eine bestimmte Markierung zuweist. Bewege den Mauszeiger über den Gegenstand und drücke das Kürzel. Wenn sich die Auswahl öffnet, wähle eine Markierung.|n'
		.. '• Ziehe den Gegenstand auf die Schaltfläche für die Markierung, etwa |cnPASSIVE_SPELL_FONT_COLOR:Plunder verkaufen|r beim Händler oder |cnPASSIVE_SPELL_FONT_COLOR:Gegenstände einlagern|r bei der Bank.',
	'Wie ändere ich, welche Gegenstände Scrap automatisch markiert?',
	'Öffne oben rechts im Scrap-Fenster die |cnPASSIVE_SPELL_FONT_COLOR:Gegenstandsfilter|r. Wähle eine Markierung für jede Kategorie, die du filtern möchtest. Mit den Schiebereglern legst du fest, welche Gegenstände als niedrigstufig gelten.',
	'Warum hat Scrap nicht alle meine Plunderstapel verkauft?',
	'Der |cnPASSIVE_SPELL_FONT_COLOR:sichere Verkauf|r begrenzt jeden Verkauf auf 12 Stapel, damit die letzte Ladung in den Reiter |cnPASSIVE_SPELL_FONT_COLOR:Rückkauf|r des Händlers passt. Klicke erneut auf |cnPASSIVE_SPELL_FONT_COLOR:Plunder verkaufen|r, um die nächste Ladung zu verkaufen. Um alle geeigneten Stapel auf einmal zu verkaufen, klicke im Scrap-Fenster mit der rechten Maustaste auf |cnPASSIVE_SPELL_FONT_COLOR:Händler|r und deaktiviere den |cnPASSIVE_SPELL_FONT_COLOR:sicheren Verkauf|r.',
	'Scrap-Markierungen werden in Bagnon/Bagnonium nicht richtig angezeigt.',
	'Installiere |cnPASSIVE_SPELL_FONT_COLOR:Bagnon - Scrap Support|r, damit Scrap-Markierungen in Fenstern angezeigt werden, die auf BagBrother basieren.'
}

L.JoinDiscord = 'Tritt dem Discord-Server bei'
L.KeybindingsDescription = 'Lege Tastenkürzel zum Markieren oder Zerstören von Gegenständen fest.'
L.Monthly = 'Monatlich'
L.OneTime = 'Einmalig'
L.Patrons = 'Unterstützer'
L.ThankPatrons = 'Ich entwickle Scrap allein. Vielen Dank an alle, die mir mit ihrer Unterstützung ermöglichen, weiter daran zu arbeiten.'
L.WelcomeDescription = 'Erfahre, wie Scrap funktioniert, und ändere die Grundeinstellungen.'
L.WelcomeScreen = 'Willkommensbildschirm'
L.Window = 'Fenster'
L.WindowDescription = 'Konfiguriere automatische Aktionen, Gegenstandsfilter, Listen und Markierungen.|n|cff808080Gib |cffa0ff00/scrap|r ein, um das Fenster zu öffnen.|r'

L.WelcomeSettingsTitle = 'Willkommen bei Scrap2'
L.WelcomeSettingsSubtitle = 'Was soll das Addon für dich erledigen?'
L.WelcomeAtMerchant = 'Beim Händler'
L.WelcomeAutoSell = 'Automatisch verkaufen'
L.WelcomeAutoSellTip = 'Verkaufe Gegenstände mit der Markierung %s, wenn du einen Händler besuchst.'
L.WelcomeSafeSell = 'Sicherer Verkauf'
L.WelcomeSafeSellTip = 'Verkaufe höchstens 12 Stapel mit der Markierung %s auf einmal, damit sie in den Rückkaufreiter des Händlers passen.'
L.WelcomeAutoRepair = 'Automatisch reparieren'
L.WelcomeAutoRepairTip = 'Repariere deine Ausrüstung, wenn du einen Händler besuchst.'
L.WelcomeCleanup = 'Aufräumabfrage'
L.WelcomeCleanupTip = 'Wenn deine Taschen voll sind, fragt Scrap2, ob der günstigste Stapel mit der Markierung %s gelöscht werden soll.'
L.WelcomeAtBank = 'Bei der Bank'
L.WelcomeAutoBank = 'Auto-Einlagerung'
L.WelcomeAutoWarbank = 'Auto-Kriegsmeutenbank'
L.WelcomeAutoGuildBank = 'Auto-Gildenbank'
L.WelcomeAutoDepositTip = 'Lagere Gegenstände mit der Markierung %s automatisch ein. Ziel ist %s.'
L.WelcomeCharacterBank = 'deine Charakterbank'
L.WelcomeWarbandBank = 'deine Kriegsmeutenbank'
L.WelcomeGuildBank = 'deine Gildenbank'

L.WelcomeWindowTitle = 'Das Fenster'
L.WelcomeWindowSubtitle = 'Verwalte automatische Aktionen, Markierungen und Gegenstandsfilter. Hier kannst du das gesamte Addon konfigurieren.'
L.WelcomeTagItem = 'Gegenstand markieren'
L.WelcomeTagItemText = 'Wähle eine Markierung aus und ziehe dann einen Gegenstand in die Liste.'
L.WelcomeChangeOptions = 'Optionen ändern'
L.WelcomeChangeOptionsText = 'Klicke mit der rechten Maustaste auf eine Markierung, um die Einstellungen für diesen Ort zu sehen.'
L.WelcomeAutomaticTags = 'Automatisch markieren'
L.WelcomeAutomaticTagsText = 'Öffne die Gegenstandsfilter und wähle, welche Gegenstände Scrap2 automatisch markiert.'
L.WelcomeOpenAnytime = 'Jederzeit öffnen'
L.WelcomeOpenAnytimeText = 'Gib |cffa0ff00/scrap|r im Chat ein.'

L.WelcomeTaggingTitle = 'Schnell markieren'
L.WelcomeTaggingSubtitle = 'Probiere ein Kürzel aus oder ziehe Gegenstände auf eine Scrap2-Schaltfläche.'
L.WelcomeTryKeybinding = 'Kürzel ausprobieren'
L.WelcomeTryKeybindingText = 'Lege unten ein Kürzel fest. Zeige auf einen Gegenstand und drücke das Kürzel, um die Markierungsauswahl zu öffnen oder eine bestimmte Markierung direkt anzuwenden.'
L.WelcomeDropItem = 'Auf eine Schaltfläche ziehen'
L.WelcomeDropItemText = 'Ziehe einen Gegenstand aus deinen Taschen auf „Plunder verkaufen“ für die Markierung %s oder auf die Einlagern-Schaltfläche deiner Charakterbank für die Markierung %s.'
