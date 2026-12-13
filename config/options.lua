local L = LibStub('AceLocale-3.0'):GetLocale('Scrap2_Config')
local C = LibStub('C_Everywhere')
local Sushi = LibStub('Sushi-3.3')

local PATRONS = {{title='Jenkins',people={'Gnare','Johnny Rabbit','Debora S Ogormanw'}},{title='Ambassador',people={'Julia F','Lolari ','Ptsdthegamer','Peter Hollaubek','Michael Kinasz','Jury ','Bc Spear','Adam Mann','Brian Joaquin','Ole Jonny Søndenå','Airdrigh','Sean Locko','Rackette'}}} -- generated patron list
local LINKS = {
	{title = L.JoinDiscord, text = L.AskQuestions, icon = 'discord', width = 0.46, url = 'https://bit.ly/discord-jaliborc'},
	{title = 'Patreon', text = L.Monthly, icon = 'patreon', width = 0.27, url = 'https://www.patreon.com/jaliborc'},
	{title = 'PayPal', text = L.OneTime, icon = 'paypal', width = 0.27, url = 'https://www.paypal.me/jaliborc'}
}

local function isOurSection(element)
	return element.data and element.data.name == 'Scrap2'
end

local expanded = {}
local panel = Sushi.ScrollingOptions('|Tinterface/addons/scrap2/art/scrap-small:16:16:2:0|t Scrap2'):SetChildren(function(panel)
	panel:Add('Group')
	     :SetKeys {centerX = 1, top = 22, left = 12, right = 12}
	     :SetBackdrop {template = 'Scrap2BackdropTemplate', padding = {top = 2, bottom = 3, right = 2, left = 2}}
	     :SetFlow('HORIZONTAL', 'VERTICAL', 3)
	     :SetChildren(function(group)
			group:Add('Card', L.WelcomeScreen, L.WelcomeScreenDescription, 'Interface/Icons/INV_Misc_Book_07', 'VERTICAL')
			     :SetCall('OnClick', function()
					HideUIPanel(SettingsPanel)
					Scrap2.Welcome:Open()
			     end)
			group:Add('Card', L.Window, L.WindowDescription, 'Interface/AddOns/Scrap2/art/scrap-big', 'VERTICAL')
			     :SetCall('OnClick', function()
					HideUIPanel(SettingsPanel)
					Scrap2:ToggleWindow()
			     end)

			group:Add('Card', KEY_BINDINGS, L.KeybindingsDescription, 'Interface/AddOns/Scrap2/art/keyboard', 'VERTICAL')
			     :SetCall('OnClick', function()
					Settings.OpenToCategory(Settings.KEYBINDINGS_CATEGORY_ID)

					local scroll = SettingsPanel:GetSettingsList().ScrollBox
					scroll:ScrollToElementDataByPredicate(isOurSection, ScrollBoxConstants.AlignBegin, nil, true)

					local section = scroll:FindFrameByPredicate(function(_, element)return isOurSection(element) end)
					if section then
						scroll:ScrollToElementDataByPredicate(isOurSection, ScrollBoxConstants.AlignBegin, nil, true)

						if not section:GetElementData().data.expanded then
							section.Button:Click()
						end
					end
			     end)
		end)

	panel:Add('Header', L.FAQ, 'GameFontNormalLarge', 2):SetKeys {top = 22, bottom = 10}
	for i = 1, #L.FAQs, 2 do
		panel:Add('ExpandHeader', L.FAQs[i], 'GameFontHighlight')
				:SetKeys {left = 12, right = 12}
				:SetCall('OnInput', function(_, v) expanded[i] = v end)
				:SetExpanded(expanded[i])

		if expanded[i] then
			panel:Add('Header', L.FAQs[i+1], 'ObjectiveFont')
					:SetKeys {left = 32, right = 32, top = 3, bottom = 12}
		end
	end

	panel:Add('Header', L.ExternalLinks, 'GameFontNormalLarge', 2):SetKeys {top = 18, bottom = 10}
	panel:Add('Group')
	     :SetKeys {left = 12, right = 12, width = 1}
	     :SetFlow('HORIZONTAL', 'VERTICAL', 3)
	     :SetChildren(function(group)
			for _, link in ipairs(LINKS) do
				local card = group:Add('Card', link.title, link.text, function(art)
					art:SetSize(28, 28)
					art:Texture('Interface/AddOns/Scrap2/art/' .. link.icon)
				end, 'HORIZONTAL', false)

				card:SetWidth(1)
				card.width = link.width
				card.Art:SetPoint('LEFT', 8, 0)
				card.Indicator:SetPoint('RIGHT', -6, 0)
				card:SetCall('OnClick', function()
					Sushi.Popup:External(link.url)
				end)
			end
		end)

	panel:Add('Header', L.Patrons, 'GameFontNormalLarge', 2):SetKeys {top = 18, bottom = 10}
	panel:Add('Header', L.ThankPatrons, 'GameFontHighlight')
	panel:Add('Group')
	     :SetKeys {left = 10, right = 10, top = 4, bottom = 16, width = 1}
	     :SetFlow('HORIZONTAL', 'VERTICAL', 3)
		 :SetChildren(function(group)
			for _, tier in ipairs(PATRONS) do
				for _, name in ipairs(tier.people) do
					group:Add('OnyxButton', name, tier.title == 'Jenkins')
					     :SetTooltip('|cffffffff' .. tier.title .. '|r'):SetKeys{width = 1/3}
						 :SetCall('OnClick', function()
							PlaySoundFile(tier.title == 'Jenkins' and 1033758 or 0)
							PlaySound(74702)
						 end)
				end
			end
		 end)
end)

local version = C.AddOns.GetAddOnMetadata('Scrap2', 'Version')
local about = Sushi.Header(panel, L.About:format(version), 'GameFontDisableSmall')
about:SetPoint('RIGHT', panel.Title)
about:SetJustifyH('RIGHT')
