--[[
	Copyright 2008-2026 João Cardoso, All Rights Reserved
	Addon primary API, to be used by features.
--]]

local _, Addon = ...
local C = LibStub('C_Everywhere')
local L = LibStub('AceLocale-3.0'):GetLocale('Scrap2')

local Scrap2 = LibStub('WildAddon-1.1'):NewAddon('Scrap2', Addon, 'StaleCheck-1.0', 'MutexDelay-1.0')
Scrap2.NUM_BAGS = NUM_TOTAL_EQUIPPED_BAG_SLOTS or NUM_BAG_SLOTS
Scrap2.ON_RETAIL = WOW_PROJECT_ID == WOW_PROJECT_MAINLINE
Scrap2.ON_FOREVER = WOW_PROJECT_ID == 18
Scrap2.CUSTOM_TAG_START = 1000


--[[ Startup ]]--

function Scrap2:OnLoad()
	SlashCmdList.Scrap = function() self:ToggleWindow() end
	SLASH_Scrap2 = '/scrap2'
	SLASH_Scrap1 = '/scrap'

	BINDING_NAME_SCRAP_PICKER = L.TagPicker
	BINDING_NAME_SCRAP_WINDOW = L.ToggleWindow
	BINDING_NAME_SCRAP_DESTROY_ONE = L.DestroyCheapestJunk
	
	SettingsPanel.CategoryList:HookScript('OnShow', function() C.AddOns.LoadAddOn('Scrap_Config') end)
	if AddonCompartmentFrame then
		AddonCompartmentFrame:RegisterAddon {
			text = 'Scrap2', keepShownOnClick = true, notCheckable = true,
			icon = 'Interface/Addons/Scrap/art/scrap-small',
			func = SlashCmdList.Scrap
		}
	end
end

function Scrap2:ToggleWindow()
	if MerchantFrame:IsShown() then
		self.MerchantTab:Select()
	elseif self:LoadWindow() then
		self.Frame:Toggle()
	end
end

function Scrap2:LoadWindow()
	if not AddOnUtil.LoadAddOn('Scrap_Window') then
		return self:Print('SYSTEM', L.MissingAddon:format('Scrap Window'))
	end
	return true
end


--[[ Tagging ]]--

function Scrap2:SetTag(id, tag)
	self.List[id] = tag
	self:SendSignal('LIST_CHANGED')
end

function Scrap2:GetTag(id, location)
	if id then
		local tag = self.List[id]
		if not self:IsTagEnabled(tag) then
			tag = self.Classifier:Run(id, location)
		end
		return self:IsTagEnabled(tag) and tag or 0
	end
	return 0
end

function Scrap2:GetTagInfo(...)
	return self.Tags[self:GetTag(...)]
end

function Scrap2:IsTagEnabled(tag)
	return tag and self.Tags[tag] and self.Filters[tag]
end

function Scrap2:IterateTags()
	local ids = {}
	for id in pairs(self.Tags) do
		ids[#ids+1] = id
	end
	table.sort(ids)

	local index = 0
	return function()
		index = index + 1
		local id = ids[index]
		if id then
			return id, self.Tags[id]
		end
	end
end


--[[ Inventory ]]--

function Scrap2:UseItems(tag, stats)
	local stats = stats or Scrap2:PreviewItems(tag)
	local tag = self.Tags[tag]
	local count = 0

	for bag, slot, item in self:IterateInventory(tag.id) do
		if count < tag.limit then
			C.Container.UseContainerItem(bag, slot, nil, tag.type)
			count = count + 1
		end
	end

	if not tag.safe and count >= tag.limit then
		self:Delay(0.05, 'UseItems', tag.id, stats)
	else
		self:PrintDifference(tag, stats)
	end
end

function Scrap2:PrintDifference(tag, before)
	local markup = format('|cffffffff%s|r', self:GetTagName(tag.id, 14, true))
	local after = Scrap2:PreviewItems(tag.id)
	local stacks = before.stacks - after.stacks
	if stacks > 0 then
		if tag.id ~= 5 then
			self:Print('LOOT', L.Banked:format(stacks, markup))
		else
			self:Print('MONEY', L.SoldJunk:format(markup, GetMoneyString(before.price - after.price, true)))
		end
	end
end

function Scrap2:PreviewItems(tag)
	local stacks, price = 0, 0
	local qualities = {}

	for bag, slot, item in self:IterateInventory(tag) do
		if item.quality then
			stacks = stacks + 1
			price = price + item.stackCount * (select(11, C.Item.GetItemInfo(item.itemID)) or 0)
			qualities[item.quality] = (qualities[item.quality] or 0) + item.stackCount
		end
	end

	return {stacks = stacks, price = price, qualities = qualities}
end

function Scrap2:FindCheapest(tag)
	local cheapest = {value = math.huge}
	for bag, slot, item in self:IterateInventory(tag) do
		local price = select(11, C.Item.GetItemInfo(item.itemID))
		local value = (price or 0) * (item.stackCount or 1)
		if value < cheapest.value then
			cheapest = item
			cheapest.bag, cheapest.slot, cheapest.value = bag, slot, value
		end
	end
	return cheapest
end

function Scrap2:IterateInventory(tag)
	local numSlots = C.Container.GetContainerNumSlots(BACKPACK_CONTAINER)
	local bag, slot = BACKPACK_CONTAINER, 0

	return function()
		while true do
			if slot < numSlots then
				slot = slot + 1

				local item = C.Container.GetContainerItemInfo(bag, slot)
				if item and not item.isLocked and self:GetTag(item.itemID) == tag then
					return bag, slot, item
				end
			elseif bag < self.NUM_BAGS then
				bag, slot = bag + 1, 0
				numSlots = C.Container.GetContainerNumSlots(bag)
			else
				return
			end
		end
	end
end


--[[ Utils ]]--

function Scrap2:GetItemName(id, size)
	local name, _, quality, _, _, _, _, _, _, icon = C.Item.GetItemInfo(id)
	if name then
		local markup = size and icon and format('|T%s:%d:%d|t ', icon, size, size) or ''
		return markup .. format('|cnIQ%s:%s|r', quality, name)
	end
end

function Scrap2:GetTagName(id, size, noColor)
	local tag = self.Tags[id]
	if tag then
		local name = noColor and tag.name or self:GetBrightColor(tag.color):WrapTextInColorCode(tag.name)
		local icon = size and (tag.atlas and format('|A:%s:%d:%d|a ', tag.atlas, size,size) or tag.icon and format('|T%s:%d:%d|t ', tag.icon, size,size)) or ''
		
		return '|W' .. icon .. name .. '|w'
	end
end

function Scrap2:GetBrightColor(color)
	local r,g,b = ColorMixin.GetRGB(color)
	return CreateColor(min(sqrt(r), 1), min(sqrt(g), 1), min(sqrt(b), 1))
end

function Scrap2:Print(channel, text)
	local info = ChatTypeInfo[channel]
	local event = 'CHAT_MSG_' .. channel

	local i = 1
	local frame = _G['ChatFrame' .. i]
	while frame do
		if frame:IsEventRegistered(event) then
			frame:AddMessage(text, info.r, info.g, info.b, info.id)
		end

		i = i + 1
		frame = _G['ChatFrame' .. i]
	end
end
