--[[
	Copyright 2008-2026 João Cardoso, All Rights Reserved
	Welcome tutorial for Scrap2.
--]]

local Welcome = Scrap2:NewModule('Welcome', 'CustomTutorials-2.1')
local L = LibStub('AceLocale-3.0'):GetLocale('Scrap2_Config')
local Sushi = LibStub('Sushi-3.3')

local BINDINGS = {'SCRAP_PICKER', 'SCRAP_TAG_1', 'SCRAP_WINDOW', 'SCRAP_DESTROY_ONE'}
local BANK_TOOLTIP = 'Deposit items tagged for this bank type when you visit it.'


--[[ Pages ]]--

local function addCheck(group, tag, key, label, tooltip, art)
	local check = art and group:Add('IconCheck', art, label, 20,20) or group:Add('Check', label)
	return check:SetChecked(not not tag[key])
	     :SetTooltip(label, tooltip)
	     :SetCall('OnInput', function(_, value)
			tag[key] = not not value
			Welcome:SendSignal('TAGS_CHANGED')
		end)
end

local function settingsSection(row, title, populate)
	row:Add('Group')
	   :SetWidth(216)
	   :SetKeys {width = 1}
	   :SetChildren(function(group)
			group:Add('Header', title, GameFontNormalLarge)
			     :SetWidth(192)
			     :SetKeys {top = 10, bottom = 10}
			populate(group)
		end, true)
end

local function settingsPage(group)
	local merchant, bank, warband, guild = Scrap2.Tags[1], Scrap2.Tags[4], Scrap2.Tags[5], Scrap2.Tags[6]
	group:Add('Group')
	     :SetFlow('HORIZONTAL', 'BOTH')
	     :SetKeys {centerX = true}
	     :SetChildren(function(group)
			settingsSection(group, 'At the merchant', function(section)
				addCheck(section, merchant, 'auto', 'Auto Sell', 'Sell items tagged for the merchant when you visit one.', merchant.icon)
				addCheck(section, merchant, 'safe', 'Safe Sell', 'Sell at most 12 stacks at a time so they fit in the merchant’s Buyback tab.'):SetSmall(true):SetKeys {left = 30}
				addCheck(section, merchant, 'repair', 'Auto Repair', 'Repair your equipment when you visit a merchant.', 'repair')
				addCheck(section, merchant, 'autoClean', 'Cleanup Prompts', 'Whenever your bags become full, prompt to delete the cheapest junk stack available.', 'gmchat-icon-alert')
			end)

			settingsSection(group, 'At the bank', function(section)
				addCheck(section, bank, 'auto', 'Auto Bank', BANK_TOOLTIP, bank.icon)
				
				if warband then
					addCheck(section, warband, 'auto', 'Auto Warbank', BANK_TOOLTIP, warband.atlas)
				end
				if guild then
					addCheck(section, guild, 'auto', 'Auto Guild Bank', BANK_TOOLTIP, guild.icon)
				end
			end)
		end, true)
end

local function windowPage(group)
	group:Add('Header', 'Use the Scrap2 window to manage tags, item filters, and automatic actions. Right-click a tag to see its settings.', GameFontHighlight)
	group:Add('Header', format('Type |cffffd200/scrap|r or |cffffd200/scrap2|r, click |cffffd200%s|r in Scrap2 Settings,'
		.. ' or open the |cffffd200Scrap2|r tab at a merchant. You can also right-click the Sell Junk or Deposit Items button.', L.Window), GameFontHighlight)
	if AddonCompartmentFrame then
		group:Add('Header', 'Choose |cffffd200Scrap2|r in the AddOn Compartment next to the minimap.', GameFontHighlight)
	end
end

local function taggingPage(group)
	group:Add('Canvas', {
		flipbook = 'Interface/AddOns/Scrap2/art/tutorial-tagging',
		columns = 8, rows = 4, frames = 24, fps = 4
	}, 288, 144):SetKeys {centerX = true, bottom = 8}

	group:Add('Header', '|cffffd200Scrap2 window|r  Select a tag, then drag an item from your bags into its item list.', GameFontHighlight)
	group:Add('Header', '|cffffd200Merchant or bank|r  Drop an item onto Sell Junk or Deposit Items to apply that button’s tag.', GameFontHighlight)
	group:Add('Header', format('|cffffd200Tag picker|r  Bind %s below. Hover over an item and press the shortcut to choose a tag.',
		BINDING_NAME_SCRAP_PICKER), GameFontHighlight)

	for _, action in ipairs(BINDINGS) do
		if C_KeyBindings.GetBindingIndex(action) then
			group:Add('Keybinding', action):SetKeys {centerX = true}
		end
	end
end

local function page(title, subtitle, width, populate)
	local group = Sushi.Group(UIParent)
	group:Hide()
	group:SetWidth(width)
	group:SetKeys {width = 1}
	group:SetChildren(function(group)
		group:Add('Header', title, GameFontHighlightHuge, 6):SetJustifyH('CENTER'):SetKeys{top = -14}
		group:Add('Header', subtitle, ObjectiveFont):SetJustifyH('CENTER'):SetKeys{top = 10, bottom = 10}
		populate(group)
	end)
	return {title = 'Scrap2', frame = group}
end

local function showWindow(page)
	if not (Scrap2.Frame and Scrap2.Frame:IsVisible()) then
		Scrap2:ToggleWindow()
	end

	local window = Scrap2.Frame
	if window and window:IsVisible() then
		page.anchor, page.shine = window, window
		page.point, page.relPoint, page.x = 'TOPLEFT', 'TOPRIGHT', 12
		local left, right = window:GetLeft(), window:GetRight()
		if left and right then
			local space = UIParent:GetWidth() - right
			if space < page.frame:GetWidth() + 46 and left > space then
				page.point, page.relPoint, page.x = 'TOPRIGHT', 'TOPLEFT', -12
			end
		end
	else
		page.anchor, page.shine = nil, nil
		page.point, page.relPoint, page.x = nil, nil, nil
	end
end


--[[ API ]]--

function Welcome:Open()
	if not self:GetTutorials() then
		self:RegisterTutorials {
			savedvariable = {}, key = 'page', flat = true,
			onShow = function(tutorial, index)
				local page = tutorial[index]
				if index == 2 then
					showWindow(page)
				end

				local group = page.frame
				if not group:IsVisible() then
					group:UpdateChildren(true)
				end
			end,

			page('Welcome to Scrap2', 'What should the addon be doing for you?', 420, settingsPage),
			page('The Scrap2 Window', '', 420, windowPage),
			page('Tag Items', '', 550, taggingPage)
		}
	end

	self:ResetTutorials()
	self:TriggerTutorial(#self:GetTutorials())
end
