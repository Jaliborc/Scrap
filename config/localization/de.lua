--[[
	German Localization
--]]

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
L.AutoRepairTip = 'Repariere deine Ausrüstung, wenn du einen Händler besuchst.'
L.AutoSellTip = 'Verkaufe Gegenstände mit der Markierung %s, wenn du einen Händler besuchst.'
L.AutoWarbank = 'Auto-Kriegsmeutenbank'
L.Bank = 'Bei der Bank'
L.ChangeOptions = 'Optionen ändern'
L.ChangeOptionsText = 'Klicke mit der rechten Maustaste auf eine Markierung, um die Einstellungen für diesen Ort zu sehen.'
L.DropItem = 'Beliebigen Gegenstand auf eine Schaltfläche ziehen'
L.DropItemText = 'Ziehe einen Gegenstand aus deinen Taschen auf „Plunder verkaufen“ für die Markierung %s oder auf die Einlagern-Schaltfläche deiner Charakterbank für die Markierung %s.'
L.ExternalLinks = 'Externe Links'
L.FAQ = 'Häufig gestellte Fragen'
L.FAQs = {
	'Wie öffne ich das Scrap2-Fenster?',
	'Gib |cffa0ff00/scrap|r im Chat ein, lege eine Tastenkombination fest oder klicke oben auf |cnPASSIVE_SPELL_FONT_COLOR:Fenster|r.'
		.. (AddonCompartmentFrame and ' Du kannst Scrap2 auch im |cnPASSIVE_SPELL_FONT_COLOR:AddOn-Kompartiment|r neben der Minikarte auswählen.' or ''),
	'Wie markiere ich einen Gegenstand manuell?',
	'Du hast drei Möglichkeiten.|n'
		.. '• Wähle im Scrap2-Fenster eine Markierung aus und ziehe den Gegenstand in die Liste.|n'
		.. '• Öffne oben |cnPASSIVE_SPELL_FONT_COLOR:Tastaturbelegung|r und lege eine Tastenkombination für die Markierungsauswahl oder eine bestimmte Markierung fest. Bewege den Mauszeiger über den Gegenstand und drücke die Tastenkombination.|n'
		.. '• Ziehe den Gegenstand beim Händler auf |cnPASSIVE_SPELL_FONT_COLOR:Plunder verkaufen|r oder bei der Bank auf |cnPASSIVE_SPELL_FONT_COLOR:Gegenstände einlagern|r, um die entsprechende Markierung anzuwenden.',
	'Wie ändere ich, welche Gegenstände Scrap2 automatisch markiert?',
	'Öffne oben rechts im Scrap2-Fenster die |cnPASSIVE_SPELL_FONT_COLOR:Gegenstandsfilter|r. Wähle eine Markierung für jede Kategorie und stelle mit den Reglern ein, welche Gegenstände als niedrigstufig gelten.',
	'Warum hat Scrap2 nur 12 Stapel verkauft?',
	'|cnPASSIVE_SPELL_FONT_COLOR:Sicherer Verkauf|r begrenzt jeden Verkauf auf 12 Stapel, damit du alle zurückkaufen kannst. Klicke für die nächste Gruppe erneut auf |cnPASSIVE_SPELL_FONT_COLOR:Plunder verkaufen|r.|n|nWenn du alle geeigneten Stapel auf einmal verkaufen möchtest, klicke im Scrap2-Fenster mit der rechten Maustaste auf die Markierung |cnPASSIVE_SPELL_FONT_COLOR:Händler|r und deaktiviere |cnPASSIVE_SPELL_FONT_COLOR:Sicherer Verkauf|r.',
	'Wie zeige ich Markierungen in Bagnon oder Bagnonium an?',
	'Installiere |cnPASSIVE_SPELL_FONT_COLOR:Bagnon - Scrap Support|r. Es zeigt unter anderem Markierungen in beiden Addons an.'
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
L.TagItem = 'Gegenstand markieren'
L.TagItemText = 'Wähle eine Markierung aus und ziehe dann einen Gegenstand in die Liste.'
L.ThankPatrons = 'Ich entwickle Scrap2 allein. Danke an alle, die das mit ihrer Unterstützung möglich machen.'
L.TryKeybinding = 'Probiere eine Tastenkombination aus!'
L.TryKeybindingText = 'Lege unten eine Tastenkombination fest. Bewege dann den Mauszeiger über einen beliebigen Gegenstand und drücke die Tastenkombination, um die Markierungsauswahl zu öffnen oder eine bestimmte Markierung direkt anzuwenden.'
L.WelcomeScrap2 = 'Willkommen bei Scrap2'
L.WelcomeScreen = 'Willkommensbildschirm'
L.WelcomeScreenDescription = 'Lerne die Grundlagen kennen oder ändere wichtige Einstellungen.'
L.Window = 'Fenster'
L.WindowDescription = 'Verwalte Markierungen, Listen, Filter und automatische Aktionen. |cffa0ff00/scrap|r'
L.WindowSubtitle = 'Verwalte automatische Aktionen, Markierungen und Gegenstandsfilter. Hier kannst du das gesamte Addon konfigurieren.'
L.WindowTitle = 'Das Fenster'
