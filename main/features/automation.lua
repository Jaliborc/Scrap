--[[
	Copyright 2008-2026 João Cardoso, All Rights Reserved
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
	if Scrap2.Filters[5] and Scrap2.Tags[5].autoClean then
		self:Clean()
	end
end


--[[ API ]]--

function Automation:Run(tag)
	if Scrap2:IsTagEnabled(tag) and Scrap2.Tags[tag].auto then
		Scrap2:UseItems(tag)
	end
end

function Automation:Repair()
	local cost = GetRepairAllCost()
	local merchant = Scrap2.Tags[5]
	if cost > 0 and Scrap2.Filters[5] and merchant.repair then
		local allowance = GetGuildBankWithdrawMoney() or -1
		local canGuild = CanGuildBankRepair and CanGuildBankRepair() and not GetGuildInfoText():find('%[noautorepair%]')
		local useGuild = canGuild and (allowance < 0 or allowance >= cost) and merchant.guildRepair

		if useGuild or GetMoney() >= cost then
			RepairAllItems(useGuild)
			Scrap2:Print('MONEY', format(useGuild and L.GuildRepaired or L.Repaired, GetMoneyString(cost, true)))
		end
	end
end

function Automation:Clean()
	if self:HasInventorySpace() then
		Sushi.Popup:Cancel('Scrap2_Clean')
	elseif not Sushi.Popup:GetActive('Scrap2_Clean') then
		local cheapest = self:FindCheapest(5)
		if cheapest then
			Sushi.Popup {
				id = 'Scrap2_Clean',
				text = L.ConfirmDestroy:format(GetMoneyString(cheapest.value, true)),
				item = cheapest.hyperlink, stackCount = cheapest.stackCount,
				button1 = DELETE, button2 = CANCEL,
				OnAccept = function()
					local item = C.Container.GetContainerItemInfo(cheapest.location:GetBagAndSlot())
					if item and not item.isLocked and item.hyperlink == cheapest.hyperlink and item.stackCount == cheapest.stackCount then
						self:Destroy(cheapest)
					end
				end
			}
		end
	end
end

function Automation:Destroy(item)
	local item = item or self:FindCheapest(5)
	if item and item.hyperlink then
		ClearCursor()
		C.Container.PickupContainerItem(item.location:GetBagAndSlot())
		DeleteCursorItem()

		if not CursorHasItem() then
			local count = (item.stackCount or 1) > 1 and format(' x%d', item.stackCount) or ''
			local icon = item.iconFileID and format('|T%s:12:12|t ', item.iconFileID) or ''
			Scrap2:Print('LOOT', L.Destroyed:format(icon .. item.hyperlink .. count))
		end
	end
end

function Automation:FindCheapest(tag)
	local cheapest
	for item, location in Scrap2:IterateInventory(tag) do
		local value = (select(11, C.Item.GetItemInfo(item.hyperlink or item.itemID)) or math.huge) * (item.stackCount or 1)
		if item.hyperlink and value < (cheapest and cheapest.value or math.huge) then
			cheapest = item
			cheapest.location, cheapest.value = location, value
		end
	end
	return cheapest
end

function Automation:HasInventorySpace()
	for bag = BACKPACK_CONTAINER, NUM_BAG_SLOTS do
		local slots, family = C.Container.GetContainerNumFreeSlots(bag)
		if slots and slots > 0 and family == 0 then
			return true
		end
	end
end
