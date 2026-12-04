local L = LibStub('AceLocale-3.0'):NewLocale('Scrap2_Config', 'zhTW')
if not L then return end

L.About = '作者：João L. Cardoso|n版本 |cffffffff%s|r | 自 |cffffffff2007|r 年起幫你整理背包'
L.AskQuestions = '提出問題，分享點子'
L.ExternalLinks = '外部連結'
L.FAQ = '常見問題'
L.JoinDiscord = '加入 Discord 伺服器'
L.KeybindingsDescription = '設定標記或摧毀物品的快捷鍵。'
L.Monthly = '每月'
L.OneTime = '單次'
L.Patrons = '贊助者'
L.ThankPatrons = 'Scrap 由我獨立開發。感謝每一位支持者，讓我能繼續開發。'
L.WelcomeDescription = '了解 Scrap 的使用方式並變更基本設定。'
L.WelcomeScreen = '歡迎畫面'
L.Window = '視窗'
L.WindowDescription = '設定自動操作、物品篩選條件、清單與標籤。|n|cff808080輸入 |cffa0ff00/scrap|r 開啟視窗。|r'

L.FAQs = {
	'如何開啟 Scrap 視窗？',
	'在聊天欄輸入 |cnPASSIVE_SPELL_FONT_COLOR:/scrap|r，或點擊上方按鈕。'
		.. (AddonCompartmentFrame and ' 你也可以開啟小地圖旁的|cnPASSIVE_SPELL_FONT_COLOR:插件選單|r，然後選取 Scrap。' or ''),
	'如何手動標記物品？',
	'有三種方式可以標記物品：|n'
		.. '• 在 Scrap 視窗中選取標籤，然後將物品拖曳到視窗中。|n'
		.. '• 在|cnPASSIVE_SPELL_FONT_COLOR:遊戲設定 -> 按鍵設定|r中設定快捷鍵，用來開啟標籤選單或直接套用特定標籤。將游標移到物品上並按下快捷鍵。如果選單開啟，請選取標籤。|n'
		.. '• 將物品拖曳到對應標籤的按鈕上，例如商人介面的|cnPASSIVE_SPELL_FONT_COLOR:出售垃圾|r或銀行介面的|cnPASSIVE_SPELL_FONT_COLOR:存入物品|r。',
	'如何變更 Scrap 自動標記的物品？',
	'在 Scrap 視窗右上角開啟|cnPASSIVE_SPELL_FONT_COLOR:物品篩選|r，為想要篩選的各類物品選取標籤。使用滑桿可調整低等級物品的判定標準。',
	'為什麼 Scrap 沒有賣完所有垃圾物品？',
	'|cnPASSIVE_SPELL_FONT_COLOR:安全出售|r將每次出售限制為 12 疊，確保最後一批物品能放進商人的|cnPASSIVE_SPELL_FONT_COLOR:買回|r頁籤。再次點擊|cnPASSIVE_SPELL_FONT_COLOR:出售垃圾|r即可出售下一批。如果要一次賣出所有符合條件的物品，請在 Scrap 視窗中以滑鼠右鍵點擊|cnPASSIVE_SPELL_FONT_COLOR:垃圾|r標籤並關閉|cnPASSIVE_SPELL_FONT_COLOR:安全出售|r。',
	'Scrap 標籤在 Bagnon/Bagnonium 中顯示不正常。',
	'安裝 |cnPASSIVE_SPELL_FONT_COLOR:Bagnon - Scrap Support|r 即可在使用 BagBrother 的視窗中顯示 Scrap 標籤。'
}
