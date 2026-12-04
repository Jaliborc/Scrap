local L = LibStub('AceLocale-3.0'):NewLocale('Scrap2_Config', 'zhTW')
if not L then return end

L.About = '作者：João L. Cardoso|n版本 |cffffffff%s|r。自 |cffffffff2007|r 年起幫你整理背包。'
L.AskQuestions = '提出問題，分享點子'
L.Donations = '捐款'
L.ExternalLinks = '外部連結'
L.FAQ = '常見問題'
L.JoinDiscord = '加入 Discord 伺服器'
L.KeybindingsDescription = '設定標記或摧毀物品的快捷鍵。'
L.Patrons = '贊助者'
L.Pledges = '定期贊助'
L.ThankPatrons = 'Scrap 由我獨立開發。感謝每一位支持者，讓我能繼續開發。'
L.WelcomeDescription = '了解 Scrap 的使用方式並變更基本設定。'
L.WelcomeScreen = '歡迎畫面'
L.Window = '視窗'
L.WindowDescription = '設定自動操作、物品篩選條件、清單與標籤。|n|cff808080輸入 |cffa0ff00/scrap|r 開啟視窗。|r'

L.FAQs = {
	'如何防止 Scrap 出售某件物品？',
	'開啟 Scrap 視窗，選取「無」，再將物品拖曳到清單中。手動選擇優先於自動篩選。',
	'如何變更 Scrap 自動標記的物品？',
	'在 Scrap 視窗中開啟「物品篩選」，為各類物品選擇標籤，或調整裝備和消耗品的等級門檻。',
	'為什麼 Scrap 只賣了 12 疊物品？',
	'「安全出售」將每次出售限制為 12 疊。再次點擊「出售垃圾」即可出售下一批。在 Scrap 視窗中以滑鼠右鍵點擊「垃圾」標籤，即可變更「安全出售」設定。',
}
