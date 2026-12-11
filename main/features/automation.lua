--[[
	Copyright 2008-2025 João Cardoso, All Rights Reserved
	Automatically performs interface actions according to settings.
--]]

local Automation = Scrap2:NewModule('Automation')
local Sushi = LibStub('Sushi-3.3')

local L = LibStub('AceLocale-3.0'):GetLocale('Scrap2')
local C = LibStub('C_Everywhere')


--[[ Events ]]--

function Automation:OnLoad()
	self:RegisterEvent('PLAYER_INTERACTION_MANAGER_FRAME_SHOW')
	self:RegisterEvent('BAG_UPDATE_DELAYED')
	self:RegisterEvent('BANKFRAME_OPENED')
	self:RegisterEvent('MERCHANT_SHOW')
end

function Automation:MERCHANT_SHOW()
	self:Run(5)
	self:Repair()
end

function Automation:BANKFRAME_OPENED()
	if C.Bank.CanUseBank(Enum.BankType.Character) then
		self:Run(25)
	end
	if C.Bank.CanUseBank(Enum.BankType.Account) then
		self:Run(30)
	end
end

function Automation:PLAYER_INTERACTION_MANAGER_FRAME_SHOW(npc)
	if npc == Enum.PlayerInteractionType.GuildBanker then
		self:ContinueOn('GUILDBANKBAGSLOTS_CHANGED', 'Run', 35)
	end
end

function Automation:BAG_UPDATE_DELAYED()
	local merchant = Scrap2.Tags[5]
	if merchant.enabled and merchant.autoClean then
		self:Clean()
	end
end


--[[ API ]]--

function Automation:Run(tag)
	local tag = Scrap2.Tags[tag]
	if tag and tag.enabled and tag.auto then
		Scrap2:UseItems(tag.id)
	end
end

function Automation:Repair()
	local cost = GetRepairAllCost()
	local merchant = Scrap2.Tags[5]
	if cost > 0 and merchant.enabled and merchant.repair then
		local allowance = GetGuildBankWithdrawMoney() or -1
		local canGuild = CanGuildBankRepair and CanGuildBankRepair() and not GetGuildInfoText():find('%[noautorepair%]')
		local useGuild = canGuild and (allowance < 0 or allowance >= cost) and merchant.guildRepair

		if useGuild or GetMoney() >= cost then
			RepairAllItems(useGuild)
			Scrap2:Print('MONEY', useGuild and L.GuildRepaired or L.Repaired, GetMoneyString(cost, true))
		end
	end
end

function Automation:Clean()
	if self:HasInventorySpace() then
		Sushi.Popup:Cancel('Scrap2_Clean')
	elseif not Sushi.Popup:GetActive('Scrap2_Clean') then
		local cheapest = Scrap2:FindCheapest(5)
		if cheapest.hyperlink then
			Sushi.Popup {
				id = 'Scrap2_Clean',
				text = L.ConfirmDestroy:format(GetMoneyString(cheapest.value, true)),
				item = cheapest.hyperlink, stackCount = cheapest.stackCount,
				button1 = DELETE, button2 = CANCEL,
				OnAccept = function()
					local item = C.Container.GetContainerItemInfo(cheapest.bag, cheapest.slot)
					local same = item and not item.isLocked and item.hyperlink == cheapest.hyperlink and item.stackCount == cheapest.stackCount
					if same and Scrap2.Tags[5].autoClean and Scrap2:GetTag(item.itemID) == 5 and not self:HasInventorySpace() and not GetCursorInfo() then
						C.Container.PickupContainerItem(cheapest.bag, cheapest.slot)
						DeleteCursorItem()
					end
				end
			}
		end
	end
end

function Automation:HasInventorySpace()
	for bag = BACKPACK_CONTAINER, NUM_BAG_SLOTS do
		local slots, family = C.Container.GetContainerNumFreeSlots(bag)
		if slots and slots > 0 and family == 0 then
			return true
		end
	end
end
