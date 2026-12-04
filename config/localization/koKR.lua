local L = LibStub('AceLocale-3.0'):NewLocale('Scrap2_Config', 'koKR')
if not L then return end

L.About = '제작: João L. Cardoso|n버전 |cffffffff%s|r. |cffffffff2007|r년부터 가방을 정리해 왔습니다.'
L.AskQuestions = '질문하고 아이디어를 나눠 보세요'
L.Donations = '기부'
L.ExternalLinks = '외부 링크'
L.FAQ = '자주 묻는 질문'
L.JoinDiscord = 'Discord 서버 참여'
L.KeybindingsDescription = '아이템에 태그를 지정하거나 아이템을 파괴하는 단축키를 설정합니다.'
L.Patrons = '후원자'
L.Pledges = '후원 약정'
L.ThankPatrons = 'Scrap은 혼자 개발하고 있습니다. 개발을 계속할 수 있도록 후원해 주시는 모든 분께 감사드립니다.'
L.WelcomeDescription = 'Scrap의 작동 방식을 알아보고 기본 설정을 변경합니다.'
L.WelcomeScreen = '시작 화면'
L.Window = '창'
L.WindowDescription = '자동 동작, 아이템 필터, 목록, 태그를 설정합니다.|n|cff808080창을 열려면 |cffa0ff00/scrap|r을 입력하세요.|r'

L.FAQs = {
	'Scrap이 특정 아이템을 판매하지 않게 하려면 어떻게 하나요?',
	'Scrap 창을 열고 ‘없음’을 선택한 다음 아이템을 목록으로 끌어다 놓으세요. 직접 지정한 설정이 자동 필터보다 우선합니다.',
	'Scrap이 자동으로 태그를 지정하는 아이템을 어떻게 변경하나요?',
	'Scrap 창에서 ‘아이템 필터’를 여세요. 아이템 유형별로 태그를 선택하거나 장비와 소모품의 레벨 기준을 조정하세요.',
	'Scrap이 왜 아이템을 12묶음만 판매했나요?',
	'안전 판매를 사용하면 한 번에 12묶음까지만 판매합니다. 다음 묶음을 판매하려면 ‘잡동사니 판매’를 다시 클릭하세요. Scrap 창의 ‘잡동사니’ 태그를 마우스 오른쪽 버튼으로 클릭하면 안전 판매 설정을 변경할 수 있습니다.',
}
