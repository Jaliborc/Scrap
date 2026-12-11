--[[
	English Localization (default)
--]]

local L = LibStub('AceLocale-3.0'):NewLocale('Scrap2_Config', 'enUS', true, true)

L.About = 'By João L. Cardoso|nVersion |cffffffff%s|r | Cleaning bags since 2007'
L.AskQuestions = 'Ask questions and share ideas'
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
L.OneTime = 'One-Time'
L.ThankPatrons = 'I develop Scrap on my own. Thank you to everyone whose support helps me be able to do it.'
L.WelcomeDescription = 'Learn how Scrap works and change basic settings.'
L.WelcomeScreen = 'Welcome Screen'
L.WindowDescription = 'Configure automatic actions, item filters, lists and tags.|n|cff808080Type |cffa0ff00/scrap|r to open.|r'

L.WelcomeSettingsTitle = 'Welcome to Scrap2'
L.WelcomeSettingsSubtitle = 'What will the addon be doing for you?'
L.WelcomeAtMerchant = 'At the merchant'
L.WelcomeAutoSell = 'Auto Sell'
L.WelcomeAutoSellTip = 'Sell items tagged %s when you visit a merchant.'
L.WelcomeSafeSell = 'Safe Sell'
L.WelcomeSafeSellTip = 'Sell at most 12 stacks tagged %s at a time so they fit in the merchant’s Buyback tab.'
L.WelcomeAutoRepair = 'Auto Repair'
L.WelcomeAutoRepairTip = 'Repair your equipment when you visit a merchant.'
L.WelcomeCleanup = 'Cleanup Prompts'
L.WelcomeCleanupTip = 'When your bags fill up, prompt to delete the cheapest stack tagged %s.'
L.WelcomeAtBank = 'At the bank'
L.WelcomeAutoBank = 'Auto Bank'
L.WelcomeAutoWarbank = 'Auto Warbank'
L.WelcomeAutoGuildBank = 'Auto Guild Bank'
L.WelcomeAutoDepositTip = 'Automatically deposit items tagged %s into %s.'
L.WelcomeCharacterBank = 'your character bank'
L.WelcomeWarbandBank = 'your Warband Bank'
L.WelcomeGuildBank = 'your guild bank'

L.WelcomeWindowTitle = 'The Window'
L.WelcomeWindowSubtitle = 'Manage automation, tags and item filters. The entire addon can be configured from here.'
L.WelcomeTagItem = 'Tag an Item'
L.WelcomeTagItemText = 'Select a tag, then drag an item into the list.'
L.WelcomeChangeOptions = 'Change Options'
L.WelcomeChangeOptionsText = 'Right-click a tag to see the settings for that location.'
L.WelcomeAutomaticTags = 'Set Up Automatic Tagging'
L.WelcomeAutomaticTagsText = 'Open Item Filters to choose which items Scrap2 tags automatically.'
L.WelcomeOpenAnytime = 'Open Anytime'
L.WelcomeOpenAnytimeText = 'Type |cffa0ff00/scrap|r in chat.'

L.WelcomeTaggingTitle = 'Convenient Ways to Tag'
L.WelcomeTaggingSubtitle = 'I highly recommend trying a shortcut or dragging items onto a Scrap2 button.'
L.WelcomeTryKeybinding = 'Try a Keybinding!'
L.WelcomeTryKeybindingText = 'Set a shortcut below. Then you can hover over any item and press it to open the Tag Picker or apply a specific tag directly.'
L.WelcomeDropItem = 'Drop any Item on a Button'
L.WelcomeDropItemText = 'Drag an item from your bags onto Sell Junk to tag it %s, or onto your character bank’s deposit button to tag it %s.'
