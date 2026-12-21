--[[
	Copyright 2008-2025 João Cardoso, All Rights Reserved
	Context menus for addon configuration.
--]]

local Menus = Scrap2:NewModule('Menus', 'MutexDelay-1.0')
local L = LibStub('AceLocale-3.0'):GetLocale('Scrap2_Window')
local Sushi = LibStub('Sushi-3.3')

local EDIT_ICON =  '|TInterface/Addons/Scrap2/art/t:14:14:0:0:32:32:0:32:0:32:255:209:0|t ' .. EDIT
local DELETE_ICON = '|TInterface/Addons/Scrap2/art/bin:14|t ' .. DELETE
local NONE = Menus.None


--[[ Utils ]]--

local function signal(call)
	return function(...)
		call(...)
		Menus:SendSignal('TAGS_CHANGED')
	end
end

local function toggle(table, key)
	return function() return table[key] end,
		signal(function() table[key] = not table[key] end)
end

local function checkbox(parent, tag, key, label, tooltip)
	local option = parent:CreateCheckbox(label, toggle(tag, key))
	option:SetTooltip(function(tip)
		GameTooltip_SetTitle(tip, label)
		GameTooltip_AddNormalLine(tip, tooltip)
	end)
end

local function colorpicker(color)
	local r,g,b,a = ColorMixin.GetRGBA(color)
	local info = {
		hasOpacity = 1,
		r = r, g = g, b = b, opacity = a or 1,
		swatchFunc = signal(function() color.r, color.g, color.b = ColorPickerFrame:GetColorRGB() end),
		opacityFunc = signal(function() color.a = ColorPickerFrame:GetColorAlpha() end),
		cancelFunc = signal(function(v) ColorMixin.SetRGBA(color, ColorMixin.GetRGBA(v)) end)
	}

	return function() ColorPickerFrame:SetupColorPickerAndShow(info) end, info
end

local function tagSwitch(row, key, incompatible)
	row:SetResponse(MenuResponse.Open)
	row:AddInitializer(function(row)
		local marker = row:AttachTexture()
		marker:SetAtlas('common-dropdown-tickradial')
		marker:SetDrawLayer('OVERLAY')
		marker:SetSize(10, 10)

		local fill = row:AttachTexture()
		fill:SetAtlas('common-dropdown-icon-radialtick-yellow')
		fill:SetDrawLayer('OVERLAY', 1)
		fill:SetAllPoints(marker)

		local text = row.fontString
		local offset = 4

		local function selected(option, color)
			text:SetTextColor(color:GetRGB())
			marker:SetPoint('BOTTOMRIGHT', option, 'BOTTOMRIGHT', 2, -2)
			marker:SetParent(option)
			fill:SetParent(option)
		end

		for id, tag in Scrap2:IterateTags() do
			if Scrap2.Filters[id] and not tContains(incompatible or NONE, tag.id) then
				local color = Scrap2:GetBrightColor(tag.color)
				local icon = tag.icon or tag.atlas or 'capacitance-general-workordercheckmark'

				local option = MenuTemplates.AttachBasicButton(row, 16, 16)
				option:SetHighlightTexture(icon, 'ADD')
				option:SetPoint('RIGHT', -offset, 0)
				option:RegisterForClicks('AnyUp')
				option:SetNormalTexture(icon)
				option:SetScript('OnClick', function(option)
					if (Scrap2.Filters[key] or 0) ~= tag.id then
						selected(option, color)
						PlaySound(SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON)

						Scrap2.Filters[key] = tag.id
						Scrap2:SendSignal('LIST_CHANGED')
					end
				end)

				MenuTemplates.SetUtilityButtonTooltipText(option, Scrap2:GetTagName(id))
				if (Scrap2.Filters[key] or 0) == tag.id then
					selected(option, color)
				end

				offset = offset + 20
			end
		end

		return math.ceil(text:GetStringWidth()) + offset + 4, math.max(text:GetHeight(), 16)
	end)
end

local function slider(parent, key)
	local proxy = parent:CreateTemplate('Scrap2SliderTemplate')
	proxy:AddResetter(function(f) f.Edit:Release() end)
	proxy:AddInitializer(function(f)
		local v = (Scrap2.Filters[key] or 0.7) * 100
		local mutator = function(v)
			v = min(max(tonumber(v) or 100, 1), 100)
			Scrap2.Filters[key] = v / 100

			f.Slider:SetValue(v)
			f.Edit:SetValue(Round(v))
			Menus:Delay(0.1, 'SendSignal', 'LIST_CHANGED')
		end

		f.Slider:SetMutatorFunction(mutator)
		f.Edit = Sushi.DarkEdit(f, nil, '%s%')
		f.Edit:SetCall('OnText', function(_,v) mutator(v) end)
		f.Edit:SetPoint('RIGHT', -8,0)
		f.Edit:SetNumeric(true)

		mutator(v)
	end)
	return proxy
end

local function newList(source)
	Sushi.Popup {
		id = 'Scrap2_NewList', text = L.EnterListName, editBox = '', button1 = OKAY, button2 = CANCEL,
		CanAccept = function(_, name) return strtrim(name or '') ~= '' and not Scrap2Account.lists[name] end,
		OnAccept = function(_, name)
			Scrap2Account.lists[name] = Menus:SetDefaults(source and Mixin({}, source) or {}, Scrap2.Settings.BaseList)
		end
	}
end


--[[ API ]]--

