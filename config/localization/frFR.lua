local L = LibStub('AceLocale-3.0'):NewLocale('Scrap2_Config', 'frFR')
if not L then return end

L.About = 'Par João L. Cardoso|nVersion |cffffffff%s|r. Je fais le ménage dans vos sacs depuis |cffffffff2007|r.'
L.AskQuestions = 'Posez vos questions et partagez vos idées'
L.Donations = 'Dons'
L.ExternalLinks = 'Liens externes'
L.FAQ = 'Questions fréquentes'
L.JoinDiscord = 'Rejoignez le serveur Discord'
L.KeybindingsDescription = 'Définissez des raccourcis pour marquer ou détruire des objets.'
L.Patrons = 'Mécènes'
L.Pledges = 'Contributions'
L.ThankPatrons = 'Je développe Scrap seul. Merci à toutes les personnes dont le soutien me permet de continuer.'
L.WelcomeDescription = 'Découvrez le fonctionnement de Scrap et modifiez les réglages de base.'
L.WelcomeScreen = 'Écran de bienvenue'
L.Window = 'Fenêtre'
L.WindowDescription = 'Configurez les actions automatiques, les filtres d’objets, les listes et les étiquettes.|n|cff808080Saisissez |cffa0ff00/scrap|r pour ouvrir la fenêtre.|r'

L.FAQs = {
	'Comment empêcher Scrap de vendre un objet ?',
	'Ouvrez la fenêtre de Scrap, sélectionnez Aucune et faites glisser l’objet dans la liste. Votre choix est prioritaire sur les filtres automatiques.',
	'Comment modifier les objets que Scrap marque automatiquement ?',
	'Ouvrez les filtres d’objets dans la fenêtre de Scrap. Choisissez une étiquette pour chaque type d’objet ou ajustez les seuils de niveau pour l’équipement et les consommables.',
	'Pourquoi Scrap n’a-t-il vendu que 12 piles ?',
	'La vente sécurisée limite chaque vente à 12 piles. Cliquez de nouveau sur Vendre la camelote pour vendre le lot suivant. Pour modifier ce réglage, faites un clic droit sur l’étiquette Camelote dans la fenêtre de Scrap.',
}
