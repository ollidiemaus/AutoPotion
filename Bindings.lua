local L = LibStub("AceLocale-3.0"):GetLocale("AutoPotion")

-- The key bindings of Bindings.xml. Only secure code may run a macro, so each key clicks an unseen
-- secure button that runs the macro with its name. The button finds the macro when it's pressed, so
-- it needs no update when the macro is rewritten, and does nothing while there's no such macro.
local MACROS = {
  "AutoPotion", "AutoBandage", "AutoFood", "AutoDrink", "AutoFoodDrink", "AutoManaPotion", "AutoManaGem",
}

-- Current clients pick key down or key up by the player's "cast on key down" setting when the
-- button gets both. Wrath's and Cata's run the macro on each click they get, so they get one.
local clicks = SecureActionButton_ShouldUseOnKeyDown and { "AnyDown", "AnyUp" } or { "AnyDown" }

for _, macro in ipairs(MACROS) do
  local buttonName = "AutoPotionKey" .. macro
  local button = CreateFrame("Button", buttonName, nil, "SecureActionButtonTemplate")
  button:RegisterForClicks(unpack(clicks))
  button:SetAttribute("type", "macro")
  button:SetAttribute("macro", L[macro])
  _G["BINDING_NAME_CLICK " .. buttonName .. ":LeftButton"] = macro .. " Macro"
end
