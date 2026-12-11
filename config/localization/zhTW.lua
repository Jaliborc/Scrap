local L = LibStub('AceLocale-3.0'):NewLocale('Scrap2_Config', 'zhTW')
if not L then return end

L.About = '作者：João L. Cardoso|n版本 |cffffffff%s|r | 自 2007 年起幫你整理背包'
L.AskQuestions = '提出問題，分享點子'
L.ExternalLinks = '外部連結'
L.FAQ = '常見問題'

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
	'|cnPASSIVE_SPELL_FONT_COLOR:安全出售|r將每次出售限制為 12 疊，確保最後一批物品能放進商人的|cnPASSIVE_SPELL_FONT_COLOR:買回|r頁籤。再次點擊|cnPASSIVE_SPELL_FONT_COLOR:出售垃圾|r即可出售下一批。如果要一次賣出所有符合條件的物品，請在 Scrap 視窗中以滑鼠右鍵點擊|cnPASSIVE_SPELL_FONT_COLOR:商人|r標籤並關閉|cnPASSIVE_SPELL_FONT_COLOR:安全出售|r。',
	'Scrap 標籤在 Bagnon/Bagnonium 中顯示不正常。',
	'安裝 |cnPASSIVE_SPELL_FONT_COLOR:Bagnon - Scrap Support|r 即可在使用 BagBrother 的視窗中顯示 Scrap 標籤。'
}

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

L.WelcomeSettingsTitle = '歡迎使用 Scrap2'
L.WelcomeSettingsSubtitle = '你希望插件幫你做什麼？'
L.WelcomeAtMerchant = '在商人處'
L.WelcomeAutoSell = '自動出售'
L.WelcomeAutoSellTip = '拜訪商人時出售帶有 %s 標籤的物品。'
L.WelcomeSafeSell = '安全出售'
L.WelcomeSafeSellTip = '每次最多出售 12 疊帶有 %s 標籤的物品，讓它們都能放進商人的買回頁籤。'
L.WelcomeAutoRepair = '自動修理'
L.WelcomeAutoRepairTip = '拜訪商人時修理你的裝備。'
L.WelcomeCleanup = '背包清理提示'
L.WelcomeCleanupTip = '背包滿時，詢問是否刪除帶有 %s 標籤且價值最低的一疊物品。'
L.WelcomeAtBank = '在銀行'
L.WelcomeAutoBank = '自動存入銀行'
L.WelcomeAutoWarbank = '自動存入戰隊銀行'
L.WelcomeAutoGuildBank = '自動存入公會銀行'
L.WelcomeAutoDepositTip = '自動將帶有 %s 標籤的物品存入%s。'
L.WelcomeCharacterBank = '你的角色銀行'
L.WelcomeWarbandBank = '你的戰隊銀行'
L.WelcomeGuildBank = '你的公會銀行'

L.WelcomeWindowTitle = 'Scrap2 視窗'
L.WelcomeWindowSubtitle = '管理自動操作、標籤和物品篩選條件。你可以在這裡設定整個插件。'
L.WelcomeTagItem = '為物品加上標籤'
L.WelcomeTagItemText = '選擇一個標籤，再將物品拖入清單。'
L.WelcomeChangeOptions = '變更選項'
L.WelcomeChangeOptionsText = '以滑鼠右鍵點擊標籤，即可查看該地點的設定。'
L.WelcomeAutomaticTags = '設定自動標籤'
L.WelcomeAutomaticTagsText = '開啟物品篩選，選擇 Scrap2 要自動標記的物品。'
L.WelcomeOpenAnytime = '隨時開啟'
L.WelcomeOpenAnytimeText = '在聊天視窗中輸入 |cffa0ff00/scrap|r。'

L.WelcomeTaggingTitle = '快速標記物品'
L.WelcomeTaggingSubtitle = '試試使用快捷鍵，或把物品拖到 Scrap2 按鈕上。'
L.WelcomeTryKeybinding = '試用快捷鍵'
L.WelcomeTryKeybindingText = '在下方設定快捷鍵。將滑鼠移到物品上並按下快捷鍵，即可開啟標籤選單或直接套用指定標籤。'
L.WelcomeDropItem = '將物品拖到按鈕上'
L.WelcomeDropItemText = '從背包中將物品拖到出售垃圾按鈕上，即可加上 %s 標籤；拖到角色銀行的存入按鈕上，即可加上 %s 標籤。'
