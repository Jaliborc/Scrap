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
L.AutoRepair = 'Auto Repair'
L.AutoRepairTip = 'Repair your equipment when you visit a merchant.'
L.AutoSell = 'Auto Sell'
L.AutoSellTip = 'Sell items tagged %s when you visit a merchant.'
L.AutoWarbank = 'Auto Warbank'
L.Bank = 'At the bank'
L.ChangeOptions = 'Change Options'
L.ChangeOptionsText = 'Right-click a tag to see the settings for that location.'
L.CleanupPrompts = 'Cleanup Prompts'
L.CleanupPromptsTip = 'When your bags fill up, prompt to delete the cheapest stack tagged %s.'
L.DropItem = 'Drop any Item on a Button'
L.DropItemText = 'Drag an item from your bags onto Sell Junk to tag it %s, or onto your character bank’s deposit button to tag it %s.'
L.ExternalLinks = 'External Links'
L.FAQ = 'Frequently Asked Questions'

L.FAQs = {
	'How do I open the Scrap window?',
	'Type |cnPASSIVE_SPELL_FONT_COLOR:/scrap|r in chat or click the button above.'
		.. (AddonCompartmentFrame and ' You can also open the |cnPASSIVE_SPELL_FONT_COLOR:AddOn Compartment|r next to the minimap and choose Scrap.' or ''),
	'How to tag an item myself?',
	'There are three ways to tag an item:|n'
		.. '• In the Scrap window, select a tag and drag an item into the window.|n'
		.. '• In |cnPASSIVE_SPELL_FONT_COLOR:Game Settings -> Key Bindings|r, set a shortcut to open the tag picker or set a specific tag. Hover over the item, press the shortcut, and choose a tag.|n'
		.. '• Drop the item onto the button for that tag, such as |cnPASSIVE_SPELL_FONT_COLOR:Sell Junk|r at a merchant or |cnPASSIVE_SPELL_FONT_COLOR:Deposit Items|r at the bank.',
	'How do I change which items Scrap tags automatically?',
	'Go to the Scrap window and open |cnPASSIVE_SPELL_FONT_COLOR:Item Filters|r on the top-right. You can choose a tag for each item category you want to filter. Sliders also allow you to adjust what counts as low-level items.',
	'Why did Scrap not sell all my junk stacks?',
	'|cnPASSIVE_SPELL_FONT_COLOR:Safe Sell|r limits each sale to 12 stacks so the latest batch fits in the merchant\'s |cnPASSIVE_SPELL_FONT_COLOR:Buyback|r tab. Click |cnPASSIVE_SPELL_FONT_COLOR:Sell Junk|r again for the next batch. To sell all eligible stacks in one go, right-click the |cnPASSIVE_SPELL_FONT_COLOR:Merchant|r tag in the Scrap window and turn off |cnPASSIVE_SPELL_FONT_COLOR:Safe Sell|r.',
	'The Scrap tags are not showing correctly in Bagnon/Bagnonium.',
	'Install |cnPASSIVE_SPELL_FONT_COLOR:Bagnon - Scrap Support|r to show Scrap tags in BagBrother-based frames.'
}

L.JoinDiscord = 'Join the Discord'
L.KeybindingsDescription = 'Set shortcuts for tagging or destroying items.'
L.Merchant = 'At the merchant'
L.OneTime = 'One-Time'
L.OpenAnytime = 'Open Anytime'
L.OpenAnytimeText = 'Type |cffa0ff00/scrap|r in chat.'
L.QuickTagging = 'Convenient Ways to Tag'
L.QuickTaggingSubtitle = 'I highly recommend trying a shortcut or dragging items onto a Scrap2 button.'
L.SafeSell = 'Safe Sell'
L.SafeSellTip = 'Sell at most 12 stacks tagged %s at a time so they fit in the merchant’s Buyback tab.'
L.TagItem = 'Tag an Item'
L.TagItemText = 'Select a tag, then drag an item into the list.'
L.ThankPatrons = 'I develop Scrap on my own. Thank you to everyone whose support helps me be able to do it.'
L.TryKeybinding = 'Try a Keybinding!'
L.TryKeybindingText = 'Set a shortcut below. Then you can hover over any item and press it to open the Tag Picker or apply a specific tag directly.'
L.WelcomeScrap2 = 'Welcome to Scrap2'
L.WelcomeScreen = 'Welcome Screen'
L.WelcomeScreenDescription = 'Learn how Scrap works and change basic settings.'
L.WindowDescription = 'Configure automatic actions, item filters, lists and tags.|n|cff808080Type |cffa0ff00/scrap|r to open.|r'
L.WindowSubtitle = 'Manage automation, tags and item filters. The entire addon can be configured from here.'
L.WindowTitle = 'The Window'
