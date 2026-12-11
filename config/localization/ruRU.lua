local L = LibStub('AceLocale-3.0'):NewLocale('Scrap2_Config', 'ruRU')
if not L then return end

L.About = 'Автор: João L. Cardoso|nВерсия |cffffffff%s|r | Навожу порядок в сумках с 2007 года'
L.AskQuestions = 'Задавайте вопросы и делитесь идеями'
L.ExternalLinks = 'Внешние ссылки'
L.FAQ = 'Часто задаваемые вопросы'

L.FAQs = {
	'Как открыть окно Scrap?',
	'Введите |cnPASSIVE_SPELL_FONT_COLOR:/scrap|r в чате или нажмите кнопку выше.'
		.. (AddonCompartmentFrame and ' Можно также открыть |cnPASSIVE_SPELL_FONT_COLOR:меню аддонов|r рядом с мини-картой и выбрать Scrap.' or ''),
	'Как пометить предмет вручную?',
	'Есть три способа пометить предмет:|n'
		.. '• Выберите метку в окне Scrap и перетащите предмет в это окно.|n'
		.. '• В разделе |cnPASSIVE_SPELL_FONT_COLOR:Настройки игры -> Назначение клавиш|r задайте сочетание клавиш для открытия меню меток или назначения определённой метки. Наведите указатель на предмет и нажмите сочетание. Если откроется меню, выберите метку.|n'
		.. '• Перетащите предмет на кнопку, соответствующую метке, например |cnPASSIVE_SPELL_FONT_COLOR:Продать хлам|r у торговца или |cnPASSIVE_SPELL_FONT_COLOR:Внести предметы|r в банке.',
	'Как изменить список предметов, которые Scrap помечает автоматически?',
	'Откройте |cnPASSIVE_SPELL_FONT_COLOR:Фильтры предметов|r в правом верхнем углу окна Scrap. Выберите метку для каждой категории, которую хотите отфильтровать. Ползунки позволяют настроить, какие предметы считаются низкоуровневыми.',
	'Почему Scrap не продал все стопки хлама?',
	'|cnPASSIVE_SPELL_FONT_COLOR:Безопасная продажа|r ограничивает каждую продажу 12 стопками, чтобы последняя партия помещалась на вкладке |cnPASSIVE_SPELL_FONT_COLOR:Обратный выкуп|r у торговца. Нажмите |cnPASSIVE_SPELL_FONT_COLOR:Продать хлам|r ещё раз, чтобы продать следующую партию. Чтобы продать все подходящие стопки за один раз, щёлкните правой кнопкой мыши по метке |cnPASSIVE_SPELL_FONT_COLOR:Торговец|r в окне Scrap и отключите |cnPASSIVE_SPELL_FONT_COLOR:Безопасную продажу|r.',
	'Метки Scrap неправильно отображаются в Bagnon/Bagnonium.',
	'Установите |cnPASSIVE_SPELL_FONT_COLOR:Bagnon - Scrap Support|r, чтобы метки Scrap отображались в окнах на базе BagBrother.'
}

L.JoinDiscord = 'Присоединяйтесь к серверу Discord'
L.KeybindingsDescription = 'Настройте сочетания клавиш для пометки или уничтожения предметов.'
L.Monthly = 'Ежемесячно'
L.OneTime = 'Разово'
L.Patrons = 'Спонсоры'
L.ThankPatrons = 'Я разрабатываю Scrap самостоятельно. Спасибо всем, чья поддержка позволяет мне продолжать работу.'
L.WelcomeDescription = 'Узнайте, как работает Scrap, и измените основные настройки.'
L.WelcomeScreen = 'Экран приветствия'
L.Window = 'Окно'
L.WindowDescription = 'Настройте автоматические действия, фильтры предметов, списки и метки.|n|cff808080Чтобы открыть окно, введите |cffa0ff00/scrap|r.|r'

L.WelcomeSettingsTitle = 'Добро пожаловать в Scrap2'
L.WelcomeSettingsSubtitle = 'Что поручить аддону?'
L.WelcomeAtMerchant = 'У торговца'
L.WelcomeAutoSell = 'Автопродажа'
L.WelcomeAutoSellTip = 'Продаёт предметы с меткой %s при посещении торговца.'
L.WelcomeSafeSell = 'Безопасная продажа'
L.WelcomeSafeSellTip = 'Продаёт не более 12 стопок с меткой %s за раз, чтобы они поместились во вкладке «Выкуп» у торговца.'
L.WelcomeAutoRepair = 'Авторемонт'
L.WelcomeAutoRepairTip = 'Ремонтирует экипировку при посещении торговца.'
L.WelcomeCleanup = 'Предложения очистки'
L.WelcomeCleanupTip = 'Когда сумки заполнятся, предлагает удалить самую дешёвую стопку с меткой %s.'
L.WelcomeAtBank = 'В банке'
L.WelcomeAutoBank = 'Автовклад в банк'
L.WelcomeAutoWarbank = 'Автовклад в банк отряда'
L.WelcomeAutoGuildBank = 'Автовклад в банк гильдии'
L.WelcomeAutoDepositTip = 'Автоматически помещает предметы с меткой %s в %s.'
L.WelcomeCharacterBank = 'банк вашего персонажа'
L.WelcomeWarbandBank = 'банк вашего отряда'
L.WelcomeGuildBank = 'банк вашей гильдии'

L.WelcomeWindowTitle = 'Окно Scrap2'
L.WelcomeWindowSubtitle = 'Здесь можно настроить весь аддон, включая автоматические действия, метки и фильтры предметов.'
L.WelcomeTagItem = 'Пометить предмет'
L.WelcomeTagItemText = 'Выберите метку и перетащите предмет в список.'
L.WelcomeChangeOptions = 'Изменить параметры'
L.WelcomeChangeOptionsText = 'Щёлкните метку правой кнопкой мыши, чтобы открыть настройки для этого места.'
L.WelcomeAutomaticTags = 'Автоматические метки'
L.WelcomeAutomaticTagsText = 'Откройте «Фильтры предметов» и выберите, какие предметы Scrap2 будет помечать автоматически.'
L.WelcomeOpenAnytime = 'Открыть в любой момент'
L.WelcomeOpenAnytimeText = 'Введите |cffa0ff00/scrap|r в чате.'

L.WelcomeTaggingTitle = 'Как быстро помечать предметы'
L.WelcomeTaggingSubtitle = 'Попробуйте назначить клавишу или перетащить предмет на кнопку Scrap2.'
L.WelcomeTryKeybinding = 'Попробуйте назначить клавишу'
L.WelcomeTryKeybindingText = 'Назначьте клавишу ниже. Наведите указатель на предмет и нажмите её, чтобы открыть меню меток или сразу применить определённую метку.'
L.WelcomeDropItem = 'Перетащите предмет на кнопку'
L.WelcomeDropItemText = 'Перетащите предмет из сумки на кнопку «Продать хлам» для метки %s или на кнопку внесения предметов в банк персонажа для метки %s.'
