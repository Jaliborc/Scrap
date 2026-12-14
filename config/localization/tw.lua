--[[
	Traditional Chinese Localization
--]]

local L = LibStub('AceLocale-3.0'):NewLocale('Scrap2_Config', 'zhTW')
if not L then return end

L.About = '作者：João L. Cardoso|n版本 |cffffffff%s|r | 自 2007 年起幫你整理背包'
L.AskQuestions = '提出問題，分享點子'
L.AutoBank = '自動存入銀行'
L.AutoDepositTip = '自動將帶有 %s 標籤的物品存入對應的銀行。'
L.AutoGuildBank = '自動存入公會銀行'
L.AutomaticTagging = '設定自動標籤'
L.AutomaticTaggingText = '開啟物品篩選，選擇 Scrap2 要自動標記的物品。'
L.AutomationQuestion = '你希望插件幫你做什麼？'
L.AutoRepairTip = '拜訪商人時修理你的裝備。'
L.AutoSellTip = '拜訪商人時出售帶有 %s 標籤的物品。'
L.AutoWarbank = '自動存入戰隊銀行'
L.Bank = '在銀行'
L.ChangeOptions = '變更選項'
L.ChangeOptionsText = '以滑鼠右鍵點擊標籤，即可查看該地點的設定。'
L.DropItem = '將任意物品拖曳到按鈕上'
L.DropItemText = '從背包中將物品拖到出售垃圾按鈕上，即可加上 %s 標籤；拖到角色銀行的存入按鈕上，即可加上 %s 標籤。'
L.ExternalLinks = '外部連結'
L.FAQ = '常見問題'
L.FAQs = {
	'如何開啟 Scrap2 視窗？',
	'在聊天框輸入 |cffa0ff00/scrap|r、設定快捷鍵，或點擊上方的|cnPASSIVE_SPELL_FONT_COLOR:視窗|r。'
		.. (AddonCompartmentFrame and ' 你也可以在小地圖旁的|cnPASSIVE_SPELL_FONT_COLOR:插件選單|r中選擇 Scrap2。' or ''),
	'如何手動為物品加上標籤？',
	'你可以使用以下三種方法。|n'
		.. '• 在 Scrap2 視窗中選擇一個標籤，再將物品拖入清單。|n'
		.. '• 開啟上方的|cnPASSIVE_SPELL_FONT_COLOR:按鍵設定|r，為標籤選單或指定標籤設定快捷鍵。將滑鼠移到物品上並按下快捷鍵。|n'
		.. '• 把物品拖到商人的|cnPASSIVE_SPELL_FONT_COLOR:出售垃圾|r按鈕或銀行的|cnPASSIVE_SPELL_FONT_COLOR:存入物品|r按鈕上，即可加上對應標籤。',
	'如何變更 Scrap2 自動標記的物品？',
	'開啟 Scrap2 視窗右上角的|cnPASSIVE_SPELL_FONT_COLOR:物品篩選|r。為每個類別選擇標籤，並使用滑桿調整低等級物品的判定標準。',
	'為什麼 Scrap2 只賣了 12 疊物品？',
	'|cnPASSIVE_SPELL_FONT_COLOR:安全出售|r將每次出售限制為 12 疊，讓你能全部買回。再次點擊|cnPASSIVE_SPELL_FONT_COLOR:出售垃圾|r即可出售下一批。|n|n若要一次賣出所有符合條件的物品，請在 Scrap2 視窗中以滑鼠右鍵點擊|cnPASSIVE_SPELL_FONT_COLOR:商人|r標籤，然後關閉|cnPASSIVE_SPELL_FONT_COLOR:安全出售|r。',
	'如何在 Bagnon 或 Bagnonium 中顯示標籤？',
	'安裝 |cnPASSIVE_SPELL_FONT_COLOR:Bagnon - Scrap Support|r。它能在這兩款插件內顯示標籤，還提供其他功能。'
}
L.JoinDiscord = '加入 Discord 伺服器'
L.KeybindingsDescription = '設定標記或摧毀物品的快捷鍵。'
L.Merchant = '在商人處'
L.Monthly = '每月'
L.OneTime = '單次'
L.OpenAnytime = '隨時開啟'
L.OpenAnytimeText = '在聊天視窗中輸入 |cffa0ff00/scrap|r。'
L.Patrons = '贊助者'
L.QuickTagging = '便利的物品標記方式'
L.QuickTaggingSubtitle = '我強烈建議試用快捷鍵，或把物品拖曳到 Scrap2 的按鈕上。'
L.TagItem = '為物品加上標籤'
L.TagItemText = '選擇一個標籤，再將物品拖入清單。'
L.ThankPatrons = '我獨自開發 Scrap2。感謝所有支持我、讓開發得以繼續的人。'
L.TryKeybinding = '試試快捷鍵！'
L.TryKeybindingText = '在下方設定快捷鍵。接著將滑鼠移到任意物品上並按下快捷鍵，即可開啟標籤選單或直接套用指定標籤。'
L.WelcomeScrap2 = '歡迎使用 Scrap2'
L.WelcomeScreen = '歡迎畫面'
L.WelcomeScreenDescription = '瞭解基本用法，或變更主要設定。'
L.Window = '視窗'
L.WindowDescription = '管理標籤、清單、篩選條件和自動操作。 |cffa0ff00/scrap|r'
L.WindowSubtitle = '管理自動操作、標籤和物品篩選條件。你可以在這裡設定整個插件。'
L.WindowTitle = 'Scrap2 視窗'
