local Sushi = LibStub('Sushi-3.3')

local links = {
	{'Join the Discord', 'Ask questions and share ideas', 'discord', 0.5, 'https://bit.ly/discord-jaliborc'},
	{'Patreon', 'Monthly', 'patreon', 0.25, 'https://www.patreon.com/jaliborc'},
	{'PayPal', 'One-time', 'paypal', 0.25, 'https://www.paypal.me/jaliborc'}
}

local expanded = {}
local faq = {
	{
		'How do I stop Scrap from selling an item?',
		'Open the Scrap window, select None, and drag the item into the list. Your choice takes priority over automatic filters.'
	},
	{
		'How do I change which items Scrap tags automatically?',
		'Open Item Filters in the Scrap window. Choose a tag for each kind of item, or adjust the level thresholds for equipment and consumables.'
	},
	{
		'Why did Scrap sell only 12 stacks?',
		'Safe Sell limits each sale to 12 stacks. Click Sell Junk again to sell the next batch. You can change Safe Sell by right-clicking the Junk tag in the Scrap window.'
	}
}

local tiers = {
	{
		rank = 'Jenkins',
		names = {'Gnare', 'Johnny Rabbit', 'Debora S Ogormanw'}
	},
	{
		rank = 'Ambassador',
		names = {
			'Julia F', 'Lolari', 'Ptsdthegamer',
			'Peter Hollaubek', 'Michael Kinasz', 'Jury',
			'Bc Spear', 'Adam Mann', 'Brian Joaquin',
			'Ole Jonny Søndenå', 'Airdrigh', 'Sean Locko',
			'Rackette'
		}
	}
}

local panel = Sushi.ScrollingOptions('|Tinterface/addons/scrap/art/scrap-small:16:16:2:0|t Scrap2'):SetChildren(function(panel)
	panel:Add('Group')
	     :SetKeys {centerX = true, top = 30, right = 10}
	     :SetBackdrop {atlas = 'Scrap2BackdropTemplate', padding = {top = 2, bottom = 3, right = 2, left = 2}}
	     :SetFlow('HORIZONTAL', 'HORIZONTAL')
	     :SetChildren(function(group)
			group:Add('Card', 'Welcome Screen', 'Learn how Scrap works and change basic settings.', 'Interface/Icons/INV_Misc_Book_07', 'VERTICAL')
			group:Add('Card', 'Window', 'Configure automatic actions, item filters, lists and tags.|n|cff808080Type |cffa0ff00/scrap|r to open.|r', 'Interface/AddOns/Scrap/art/scrap-big', 'VERTICAL')
			group:Add('Card', 'Key Bindings', 'Set shortcuts for tagging or destroying items.', 'Interface/AddOns/Scrap2/art/keyboard', 'VERTICAL')
		end)

	panel:Add('Header', 'Frequently Asked Questions', 'GameFontNormalLarge'):SetKeys {top = 30}

	for k = 1,4 do
		for i, entry in ipairs(faq) do
			panel:Add('ExpandHeader', entry[1], 'GameFontHighlight')
				 :SetCall('OnInput', function(_, v) expanded[i] = v end)
				 :SetExpanded(expanded[i])

			if expanded[i] then
				panel:Add('Header', entry[2], 'ObjectiveFont')
					 :SetKeys {left = 16, right = 16, top = 2, bottom = 16}
			end
		end
	end

	panel:Add('Header', 'External Links', 'GameFontNormalLarge')
	     :SetKeys {top = 30, bottom = 12}

	panel:Add('Group')
	     :SetKeys {left = 12, right = 12, width = 1}
	     :SetFlow('HORIZONTAL', 'VERTICAL', 3)
	     :SetChildren(function(group)
			for _, entry in ipairs(links) do
				local title, description, icon, width, url = unpack(entry)
				local card = group:Add('Card', title, description, function(art)
					return art:Texture('Interface/AddOns/Scrap/art/' .. icon, 0, 0, 32, 32)
				end, 'HORIZONTAL')

				-- Let the group size the cards below their default horizontal width.
				card:SetWidth(1)
				card.width = width
				card.Art:SetPoint('LEFT', 8, 0)
				card.Indicator:SetPoint('RIGHT', -6, 0)
				card.Title:SetWidth(0)
				card.Text:SetWidth(0)
				card.Title:SetPoint('LEFT', card.Art, 'RIGHT', 8, 8)
				card.Title:SetPoint('RIGHT', card.Indicator, 'LEFT', -4, 8)
				card.Text:SetPoint('TOPRIGHT', card.Title, 'BOTTOMRIGHT', 0, -3)

				card:SetCall('OnClick', function()
					Sushi.Popup:External(url)
				end)
			end
		end)

	panel:Add('Header', 'Patrons', 'GameFontNormalLarge'):SetKeys {top = 30, bottom = 6}
	panel:Add('Header', 'Thank you for helping me keep Scrap going.', 'GameFontHighlight')
	panel:Add('Group')
	     :SetKeys {left = 10, right = 10, bottom = 16, width = 1}
	     :SetFlow('HORIZONTAL', 'VERTICAL')
		 :SetChildren(function(group)
			for _, tier in ipairs(tiers) do
				for _, name in ipairs(tier.names) do
					group:Add('OnyxButton', name, tier.rank == 'Jenkins'):SetTooltip('|cffffffff' .. tier.rank .. '|r').width = 0.33
				end
			end
		 end)
end)

local about = LibStub('Sushi-3.3').Header(panel, 'By João L. Cardoso|nCleaning bags since |cffffffff2008|r', 'GameFontDisableSmall')
about:SetPoint('RIGHT', panel.Title)
about:SetJustifyH('RIGHT')