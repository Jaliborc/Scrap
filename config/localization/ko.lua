--[[
	Korean Localization
--]]

local L = LibStub('AceLocale-3.0'):NewLocale('Scrap2_Config', 'koKR')
if not L then return end

L.About = '제작: João L. Cardoso|n버전 |cffffffff%s|r | 2007년부터 가방을 정리해 왔습니다'
L.AskQuestions = '질문하고 아이디어를 나눠 보세요'
L.AutoBank = '자동 보관'
L.AutoDepositTip = '%s 태그가 지정된 아이템을 해당 은행에 자동으로 보관합니다.'
L.AutoGuildBank = '길드 은행 자동 보관'
L.AutomaticTagging = '자동 태그 설정'
L.AutomaticTaggingText = '아이템 필터를 열어 Scrap2가 자동으로 태그를 지정할 아이템을 선택하세요.'
L.AutomationQuestion = '애드온이 어떤 작업을 대신 해 드릴까요?'
L.AutoRepairTip = '상인에게 가면 장비를 수리합니다.'
L.AutoSellTip = '상인에게 가면 %s 태그가 지정된 아이템을 판매합니다.'
L.AutoWarbank = '전투부대 자동 보관'
L.Bank = '은행에서'
L.ChangeOptions = '옵션 변경'
L.ChangeOptionsText = '태그를 마우스 오른쪽 버튼으로 클릭하면 해당 장소의 설정을 볼 수 있습니다.'
L.DropItem = '아무 아이템이나 버튼에 놓기'
L.DropItemText = '가방에서 아이템을 잡동사니 판매 버튼으로 끌어다 놓으면 %s 태그가, 캐릭터 은행의 보관 버튼으로 끌어다 놓으면 %s 태그가 지정됩니다.'
L.ExternalLinks = '외부 링크'
L.FAQ = '자주 묻는 질문'
L.FAQs = {
	'Scrap2 창은 어떻게 열나요?',
	'채팅에 |cffa0ff00/scrap|r를 입력하거나 단축키를 설정하거나 위의 |cnPASSIVE_SPELL_FONT_COLOR:창|r을 클릭하세요.'
		.. (AddonCompartmentFrame and ' 미니맵 옆의 |cnPASSIVE_SPELL_FONT_COLOR:애드온 모음집|r에서 Scrap2를 선택할 수도 있습니다.' or ''),
	'아이템에 직접 태그를 지정하려면 어떻게 하나요?',
	'다음 세 가지 방법 중 하나를 사용하세요.|n'
		.. '• Scrap2 창에서 태그를 선택한 뒤 아이템을 목록으로 끌어다 놓으세요.|n'
		.. '• 위의 |cnPASSIVE_SPELL_FONT_COLOR:단축키 설정|r을 열어 태그 선택기나 특정 태그에 단축키를 지정하세요. 아이템에 마우스를 올리고 단축키를 누르세요.|n'
		.. '• 아이템을 상인의 |cnPASSIVE_SPELL_FONT_COLOR:잡동사니 판매|r 또는 은행의 |cnPASSIVE_SPELL_FONT_COLOR:아이템 보관|r 버튼에 끌어다 놓으면 해당 태그가 지정됩니다.',
	'Scrap2가 자동으로 태그를 지정할 아이템은 어떻게 바꾸나요?',
	'Scrap2 창 오른쪽 위의 |cnPASSIVE_SPELL_FONT_COLOR:아이템 필터|r를 여세요. 각 범주의 태그를 선택하고 슬라이더로 저레벨 아이템의 기준을 조정하세요.',
	'Scrap2가 왜 12묶음만 판매했나요?',
	'|cnPASSIVE_SPELL_FONT_COLOR:안전 판매|r는 판매한 물건을 모두 되살 수 있도록 한 번에 12묶음까지만 판매합니다. 다음 묶음을 판매하려면 |cnPASSIVE_SPELL_FONT_COLOR:잡동사니 판매|r를 다시 클릭하세요.|n|n판매 대상 묶음을 한꺼번에 판매하려면 Scrap2 창의 |cnPASSIVE_SPELL_FONT_COLOR:상인|r 태그를 우클릭하고 |cnPASSIVE_SPELL_FONT_COLOR:안전 판매|r를 끄세요.',
	'Bagnon이나 Bagnonium에서 태그를 보려면 어떻게 하나요?',
	'|cnPASSIVE_SPELL_FONT_COLOR:Bagnon - Scrap Support|r를 설치하세요. 두 애드온에서 태그를 표시하는 기능을 비롯해 여러 기능을 제공합니다.'
}
L.JoinDiscord = 'Discord 서버 참여'
L.KeybindingsDescription = '아이템에 태그를 지정하거나 아이템을 파괴하는 단축키를 설정합니다.'
L.Merchant = '상인에게서'
L.Monthly = '매월'
L.OneTime = '일회성'
L.OpenAnytime = '언제든지 열기'
L.OpenAnytimeText = '채팅창에 |cffa0ff00/scrap|r을 입력하세요.'
L.Patrons = '후원자'
L.QuickTagging = '간편하게 태그 지정'
L.QuickTaggingSubtitle = '단축키를 써 보거나 아이템을 Scrap2 버튼으로 끌어다 놓는 것을 적극 추천합니다.'
L.TagItem = '아이템에 태그 지정'
L.TagItemText = '태그를 선택한 다음 아이템을 목록으로 끌어다 놓으세요.'
L.ThankPatrons = 'Scrap2는 혼자 개발하고 있습니다. 개발을 이어갈 수 있도록 도와주신 모든 분께 감사드립니다.'
L.TryKeybinding = '단축키를 사용해 보세요!'
L.TryKeybindingText = '아래에서 단축키를 설정하세요. 그런 다음 아무 아이템에나 마우스를 올리고 단축키를 누르면 태그 선택기를 열거나 특정 태그를 바로 지정할 수 있습니다.'
L.WelcomeScrap2 = 'Scrap2에 오신 것을 환영합니다'
L.WelcomeScreen = '시작 화면'
L.WelcomeScreenDescription = '기본 사용법을 익히거나 주요 설정을 변경하세요.'
L.Window = '창'
L.WindowDescription = '태그, 목록, 필터 및 자동 작업을 관리하세요. |cffa0ff00/scrap|r'
L.WindowSubtitle = '자동 동작, 태그, 아이템 필터를 관리하세요. 이 창에서 애드온의 모든 기능을 설정할 수 있습니다.'
L.WindowTitle = 'Scrap2 창'
