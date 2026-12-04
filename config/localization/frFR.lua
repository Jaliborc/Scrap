local L = LibStub('AceLocale-3.0'):NewLocale('Scrap2_Config', 'frFR')
if not L then return end

L.About = 'Par João L. Cardoso|nVersion |cffffffff%s|r | Je fais le ménage dans vos sacs depuis |cffffffff2007|r'
L.AskQuestions = 'Posez vos questions et partagez vos idées'
L.ExternalLinks = 'Liens externes'
L.FAQ = 'Questions fréquentes'
L.JoinDiscord = 'Rejoignez le serveur Discord'
L.KeybindingsDescription = 'Définissez des raccourcis pour marquer ou détruire des objets.'
L.Monthly = 'Mensuel'
L.OneTime = 'Ponctuel'
L.Patrons = 'Mécènes'
L.ThankPatrons = 'Je développe Scrap seul. Merci à toutes les personnes dont le soutien me permet de continuer.'
L.WelcomeDescription = 'Découvrez le fonctionnement de Scrap et modifiez les réglages de base.'
L.WelcomeScreen = 'Écran de bienvenue'
L.Window = 'Fenêtre'
L.WindowDescription = 'Configurez les actions automatiques, les filtres d’objets, les listes et les étiquettes.|n|cff808080Saisissez |cffa0ff00/scrap|r pour ouvrir la fenêtre.|r'

L.FAQs = {
	'Comment ouvrir la fenêtre de Scrap ?',
	'Saisissez |cnPASSIVE_SPELL_FONT_COLOR:/scrap|r dans le chat ou cliquez sur le bouton ci-dessus.'
		.. (AddonCompartmentFrame and ' Vous pouvez aussi ouvrir le |cnPASSIVE_SPELL_FONT_COLOR:menu des addons|r à côté de la minicarte et choisir Scrap.' or ''),
	'Comment marquer un objet manuellement ?',
	'Vous pouvez marquer un objet de trois façons :|n'
		.. '• Dans la fenêtre de Scrap, sélectionnez une étiquette et faites glisser l’objet dans la fenêtre.|n'
		.. '• Dans |cnPASSIVE_SPELL_FONT_COLOR:Paramètres du jeu -> Raccourcis|r, configurez un raccourci pour ouvrir le sélecteur d’étiquettes ou attribuer une étiquette précise. Survolez l’objet et appuyez sur le raccourci. Si le sélecteur s’ouvre, choisissez une étiquette.|n'
		.. '• Déposez l’objet sur le bouton correspondant à l’étiquette, par exemple |cnPASSIVE_SPELL_FONT_COLOR:Vendre la camelote|r chez un marchand ou |cnPASSIVE_SPELL_FONT_COLOR:Déposer les objets|r à la banque.',
	'Comment modifier les objets que Scrap marque automatiquement ?',
	'Ouvrez les |cnPASSIVE_SPELL_FONT_COLOR:filtres d’objets|r en haut à droite de la fenêtre de Scrap. Choisissez une étiquette pour chaque catégorie à filtrer. Les curseurs permettent de définir quels objets sont considérés comme de bas niveau.',
	'Pourquoi Scrap n’a-t-il pas vendu toutes mes piles de camelote ?',
	'La |cnPASSIVE_SPELL_FONT_COLOR:vente sécurisée|r limite chaque vente à 12 piles pour que le dernier lot tienne dans l’onglet |cnPASSIVE_SPELL_FONT_COLOR:Rachat|r du marchand. Cliquez de nouveau sur |cnPASSIVE_SPELL_FONT_COLOR:Vendre la camelote|r pour vendre le lot suivant. Pour vendre toutes les piles admissibles d’un coup, faites un clic droit sur l’étiquette |cnPASSIVE_SPELL_FONT_COLOR:Camelote|r dans la fenêtre de Scrap et désactivez la |cnPASSIVE_SPELL_FONT_COLOR:vente sécurisée|r.',
	'Les étiquettes de Scrap ne s’affichent pas correctement dans Bagnon/Bagnonium.',
	'Installez |cnPASSIVE_SPELL_FONT_COLOR:Bagnon - Scrap Support|r pour afficher les étiquettes de Scrap dans les fenêtres qui utilisent BagBrother.'
}
