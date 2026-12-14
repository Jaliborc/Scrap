--[[
	English Localization (default)
--]]

local L = LibStub('AceLocale-3.0'):NewLocale('Scrap2_Config', 'enUS', true, true)

L.About = 'By João L. Cardoso|nVersion |cffffffff%s|r | Cleaning bags since 2007'
L.AskQuestions = 'Ask questions and share ideas'
L.AutoBank = 'Auto Bank'
L.AutoDepositTip = 'Automatically deposit items tagged %s into the respective bank.'
L.AutoGuildBank = 'Auto Guild Bank'
L.AutomaticTagging = 'Set Up Automatic Tagging'
L.AutomaticTaggingText = 'Open Item Filters to choose which items Scrap2 tags automatically.'
L.AutomationQuestion = 'What will the addon be doing for you?'
L.AutoRepairTip = 'Repair your equipment when you visit a merchant.'
L.AutoSellTip = 'Sell items tagged %s when you visit a merchant.'
L.AutoWarbank = 'Auto Warbank'
L.Bank = 'At the bank'
L.ChangeOptions = 'Change Options'
L.ChangeOptionsText = 'Right-click a tag to see the settings for that location.'
L.DropItem = 'Drop any Item on a Button'
L.DropItemText = 'Drag an item from your bags onto Sell Junk to tag it %s, or onto your character bank’s deposit button to tag it %s.'
L.ExternalLinks = 'External Links'
L.FAQ = 'Frequently Asked Questions'

L.FAQs = {
	'How do I open the Scrap2 window?',
	'Type |cffa0ff00/scrap|r in chat, set a keybinding or click |cnPASSIVE_SPELL_FONT_COLOR:Window|r above.'
		.. (AddonCompartmentFrame and ' You can also choose Scrap2 from the |cnPASSIVE_SPELL_FONT_COLOR:AddOn Compartment|r next to the minimap.' or ''),
	'How do I tag an item manually?',
	'You can use any one of these three methods.|n'
		.. '• Select a tag in the Scrap2 window and drag the item into the list.|n'
		.. '• Open |cnPASSIVE_SPELL_FONT_COLOR:Key Bindings|r above and assign a shortcut to the tag picker or a specific tag. Hover over the item and press your shortcut.|n'
		.. '• Drag the item onto |cnPASSIVE_SPELL_FONT_COLOR:Sell Junk|r at a merchant or |cnPASSIVE_SPELL_FONT_COLOR:Deposit Items|r at a bank to apply the corresponding tag.',
	'How do I change which items Scrap2 tags automatically?',
	'Open |cnPASSIVE_SPELL_FONT_COLOR:Item Filters|r in the top right of the Scrap2 window. Choose a tag for each category and use the sliders to adjust which items count as low level.',
	'Why did Scrap2 sell only 12 stacks?',
	'|cnPASSIVE_SPELL_FONT_COLOR:Safe Sell|r limits each sale to 12 stacks so you can buy them all back. Click |cnPASSIVE_SPELL_FONT_COLOR:Sell Junk|r again for the next batch.|n|nTo sell all eligible stacks at once, right-click the |cnPASSIVE_SPELL_FONT_COLOR:Merchant|r tag in the Scrap2 window and turn off |cnPASSIVE_SPELL_FONT_COLOR:Safe Sell|r.',
	'Tags are not showing correctly in Bagnon or Bagnonium.',
	'Install |cnPASSIVE_SPELL_FONT_COLOR:Bagnon - Scrap Support|r. It show tags correctly in both addons, amongst other features.'
}

L.JoinDiscord = 'Join the Discord'
L.KeybindingsDescription = 'Set shortcuts for tagging or destroying items.'
L.Merchant = 'At the merchant'
L.OneTime = 'One-Time'
L.OpenAnytime = 'Open Anytime'
L.OpenAnytimeText = 'Type |cffa0ff00/scrap|r in chat.'
L.QuickTagging = 'Convenient Ways to Tag'
L.QuickTaggingSubtitle = 'I highly recommend trying a shortcut or dragging items onto a Scrap2 button.'
L.TagItem = 'Tag an Item'
L.TagItemText = 'Select a tag, then drag an item into the list.'
L.ThankPatrons = 'I develop Scrap2 on my own. Thank you to everyone whose support makes it possible.'
L.TryKeybinding = 'Try a Keybinding!'
L.TryKeybindingText = 'Set a shortcut below. Then you can hover over any item and press it to open the Tag Picker or apply a specific tag directly.'
L.WelcomeScrap2 = 'Welcome to Scrap2'
L.WelcomeScreen = 'Welcome Screen'
L.WelcomeScreenDescription = 'Learn the basics or change essential settings.'
L.WindowDescription = 'Manage tags, lists, filters and automation. |cffa0ff00/scrap|r'
L.WindowSubtitle = 'Manage automation, tags and item filters. The entire addon can be configured from here.'
L.WindowTitle = 'The Window'
