local L = LibStub('AceLocale-3.0'):NewLocale('Scrap2_Config', 'frFR')
if not L then return end

L.About = 'Par João L. Cardoso|nVersion |cffffffff%s|r | Je fais le ménage dans vos sacs depuis 2007'
L.AskQuestions = 'Posez vos questions et partagez vos idées'
L.AutoBank = 'Dépôt automatique'
L.AutoDepositTip = 'Dépose automatiquement les objets portant l’étiquette %s dans la banque correspondante.'
L.AutoGuildBank = 'Dépôt de guilde auto.'
L.AutomaticTagging = 'Configurer l’étiquetage automatique'
L.AutomaticTaggingText = 'Ouvrez les filtres d’objets pour choisir quels objets Scrap2 étiquette automatiquement.'
L.AutomationQuestion = 'Que souhaitez-vous que l’addon fasse pour vous ?'
L.AutoRepair = 'Réparation automatique'
L.AutoRepairTip = 'Répare votre équipement quand vous rendez visite à un marchand.'
L.AutoSell = 'Vente automatique'
L.AutoSellTip = 'Vend les objets portant l’étiquette %s quand vous rendez visite à un marchand.'
L.AutoWarbank = 'Dépôt de bataillon auto.'
L.Bank = 'À la banque'
L.ChangeOptions = 'Modifier les options'
L.ChangeOptionsText = 'Faites un clic droit sur une étiquette pour voir les réglages de ce lieu.'
L.CleanupPrompts = 'Alertes de nettoyage'
L.CleanupPromptsTip = 'Lorsque vos sacs sont pleins, propose de supprimer la pile la moins chère portant l’étiquette %s.'
L.DropItem = 'Déposez n’importe quel objet sur un bouton'
L.DropItemText = 'Faites glisser un objet de vos sacs sur Vendre la camelote pour lui attribuer l’étiquette %s, ou sur le bouton de dépôt de la banque de votre personnage pour lui attribuer l’étiquette %s.'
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
L.Merchant = 'Chez le marchand'
L.Monthly = 'Mensuel'
L.OneTime = 'Ponctuel'
L.OpenAnytime = 'Ouvrir à tout moment'
L.OpenAnytimeText = 'Saisissez |cffa0ff00/scrap|r dans le chat.'
L.Patrons = 'Mécènes'
L.QuickTagging = 'Des façons pratiques d’étiqueter'
L.QuickTaggingSubtitle = 'Je vous recommande vivement d’essayer un raccourci ou de faire glisser des objets sur un bouton de Scrap2.'
L.SafeSell = 'Vente sécurisée'
L.SafeSellTip = 'Vend au plus 12 piles portant l’étiquette %s à la fois pour qu’elles tiennent dans l’onglet Rachat du marchand.'
L.TagItem = 'Étiqueter un objet'
L.TagItemText = 'Sélectionnez une étiquette, puis faites glisser un objet dans la liste.'
L.ThankPatrons = 'Je développe Scrap seul. Merci à toutes les personnes dont le soutien me permet de continuer.'
L.TryKeybinding = 'Essayez un raccourci clavier !'
L.TryKeybindingText = 'Définissez un raccourci ci-dessous. Survolez ensuite n’importe quel objet et utilisez ce raccourci pour ouvrir le sélecteur d’étiquettes ou appliquer directement une étiquette précise.'
L.WelcomeScrap2 = 'Bienvenue dans Scrap2'
L.WelcomeScreen = 'Écran de bienvenue'
L.WelcomeScreenDescription = 'Découvrez le fonctionnement de Scrap et modifiez les réglages de base.'
L.Window = 'Fenêtre'
L.WindowDescription = 'Configurez les actions automatiques, les filtres d’objets, les listes et les étiquettes.|n|cff808080Saisissez |cffa0ff00/scrap|r pour ouvrir la fenêtre.|r'
L.WindowSubtitle = 'Gérez les actions automatiques, les étiquettes et les filtres d’objets. Vous pouvez configurer tout l’addon ici.'
L.WindowTitle = 'La fenêtre'
