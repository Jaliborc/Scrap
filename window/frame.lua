--[[
	Copyright 2008-2025 João Cardoso, All Rights Reserved
	Panel for list visualization and configuration.
--]]

local Frame = Scrap2:NewModule('Frame', Scrap2Container.Frame, 'MutexDelay-1.0')
local Search = LibStub('ItemSearch-1.3')

local L = LibStub('AceLocale-3.0'):GetLocale('Scrap2_Window')
local C = LibStub('C_Everywhere')


--[[ Startup ]]--

function Frame:OnLoad()
	local title = self.TitleText or self.TitleContainer.TitleText
	title:SetText('Scrap2')

	local backdrop = self.portrait or self.PortraitContainer.portrait
	backdrop:SetColorTexture(0, 0, 0)
	backdrop:SetDrawLayer('BORDER')

	local shade = backdrop:GetParent():CreateTexture(nil, 'ARTWORK')
	shade:SetVertexColor(0.40, 0.32, 0.43, 0.4)
	shade:SetAllPoints(backdrop)
	shade:SetAtlas('FogofWar')

	local portrait = backdrop:GetParent():CreateTexture(nil, 'OVERLAY')
	portrait:SetTexture('Interface/Addons/Scrap2/art/scrap-big')
	portrait:SetPoint('BOTTOMLEFT', backdrop, 3, 3)
	portrait:SetPoint('TOPRIGHT', backdrop, -3,-3)

	local mask = backdrop:GetParent():CreateMaskTexture()
	mask:SetTexture('Interface/CharacterFrame/TempPortraitAlphaMask')
	mask:SetPoint('BOTTOMLEFT', backdrop, 4, 4)
	mask:SetPoint('TOPRIGHT', backdrop, -4,-4)
	backdrop:AddMaskTexture(mask)
	portrait:AddMaskTexture(mask)
	shade:AddMaskTexture(mask)

	local tagList = CreateScrollBoxListLinearView()
	tagList:SetElementFactory(function(factory, tag)
		if tag ~= 'line' then
			factory('Scrap2TagButtonTemplate', function(button, tag)
				local icon = tag.icon or tag.atlas or 'capacitance-general-workordercheckmark'
				local mode = tag.icon and 'SetTexture' or 'SetAtlas'
				local checked = tag.id == self.activeTag

				button.tag = tag
				button:SetText(tag.name)
				button.IconGlow[mode](button.IconGlow, icon)
				button.Icon[mode](button.Icon, icon)

				button.Checked:SetShown(checked)
				button.Ring:SetDesaturated(not tag.enabled)
				button.Icon:SetDesaturated(not tag.enabled)
				button.IconGlow:SetDesaturated(not tag.enabled)
				button:SetNormalFontObject(not tag.enabled and GameFontDisableLeft
				                           or checked and GameFontHighlightLeft
										   or GameFontNormalLeft)
			end)
		else
			factory('Scrap2TagSeparatorTemplate', nop)
		end
	end)

	local itemGrid = CreateScrollBoxListGridView(3, 6,6,10,10, 5,5)
	itemGrid:SetElementInitializer('Scrap2ItemButtonTemplate', function(button, id)
		button.Icon:SetTexture(C.Item.GetItemIconByID(id))
		button:SetText(Scrap2:GetItemName(id))
		button.id = id
	end)

	self.searchCondition, self.activeTag = self.Yup, 1
	self.Container, self.Tab = Scrap2Container, Scrap2.MerchantTab
	self.ItemsPriority = TableUtil.CreatePriorityTable(function(a,b)
		if a.quality ~= b.quality then
			return a.quality > b.quality
		elseif a.class ~= b.class then
			return a.class > b.class
		elseif a.subclass ~= b.subclass then
			return a.subclass > b.subclass
		end
		return a.name < b.name
	end, true)

	self:SetScript('OnShow', self.OnShow)
	self:SetScript('OnUpdate', self.OnUpdate)
	self:SetScript('OnHide', self.UnregisterAll)
	self.ItemsBox:SetScript('OnLeave', GameTooltip_Hide)
	self.ItemsBox:SetScript('OnMouseDown', self.OnDropItem)
	self.ItemsBox:SetScript('OnReceiveDrag', self.OnDropItem)
	self.SearchBox:HookScript('OnTextChanged', self.OnSearchChanged)
	self.OptionsWheel.tooltipTitle = COMPACT_UNIT_FRAME_PROFILE_SUBTYPE_ALL
	self.OptionsDropdown:SetupMenu(Scrap2.Menus.ItemFilters)
	self.OptionsDropdown:SetText(L.ItemFilters)
	self.NewTag:SetText(L.NewTag)
	self.Container:SetSize(self:GetSize())
	self.TagsBox:Init(tagList)

	ScrollUtil.InitScrollBoxListWithScrollBar(self.ItemsBox, self.ScrollBar, itemGrid)
	RegisterUIPanel(self.Container, {area = 'left', pushable = 3, whileDead = 1})
