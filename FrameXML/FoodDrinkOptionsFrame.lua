---@diagnostic disable: undefined-global
local L = LibStub("AceLocale-3.0"):GetLocale("AutoPotion")
local addonName, ham = ...

-- The AutoFoodDrink page: the box that creates the food-and-drink macro, its own copy of the food
-- and drink settings (ham.FOOD_DRINK_SETTINGS) and what it will eat and drink.
---@class Frame
ham.foodDrinkSettingsFrame = CreateFrame("Frame")
local PADDING = 25
local SUB_OPTION_INDENT = 20
local SETTINGS = ham.FOOD_DRINK_SETTINGS

-- Resize the scrollable content to fit down to the drink preview row.
function ham.foodDrinkSettingsFrame:recalculateContentHeight()
	if self.content == nil then return end
	local contentTop, titleTop = self.content:GetTop(), self.drinkPriorityTitle:GetTop()
	if contentTop == nil or titleTop == nil then return end
	self.content:SetHeight(contentTop - titleTop + PADDING + ham.PREVIEW_ROW_HEIGHT + PADDING)
end

-- Shows the food and the drink in the bags, best first, as this page's settings order them.
function ham.foodDrinkSettingsFrame:updatePrio()
	if self.foodPriorityRow == nil then return end
	self.foodPriorityRow:showItemsInBags(ham.getFood(SETTINGS))
	self.drinkPriorityRow:showItemsInBags(ham.getDrink(SETTINGS))
	self:recalculateContentHeight()
end

-- A box on the page for the setting `option` of ham.options, below `relativeTo` at offsetX, offsetY,
-- with this label and tooltip.
function ham.foodDrinkSettingsFrame:createOptionBox(relativeTo, offsetX, offsetY, option, label, tooltip, onClick)
	local button = CreateFrame("CheckButton", nil, self.content, "InterfaceOptionsCheckButtonTemplate")
	button:SetPoint("TOPLEFT", relativeTo, "BOTTOMLEFT", offsetX, offsetY)
	button.Text:SetText(label)
	button:HookScript("OnClick", function(_, btn, down)
		if onClick then onClick(button:GetChecked()) end
		ham.settingsFrame:updateConfig(option, button:GetChecked())
	end)
	button:HookScript("OnEnter", function(_, btn, down)
		GameTooltip:SetOwner(button, "ANCHOR_TOPRIGHT")
		GameTooltip:SetText(tooltip, nil, nil, nil, nil, true)
		GameTooltip:Show()
	end)
	button:HookScript("OnLeave", function(_, btn, down)
		GameTooltip:Hide()
	end)
	ham.settingsFrame:trackOptionCheckbox(button, option)
	return button
end