function Menus:ItemFilters(drop)
	drop:SetTag('Scrap2_ItemFilters')
	drop:CreateTitle(BAG_FILTER_EQUIPMENT)

	local lowLevel = drop:CreateButton(L.LowLevel)
	tagSwitch(lowLevel:CreateButton(ITEM_SOULBOUND), 'soulboundGear', {25,30})

	if Scrap2.Tags[30] then
		tagSwitch(lowLevel:CreateButton(ITEM_ACCOUNTBOUND), 'warboundGear', {30})
	end
	
	tagSwitch(lowLevel:CreateButton(OTHER), 'otherGear')
	slider(lowLevel, 'gearLvl'):SetTooltip(function(tip)
		GameTooltip_SetTitle(tip, L.ItemLevelThreshold)
		GameTooltip_AddNormalLine(tip, L.EquipmentThresholdTip)
	end)

	tagSwitch(drop:CreateButton(MOUNT_JOURNAL_FILTER_UNUSABLE), 'unusable', {25,30})
	tagSwitch(drop:CreateButton(FOLLOWERLIST_LABEL_UNCOLLECTED), 'uncollected')

	drop:CreateDivider()
	drop:CreateTitle(BAG_FILTER_CONSUMABLES)

	tagSwitch(drop:CreateButton(L.LowLevel), 'consumables', {10})
	slider(drop, 'iLvl'):SetTooltip(function(tip)
		GameTooltip_SetTitle(tip, L.ItemLevelThreshold)
		GameTooltip_AddNormalLine(tip, L.ConsumableThresholdTip)
	end)

	drop:CreateDivider()
	drop:CreateTitle(OTHER)

	tagSwitch(drop:CreateButton(MINIMAP_TRACKING_VENDOR_REAGENT), 'reagents', {10})

	if Scrap2.Tags[30] then
		tagSwitch(drop:CreateButton(ITEM_ACCOUNTBOUND), 'warbound', {10,30})
	end
end

function Menus:TagOptions(tag)
	return function(_, drop)
		drop:SetTag('Scrap2_TagOptions')
		drop:CreateTitle(tag.name)
		drop:CreateCheckbox(VIDEO_OPTIONS_ENABLED, toggle(Scrap2.Filters, tag.id))
		drop:CreateCheckbox(L.ShowIcon, toggle(tag, 'stamp'))
		drop:CreateCheckbox(L.Glow, toggle(tag, 'glow')):CreateColorSwatch(COLOR, colorpicker(tag.color))
		drop:QueueDivider()

		if tag.id == 5 then
			local name = Scrap2:GetTagName(tag.id, 14)
			local sell = drop:CreateCheckbox(L.AutoSell, toggle(tag, 'auto'))
			local repair = drop:CreateCheckbox(L.AutoRepair, toggle(tag, 'repair'))
			
			checkbox(sell, tag, 'safe', L.SafeSell, L.SafeSellTip:format(name))
			checkbox(repair, tag, 'guildRepair', L.UseGuildFunds, L.UseGuildFundsTip)
			checkbox(drop, tag, 'autoClean', L.CleanupPrompts, L.CleanupPromptsTip:format(name))
		elseif tag.type then
			drop:CreateCheckbox(L.AutoDeposit, toggle(tag, 'auto'))
		elseif tag.id >= Scrap2.CUSTOM_TAG_START then
			drop:CreateButton(EDIT_ICON, function() Scrap2.Frame.EditPopup:Display(tag) end)
			drop:CreateButton(DELETE_ICON, function()
				Sushi.Popup {
					text = format(L.DeleteTag, Scrap2:GetTagName(tag.id, 14)), button1 = OKAY, button2 = CANCEL,
					whileDead = 1, exclusive = 1, hideOnEscape = 1,
					OnAccept = function()
						for _, list in pairs(Scrap2Account.lists) do
							for item, id in pairs(list) do
								if id == tag.id then
									list[item] = nil
								end
							end
						end

						for key, id in pairs(Scrap2.Filters) do
							if id == tag.id then
								Scrap2.Filters[key] = 0
							end
						end

						Scrap2.Frame.EditPopup:SaveTag(tag.id)
						Scrap2:SendSignal('LIST_CHANGED')
					end}
			end)
		end
	end
end

function Menus:ListManagement(drop)
	drop:SetScrollMode(600)
	drop:SetTag('Scrap2_ListManagement')
	drop:CreateTitle(L.CharacterList)

	local lists = Scrap2Account.lists
	local names = GetKeysArray(lists)
	sort(names)

	for _, name in ipairs(names) do
		local isCurrent = Scrap2.List == lists[name]
		local radio = drop:CreateRadio(name, function() return isCurrent end,
			function()
				if not isCurrent then
					Scrap2Character.list = name
					Scrap2.List = lists[name]

					Menus:SendSignal('LIST_CHANGED')
				end
			end)

		if not isCurrent then
			radio:AddInitializer(function(radio, _, menu)
				local del = MenuTemplates.AttachAutoHideCancelButton(radio)
				del:SetPoint('RIGHT')
				del:SetScript('OnClick', function()
					Sushi.Popup {
						text = L.ConfirmDelete:format(name), button1 = OKAY, button2 = CANCEL,
						whileDead = 1, exclusive = 1, hideOnEscape = 1,
						OnAccept = function() lists[name] = nil end
					}

					menu:Close()
				end)

				MenuUtil.HookTooltipScripts(del, function(tip)
					GameTooltip_SetTitle(tip, DELETE)
				end)
			end)
		end
	end

	drop:CreateDivider()
	local new = drop:CreateButton(format('%s |cnPURE_GREEN_COLOR:%s|r', CreateAtlasMarkup('editmode-new-layout-plus'), L.NewList))
	new:CreateButton(L.StartFresh, function() newList() end)
	new:CreateButton(L.CopyCurrent, function() newList(Scrap2.List) end)
end
