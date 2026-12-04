local L = LibStub('AceLocale-3.0'):NewLocale('Scrap2_Config', 'deDE')
if not L then return end

L.About = 'Von João L. Cardoso|nVersion |cffffffff%s|r. Räumt seit |cffffffff2007|r Taschen auf.'
L.AskQuestions = 'Stell Fragen und teile Ideen'
L.Donations = 'Spenden'
L.ExternalLinks = 'Externe Links'
L.FAQ = 'Häufig gestellte Fragen'
L.JoinDiscord = 'Tritt dem Discord-Server bei'
L.KeybindingsDescription = 'Lege Tastenkürzel zum Markieren oder Zerstören von Gegenständen fest.'
L.Patrons = 'Unterstützer'
L.Pledges = 'Unterstützungsbeiträge'
L.ThankPatrons = 'Ich entwickle Scrap allein. Vielen Dank an alle, die mir mit ihrer Unterstützung ermöglichen, weiter daran zu arbeiten.'
L.WelcomeDescription = 'Erfahre, wie Scrap funktioniert, und ändere die Grundeinstellungen.'
L.WelcomeScreen = 'Willkommensbildschirm'
L.Window = 'Fenster'
L.WindowDescription = 'Konfiguriere automatische Aktionen, Gegenstandsfilter, Listen und Markierungen.|n|cff808080Gib |cffa0ff00/scrap|r ein, um das Fenster zu öffnen.|r'

L.FAQs = {
	'Wie verhindere ich, dass Scrap einen Gegenstand verkauft?',
	'Öffne das Scrap-Fenster, wähle Keine und ziehe den Gegenstand in die Liste. Deine Auswahl hat Vorrang vor den automatischen Filtern.',
	'Wie ändere ich, welche Gegenstände Scrap automatisch markiert?',
	'Öffne die Gegenstandsfilter im Scrap-Fenster. Wähle eine Markierung für jede Gegenstandsart oder passe die Stufengrenzen für Ausrüstung und Verbrauchsgüter an.',
	'Warum hat Scrap nur 12 Stapel verkauft?',
	'Der sichere Verkauf begrenzt jeden Verkauf auf 12 Stapel. Klicke erneut auf Plunder verkaufen, um die nächste Ladung zu verkaufen. Die Einstellung findest du per Rechtsklick auf die Markierung Plunder im Scrap-Fenster.',
}
