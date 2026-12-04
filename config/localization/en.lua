--[[
	English Localization (default)
--]]

local L = LibStub('AceLocale-3.0'):NewLocale('Scrap2_Config', 'enUS', true)

L.About = 'By João L. Cardoso|nVersion |cffffffff%s|r | Cleaning bags since |cffffffff2007|r'
L.AskQuestions = 'Ask questions and share ideas'
L.OneTime = 'One-Time'
L.ExternalLinks = 'External Links'
L.FAQ = 'Frequently Asked Questions'
L.JoinDiscord = 'Join the Discord'
L.KeybindingsDescription = 'Set shortcuts for tagging or destroying items.'
L.Patrons = 'Patrons'
L.Monthly = 'Monthly'
L.ThankPatrons = 'I develop Scrap on my own. Thank you to everyone whose support helps me be able to do it.'
L.WelcomeDescription = 'Learn how Scrap works and change basic settings.'
L.WelcomeScreen = 'Welcome Screen'
L.Window = 'Window'
L.WindowDescription = 'Configure automatic actions, item filters, lists and tags.|n|cff808080Type |cffa0ff00/scrap|r to open.|r'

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
	'Fo to the Scrap window and open |cnPASSIVE_SPELL_FONT_COLOR:Item Filters|r on the top-right. You can choose a tag for each item category you want to filter. Sliders also allow you to adjust what counts as low-level items.',
	'Why did Scrap not sell all my junk stacks?',
	'|cnPASSIVE_SPELL_FONT_COLOR:Safe Sell|r limits each sale to 12 stacks so the latest batch fits in the merchant\'s |cnPASSIVE_SPELL_FONT_COLOR:Buyback|r tab. Click |cnPASSIVE_SPELL_FONT_COLOR:Sell Junk|r again for the next batch. To sell all eligible stacks in one go, right-click the |cnPASSIVE_SPELL_FONT_COLOR:Junk|r tag in the Scrap window and turn off |cnPASSIVE_SPELL_FONT_COLOR:Safe Sell|r.',
	'The Scrap tags are not showing correctly in Bagnon/Bagnonium.',
	'Install |cnPASSIVE_SPELL_FONT_COLOR:Bagnon - Scrap Support|r to show Scrap tags in BagBrother-based frames.'
}
