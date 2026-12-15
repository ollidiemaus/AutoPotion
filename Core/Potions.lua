local addonName, ham = ...

ham.healthstone = ham.Item.new(5512, "Healthstone")
ham.demonicHealthstone = ham.Item.new(224464, "Demonic Healthstone") ---1 Minute CD due to Pact of Gluttony
--Midnight
ham.transcendentSilvermoonPotion2 = ham.Item.new(288946, "Transcendent Silvermoon Health Potion")
ham.transcendentSilvermoonPotion1 = ham.Item.new(288945, "Transcendent Silvermoon Health Potion")
ham.concentratedSilvermoonPotion2 = ham.Item.new(271884, "Concentrated Silvermoon Health Potion")
ham.concentratedSilvermoonPotion1 = ham.Item.new(271883, "Concentrated Silvermoon Health Potion")
ham.fleetingSilvermoonPotion2 = ham.Item.new(245918, "Fleeting Silvermoon Health Potion")
ham.fleetingSilvermoonPotion1 = ham.Item.new(245919, "Fleeting Silvermoon Health Potion")
ham.silvermoonPotion2 = ham.Item.new(241304, "Silvermoon Health Potion")
ham.silvermoonPotion1 = ham.Item.new(241305, "Silvermoon Health Potion")
ham.refreshingSerumR2 = ham.Item.new(241306, "Refreshing Serum")
ham.refreshingSerumR1 = ham.Item.new(241307, "Refreshing Serum")
ham.potent = ham.Item.new(258138, "Potent Healing Potion") -- 50% -healing
--The War Within
ham.invigoratingHealingPotionR3 = ham.Item.new(244839, "Invigorating Healing Potion")
ham.invigoratingHealingPotionR2 = ham.Item.new(244838, "Invigorating Healing Potion")
ham.invigoratingHealingPotionR1 = ham.Item.new(244835, "Invigorating Healing Potion")
ham.fleetingInvigoratingHealingPotionR3 = ham.Item.new(244849, "Fleeting Invigorating Healing Potion")
ham.algariHealingPotionR3 = ham.Item.new(211880, "Algari Healing Potion")
ham.algariHealingPotionR2 = ham.Item.new(211879, "Algari Healing Potion")
ham.algariHealingPotionR1 = ham.Item.new(211878, "Algari Healing Potion")
ham.fleetingAlgariHealingPotionR3 = ham.Item.new(212944, "Fleeting Algari Healing Potion")
ham.fleetingAlgariHealingPotionR2 = ham.Item.new(212943, "Fleeting Algari Healing Potion")
ham.fleetingAlgariHealingPotionR1 = ham.Item.new(212942, "Fleeting Algari Healing Potion")
ham.cavedwellersDelightR3 = ham.Item.new(212244, "Cavedweller's Delight")
ham.cavedwellersDelightR2 = ham.Item.new(212243, "Cavedweller's Delight")
ham.cavedwellersDelightR1 = ham.Item.new(212242, "Cavedweller's Delight")
ham.fleetingCavedwellersDelightR3 = ham.Item.new(212950, "Fleeting Cavedweller's Delight")
ham.fleetingCavedwellersDelightR2 = ham.Item.new(212949, "Fleeting Cavedweller's Delight")
ham.fleetingCavedwellersDelightR1 = ham.Item.new(212948, "Fleeting Cavedweller's Delight")
ham.thirdWind = ham.Item.new(138486, "\"Third Wind\" Potion")
ham.survivalistsHealingPotion = ham.Item.new(224021, "Survivalist's Healing Potion")
ham.witheringDreamsR3 = ham.Item.new(207041, "Potion of Withering Dreams")
ham.witheringDreamsR2 = ham.Item.new(207040, "Potion of Withering Dreams")
ham.witheringDreamsR1 = ham.Item.new(207039, "Potion of Withering Dreams")
ham.dreamR3 = ham.Item.new(207023, "Dreamwalker's Healing Potion")
ham.dreamsR2 = ham.Item.new(207022, "Dreamwalker's Healing Potion")
ham.dreamR1 = ham.Item.new(207021, "Dreamwalker's Healing Potion")
ham.witheringR3 = ham.Item.new(191371, "Potion of Withering Vitality")
ham.witheringR2 = ham.Item.new(191370, "Potion of Withering Vitality")
ham.witheringR1 = ham.Item.new(191369, "Potion of Withering Vitality")
ham.refreshingR3 = ham.Item.new(191380, "Refreshing Healing Potion")
ham.refreshingR2 = ham.Item.new(191379, "Refreshing Healing Potion")
ham.refreshingR1 = ham.Item.new(191378, "Refreshing Healing Potion")
ham.cosmic = ham.Item.new(187802, "Cosmic Healing Potion")
ham.spiritual = ham.Item.new(171267, "Spiritual Healing Potion")
ham.soulful = ham.Item.new(180317, "Soulful Healing Potion")
ham.ashran = ham.Item.new(115498, "Ashran Healing Tonic")
ham.abyssal = ham.Item.new(169451, "Abyssal Healing Potion")
ham.astral = ham.Item.new(152615, "Astral Healing Potion")
ham.coastal = ham.Item.new(152494, "Coastal Healing Potion")
ham.ancient = ham.Item.new(127834, "Ancient Healing Potion")
ham.aged = ham.Item.new(136569, "Aged Health Potion")
ham.tonic = ham.Item.new(109223, "Healing Tonic")
--Mists
ham.master = ham.Item.new(76097, "Master Healing Potion")
--Cata
ham.roguesDraught = ham.Item.new(63300, "Rogue's Draught")
ham.mythical = ham.Item.new(57191, "Mythical Healing Potion")
ham.crazy_alch = ham.Item.new(40077, "Crazy Alchemist's Potion")
ham.runic_inject = ham.Item.new(41166, "Runic Healing Injector")
ham.runic = ham.Item.new(33447, "Runic Healing Potion")
ham.endless = ham.Item.new(43569, "Endless Healing Potion")
ham.resurgent = ham.Item.new(39671, "Resurgent Healing Potion")
ham.argent = ham.Item.new(43531, "Argent Healing Potion")
--TBC/Classic
ham.injector = ham.Item.new(33092, "Healing Potion Injector")
ham.superreju = ham.Item.new(22850, "Super Rejuvenation Potion")
ham.auchenai = ham.Item.new(32947, "Auchenai Healing Potion")
ham.super = ham.Item.new(22829, "Super Healing Potion")
ham.major = ham.Item.new(13446, "Major Healing Potion")
ham.lesser = ham.Item.new(858, "Lesser Healing Potion")
ham.lesserForever = ham.Item.new(287967, "Lesser Healing Potion") -- Forever only, level 1 version
ham.combat = ham.Item.new(18839, "Combat Healing Potion")
--superior has probably wrong scaling
ham.superior = ham.Item.new(3928, "Superior Healing Potion")
ham.superiorForever = ham.Item.new(288896, "Superior Healing Potion") -- Forever only, level 1 version
ham.minor = ham.Item.new(118, "Minor Healing Potion")
ham.minorForever = ham.Item.new(287966, "Minor Healing Potion") -- Forever only, level 1 version
-- Forever only, zone-locked to The Hinterlands, Duskwood, Ashenvale and Feralas
ham.majorZoneLocked = ham.Item.new(223913, "Major Healing Potion", { zoneLocked = true })
ham.greaterZoneLocked = ham.Item.new(223914, "Greater Healing Potion", { zoneLocked = true })
ham.perishableHealingPotion = ham.Item.new(268883, "Perishable Healing Potion") -- Forever only
ham.perishableLesserHealingPotion = ham.Item.new(268882, "Perishable Lesser Healing Potion") -- Forever only
ham.perishableMinorHealingPotion = ham.Item.new(268881, "Perishable Minor Healing Potion") -- Forever only
ham.tessasTonic = ham.Item.new(274935, "Tessa's Tonic") -- Forever only, restores mana too
-- Forever only, zone-locked to Zephras Isle. Shares the potion cooldown, restores mana too.
ham.windstone = ham.Item.new(255663, "Windstone", { zoneLocked = true })
-- Forever only, discolored potions: heal at once, then deal 75% of it back over time. Only with
-- the "Discolored Potions" box (ham.options.discoloredPotions), after every regular potion.
ham.majorDiscolored = ham.Item.new(241650, "Major Discolored Healing Potion")
ham.superiorDiscolored = ham.Item.new(247242, "Superior Discolored Healing Potion")
ham.greaterDiscolored = ham.Item.new(247241, "Greater Discolored Healing Potion")
ham.discoloredHealingPotion = ham.Item.new(247240, "Discolored Healing Potion")
ham.lesserDiscolored = ham.Item.new(247239, "Lesser Discolored Healing Potion")
ham.minorDiscolored = ham.Item.new(4596, "Minor Discolored Healing Potion")
ham.greater = ham.Item.new(1710, "Greater Healing Potion")
ham.greaterForever = ham.Item.new(287977, "Greater Healing Potion") -- Forever only, level 1 version
ham.healingPotion = ham.Item.new(929, "Healing Potion")
-- Classic PvP battleground-only draughts
ham.majorHealingDraught = ham.Item.new(17348, "Major Healing Draught", { zoneLocked = true })
ham.superiorHealingDraught = ham.Item.new(17349, "Superior Healing Draught", { zoneLocked = true })

