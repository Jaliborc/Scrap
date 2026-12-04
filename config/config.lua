local L = LibStub('AceLocale-3.0'):GetLocale('Scrap2_Config')
local C = LibStub('C_Everywhere')
local Sushi = LibStub('Sushi-3.3')

local PATRONS = {{title='Jenkins',people={'Gnare','Johnny Rabbit','Debora S Ogormanw'}},{title='Ambassador',people={'Julia F','Lolari ','Ptsdthegamer','Peter Hollaubek','Michael Kinasz','Jury ','Bc Spear','Adam Mann','Brian Joaquin','Ole Jonny Søndenå','Airdrigh','Sean Locko','Rackette'}}} -- generated patron list
local LINKS = {
	{L.JoinDiscord, L.AskQuestions, 'discord', 0.46, 'https://bit.ly/discord-jaliborc'},
	{'Patreon', L.Monthly, 'patreon', 0.27, 'https://www.patreon.com/jaliborc'},
	{'Paypal', L.OneTime, 'paypal', 0.27, 'https://www.paypal.me/jaliborc'}
}

local expanded = {}
local panel = Sushi.ScrollingOptions('|Tinterface/addons/scrap/art/scrap-small:16:16:2:0|t Scrap2'):SetChildren(function(panel)
	panel:Add('Group')
	     :SetKeys {centerX = true, top = 30, right = 10}
	     :SetBackdrop {template = 'Scrap2BackdropTemplate', padding = {top = 2, bottom = 3, right = 2, left = 2}}
	     :SetFlow('HORIZONTAL', 'BOTH')
	     :SetChildren(function(group)
			group:Add('Card', L.WelcomeScreen, L.WelcomeDescription, 'Interface/Icons/INV_Misc_Book_07', 'VERTICAL')
			group:Add('Card', L.Window, L.WindowDescription, 'Interface/AddOns/Scrap/art/scrap-big', 'VERTICAL')
			group:Add('Card', KEY_BINDINGS, L.KeybindingsDescription, 'Interface/AddOns/Scrap2/art/keyboard', 'VERTICAL')
		end)

	panel:Add('Header', L.FAQ, 'GameFontNormalLarge'):SetKeys {top = 30, bottom = 16}

	for i = 1, #L.FAQs, 2 do
		panel:Add('ExpandHeader', L.FAQs[i], 'GameFontHighlight')
				:SetCall('OnInput', function(_, v) expanded[i] = v end)
				:SetExpanded(expanded[i])

		if expanded[i] then
			panel:Add('Header', L.FAQs[i+1], 'ObjectiveFont')
					:SetKeys {left = 16, right = 16, top = 2, bottom = 16}
		end
	end

	panel:Add('Header', L.Patrons, 'GameFontNormalLarge'):SetKeys {top = 20, bottom = 6}
	panel:Add('Header', L.ThankPatrons, 'GameFontHighlight')
	panel:Add('Group')
	     :SetKeys {left = 10, right = 10, top = 6, bottom = 6, width = 1}
	     :SetFlow('HORIZONTAL', 'VERTICAL')
		 :SetChildren(function(group)
			for _, tier in ipairs(PATRONS) do
				for _, name in ipairs(tier.people) do
					group:Add('OnyxButton', name, tier.title == 'Jenkins'):SetTooltip('|cffffffff' .. tier.title .. '|r').width = 0.33
				end
			end
		 end)

	panel:Add('Header', L.ExternalLinks, 'GameFontNormalLarge'):SetKeys {top = 20, bottom = 12}
	panel:Add('Group')
	     :SetKeys {left = 12, right = 12, bottom = 16, width = 1}
	     :SetFlow('HORIZONTAL', 'VERTICAL', 3)
	     :SetChildren(function(group)
			for _, entry in ipairs(LINKS) do
				local title, description, icon, width, url = unpack(entry)
				local card = group:Add('Card', title, description, function(art)
					art:SetSize(28, 28)
					art:Texture('Interface/AddOns/Scrap/art/' .. icon)
				end, 'HORIZONTAL', false)
				card:SetWidth(1)
				card.width = width
				card.Art:SetPoint('LEFT', 8, 0)
				card.Indicator:SetPoint('RIGHT', -6, 0)
				card:SetCall('OnClick', function()
					Sushi.Popup:External(url)
				end)
			end
		end)
end)

local version = C.AddOns.GetAddOnMetadata('Scrap2', 'Version')
local about = Sushi.Header(panel, L.About:format(version), 'GameFontDisableSmall')
about:SetPoint('RIGHT', panel.Title)
about:SetJustifyH('RIGHT')