end


--[[ Toggle ]]--

function Frame:Toggle()
	if not MerchantFrame:IsShown() or Scrap2.MerchantTab:IsEnabled() then
		if self:IsVisible() then
			PlaySound(SOUNDKIT.IG_CHARACTER_INFO_CLOSE)
			HideUIPanel(self.Container)
		else
			PlaySound(SOUNDKIT.IG_CHARACTER_INFO_OPEN)
			ShowUIPanel(self.Container)
		end

		self:Anchor(self.Container)
	end
end

function Frame:Anchor(parent)
	self:SetParent(parent)
	self:SetPoint('TOPLEFT')
	self:Show()
end

function Frame:OnShow()
	self:RegisterEvent('ITEM_DATA_LOAD_RESULT', 'OnItemData')
	self:RegisterSignal('LIST_CHANGED', 'UpdateItems')
	self:RegisterSignal('TAGS_CHANGED', 'UpdateTags')
	self:UpdateTags()
end


--[[ Events ]]--

function Frame:OnItemData(id, success)
	if success then
		self:Delay(0.5, 'UpdateItems', true)
		self:CacheItem(id)
	end
end

function Frame.OnSearchChanged()
	Frame.searchCondition = Search:Compile(Frame.SearchBox:GetText())
	Frame:Delay(0.1, 'UpdateItems', true)
end

function Frame.OnTagClick(region, button)
	if button == 'LeftButton' then
		PlaySound(SOUNDKIT.IG_ABILITY_PAGE_TURN)
		Frame.activeTag = region.tag.id
		Frame:UpdateTags()
	elseif region.tag.id > 0 then
		MenuUtil.CreateContextMenu(region, Scrap2.Menus:TagOptions(region.tag))
	else
		PlaySound(GetRandomArrayEntry({1024, 3037, 6820}))
	end
end

function Frame.OnUpdate()
	local held, id = GetCursorInfo()
	local hasItem = held == 'item' and Frame.ItemsBox:IsMouseOver()

	if hasItem ~= Frame.ItemsBox.DropOverlay:IsShown() or hasItem and not GameTooltip:IsShown() then
		if hasItem then
			GameTooltip:SetOwner(Frame.ItemsBox, 'ANCHOR_CURSOR')
			GameTooltip:SetText(format(L.SetItemTag, Scrap2:GetItemName(id), Scrap2.Tags[Frame.activeTag].name))
			GameTooltip:Show()
		end

		Frame.ItemsBox.DropOverlay:SetShown(hasItem)
		Frame.ItemsBox:ForEachFrame(function(button)
			button:EnableMouse(not hasItem)
		end)
	end
end

function Frame.OnDropItem()
	local held, id = GetCursorInfo()
	if held == 'item' then
		Scrap2:SetTag(id, Frame.activeTag)
		GameTooltip_Hide()
		ClearCursor()
	end
end


--[[ Update ]]--

function Frame:UpdateTags()
	local enabled, disabled = {}, {}
	for _, tag in pairs(Scrap2.Tags) do
		tinsert(tag.enabled and enabled or disabled, tag)
	end

	if #disabled > 0 then
		tinsert(enabled, 'line')
		tAppendAll(enabled, disabled)
	end

	self.TagsBox:SetDataProvider(CreateDataProvider(enabled))
	self:UpdateItems(true)
end

function Frame:UpdateItems(resetScroll)
	local items = CreateDataProvider()

	for id, tag in pairs(Scrap2.List) do
		if tag == self.activeTag then
			if not C.Item.IsItemDataCachedByID(id) then
				C.Item.RequestLoadItemDataByID(id)
			else
				self:CacheItem(id)
			end
		end
	end

	self.ItemsPriority:Iterate(function(id, info)
		local tag = Scrap2.List[id]
		if tag == self.activeTag and C.Item.IsItemDataCachedByID(id) and self.searchCondition(info.link) then
			items:InsertInternal(id)
		end
	end)
	self.ItemsBox:SetDataProvider(items, not resetScroll)
end

function Frame:CacheItem(id)
	if not self.ItemsPriority[id] then
		local name, link , quality, _,_,_,_,_,_,_,_, class, subclass = C.Item.GetItemInfo(id)
		self.ItemsPriority[id] = {name = name, link = link, quality = quality, class = class, subclass = subclass}
	end
end
