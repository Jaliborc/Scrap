local L = LibStub('AceLocale-3.0'):NewLocale('Scrap2_Config', 'zhCN')
if not L then return end

L.About = '作者：João L. Cardoso|n版本 |cffffffff%s|r。自 |cffffffff2007|r 年起帮你整理背包。'
L.AskQuestions = '提出问题，分享想法'
L.Donations = '捐赠'
L.ExternalLinks = '外部链接'
L.FAQ = '常见问题'
L.JoinDiscord = '加入 Discord 服务器'
L.KeybindingsDescription = '设置标记或销毁物品的快捷键。'
L.Patrons = '赞助者'
L.Pledges = '定期赞助'
L.ThankPatrons = 'Scrap 由我独立开发。感谢每一位支持者，让我能继续开发。'
L.WelcomeDescription = '了解 Scrap 的使用方法并更改基本设置。'
L.WelcomeScreen = '欢迎界面'
L.Window = '窗口'
L.WindowDescription = '配置自动操作、物品筛选条件、列表和标签。|n|cff808080输入 |cffa0ff00/scrap|r 打开窗口。|r'

L.FAQs = {
	'如何阻止 Scrap 出售某件物品？',
	'打开 Scrap 窗口，选择“无”，然后将物品拖入列表。手动选择优先于自动筛选。',
	'如何更改 Scrap 自动标记的物品？',
	'在 Scrap 窗口中打开“物品筛选”，为每类物品选择标签，或调整装备和消耗品的等级阈值。',
	'为什么 Scrap 只卖了 12 组物品？',
	'“安全出售”将每次出售限制为 12 组。再次点击“出售垃圾”即可出售下一批。右键点击 Scrap 窗口中的“垃圾”标签可以更改“安全出售”设置。',
}
