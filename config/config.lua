local Sushi = LibStub('Sushi-3.3')

local links = {
	{'Join the Discord', 'Ask questions and share ideas', 'discord', 'https://bit.ly/discord-jaliborc'},
	{'Patreon', 'Monthly', 'patreon', 'https://www.patreon.com/jaliborc'},
	{'PayPal', 'One-time', 'paypal', 'https://www.paypal.me/jaliborc'}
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

local function label(parent, font, text)
	local string = parent:CreateFontString(nil, 'OVERLAY', font)
	string:SetText(text)
	string:SetJustifyH('LEFT')
	return string
end

local function border(frame)
	local white = 'Interface/Buttons/WHITE8X8'
	frame:SetBackdrop {
		bgFile = white,
		edgeFile = white,
		edgeSize = 1
	}
	frame:SetBackdropColor(0.08, 0.065, 0.045, 0.65)
	frame:SetBackdropBorderColor(0.55, 0.44, 0.25, 0.45)
end

local function linkButton(parent, entry, size)
	local button = CreateFrame('Button', nil, parent)
	local icon = button:CreateTexture(nil, 'ARTWORK')
	icon:SetTexture('Interface/AddOns/Scrap/art/' .. entry[3])
	icon:SetSize(size, size)
	icon:SetPoint('LEFT', 8, 0)

	local title = label(button, 'GameFontNormal', entry[1])
	title:SetPoint('BOTTOMLEFT', icon, 'RIGHT', 8, 1)

	local text = label(button, 'GameFontHighlightSmall', entry[2])
	text:SetPoint('TOPLEFT', icon, 'RIGHT', 8, -1)
	text:SetTextColor(0.72, 0.72, 0.72)

	local highlight = button:CreateTexture(nil, 'HIGHLIGHT')
	highlight:SetAllPoints()
	highlight:SetColorTexture(1, 0.82, 0.35, 0.07)

	button:SetScript('OnEnter', function()
		title:SetTextColor(1, 1, 1)
	end)
	button:SetScript('OnLeave', function()
		title:SetTextColor(NORMAL_FONT_COLOR:GetRGB())
	end)
	button:SetScript('OnClick', function()
		Sushi.Popup:External(entry[4])
	end)

	return button
end

local function createSupport(parent)
	local frame = CreateFrame('Frame', nil, parent, 'BackdropTemplate')
	border(frame)

	local discord = linkButton(frame, links[1], 38)
	local patreon = linkButton(frame, links[2], 24)
	local paypal = linkButton(frame, links[3], 24)
	local heading = label(frame, 'GameFontNormal', 'Support Scrap')
	local divider = frame:CreateTexture(nil, 'ARTWORK')
	divider:SetColorTexture(0.75, 0.62, 0.36, 0.35)

	function frame:Layout(width)
		local stacked = width < 500
		local split = math.floor(width * 0.49)
		local x = stacked and 10 or split + 10
		local y = stacked and -65 or -12
		local buttonWidth = math.floor((width - x - 10) / 2)

		self:SetSize(width, stacked and 126 or 78)

		discord:SetPoint('TOPLEFT', 6, -6)
		discord:SetSize(stacked and width - 12 or split - 12, stacked and 46 or 66)

		if stacked then
			divider:SetPoint('TOPLEFT', 12, -57)
			divider:SetSize(width - 24, 1)
		else
			divider:SetPoint('TOPLEFT', split, -10)
			divider:SetSize(1, 58)
		end

		heading:SetPoint('TOPLEFT', x + 8, y)
		patreon:SetPoint('TOPLEFT', x, y - 18)
		paypal:SetPoint('TOPLEFT', x + buttonWidth, y - 18)
		patreon:SetSize(buttonWidth, 36)
		paypal:SetSize(buttonWidth, 36)
	end

	return frame
end

local function addSection(panel, key, create)
	local parent = panel.Content
	local frame = parent[key]

	if not frame then
		frame = create(parent)
		frame.left, frame.right = 12, 12
		frame.Release = frame.Hide
		parent[key] = frame
	end

	local width = panel.Area:GetWidth() - frame.left - frame.right
	if width > 24 then
		frame:Layout(width)
	end

	frame:Show()
	panel:Add(frame)
end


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

	addSection(panel, 'support', createSupport)

	panel:Add('Header', 'Patrons', 'GameFontNormalLarge'):SetKeys {top = 30, bottom = 6}
	panel:Add('Header', 'Thank you for helping me keep Scrap going.', 'GameFontHighlight')
	panel:Add('Group')
	     :SetKeys {left = 10, right = 10, bottom = 16, width = 1}
	     :SetFlow('HORIZONTAL', 'VERTICAL', 3)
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