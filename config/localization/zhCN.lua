local L = LibStub('AceLocale-3.0'):NewLocale('Scrap2_Config', 'zhCN')
if not L then return end

L.About = '作者：João L. Cardoso|n版本 |cffffffff%s|r | 自 |cffffffff2007|r 年起帮你整理背包'
L.AskQuestions = '提出问题，分享想法'
L.ExternalLinks = '外部链接'
L.FAQ = '常见问题'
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
	'|cnPASSIVE_SPELL_FONT_COLOR:安全出售|r将每次出售限制为 12 组，确保最后一批物品能放进商人的|cnPASSIVE_SPELL_FONT_COLOR:回购|r标签页。再次点击|cnPASSIVE_SPELL_FONT_COLOR:出售垃圾|r即可出售下一批。如果想一次卖完所有符合条件的物品，请在 Scrap 窗口中右键点击|cnPASSIVE_SPELL_FONT_COLOR:垃圾|r标签并关闭|cnPASSIVE_SPELL_FONT_COLOR:安全出售|r。',
	'Scrap 标签在 Bagnon/Bagnonium 中显示不正常。',
	'安装 |cnPASSIVE_SPELL_FONT_COLOR:Bagnon - Scrap Support|r 即可在基于 BagBrother 的窗口中显示 Scrap 标签。'
}
