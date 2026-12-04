--[[
	Copyright 2008-2025 João Cardoso, All Rights Reserved
	Adds a tab to the merchant frame that opens the Scrap2 frame, taint free.
--]]

local Tab = Scrap2:NewModule('MerchantTab', LibStub('SecureTabs-2.0'):Add(MerchantFrame, nil, 'Scrap2'))
local L = LibStub('AceLocale-3.0'):GetLocale('Scrap2')
local W,H = MerchantFrame:GetSize()

function Tab:OnSelect()
	if AddOnUtil.LoadAddOn('Scrap2_Window') then
		Scrap2.Frame:Anchor(MerchantFrame)
		Scrap2.Frame:SetFrameLevel(600)
		HideUIPanel(Scrap2.Frame.Container)

		MerchantFrame.CloseButton:SetFrameLevel(610)
		MerchantFrame:SetSize(Scrap2.Frame:GetSize())
		UpdateUIPanelPositions(MerchantFrame)
	else
		self:Print('SYSTEM', L.MissingAddon:format('Scrap Window'))
	end
end

function Tab:OnDeselect()
	if Scrap2.Frame then
		Scrap2.Frame:Hide()
		MerchantFrame:SetSize(W,H)
		UpdateUIPanelPositions(MerchantFrame)
	end
end
