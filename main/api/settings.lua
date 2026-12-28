--[[
	Copyright 2008-2026 João Cardoso, All Rights Reserved
	Initalization of tags, lists and general settings.
--]]

local Sets = Scrap2:NewModule('Settings', 'StaleCheck-1.0')
local L = LibStub('AceLocale-3.0'):GetLocale('Scrap2')
local C = LibStub('C_Everywhere')
local E = Scrap2.Enum


--[[ Defaults ]]--

Sets.BaseTags = {
	[E.None] = {name = NONE, color = {1,1,1,0}, stamp = false, enabled = true},
	[E.Merchant] = {name = MERCHANT, icon = 'Interface/Addons/Scrap/art/coin', color = {ITEM_QUALITY_COLORS[0].color:GetRGB()}, limit = 12, safe = true, repair = true, glow = true, enabled = true},
	[E.Disenchant] = {name = ROLL_DISENCHANT, icon = 'Interface/Addons/Scrap/art/disenchant', color = {0.67, 0.439, 0.89}, glow = true, event = 'SKILL_LINES_CHANGED', enabled = function() return Sets:IsPlayerEnchanter() end},
	[E.Auctions] = {name = AUCTIONS, icon = 'Interface/Addons/Scrap/art/tag', color = {0, 0.54, 0.84}, glow = true, enabled = true},
	[E.Mail] = {name = MAIL_LABEL, atlas = 'mailbox', color = {0.64, 0.54, 0.43}, glow = true, enabled = not Scrap2.ON_RETAIL},
	[E.Bank] = {name = BANK, icon = 'Interface/Addons/Scrap/art/crate', color = {0.45, 0.32, 0.15}, type = 0, glow = not Scrap2.ON_RETAIL, enabled = true}
}

if Scrap2.ON_RETAIL then
	Sets.BaseTags[E.Warband] = {name = ACCOUNT_QUEST_LABEL, atlas = 'warbands-icon', color = {0.45, 0.32, 0.15}, type = 2, enabled = true}
end

if GuildBankFrame_LoadUI then
	Sets.BaseTags[E.Guild] = {name = GUILD, icon = 'Interface/Addons/Scrap/art/banner', color = {0.13, 0.18, 0.32}, limit = 1, type = 1, glow = true,
	                             event = 'PLAYER_GUILD_UPDATE', enabled = C.GuildInfo.IsGuildOfficer}
end

Sets.BaseList = {
	[2459] = 0,    [3300] = 0,    [3670] = 0,    [5040] = 0,
	[5092] = 0,    [5093] = 0,    [5094] = 0,    [6150] = 0, [6529] = 0,
	[11406] = 0,   [11944] = 0,   [12709] = 0,   [19969] = 0,
	[24368] = 0,   [25402] = 0,   [29530] = 0,   [29532] = 0,
	[33820] = 0,   [36812] = 0,   [39878] = 0,   [40585] = 0,
	[40586] = 0,   [40772] = 0,   [43157] = 0,   [44934] = 0,
	[44935] = 0,   [45688] = 0,   [45689] = 0,   [45690] = 0,
	[45691] = 0,   [48954] = 0,   [48955] = 0,   [48956] = 0,
	[48957] = 0,   [51557] = 0,   [51558] = 0,   [51559] = 0,
	[51560] = 0,   [62072] = 0,   [63206] = 0,   [63207] = 0,
	[63352] = 0,   [63353] = 0,   [64400] = 0,   [64401] = 0,
	[64402] = 0,   [65274] = 0,   [67410] = 0,   [86143] = 0,
	[87216] = 0,   [89124] = 0,   [90561] = 0,   [92665] = 0,
	[92675] = 0,   [92676] = 0,   [92677] = 0,   [92678] = 0,
	[92679] = 0,   [92680] = 0,   [92681] = 0,   [92682] = 0,
	[92683] = 0,   [92741] = 0,   [92742] = 0,   [109076] = 0,
	[109253] = 0,  [114002] = 0,  [114128] = 0,  [114129] = 0,
	[114131] = 0,  [114745] = 0,  [114808] = 0,  [114943] = 0,
	[120301] = 0,  [120302] = 0,  [136377] = 0,  [140192] = 0,
	[156631] = 0,  [160705] = 0,  [166559] = 0,  [166560] = 0,
}

Sets.Defaults = {
	list = DEFAULT,
	soulboundGear = 0, warboundGear = 0, otherGear = 0,
	reagents = Scrap2.ON_RETAIL and E.Bank or 0,
	warbound = E.Warband,
	gearLvl = 0.9,
	iLvl = 0.9
}