function ham.foodDrinkSettingsFrame:InitializeOptions()
	-- Create the sub-panel inside the Interface Options container
	self.panel = CreateFrame("Frame", addonName .. "FoodDrink", InterfaceOptionsFramePanelContainer)
	self.panel.name = L["AutoFoodDrink"]

	-- Register as a page below the AutoPotion root (the Information page)
	ham.infoSettingsFrame:addSubcategory(self.panel)

	-- Refresh the priority previews when the panel is shown; the macros follow once combat allows
	self.panel:SetScript("OnShow", function()
		ham.refreshPreviews()
		ham.requestMacroUpdate()
	end)

	-- scrollable area, matching the main panel's layout
	self.scrollFrame = CreateFrame("ScrollFrame", addonName .. "FoodDrinkScrollFrame", self.panel,
		"UIPanelScrollFrameTemplate")
	self.scrollFrame:SetPoint("TOPLEFT", self.panel, "TOPLEFT", 16, -16)
	self.scrollFrame:SetPoint("BOTTOMRIGHT", self.panel, "BOTTOMRIGHT", -28, 16)
	self.scrollFrame:EnableMouseWheel(true)
	self.scrollFrame:SetScript("OnMouseWheel", function(sf, delta)
		local newScroll = sf:GetVerticalScroll() - delta * 40
		local maxScroll = sf:GetVerticalScrollRange()
		newScroll = math.max(0, math.min(newScroll, maxScroll))
		sf:SetVerticalScroll(newScroll)
	end)

	self.content = CreateFrame("Frame", nil, self.scrollFrame)
	self.content:SetSize(1, 1)
	self.scrollFrame:SetScrollChild(self.content)
	self.scrollFrame:HookScript("OnSizeChanged", function(_, width)
		self.content:SetWidth(width)
	end)

	-- title
	local title = self.content:CreateFontString(nil, "ARTWORK", "GameFontNormalHuge")
	title:SetPoint("TOP", 0, 0)
	title:SetText(L["AutoFoodDrink"])

	-- subtitle
	local subtitle = self.content:CreateFontString(nil, "ARTWORK", "GameFontNormal")
	subtitle:SetPoint("TOPLEFT", 0, -40)
	subtitle:SetText(L["Eats the best food and drinks the best drink with one press, with settings of its own."])

	-- the macro itself, off by default: unticking it deletes the macro once combat allows
	local macroButton = self:createOptionBox(subtitle, 0, -PADDING, "foodDrinkMacro",
		L["Create the AutoFoodDrink macro"],
		L["Create an AutoFoodDrink macro that eats your best food and drinks your best drink with one press. It takes one of your general macro slots; untick it to delete the macro."],
		function(checked)
			if not checked then ham.scheduleFoodDrinkMacroDelete() end
		end)

	local includeBuffFoodButton = self:createOptionBox(macroButton, 0, -8, SETTINGS.includeBuffFood,
		L["Include Buff Food"],
		L["Include \"Well Fed\"/\"Relaxed\" buff food and drink items (with situational secondary-stat bonuses) in the food and drink priority lists."])

	-- "only when the buff is missing", a refinement of "Include Buff Food": indented below it and
	-- greyed out while it's unticked
	local onlyWhenMissingButton = self:createOptionBox(includeBuffFoodButton, SUB_OPTION_INDENT, 0,
		SETTINGS.buffFoodOnlyWhenMissing, L["Only when the buff is missing"],
		L["Eat buff food first while you don't have its buff (\"Well Fed\" for food, \"Relaxed\" for drinks), even before conjured food. While you have it, buff food comes last and is only eaten when nothing else is left."])
	ham.settingsFrame:trackEnabled(onlyWhenMissingButton, function()
		return ham.foodOption(SETTINGS, "includeBuffFood")
	end)

	local lastBuffRow = ham.createBuffKindBoxes(self.content, onlyWhenMissingButton, SETTINGS)

	local weakestFoodButton = self:createOptionBox(lastBuffRow, -SUB_OPTION_INDENT, -8, SETTINGS.weakestFoodFirst,
		L["Weakest Food First"],
		L["Eat the food that restores the least health first and keep the better food for later. Meant for leveling. Any food in your bags counts, whatever its level. Conjured food still goes first, its weakest one first."])

	local weakestDrinkButton = self:createOptionBox(weakestFoodButton, 0, 0, SETTINGS.weakestDrinkFirst,
		L["Weakest Drink First"],
		L["Drink what restores the least mana first and keep the better drinks for later. Meant for leveling. Any drink in your bags counts, whatever its level. Conjured drinks still go first, the weakest one first."])

	-- the two priority rows
	local foodPrioTitle = self.content:CreateFontString(nil, "ARTWORK", "GameFontNormalHuge")
	foodPrioTitle:SetPoint("TOPLEFT", weakestDrinkButton, "BOTTOMLEFT", 0, -PADDING)
	foodPrioTitle:SetText(L["Food Priority"])
	self.foodPriorityRow = ham.newPreviewRow(self.content, foodPrioTitle, 0, -PADDING)

	local drinkPrioTitle = self.content:CreateFontString(nil, "ARTWORK", "GameFontNormalHuge")
	drinkPrioTitle:SetPoint("TOPLEFT", foodPrioTitle, "BOTTOMLEFT", 0, -(PADDING * 2 + ham.PREVIEW_ROW_HEIGHT))
	drinkPrioTitle:SetText(L["Drink Priority"])
	self.drinkPriorityTitle = drinkPrioTitle
	self.drinkPriorityRow = ham.newPreviewRow(self.content, drinkPrioTitle, 0, -PADDING)
end
