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

	local portrait = backdrop:GetParent():CreateTexture(nil, 'OVERLAY')
	portrait:SetTexture('Interface\\Addons\\Scrap\\art\\scrap-big')
	portrait:SetPoint('BOTTOMLEFT', backdrop, 3, 3)
	portrait:SetPoint('TOPRIGHT', backdrop, -3,-3)

	local mask = backdrop:GetParent():CreateMaskTexture()
	mask:SetTexture('Interface\\CharacterFrame\\TempPortraitAlphaMask')
	mask:SetPoint('BOTTOMLEFT', backdrop, 4, 4)
	mask:SetPoint('TOPRIGHT', backdrop, -4,-4)
	backdrop:AddMaskTexture(mask)
	portrait:AddMaskTexture(mask)

	if not self.portrait then
		local decal = self.RightInset:CreateTexture(nil, 'BACKGROUND', nil, 1)
		decal:SetTexture('Interface\\Addons\\Scrap\\art\\decal')
		decal:SetPoint('BOTTOMRIGHT', -4, 4)
		decal:SetSize(320, 320)
		decal:SetAlpha(0.1)
	end

	local tagList = CreateScrollBoxListLinearView()
	tagList:SetElementFactory(function(factory, tag)
		if tag ~= 'line' then
			factory('Scrap2TagButtonTemplate', function(button, tag)
				local icon = tag.icon or tag.atlas or 'capacitance-general-workordercheckmark'
				local mode = tag.icon and 'SetTexture' or 'SetAtlas'
				local disabled = not Scrap2.Filters[tag.id]
				local checked = tag.id == self.activeTag

				button.tag = tag
				button:SetText(tag.name)
				button.IconGlow[mode](button.IconGlow, icon)
				button.Icon[mode](button.Icon, icon)

				button.Selection:SetShown(checked)
				button.Checked:SetShown(checked)
				button.Ring:SetDesaturated(disabled)
				button.Icon:SetDesaturated(disabled)
				button.IconGlow:SetDesaturated(disabled)
				button:SetNormalFontObject(disabled and GameFontDisableLeft
				                           or checked and GameFontHighlightLeft
										   or GameFontNormalLeft)
			end)
		else
			factory('Scrap2TagSeparatorTemplate', nop)
		end
	end)

	local itemGrid = CreateScrollBoxListGridView(3, 6,6,10,10, 5,5)
	itemGrid:SetElementInitializer('Scrap2ItemButtonTemplate', function(button, item)
		local id = item.id
		button.Icon:SetTexture(C.Item.GetItemIconByID(id))
		button:SetText(Scrap2:GetItemName(id))
		button.id = id
	end)

	self.searchCondition, self.activeTag = self.Yup, 5
	self.Container, self.Tab, self.Items = Scrap2Container, Scrap2.MerchantTab, CreateDataProvider()
	self.ProfileButton.tooltipTitle = L.Profiles

	self:SetScript('OnShow', self.OnShow)
	self:SetScript('OnUpdate', self.OnUpdate)
	self:SetScript('OnHide', self.OnHide)
	self.ItemsBox:SetScript('OnLeave', GameTooltip_Hide)
	self.ItemsBox:SetScript('OnMouseDown', self.OnDropItem)
	self.ItemsBox:SetScript('OnReceiveDrag', self.OnDropItem)
	self.SearchBox:HookScript('OnTextChanged', self.OnSearchChanged)
	self.FiltersDropdown:SetupMenu(Scrap2.Menus.ItemFilters)
	self.FiltersDropdown:SetText(L.ItemFilters)
	self.Container:SetSize(self:GetSize())
	self.NewTag:SetText(L.NewTag)

	ScrollUtil.InitScrollBoxListWithScrollBar(self.ItemsBox, self.ScrollBar, itemGrid)
	RegisterUIPanel(self.Container, {area = 'left', pushable = 3, whileDead = 1})

	self.TagsBox:Init(tagList)
	self.Items:SetSortComparator(self.ItemComparator, true)
	self.ItemsBox:SetDataProvider(self.Items)
end


--[[ Toggle ]]--

function Frame:Toggle()
	if not MerchantFrame:IsShown() or Scrap2.MerchantTab:IsEnabled() then
		if self:IsVisible() then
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

function Frame:OnHide()
	self:UnregisterAll()
	if self:GetParent() == self.Container then
		PlaySound(SOUNDKIT.IG_CHARACTER_INFO_CLOSE)
	end
end


--[[ Events ]]--

function Frame:OnItemData(id, success)
	if success then
		self:Delay(0.5, 'UpdateItems')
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
	local locale = LibStub('AceLocale-3.0'):GetLocale('Scrap2')

	if hasItem ~= Frame.ItemsBox.DropOverlay:IsShown() or hasItem and not GameTooltip:IsShown() then
		if hasItem then
			GameTooltip:SetOwner(Frame.ItemsBox, 'ANCHOR_CURSOR')
			GameTooltip:SetText(format(locale.TagItem, Scrap2:GetItemName(id, 14), Scrap2.Tags[Frame.activeTag].name))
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
	for id, tag in Scrap2:IterateTags() do
		tinsert(Scrap2.Filters[id] and enabled or disabled, tag)
	end

	if #disabled > 0 then
		tinsert(enabled, 'line')
		tAppendAll(enabled, disabled)
	end

	if not Scrap2.Tags[self.activeTag] then
		self.activeTag = 0
	end

	self.TagsBox:SetDataProvider(CreateDataProvider(enabled))
	self:UpdateItems(true)
end

function Frame:UpdateItems(resetScroll)
	local removed, added = {}, {}
	local loading = false

	for _, item in self.Items:Enumerate() do
		removed[item.id] = true
	end

	for id, tag in pairs(Scrap2.List) do
		if tag == self.activeTag then
			local name, link, quality, _,_,_,_,_,_,_,_, class, subclass = self:GetItemInfo(id)
			if not link then
				C.Item.RequestLoadItemDataByID(id)
				loading = true
			elseif self.searchCondition(link) then
				if removed[id] then
					removed[id] = nil
				else
					tinsert(added, {id = id, name = name, quality = quality, class = class, subclass = subclass})
				end
			end
		end
	end

	self.Items:RemoveAllByPredicate(function(item) return removed[item.id] end)
	self.Items:InsertTable(added)

	local empty = self.Items:IsEmpty() and not loading
	if empty then
		self.ItemsBox.EmptyTitle:SetText(Scrap2:GetTagName(self.activeTag, 22, true))
		self.ItemsBox.EmptyHint:SetText(self.SearchBox:GetText() == '' and L.DropHint or L.NoMatches)
	end

	self.ItemsBox.EmptyTitle:SetShown(empty)
	self.ItemsBox.EmptyHint:SetShown(empty)

	if resetScroll then
		self.ItemsBox:ScrollToBegin(ScrollBoxConstants.NoScrollInterpolation)
	end
end

function Frame:GetItemInfo(id)
	if C.Item.IsItemDataCachedByID(id) then
		return C.Item.GetItemInfo(id)
	end
end

function Frame.ItemComparator(a,b)
	if a.quality ~= b.quality then
		return a.quality > b.quality
	elseif a.class ~= b.class then
		return a.class > b.class
	elseif a.subclass ~= b.subclass then
		return a.subclass > b.subclass
	end
	return a.name < b.name
end
