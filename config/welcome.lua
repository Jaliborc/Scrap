--[[
	Copyright 2008-2026 João Cardoso, All Rights Reserved
	Welcome tutorial for Scrap2.
--]]

local Welcome = Scrap2:NewModule('Welcome', 'CustomTutorials-2.1')
local L = LibStub('AceLocale-3.0'):GetLocale('Scrap2_Config')
local Sushi = LibStub('Sushi-3.3')

local WINDOW_FLIPBOOK = {
	flipbook = 'Interface/AddOns/Scrap2/art/window-tutorial',
	columns = 4, rows = 4, fps = 2
}


--[[ Display ]]--

function Welcome:Open()
	if not self:GetTutorials() then
		self:RegisterTutorials {
			savedvariable = {}, key = 'page', flat = true,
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

			self:CreatePage(L.WelcomeSettingsTitle, L.WelcomeSettingsSubtitle, self.SettingsPage, 420),
			self:CreatePage(L.WelcomeWindowTitle, L.WelcomeWindowSubtitle, self.WindowPage, 610),
			self:CreatePage(L.WelcomeTaggingTitle, L.WelcomeTaggingSubtitle, self.TaggingPage, 610)
		}
	end

	self:ResetTutorials()
	self:TriggerTutorial(#self:GetTutorials())
end

function Welcome:ShowWindow(page)
	if not (Scrap2.Frame and Scrap2.Frame:IsVisible()) then
		Scrap2:ToggleWindow()
	end

	local window = Scrap2.Frame
	local space = UIParent:GetWidth() - window:GetRight()
	local flip = space < page.frame:GetWidth() + 46 and window:GetLeft() > space

	page.anchor = window
	page.point, page.relPoint, page.x = unpack(flip
		and { 'TOPRIGHT', 'TOPLEFT', -12 }
		or  { 'TOPLEFT',  'TOPRIGHT', 12 })
end


--[[ Pages ]]--

function Welcome:SettingsPage(group)
	local merchant, bank, warband, guild = Scrap2.Tags[5], Scrap2.Tags[25], Scrap2.Tags[30], Scrap2.Tags[35]
	group:Add('Group')
	     :SetFlow('HORIZONTAL', 'BOTH')
	     :SetKeys {centerX = true}
	     :SetChildren(function(group)
			self:Column(group, L.WelcomeAtMerchant, function(section)
				local tagName = Scrap2:GetTagName(5, 14)
				self:Check(section, merchant, 'auto', L.WelcomeAutoSell, L.WelcomeAutoSellTip:format(tagName), merchant.icon)
				self:Check(section, merchant, 'safe', L.WelcomeSafeSell, L.WelcomeSafeSellTip:format(tagName)):SetSmall(true):SetKeys {left = 30}
				self:Check(section, merchant, 'repair', L.WelcomeAutoRepair, L.WelcomeAutoRepairTip, 'repair')
				self:Check(section, merchant, 'autoClean', L.WelcomeCleanup, L.WelcomeCleanupTip:format(tagName), 'gmchat-icon-alert')
			end)

			self:Column(group, L.WelcomeAtBank, function(section)
				self:Check(section, bank, 'auto', L.WelcomeAutoBank, L.WelcomeAutoDepositTip:format(Scrap2:GetTagName(25, 14), L.WelcomeCharacterBank), bank.icon)

				if warband then
					self:Check(section, warband, 'auto', L.WelcomeAutoWarbank, L.WelcomeAutoDepositTip:format(Scrap2:GetTagName(30, 14), L.WelcomeWarbandBank), warband.atlas)
				end
				if guild then
					self:Check(section, guild, 'auto', L.WelcomeAutoGuildBank, L.WelcomeAutoDepositTip:format(Scrap2:GetTagName(35, 14), L.WelcomeGuildBank), guild.icon)
				end
			end)
		end, true)
end

function Welcome:WindowPage(group)
	self:VideoColumns(group, function(text)
		self:Instruction(text, L.WelcomeTagItem, L.WelcomeTagItemText)
		self:Instruction(text, L.WelcomeChangeOptions, L.WelcomeChangeOptionsText, 12)
		self:Instruction(text, L.WelcomeAutomaticTags, L.WelcomeAutomaticTagsText, 12)
		self:Instruction(text, L.WelcomeOpenAnytime, L.WelcomeOpenAnytimeText, 12)
	end, WINDOW_FLIPBOOK)
end

function Welcome:TaggingPage(group)
	self:VideoColumns(group, function(text)
		self:Instruction(text, L.WelcomeTryKeybinding, L.WelcomeTryKeybindingText)
		self:Instruction(text, L.WelcomeDropItem, L.WelcomeDropItemText:format(Scrap2:GetTagName(5, 14), Scrap2:GetTagName(25, 14)), 12)
	end, WINDOW_FLIPBOOK, 200)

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
		group:Add('Header', title, GameFontHighlightHuge, 6):SetJustifyH('CENTER'):SetKeys{top = -14}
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

function Welcome:VideoColumns(group, populate, flipbook, height)
	group:Add('Group')
	     :SetKeys {centerX = true}
	     :SetFlow('HORIZONTAL', 'BOTH')
	     :SetChildren(function(row)
			row:Add('Group'):SetWidth(278):SetChildren(populate, true):SetKeys {width = 1}
			row:Add('Canvas', flipbook, 288, height or 288):SetKeys {left = 12, right = 12, top = 8}
		end, true)
end

function Welcome:Check(group, tag, key, label, tooltip, art)
	return (art and group:Add('IconCheck', art, label, 20,20) or group:Add('Check', label))
		:SetChecked(not not tag[key])
		:SetTooltip(label, tooltip)
		:SetCall('OnInput', function(_, value)
			tag[key] = not not value
			if key == 'auto' and tag.auto then
				tag.enabled = true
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
