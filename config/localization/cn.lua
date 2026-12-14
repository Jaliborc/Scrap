--[[
	Simplified Chinese Localization
--]]

local L = LibStub('AceLocale-3.0'):NewLocale('Scrap2_Config', 'zhCN')
if not L then return end

L.About = '作者：João L. Cardoso|n版本 |cffffffff%s|r | 自 2007 年起帮你整理背包'
L.AskQuestions = '提出问题，分享想法'
L.AutoBank = '自动存入银行'
L.AutoDepositTip = '自动将带有 %s 标签的物品存入对应的银行。'
L.AutoGuildBank = '自动存入公会银行'
L.AutomaticTagging = '设置自动标签'
L.AutomaticTaggingText = '打开物品筛选，选择 Scrap2 要自动标记的物品。'
L.AutomationQuestion = '你希望插件帮你做什么？'
L.AutoRepairTip = '拜访商人时修理你的装备。'
L.AutoSellTip = '拜访商人时出售带有 %s 标签的物品。'
L.AutoWarbank = '自动存入战团银行'
L.Bank = '在银行'
L.ChangeOptions = '更改选项'
L.ChangeOptionsText = '右键点击标签，查看对应地点的设置。'
L.DropItem = '将任意物品拖到按钮上'
L.DropItemText = '从背包中将物品拖到出售垃圾按钮上，即可添加 %s 标签；拖到角色银行的存入按钮上，即可添加 %s 标签。'
L.ExternalLinks = '外部链接'
L.FAQ = '常见问题'
L.FAQs = {
	'如何打开 Scrap2 窗口？',
	'在聊天框输入 |cffa0ff00/scrap|r、设置快捷键，或点击上方的|cnPASSIVE_SPELL_FONT_COLOR:窗口|r。'
		.. (AddonCompartmentFrame and ' 你也可以在小地图旁的|cnPASSIVE_SPELL_FONT_COLOR:插件列表|r中选择 Scrap2。' or ''),
	'如何手动给物品添加标签？',
	'你可以使用以下三种方法。|n'
		.. '• 在 Scrap2 窗口中选择一个标签，再将物品拖入列表。|n'
		.. '• 打开上方的|cnPASSIVE_SPELL_FONT_COLOR:按键设置|r，为标签选择菜单或指定标签设置快捷键。将鼠标悬停在物品上并按下快捷键。|n'
		.. '• 把物品拖到商人的|cnPASSIVE_SPELL_FONT_COLOR:出售垃圾|r按钮或银行的|cnPASSIVE_SPELL_FONT_COLOR:存入物品|r按钮上，即可添加对应标签。',
	'如何更改 Scrap2 自动标记的物品？',
	'打开 Scrap2 窗口右上角的|cnPASSIVE_SPELL_FONT_COLOR:物品筛选|r。为每个类别选择标签，并使用滑块调整低等级物品的判定标准。',
	'为什么 Scrap2 只卖了 12 组物品？',
	'|cnPASSIVE_SPELL_FONT_COLOR:安全出售|r将每次出售限制为 12 组，以便全部回购。再次点击|cnPASSIVE_SPELL_FONT_COLOR:出售垃圾|r即可出售下一批。|n|n要一次卖掉所有符合条件的物品，请在 Scrap2 窗口中右键点击|cnPASSIVE_SPELL_FONT_COLOR:商人|r标签并关闭|cnPASSIVE_SPELL_FONT_COLOR:安全出售|r。',
	'如何在 Bagnon 或 Bagnonium 中显示标签？',
	'安装 |cnPASSIVE_SPELL_FONT_COLOR:Bagnon - Scrap Support|r。它可以在这两款插件中显示标签，还提供其他功能。'
}
L.JoinDiscord = '加入 Discord 服务器'
L.KeybindingsDescription = '设置标记或销毁物品的快捷键。'
L.Merchant = '在商人处'
L.Monthly = '每月'
L.OneTime = '一次性'
L.OpenAnytime = '随时打开'
L.OpenAnytimeText = '在聊天框中输入 |cffa0ff00/scrap|r。'
L.Patrons = '赞助者'
L.QuickTagging = '便捷的物品标记方式'
L.QuickTaggingSubtitle = '我强烈建议试试快捷键，或将物品拖到 Scrap2 的按钮上。'
L.TagItem = '为物品添加标签'
L.TagItemText = '选择一个标签，再将物品拖入列表。'
L.ThankPatrons = '我独自开发 Scrap2。感谢所有支持我、让开发得以继续的人。'
L.TryKeybinding = '试试快捷键！'
L.TryKeybindingText = '在下方设置快捷键。然后将鼠标悬停在任意物品上并按下快捷键，即可打开标签选择菜单或直接应用指定标签。'
L.WelcomeScrap2 = '欢迎使用 Scrap2'
L.WelcomeScreen = '欢迎界面'
L.WelcomeScreenDescription = '了解基本用法，或更改主要设置。'
L.Window = '窗口'
L.WindowDescription = '管理标签、列表、筛选条件和自动操作。 |cffa0ff00/scrap|r'
L.WindowSubtitle = '管理自动操作、标签和物品筛选条件。你可以在此配置整个插件。'
L.WindowTitle = 'Scrap2 窗口'