--[[ Startup ]]--

function Sets:OnLoad()
	self:Migrate() -- temporary

	Scrap2Character = self:SetDefaults(Scrap2Character or {}, self.Defaults)
	Scrap2Account = self:SetDefaults(Scrap2Account or {}, {
		lists = {[DEFAULT] = {}},
		tags = self.BaseTags
	})

	Scrap2.Filters = Scrap2Character
	Scrap2.List = Scrap2Account.lists[Scrap2.Filters.list] or Scrap2Account.lists[DEFAULT]
	Scrap2.Tags = Scrap2Account.tags

	for _, list in pairs(Scrap2Account.lists) do
		self:SetDefaults(list, self.BaseList)
	end

	for id, tag in pairs(self.BaseTags) do
		if type(id) == 'number' then
			local color = tag.color
			color.r, color.g, color.b, color.a = unpack(color)
			color.a, color[1], color[2], color[3], color[4] = color.a or 1

			tag.id = id
			tag.stamp, tag.auto = tag.stamp ~= false, true
			tag.limit = tag.limit or math.huge

			if tag.event then
				local updater = function() self.Defaults[id] = tag:enabled() end
				self:RegisterEvent(tag.event, updater)
				updater()
			else
				self.Defaults[id] = tag.enabled
			end

			if tag.atlas or tag.icon then
				_G['BINDING_NAME_SCRAP_TAG_' .. id] = L.TagBinding:format(Scrap2:GetTagName(id, 14))
			end
		end
	end

	if Scrap2Account.welcome then
		self:CheckForUpdates('Scrap', Scrap2Account, 'interface/addons/scrap/art/scrap-big')
	elseif AddOnUtil.LoadAddOn('Scrap_Config') then
		Scrap2.Welcome:Open()
	end
end

function Sets:IsPlayerEnchanter()
	for i, profession in ipairs{ GetProfessions() } do
		local lineID = profession and select(7, GetProfessionInfo(profession))
		if lineID == 333 then
			return true
		end
	end
end


--[[ Scrap1 Migration. Will be deprecated eventually ]]--

local function import(target, key, value)
	if target[key] == nil then
		target[key] = value
	end
end

local function importList(list, old)
	if type(old) ~= 'table' then return end

	for id, junk in pairs(old) do
		if type(id) == 'number' and type(junk) == 'boolean' then
			import(list, id, junk and E.Merchant or E.None)
		end
	end
end

function Sets:Migrate()
	local account, character = Scrap_Sets, Scrap_CharSets
	if type(account) ~= 'table' and type(character) ~= 'table' then return end

	Scrap2Account = Scrap2Account or {}
	Scrap2Character = Scrap2Character or {}
	Scrap2Account.lists = Scrap2Account.lists or {}
	local lists, filters = Scrap2Account.lists, Scrap2Character
	local migrated

	if type(account) == 'table' and not account.migratedToScrap2 then
		Scrap2Account.tags = Scrap2Account.tags or {}
		Scrap2Account.tags[E.Merchant] = Scrap2Account.tags[E.Merchant] or {}
		lists[DEFAULT] = lists[DEFAULT] or {}

		local merchant = Scrap2Account.tags[E.Merchant]
		import(merchant, 'auto', account.sell)
		import(merchant, 'repair', account.repair)
		import(merchant, 'guildRepair', account.guild)
		import(merchant, 'safe', account.safe)
		import(merchant, 'stamp', account.icons)
		import(merchant, 'glow', account.glow)
		importList(lists[DEFAULT], account.list)
		account.migratedToScrap2 = true
		migrated = true
	end

	if type(character) == 'table' and not character.migratedToScrap2 then
		import(filters, 'soulboundGear', character.equip and E.Merchant or E.None)
		import(filters, 'unusable', character.unusable and E.Merchant or E.None)
		import(filters, 'consumables', character.consumable and E.Merchant or E.None)
		import(filters, 'gearLvl', character.equipLvl or 0.15)
		import(filters, 'iLvl', character.consumableLvl or 0.15)

		local list = {}
		importList(list, character.list)
		if next(list) then
			local base = UnitName('player') .. '-' .. GetRealmName()
			local name, suffix = base, 2
			while lists[name] do
				name, suffix = base .. ' (' .. suffix .. ')', suffix + 1
			end

			lists[name] = list
			if not character.share then
				import(filters, 'list', name)
			end
		end

		character.migratedToScrap2 = true
		migrated = true
	end

	if migrated then
		Scrap2:Print('SYSTEM', L.SettingsConverted)
	end
end