------Healthstones for Classic------
ham.minor0 = ham.Item.new(5512, "Minor Healthstone")
ham.minor1 = ham.Item.new(19004, "Minor Healthstone")
ham.minor2 = ham.Item.new(19005, "Minor Healthstone")
ham.lesser0 = ham.Item.new(5511, "Lesser Healthstone")
ham.lesser1 = ham.Item.new(19006, "Lesser Healthstone")
ham.lesser2 = ham.Item.new(19007, "Lesser Healthstone")
ham.crystalFlakeThroatLozenge = ham.Item.new(23683, "Crystal Flake Throat Lozenge")
ham.healtsthone0 = ham.Item.new(5509, "Healthstone")
ham.lilyRoot = ham.Item.new(14894, "Lily Root")
ham.healtsthone1 = ham.Item.new(19008, "Healthstone")
ham.healtsthone2 = ham.Item.new(19009, "Healthstone")
ham.wipperRootTuber = ham.Item.new(11951, "Whipper Root Tuber")
ham.greater0 = ham.Item.new(5510, "Greater Healthstone")
ham.greater1 = ham.Item.new(19010, "Greater Healthstone")
ham.greater2 = ham.Item.new(19011, "Greater Healthstone")
ham.major0 = ham.Item.new(9421, "Major Healthstone")
ham.major1 = ham.Item.new(19012, "Major Healthstone")
ham.major2 = ham.Item.new(19013, "Major Healthstone")
------Healthstones for TBC------
ham.master0 = ham.Item.new(22103, "Master Healthstone")
ham.master1 = ham.Item.new(22104, "Master Healthstone")
ham.master2 = ham.Item.new(22105, "Master Healthstone")
------Healthstones for WotLK------
ham.demonicWotLK0 = ham.Item.new(36889, "Demonic Healthstone")
ham.demonicWotLK1 = ham.Item.new(36890, "Demonic Healthstone")
ham.demonicWotLK2 = ham.Item.new(36891, "Demonic Healthstone")
ham.fel0 = ham.Item.new(36892, "Fel Healthstone")
ham.fel1 = ham.Item.new(36893, "Fel Healthstone")
ham.fel2 = ham.Item.new(36894, "Fel Healthstone")
------Healthstones for Cata------

