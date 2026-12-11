local L = LibStub('AceLocale-3.0'):NewLocale('Scrap2_Config', 'deDE')
if not L then return end

L.About = 'Von João L. Cardoso|nVersion |cffffffff%s|r | Räumt seit 2007 Taschen auf'
L.AskQuestions = 'Stell Fragen und teile Ideen'
L.AutoBank = 'Auto-Einlagerung'
L.AutoDepositTip = 'Lagere Gegenstände mit der Markierung %s automatisch in der jeweiligen Bank ein.'
L.AutoGuildBank = 'Auto-Gildenbank'
L.AutomaticTagging = 'Automatische Markierung einrichten'
L.AutomaticTaggingText = 'Öffne die Gegenstandsfilter und wähle, welche Gegenstände Scrap2 automatisch markiert.'
L.AutomationQuestion = 'Was soll das Addon für dich erledigen?'
L.AutoRepair = 'Automatisch reparieren'
L.AutoRepairTip = 'Repariere deine Ausrüstung, wenn du einen Händler besuchst.'
L.AutoSell = 'Automatisch verkaufen'
L.AutoSellTip = 'Verkaufe Gegenstände mit der Markierung %s, wenn du einen Händler besuchst.'
L.AutoWarbank = 'Auto-Kriegsmeutenbank'
L.Bank = 'Bei der Bank'
L.ChangeOptions = 'Optionen ändern'
L.ChangeOptionsText = 'Klicke mit der rechten Maustaste auf eine Markierung, um die Einstellungen für diesen Ort zu sehen.'
L.CleanupPrompts = 'Aufräumabfrage'
L.CleanupPromptsTip = 'Wenn deine Taschen voll sind, fragt Scrap2, ob der günstigste Stapel mit der Markierung %s gelöscht werden soll.'
L.DropItem = 'Beliebigen Gegenstand auf eine Schaltfläche ziehen'
L.DropItemText = 'Ziehe einen Gegenstand aus deinen Taschen auf „Plunder verkaufen“ für die Markierung %s oder auf die Einlagern-Schaltfläche deiner Charakterbank für die Markierung %s.'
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
L.Merchant = 'Beim Händler'
L.Monthly = 'Monatlich'
L.OneTime = 'Einmalig'
L.OpenAnytime = 'Jederzeit öffnen'
L.OpenAnytimeText = 'Gib |cffa0ff00/scrap|r im Chat ein.'
L.Patrons = 'Unterstützer'
L.QuickTagging = 'Bequeme Möglichkeiten zum Markieren'
L.QuickTaggingSubtitle = 'Ich empfehle dir, eine Tastenkombination auszuprobieren oder Gegenstände auf eine Scrap2-Schaltfläche zu ziehen.'
L.SafeSell = 'Sicherer Verkauf'
L.SafeSellTip = 'Verkaufe höchstens 12 Stapel mit der Markierung %s auf einmal, damit sie in den Rückkaufreiter des Händlers passen.'
L.TagItem = 'Gegenstand markieren'
L.TagItemText = 'Wähle eine Markierung aus und ziehe dann einen Gegenstand in die Liste.'
L.ThankPatrons = 'Ich entwickle Scrap allein. Vielen Dank an alle, die mir mit ihrer Unterstützung ermöglichen, weiter daran zu arbeiten.'
L.TryKeybinding = 'Probiere eine Tastenkombination aus!'
L.TryKeybindingText = 'Lege unten eine Tastenkombination fest. Bewege dann den Mauszeiger über einen beliebigen Gegenstand und drücke die Tastenkombination, um die Markierungsauswahl zu öffnen oder eine bestimmte Markierung direkt anzuwenden.'
L.WelcomeScrap2 = 'Willkommen bei Scrap2'
L.WelcomeScreen = 'Willkommensbildschirm'
L.WelcomeScreenDescription = 'Erfahre, wie Scrap funktioniert, und ändere die Grundeinstellungen.'
L.Window = 'Fenster'
L.WindowDescription = 'Konfiguriere automatische Aktionen, Gegenstandsfilter, Listen und Markierungen.|n|cff808080Gib |cffa0ff00/scrap|r ein, um das Fenster zu öffnen.|r'
L.WindowSubtitle = 'Verwalte automatische Aktionen, Markierungen und Gegenstandsfilter. Hier kannst du das gesamte Addon konfigurieren.'
L.WindowTitle = 'Das Fenster'
