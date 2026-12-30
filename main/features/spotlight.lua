--[[
	Copyright 2008-2026 João Cardoso, All Rights Reserved
	Shows tag icons in the default bags.
--]]

local C = LibStub('C_Everywhere')
local Spotlight = Scrap2:NewModule('Spotlight')


--[[ Hook UI ]]--

function Spotlight:OnLoad()
	self.Buttons = {}
	self:RegisterSignal('LIST_CHANGED', 'UpdateAll')
	self:RegisterSignal('TAGS_CHANGED', 'UpdateAll')

	hooksecurefunc(ItemButtonMixin.SetItemButtonQuality and ItemButtonMixin or _G, 'SetItemButtonQuality',
	               GenerateClosure(self.UpdateButton, self))
end

function Spotlight:UpdateAll()
	for button in pairs(self.Buttons) do
		self:UpdateButton(button)
	end
end


--[[ Draw ]]--

function Spotlight:UpdateButton(button)
	local tag = Scrap2:GetTagInfo(self:GetItem(button))
	local r,g,b,a = ColorMixin.GetRGBA(tag.color)

	local icon = self.Buttons[button] or self:CreateTextures(button)
    icon[tag.icon and 'SetTexture' or 'SetAtlas'](icon, tag.icon or tag.atlas)
	icon:SetShown(tag.stamp)

	local glow = icon.Glow
	glow:SetVertexColor(r,g,b,a)
	glow:SetShown(tag.glow)

	if button.NewItemTexture then
		if tag.glow then
			button.NewItemTexture:SetAtlas('bags-glow-white')
			button.NewItemTexture:SetVertexColor(r,g,b,a)
		else
			button.NewItemTexture:SetVertexColor(1,1,1)
		end
	end
	
	if button.IconQuestTexture then
		button.IconQuestTexture:SetAlpha(tag.stamp and 0 or 1)
	end
	if button.IconBorder then
		button.IconBorder:SetAlpha(tag.glow and 0 or 1)
	end
	if button.IconGlow then
		button.IconGlow:SetAlpha(tag.glow and 0 or 1)
	end
	if button.JunkIcon then
		button.JunkIcon:SetAlpha(0)
	end
end

function Spotlight:CreateTextures(button)
	local icon = button:CreateTexture(nil, 'OVERLAY', nil, 1)
	icon:SetPoint('TOPLEFT', 1, 0)
	icon:SetSize(16,16)

	local glow = button:CreateTexture(nil, 'OVERLAY', nil, 0)
	glow:SetTexture('Interface/Buttons/UI-ActionButton-Border')
	glow:SetBlendMode('ADD')
	glow:SetPoint('CENTER')
	glow:SetSize(67, 67)

	icon.Glow = glow
	self.Buttons[button] = icon
	return icon
end

function Spotlight:GetItem(button)
	local location = button.GetItemLocation and button:GetItemLocation()
	if not location then
		local parent = button:GetParent()
		location = parent and ItemLocation:CreateFromBagAndSlot(parent:GetID(), button:GetID())
	end

	return location and C.Item.DoesItemExist(location) and C.Item.GetItemID(location), location
end