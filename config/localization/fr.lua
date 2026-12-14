--[[
	French Localization
--]]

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
L.AutoRepairTip = 'Répare votre équipement quand vous rendez visite à un marchand.'
L.AutoSellTip = 'Vend les objets portant l’étiquette %s quand vous rendez visite à un marchand.'
L.AutoWarbank = 'Dépôt de bataillon auto.'
L.Bank = 'À la banque'
L.ChangeOptions = 'Modifier les options'
L.ChangeOptionsText = 'Faites un clic droit sur une étiquette pour voir les réglages de ce lieu.'
L.DropItem = 'Déposez n’importe quel objet sur un bouton'
L.DropItemText = 'Faites glisser un objet de vos sacs sur Vendre la camelote pour lui attribuer l’étiquette %s, ou sur le bouton de dépôt de la banque de votre personnage pour lui attribuer l’étiquette %s.'
L.ExternalLinks = 'Liens externes'
L.FAQ = 'Questions fréquentes'
L.FAQs = {
	'Comment ouvrir la fenêtre de Scrap2 ?',
	'Saisissez |cffa0ff00/scrap|r dans le chat, configurez un raccourci ou cliquez sur |cnPASSIVE_SPELL_FONT_COLOR:Fenêtre|r ci-dessus.'
		.. (AddonCompartmentFrame and ' Vous pouvez aussi choisir Scrap2 dans le |cnPASSIVE_SPELL_FONT_COLOR:menu des addons|r à côté de la minicarte.' or ''),
	'Comment étiqueter un objet manuellement ?',
	'Vous avez trois possibilités.|n'
		.. '• Sélectionnez une étiquette dans la fenêtre de Scrap2, puis faites glisser l’objet dans la liste.|n'
		.. '• Ouvrez |cnPASSIVE_SPELL_FONT_COLOR:Raccourcis|r ci-dessus et assignez un raccourci au sélecteur d’étiquettes ou à une étiquette précise. Survolez l’objet et utilisez le raccourci.|n'
		.. '• Faites glisser l’objet sur |cnPASSIVE_SPELL_FONT_COLOR:Vendre la camelote|r chez un marchand ou sur |cnPASSIVE_SPELL_FONT_COLOR:Déposer des objets|r à la banque pour appliquer l’étiquette correspondante.',
	'Comment choisir les objets que Scrap2 étiquette automatiquement ?',
	'Ouvrez |cnPASSIVE_SPELL_FONT_COLOR:Filtres d’objets|r en haut à droite de la fenêtre de Scrap2. Choisissez une étiquette pour chaque catégorie et utilisez les curseurs pour définir les objets de bas niveau.',
	'Pourquoi Scrap2 n’a-t-il vendu que 12 piles ?',
	'|cnPASSIVE_SPELL_FONT_COLOR:Vente sûre|r limite chaque vente à 12 piles pour que vous puissiez toutes les racheter. Cliquez à nouveau sur |cnPASSIVE_SPELL_FONT_COLOR:Vendre la camelote|r pour vendre le lot suivant.|n|nPour vendre toutes les piles admissibles d’un coup, faites un clic droit sur l’étiquette |cnPASSIVE_SPELL_FONT_COLOR:Marchand|r dans la fenêtre de Scrap2 et désactivez |cnPASSIVE_SPELL_FONT_COLOR:Vente sûre|r.',
	'Comment afficher les étiquettes dans Bagnon ou Bagnonium ?',
	'Installez |cnPASSIVE_SPELL_FONT_COLOR:Bagnon - Scrap Support|r. Cet addon permet notamment d’afficher les étiquettes dans les deux addons.'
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
L.TagItem = 'Étiqueter un objet'
L.TagItemText = 'Sélectionnez une étiquette, puis faites glisser un objet dans la liste.'
L.ThankPatrons = 'Je développe Scrap2 seul. Merci à toutes les personnes dont le soutien rend ce travail possible.'
L.TryKeybinding = 'Essayez un raccourci clavier !'
L.TryKeybindingText = 'Définissez un raccourci ci-dessous. Survolez ensuite n’importe quel objet et utilisez ce raccourci pour ouvrir le sélecteur d’étiquettes ou appliquer directement une étiquette précise.'
L.WelcomeScrap2 = 'Bienvenue dans Scrap2'
L.WelcomeScreen = 'Écran de bienvenue'
L.WelcomeScreenDescription = 'Apprenez les bases ou modifiez les réglages essentiels.'
L.Window = 'Fenêtre'
L.WindowDescription = 'Gérez les étiquettes, les listes, les filtres et les actions automatiques. |cffa0ff00/scrap|r'
L.WindowSubtitle = 'Gérez les actions automatiques, les étiquettes et les filtres d’objets. Vous pouvez configurer tout l’addon ici.'
L.WindowTitle = 'La fenêtre'
