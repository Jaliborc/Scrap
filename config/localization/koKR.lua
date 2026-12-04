local L = LibStub('AceLocale-3.0'):NewLocale('Scrap2_Config', 'koKR')
if not L then return end

L.About = '제작: João L. Cardoso|n버전 |cffffffff%s|r | |cffffffff2007|r년부터 가방을 정리해 왔습니다'
L.AskQuestions = '질문하고 아이디어를 나눠 보세요'
L.ExternalLinks = '외부 링크'
L.FAQ = '자주 묻는 질문'
L.JoinDiscord = 'Discord 서버 참여'
L.KeybindingsDescription = '아이템에 태그를 지정하거나 아이템을 파괴하는 단축키를 설정합니다.'
L.Monthly = '매월'
L.OneTime = '일회성'
L.Patrons = '후원자'
L.ThankPatrons = 'Scrap은 혼자 개발하고 있습니다. 개발을 계속할 수 있도록 후원해 주시는 모든 분께 감사드립니다.'
L.WelcomeDescription = 'Scrap의 작동 방식을 알아보고 기본 설정을 변경합니다.'
L.WelcomeScreen = '시작 화면'
L.Window = '창'
L.WindowDescription = '자동 동작, 아이템 필터, 목록, 태그를 설정합니다.|n|cff808080창을 열려면 |cffa0ff00/scrap|r을 입력하세요.|r'

L.FAQs = {
	'Scrap 창은 어떻게 열 수 있나요?',
	'채팅창에 |cnPASSIVE_SPELL_FONT_COLOR:/scrap|r을 입력하거나 위 버튼을 클릭하세요.'
		.. (AddonCompartmentFrame and ' 미니맵 옆의 |cnPASSIVE_SPELL_FONT_COLOR:애드온 메뉴|r를 열고 Scrap을 선택해도 됩니다.' or ''),
	'아이템에 직접 태그를 지정하려면 어떻게 하나요?',
	'아이템에 태그를 지정하는 방법은 세 가지입니다.|n'
		.. '• Scrap 창에서 태그를 선택한 다음 아이템을 창으로 끌어다 놓으세요.|n'
		.. '• |cnPASSIVE_SPELL_FONT_COLOR:게임 설정 -> 단축키|r에서 태그 선택 메뉴를 열거나 특정 태그를 지정할 단축키를 설정하세요. 아이템에 마우스를 올리고 단축키를 누르세요. 메뉴가 열리면 태그를 선택하세요.|n'
		.. '• 아이템을 상인의 |cnPASSIVE_SPELL_FONT_COLOR:잡동사니 판매|r나 은행의 |cnPASSIVE_SPELL_FONT_COLOR:아이템 보관|r처럼 해당 태그에 연결된 버튼에 끌어다 놓으세요.',
	'Scrap이 자동으로 태그를 지정하는 아이템을 어떻게 변경하나요?',
	'Scrap 창 오른쪽 위의 |cnPASSIVE_SPELL_FONT_COLOR:아이템 필터|r를 여세요. 필터링할 아이템 유형마다 태그를 선택하세요. 슬라이더로 저레벨 아이템의 기준을 조정할 수 있습니다.',
	'Scrap이 왜 잡동사니를 전부 판매하지 않았나요?',
	'|cnPASSIVE_SPELL_FONT_COLOR:안전 판매|r는 마지막에 판매한 아이템이 상인의 |cnPASSIVE_SPELL_FONT_COLOR:재구입|r 탭에 들어가도록 한 번에 12묶음까지만 판매합니다. 다음 묶음을 판매하려면 |cnPASSIVE_SPELL_FONT_COLOR:잡동사니 판매|r를 다시 클릭하세요. 판매 가능한 묶음을 한꺼번에 팔려면 Scrap 창에서 |cnPASSIVE_SPELL_FONT_COLOR:잡동사니|r 태그를 마우스 오른쪽 버튼으로 클릭하고 |cnPASSIVE_SPELL_FONT_COLOR:안전 판매|r를 끄세요.',
	'Bagnon/Bagnonium에서 Scrap 태그가 제대로 표시되지 않습니다.',
	'|cnPASSIVE_SPELL_FONT_COLOR:Bagnon - Scrap Support|r를 설치하면 BagBrother 기반 창에 Scrap 태그가 표시됩니다.'
}
