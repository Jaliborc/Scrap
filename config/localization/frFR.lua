local L = LibStub('AceLocale-3.0'):NewLocale('Scrap2_Config', 'frFR')
if not L then return end

L.About = 'Par João L. Cardoso|nVersion |cffffffff%s|r | Je fais le ménage dans vos sacs depuis 2007'
L.AskQuestions = 'Posez vos questions et partagez vos idées'
L.ExternalLinks = 'Liens externes'
L.FAQ = 'Questions fréquentes'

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
	'La |cnPASSIVE_SPELL_FONT_COLOR:vente sécurisée|r limite chaque vente à 12 piles pour que le dernier lot tienne dans l’onglet |cnPASSIVE_SPELL_FONT_COLOR:Rachat|r du marchand. Cliquez de nouveau sur |cnPASSIVE_SPELL_FONT_COLOR:Vendre la camelote|r pour vendre le lot suivant. Pour vendre toutes les piles admissibles d’un coup, faites un clic droit sur l’étiquette |cnPASSIVE_SPELL_FONT_COLOR:Marchand|r dans la fenêtre de Scrap et désactivez la |cnPASSIVE_SPELL_FONT_COLOR:vente sécurisée|r.',
	'Les étiquettes de Scrap ne s’affichent pas correctement dans Bagnon/Bagnonium.',
	'Installez |cnPASSIVE_SPELL_FONT_COLOR:Bagnon - Scrap Support|r pour afficher les étiquettes de Scrap dans les fenêtres qui utilisent BagBrother.'
}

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

L.WelcomeSettingsTitle = 'Bienvenue dans Scrap2'
L.WelcomeSettingsSubtitle = 'Que souhaitez-vous que l’addon fasse pour vous ?'
L.WelcomeAtMerchant = 'Chez le marchand'
L.WelcomeAutoSell = 'Vente automatique'
L.WelcomeAutoSellTip = 'Vend les objets portant l’étiquette %s quand vous rendez visite à un marchand.'
L.WelcomeSafeSell = 'Vente sécurisée'
L.WelcomeSafeSellTip = 'Vend au plus 12 piles portant l’étiquette %s à la fois pour qu’elles tiennent dans l’onglet Rachat du marchand.'
L.WelcomeAutoRepair = 'Réparation automatique'
L.WelcomeAutoRepairTip = 'Répare votre équipement quand vous rendez visite à un marchand.'
L.WelcomeCleanup = 'Alertes de nettoyage'
L.WelcomeCleanupTip = 'Lorsque vos sacs sont pleins, propose de supprimer la pile la moins chère portant l’étiquette %s.'
L.WelcomeAtBank = 'À la banque'
L.WelcomeAutoBank = 'Dépôt automatique'
L.WelcomeAutoWarbank = 'Dépôt de bataillon auto.'
L.WelcomeAutoGuildBank = 'Dépôt de guilde auto.'
L.WelcomeAutoDepositTip = 'Dépose automatiquement les objets portant l’étiquette %s dans %s.'
L.WelcomeCharacterBank = 'la banque de votre personnage'
L.WelcomeWarbandBank = 'votre banque de bataillon'
L.WelcomeGuildBank = 'votre banque de guilde'

L.WelcomeWindowTitle = 'La fenêtre'
L.WelcomeWindowSubtitle = 'Gérez les actions automatiques, les étiquettes et les filtres d’objets. Vous pouvez configurer tout l’addon ici.'
L.WelcomeTagItem = 'Étiqueter un objet'
L.WelcomeTagItemText = 'Sélectionnez une étiquette, puis faites glisser un objet dans la liste.'
L.WelcomeChangeOptions = 'Modifier les options'
L.WelcomeChangeOptionsText = 'Faites un clic droit sur une étiquette pour voir les réglages de ce lieu.'
L.WelcomeAutomaticTags = 'Étiquetage automatique'
L.WelcomeAutomaticTagsText = 'Ouvrez les filtres d’objets pour choisir quels objets Scrap2 étiquette automatiquement.'
L.WelcomeOpenAnytime = 'Ouvrir à tout moment'
L.WelcomeOpenAnytimeText = 'Saisissez |cffa0ff00/scrap|r dans le chat.'

L.WelcomeTaggingTitle = 'Étiqueter rapidement'
L.WelcomeTaggingSubtitle = 'Essayez un raccourci ou faites glisser des objets sur un bouton Scrap2.'
L.WelcomeTryKeybinding = 'Essayez un raccourci'
L.WelcomeTryKeybindingText = 'Définissez un raccourci ci-dessous. Survolez ensuite un objet et appuyez sur ce raccourci pour ouvrir le sélecteur d’étiquettes ou appliquer directement une étiquette.'
L.WelcomeDropItem = 'Déposez un objet sur un bouton'
L.WelcomeDropItemText = 'Faites glisser un objet de vos sacs sur Vendre la camelote pour lui attribuer l’étiquette %s, ou sur le bouton de dépôt de la banque de votre personnage pour lui attribuer l’étiquette %s.'
