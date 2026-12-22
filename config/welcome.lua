--[[
	Copyright 2008-2026 João Cardoso, All Rights Reserved
	Welcome tutorial for Scrap2.
--]]

local Welcome = Scrap2:NewModule('Welcome', 'CustomTutorials-2.1')
local L = LibStub('AceLocale-3.0'):GetLocale('Scrap2_Config')
local Sushi = LibStub('Sushi-3.3')

local WINDOW_FLIPBOOK = {
	flipbook = 'Interface/AddOns/Scrap/art/window-tutorial',
	columns = 8, rows = 8, fps = 8,
	width = 288, height = 288
}

local TAGGING_FLIPBOOK = {
	flipbook = 'Interface/AddOns/Scrap/art/tagging-tutorial',
	columns = 8, rows = 16, frames = 96, fps = 8,
	width = 288, height = 192
}


--[[ Display ]]--

function Welcome:Open()
	if not Scrap2:LoadWindow() then
		return
	elseif not self:GetTutorials() then
		self:RegisterTutorials {
			savedvariable = Scrap2Account, key = 'welcome', flat = true,
			onShow = function(tutorial, index)
				local page = tutorial[index]
				if index == 2 then
					self:ShowWindow(page)
				end

				local group = page.frame
				if not group:IsVisible() then
					group:UpdateChildren(true)
				end
			end,

			self:CreatePage(L.WelcomeScrap2, L.AutomationQuestion, self.SettingsPage, 420),
			self:CreatePage(L.WindowTitle, L.WindowSubtitle, self.WindowPage, 610),
			self:CreatePage(L.QuickTagging, L.QuickTaggingSubtitle, self.TaggingPage, 610)
		}
	end

	self:ResetTutorials()
	self:TriggerTutorial(#self:GetTutorials())
end

function Welcome:ShowWindow(page)
	if not Scrap2.Frame:IsVisible() then
		Scrap2:ToggleWindow()
	end

	local space = UIParent:GetWidth() - Scrap2.Frame:GetRight()
	local flip = space < page.frame:GetWidth() + 46 and Scrap2.Frame:GetLeft() > space

	page.anchor = Scrap2.Frame
	page.point, page.relPoint, page.x = unpack(flip
		and { 'TOPRIGHT', 'TOPLEFT', -12 }
		or  { 'TOPLEFT',  'TOPRIGHT', 12 })
end


--[[ Pages ]]--

function Welcome:SettingsPage(group)
	local l = LibStub('AceLocale-3.0'):GetLocale('Scrap2_Window')
	local merchant, bank, warband, guild = Scrap2.Tags[5], Scrap2.Tags[25], Scrap2.Tags[30], Scrap2.Tags[35]

	group:Add('Group')
	     :SetFlow('HORIZONTAL', 'BOTH')
	     :SetKeys {centerX = true, bottom = -20}
	     :SetChildren(function(group)
			self:Column(group, L.Merchant, function(section)
				local tagName = Scrap2:GetTagName(5, 14)
				self:Check(section, merchant, 'auto', l.AutoSell, L.AutoSellTip:format(tagName), merchant.icon)
				self:Check(section, merchant, 'safe', l.SafeSell, l.SafeSellTip:format(tagName)):SetSmall(true):SetKeys {left = 30}
				self:Check(section, merchant, 'repair', l.AutoRepair, L.AutoRepairTip, 'repair')
				self:Check(section, merchant, 'autoClean', l.CleanupPrompts, l.CleanupPromptsTip:format(tagName), 'gmchat-icon-alert')
			end)

			self:Column(group, L.Bank, function(section)
				self:Check(section, bank, 'auto', L.AutoBank, L.AutoDepositTip:format(Scrap2:GetTagName(25, 14)), bank.icon)

				if warband then
					self:Check(section, warband, 'auto', L.AutoWarbank, L.AutoDepositTip:format(Scrap2:GetTagName(30, 14)), warband.atlas)
				end
				if guild then
					self:Check(section, guild, 'auto', L.AutoGuildBank, L.AutoDepositTip:format(Scrap2:GetTagName(35, 14)), guild.icon)
				end
			end)
		end, true)
end

function Welcome:WindowPage(group)
	self:VideoColumns(group, function(text)
		self:Instruction(text, L.TagItem, L.TagItemText)
		self:Instruction(text, L.ChangeOptions, L.ChangeOptionsText, 12)
		self:Instruction(text, L.AutomaticTagging, L.AutomaticTaggingText, 12)
		self:Instruction(text, L.OpenAnytime, L.OpenAnytimeText, 12)
	end, WINDOW_FLIPBOOK)
end

function Welcome:TaggingPage(group)
	self:VideoColumns(group, function(text)
		self:Instruction(text, L.TryKeybinding, L.TryKeybindingText)
		self:Instruction(text, L.DropItem, L.DropItemText:format(Scrap2:GetTagName(5, 14), Scrap2:GetTagName(25, 14)), 12)
	end, TAGGING_FLIPBOOK)

	group:Add('Header', KEY_BINDINGS, GameFontNormalLarge):SetKeys {top = 20, bottom = 18, left = 30}
	for index = 1, GetNumBindings() do
		local action, category = GetBinding(index)
		if action and category == 'Scrap2' then
			group:Add('Keybinding', action):SetKeys {centerX = true, top = -10, bottom = 10}
		end
	end
end


--[[ Utils ]]--

function Welcome:CreatePage(title, subtitle, populate, width)
	local group = Sushi.Group(UIParent)
	group:Hide()
	group:SetWidth(width)
	group:SetKeys {width = 1}
	group:SetChildren(function(group)
		group:Add('Header', title, GameFontHighlightHuge, 6):SetJustifyH('CENTER'):SetKeys{top = 10}
		group:Add('Header', subtitle, ObjectiveFont):SetJustifyH('CENTER'):SetKeys{top = 10, bottom = 10}
		populate(self, group)
	end)
	return {title = 'Scrap2', frame = group}
end

function Welcome:Column(row, title, populate)
	row:Add('Group')
	   :SetWidth(216)
	   :SetKeys {width = 1}
	   :SetChildren(function(group)
			group:Add('Header', title, GameFontNormalLarge):SetWidth(192):SetKeys {top = 10, bottom = 10}
			populate(group)
		end, true)
end

function Welcome:VideoColumns(group, populate, flipbook)
	group:Add('Group')
	     :SetKeys {centerX = true}
	     :SetFlow('HORIZONTAL', 'BOTH')
	     :SetChildren(function(row)
			row:Add('Group'):SetWidth(278):SetChildren(populate, true):SetKeys {width = 1}
			row:Add('Canvas', function(canvas)
				canvas:Rect(-2, -2, -2, -2):SetColorTexture(.06, .04, .03)
				canvas:Rect(-1, -1, -1, -1):SetColorTexture(.58, .43, .23)
				canvas:Draw(flipbook)
			end, flipbook.width, flipbook.height):SetKeys {left = 12, right = 12, top = 8}
		end, true)
end

function Welcome:Check(group, tag, key, label, tooltip, art)
	return (art and group:Add('IconCheck', art, label, 20,20) or group:Add('Check', label))
		:SetChecked(tag[key] and (key ~= 'auto' or Scrap2.Filters[tag.id]))
		:SetTooltip(label, tooltip)
		:SetCall('OnInput', function(_, value)
			tag[key] = value
			if key == 'auto' and tag.auto then
				Scrap2.Filters[tag.id] = true
			end

			Welcome:SendSignal('TAGS_CHANGED')
		end)
end

function Welcome:Instruction(group, title, text, top)
	local arrow = '|TInterface/Glues/Common/Glue-RightArrow-Button-Up:20:20:0:-2|t '
	local width = group:GetWidth() - 24

	group:Add('Header', arrow .. title, GameFontNormalLarge):SetWidth(width):SetKeys {top = top, bottom = 1}
	group:Add('Header', text, GameFontHighlight):SetWidth(width - 32):SetKeys {left = 44, top = 2}
end
