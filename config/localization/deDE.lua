local L = LibStub('AceLocale-3.0'):NewLocale('Scrap2_Config', 'deDE')
if not L then return end

L.About = 'Von João L. Cardoso|nVersion |cffffffff%s|r | Räumt seit |cffffffff2007|r Taschen auf'
L.AskQuestions = 'Stell Fragen und teile Ideen'
L.ExternalLinks = 'Externe Links'
L.FAQ = 'Häufig gestellte Fragen'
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
	'Der |cnPASSIVE_SPELL_FONT_COLOR:sichere Verkauf|r begrenzt jeden Verkauf auf 12 Stapel, damit die letzte Ladung in den Reiter |cnPASSIVE_SPELL_FONT_COLOR:Rückkauf|r des Händlers passt. Klicke erneut auf |cnPASSIVE_SPELL_FONT_COLOR:Plunder verkaufen|r, um die nächste Ladung zu verkaufen. Um alle geeigneten Stapel auf einmal zu verkaufen, klicke im Scrap-Fenster mit der rechten Maustaste auf |cnPASSIVE_SPELL_FONT_COLOR:Plunder|r und deaktiviere den |cnPASSIVE_SPELL_FONT_COLOR:sicheren Verkauf|r.',
	'Scrap-Markierungen werden in Bagnon/Bagnonium nicht richtig angezeigt.',
	'Installiere |cnPASSIVE_SPELL_FONT_COLOR:Bagnon - Scrap Support|r, damit Scrap-Markierungen in Fenstern angezeigt werden, die auf BagBrother basieren.'
}
