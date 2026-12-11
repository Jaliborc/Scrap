local L = LibStub('AceLocale-3.0'):NewLocale('Scrap2_Config', 'zhCN')
if not L then return end

L.About = '作者：João L. Cardoso|n版本 |cffffffff%s|r | 自 2007 年起帮你整理背包'
L.AskQuestions = '提出问题，分享想法'
L.ExternalLinks = '外部链接'
L.FAQ = '常见问题'

L.FAQs = {
	'如何打开 Scrap 窗口？',
	'在聊天框中输入 |cnPASSIVE_SPELL_FONT_COLOR:/scrap|r，或点击上方按钮。'
		.. (AddonCompartmentFrame and ' 你也可以打开小地图旁的|cnPASSIVE_SPELL_FONT_COLOR:插件菜单|r，然后选择 Scrap。' or ''),
	'如何手动给物品加标签？',
	'有三种方法可以给物品加标签：|n'
		.. '• 在 Scrap 窗口中选择一个标签，然后将物品拖入窗口。|n'
		.. '• 在|cnPASSIVE_SPELL_FONT_COLOR:游戏设置 -> 按键绑定|r中设置快捷键，用来打开标签选择菜单或直接指定某个标签。将鼠标悬停在物品上并按下快捷键。如果菜单打开，请选择一个标签。|n'
		.. '• 将物品拖到对应标签的按钮上，例如商人界面的|cnPASSIVE_SPELL_FONT_COLOR:出售垃圾|r或银行界面的|cnPASSIVE_SPELL_FONT_COLOR:存入物品|r。',
	'如何更改 Scrap 自动标记的物品？',
	'在 Scrap 窗口右上角打开|cnPASSIVE_SPELL_FONT_COLOR:物品筛选|r，为想要筛选的每类物品选择标签。拖动滑块可调整低等级物品的判定标准。',
	'为什么 Scrap 没有卖完我的垃圾物品？',
	'|cnPASSIVE_SPELL_FONT_COLOR:安全出售|r将每次出售限制为 12 组，确保最后一批物品能放进商人的|cnPASSIVE_SPELL_FONT_COLOR:回购|r标签页。再次点击|cnPASSIVE_SPELL_FONT_COLOR:出售垃圾|r即可出售下一批。如果想一次卖完所有符合条件的物品，请在 Scrap 窗口中右键点击|cnPASSIVE_SPELL_FONT_COLOR:商人|r标签并关闭|cnPASSIVE_SPELL_FONT_COLOR:安全出售|r。',
	'Scrap 标签在 Bagnon/Bagnonium 中显示不正常。',
	'安装 |cnPASSIVE_SPELL_FONT_COLOR:Bagnon - Scrap Support|r 即可在基于 BagBrother 的窗口中显示 Scrap 标签。'
}

L.JoinDiscord = '加入 Discord 服务器'
L.KeybindingsDescription = '设置标记或销毁物品的快捷键。'
L.Monthly = '每月'
L.OneTime = '一次性'
L.Patrons = '赞助者'
L.ThankPatrons = 'Scrap 由我独立开发。感谢每一位支持者，让我能继续开发。'
L.WelcomeDescription = '了解 Scrap 的使用方法并更改基本设置。'
L.WelcomeScreen = '欢迎界面'
L.Window = '窗口'
L.WindowDescription = '配置自动操作、物品筛选条件、列表和标签。|n|cff808080输入 |cffa0ff00/scrap|r 打开窗口。|r'

L.WelcomeSettingsTitle = '欢迎使用 Scrap2'
L.WelcomeSettingsSubtitle = '你希望插件帮你做什么？'
L.WelcomeAtMerchant = '在商人处'
L.WelcomeAutoSell = '自动出售'
L.WelcomeAutoSellTip = '拜访商人时出售带有 %s 标签的物品。'
L.WelcomeSafeSell = '安全出售'
L.WelcomeSafeSellTip = '每次最多出售 12 组带有 %s 标签的物品，以便它们都能放进商人的回购标签页。'
L.WelcomeAutoRepair = '自动修理'
L.WelcomeAutoRepairTip = '拜访商人时修理你的装备。'
L.WelcomeCleanup = '背包清理提示'
L.WelcomeCleanupTip = '背包满时，询问是否删除带有 %s 标签且价值最低的一组物品。'
L.WelcomeAtBank = '在银行'
L.WelcomeAutoBank = '自动存入银行'
L.WelcomeAutoWarbank = '自动存入战团银行'
L.WelcomeAutoGuildBank = '自动存入公会银行'
L.WelcomeAutoDepositTip = '自动将带有 %s 标签的物品存入%s。'
L.WelcomeCharacterBank = '你的角色银行'
L.WelcomeWarbandBank = '你的战团银行'
L.WelcomeGuildBank = '你的公会银行'

L.WelcomeWindowTitle = 'Scrap2 窗口'
L.WelcomeWindowSubtitle = '管理自动操作、标签和物品筛选条件。你可以在此配置整个插件。'
L.WelcomeTagItem = '为物品添加标签'
L.WelcomeTagItemText = '选择一个标签，再将物品拖入列表。'
L.WelcomeChangeOptions = '更改选项'
L.WelcomeChangeOptionsText = '右键点击标签，查看对应地点的设置。'
L.WelcomeAutomaticTags = '设置自动标签'
L.WelcomeAutomaticTagsText = '打开物品筛选，选择 Scrap2 要自动标记的物品。'
L.WelcomeOpenAnytime = '随时打开'
L.WelcomeOpenAnytimeText = '在聊天框中输入 |cffa0ff00/scrap|r。'

L.WelcomeTaggingTitle = '快速标记物品'
L.WelcomeTaggingSubtitle = '试试使用快捷键，或将物品拖到 Scrap2 按钮上。'
L.WelcomeTryKeybinding = '试用快捷键'
L.WelcomeTryKeybindingText = '在下方设置快捷键。将鼠标悬停在物品上并按下快捷键，即可打开标签选择菜单或直接应用指定标签。'
L.WelcomeDropItem = '将物品拖到按钮上'
L.WelcomeDropItemText = '从背包中将物品拖到出售垃圾按钮上，即可添加 %s 标签；拖到角色银行的存入按钮上，即可添加 %s 标签。'