function ham.removeFromList(list, itemToRemove)
  for i = #list, 1, -1 do
    if list[i] == itemToRemove then
      table.remove(list, i)
    end
  end
end

-- The potion priority a macro picks from, flattened from a flavor's list. A list holds potions
-- best first; an entry is an item or a group { item, item, ... } of potions of the same strength,
-- in the order they're used (an expiring potion before the plain one, a plain mana potion before
-- a rejuvenation potion). Zone-locked items go first, in list order. With weakestFirst the
-- strength order turns around and each group keeps its own order.
function ham.potionPriority(list, weakestFirst)
  local ordered, strengths = {}, {}
  for _, entry in ipairs(list) do
    if not entry.getId then
      table.insert(strengths, entry)
    elseif entry.hasTag("zoneLocked") then
      table.insert(ordered, entry)
    else
      table.insert(strengths, { entry })
    end
  end
  local from, to, step = 1, #strengths, 1
  if weakestFirst then from, to, step = #strengths, 1, -1 end
  for i = from, to, step do
    for _, item in ipairs(strengths[i]) do table.insert(ordered, item) end
  end
  return ordered
end

local function getRawDelightPots()
  if ham.isRetail and ham.getDelightPotsForRetail then return ham.getDelightPotsForRetail() end
  return {}
end

function ham.getDelightPots()
  return ham.potionPriority(getRawDelightPots(), ham.options.weakestPotionFirst)
end

local function getRawPots()
  if ham.isRetail and ham.getPotsForRetail then return ham.getPotsForRetail() end
  if ham.isClassic and ham.getPotsForClassic then return ham.getPotsForClassic() end
  if ham.isTBC and ham.getPotsForTBC then return ham.getPotsForTBC() end
  if ham.isWrath and ham.getPotsForWrath then return ham.getPotsForWrath() end
  if ham.isCata and ham.getPotsForCata then return ham.getPotsForCata() end
  if ham.isMop and ham.getPotsForMists then return ham.getPotsForMists() end
  if ham.isForever and ham.getPotsForForever then return ham.getPotsForForever() end
  return {}
end

local function getRawDiscoloredPots()
  if ham.isForever and ham.options.discoloredPotions and ham.getDiscoloredPotsForForever then
    return ham.getDiscoloredPotsForForever()
  end
  return {}
end

-- The health potions AutoPotion picks from, best first or, with "Weakest Potion First", weakest
-- first. Discolored potions, when ticked, come after all of them, turned around on their own.
function ham.getPots()
  local pots = ham.potionPriority(getRawPots(), ham.options.weakestPotionFirst)
  for _, item in ipairs(ham.potionPriority(getRawDiscoloredPots(), ham.options.weakestPotionFirst)) do
    table.insert(pots, item)
  end
  return pots
end

function ham.getHealthstonesClassic()
  if ham.isClassic and ham.getHealthstonesForClassic then return ham.getHealthstonesForClassic() end
  if ham.isTBC and ham.getHealthstonesForTBC then return ham.getHealthstonesForTBC() end
  if ham.isWrath and ham.getHealthstonesForWrath then return ham.getHealthstonesForWrath() end
  if ham.isCata and ham.getHealthstonesForCata then return ham.getHealthstonesForCata() end
  if ham.isMop and ham.getHealthstonesForMists then return ham.getHealthstonesForMists() end
  if ham.isForever and ham.getHealthstonesForForever then return ham.getHealthstonesForForever() end

  -- Fallback: return empty table if no version matches
  return {}
end
