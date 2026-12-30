-- The food-and-drink macro, AutoFoodDrink: off until the player ticks its box on the AutoFoodDrink
-- page, then one press eats the best food and drinks the best drink, each picked with the page's
-- own settings, which AutoFood's and AutoDrink's leave alone and the other way round.
local Client = require("fake.client")
local Api = require("fake.api")

local MACRO_BOX = "Create the AutoFoodDrink macro"

-- Classic Era and Forever
local ROASTED_QUAIL = 8952        -- 2148 health
local HAUNCH_OF_MEAT = 2287       -- 243.6 health
local MORNING_GLORY_DEW = 8766    -- 2934 mana
local ICE_COLD_MILK = 1179        -- 436.8 mana
local SENGGIN_ROOT = 3448         -- dual restore, in the food and the drink list
local CONJURED_WATER = 5350       -- conjured, mana only
local GRILLED_SQUID = 13928       -- buff food (Agility)
local WINTER_VEIL_ROAST = 21235   -- 50% of maximum health
local WINTER_VEIL_EGGNOG = 21241  -- 60% of maximum mana
-- Retail
local AKILSTEW = 260276           -- 120% health
local MANA_LILY_TEA = 242297      -- 160% mana
local CONJURED_MANA_BUN = 113509  -- conjured, dual restore
local CONJURED_TEA = 265099       -- conjured, mana only, ahead of the Mana Bun in the drink list

local WELL_FED = 19705 -- the spell the addon reads the food buff's translated name from
local SPELLS = { [WELL_FED] = { name = "Well Fed" } }

local PLAIN = {
  classic = { food = ROASTED_QUAIL, drink = MORNING_GLORY_DEW },
  forever = { food = ROASTED_QUAIL, drink = MORNING_GLORY_DEW },
  retail = { food = AKILSTEW, drink = MANA_LILY_TEA },
}
local DUAL = {
  classic = { both = SENGGIN_ROOT, drink = CONJURED_WATER },
  forever = { both = SENGGIN_ROOT, drink = CONJURED_WATER },
  retail = { both = CONJURED_MANA_BUN, drink = CONJURED_TEA },
}
local FLAVORS = { "retail", "classic", "forever" }

local function uses(...)
  local lines = { "#showtooltip" }
  for _, itemId in ipairs({ ... }) do table.insert(lines, "/use [@player] item:" .. itemId) end
  return table.concat(lines, "\n")
end

local function character(flavor, bags, options)
  options = options or {}
  options.flavor = flavor
  options.class = options.class or "MAGE"
  options.bags = bags
  options.spells = options.spells or SPELLS
  local client = Client.new(options)
  client:login()
  return client
end

local function click(client, label)
  client:clickCheckbox(label)
  client:nextFrame()
end

-- A character with these bags who ticked the box for the AutoFoodDrink macro.
local function withMacro(flavor, bags, options)
  local client = character(flavor, bags, options)
  client:openSettings("AutoPotion", "AutoFoodDrink")
  click(client, MACRO_BOX)
  return client
end

for _, flavor in ipairs(FLAVORS) do
  local plain, dual = PLAIN[flavor], DUAL[flavor]

  test(flavor .. ": there is no AutoFoodDrink macro until its box is ticked", function()
    local client = character(flavor, { [plain.food] = 5, [plain.drink] = 5 })
    assertEqual(client:macroText("AutoFoodDrink"), nil)
    client:openSettings("AutoPotion", "AutoFoodDrink")
    assertEqual(client:isChecked(MACRO_BOX), false)
    assertEqual(client.errors, {})
  end)

  test(flavor .. ": ticking the box creates AutoFoodDrink, eating the best food then drinking the best drink", function()
    local client = withMacro(flavor, { [plain.food] = 5, [plain.drink] = 5 })
    assertEqual(client:macroText("AutoFoodDrink"), uses(plain.food, plain.drink))
    assertEqual(client:macroText("AutoFood"), uses(plain.food))
    assertEqual(client:macroText("AutoDrink"), uses(plain.drink))
    assertEqual(client.errors, {})
  end)
end

for _, flavor in ipairs({ "classic", "forever" }) do
  test(flavor .. ": Winter Veil Roast and Eggnog are used together when they are all there is", function()
    local client = withMacro(flavor, { [WINTER_VEIL_ROAST] = 5, [WINTER_VEIL_EGGNOG] = 5 })
    assertEqual(client:macroText("AutoFoodDrink"), uses(WINTER_VEIL_ROAST, WINTER_VEIL_EGGNOG))
  end)
end

-- The icons of the AutoFoodDrink page's preview row below this heading.
local function previewOf(client, heading)
  local icons = {}
  for i, shown in ipairs(client:previewIcons(heading)) do icons[i] = shown.icon end
  return icons
end

local function icons(...)
  local list = {}
  for i, id in ipairs({ ... }) do list[i] = Api.itemIcon(id) end
  return list
end

for _, flavor in ipairs(FLAVORS) do
  local plain, dual = PLAIN[flavor], DUAL[flavor]

  test(flavor .. ": a dual-restore item that is the best food and the best drink is used once", function()
    local client = withMacro(flavor, { [dual.both] = 5 })
    assertEqual(client:macroText("AutoFoodDrink"), uses(dual.both))
  end)

  test(flavor .. ": dual-restore food and a better drink are both used", function()
    local client = withMacro(flavor, { [dual.both] = 5, [dual.drink] = 5 })
    assertEqual(client:macroText("AutoFoodDrink"), uses(dual.both, dual.drink))
  end)

  test(flavor .. ": with only food, or only drink, or neither, the macro uses what there is", function()
    assertEqual(withMacro(flavor, { [plain.food] = 5 }):macroText("AutoFoodDrink"), uses(plain.food))
    assertEqual(withMacro(flavor, { [plain.drink] = 5 }):macroText("AutoFoodDrink"), uses(plain.drink))
    assertEqual(withMacro(flavor, {}):macroText("AutoFoodDrink"), "#showtooltip")
  end)

  test(flavor .. ": the macro follows the bags, held until combat ends", function()
    local client = withMacro(flavor, { [plain.food] = 5, [plain.drink] = 5 })
    client:addToBags(plain.food, -5)
    client:nextFrame()
    assertEqual(client:macroText("AutoFoodDrink"), uses(plain.drink))
    client:enterCombat()
    client:addToBags(plain.food, 5)
    client:nextFrame()
    assertEqual(client:macroText("AutoFoodDrink"), uses(plain.drink), "in combat")
    assertEqual(#client.blockedActions, 0, "blocked actions")
    client:leaveCombat()
    client:nextFrame()
    assertEqual(client:macroText("AutoFoodDrink"), uses(plain.food, plain.drink), "after combat")
  end)

  test(flavor .. ": unticking the box deletes the macro, and it stays deleted after a reload", function()
    local client = withMacro(flavor, { [plain.food] = 5, [plain.drink] = 5 })
    click(client, MACRO_BOX)
    assertEqual(client:macroText("AutoFoodDrink"), nil)
    client = client:reload()
    assertEqual(client:macroText("AutoFoodDrink"), nil, "after the reload")
    assertEqual(client.errors, {})
  end)

  test(flavor .. ": unticked in combat, the macro is deleted once combat ends, also after a reload", function()
    local client = withMacro(flavor, { [plain.food] = 5, [plain.drink] = 5 })
    client:enterCombat()
    click(client, MACRO_BOX)
    assertEqual(client:macroText("AutoFoodDrink"), uses(plain.food, plain.drink), "in combat")
    assertEqual(#client.blockedActions, 0, "blocked actions")
    client = client:reload()
    assertEqual(client:macroText("AutoFoodDrink"), uses(plain.food, plain.drink), "after the reload, in combat")
    client:leaveCombat()
    assertEqual(client:macroText("AutoFoodDrink"), nil, "after combat")
    assertEqual(client.errors, {})
  end)

  test(flavor .. ": Reset to Default deletes the macro", function()
    local client = withMacro(flavor, { [plain.food] = 5, [plain.drink] = 5 })
    client:openSettings("AutoPotion", "AutoPotion")
    client:clickButton("Reset to Default")
    client:nextFrame()
    assertEqual(client:macroText("AutoFoodDrink"), nil)
  end)

  test(flavor .. ": the page shows what the macro will eat and drink", function()
    local client = withMacro(flavor, { [dual.both] = 5, [dual.drink] = 5, [plain.food] = 5, [plain.drink] = 5 })
    local headings = client:headings()
    assertEqual({ headings[#headings - 1], headings[#headings] }, { "Food Priority", "Drink Priority" })
    -- the lists put dual-restore food ahead of plain food
    assertEqual(previewOf(client, "Food Priority"), icons(dual.both, plain.food))
    assertEqual(previewOf(client, "Drink Priority"), icons(dual.drink, dual.both, plain.drink))
  end)
end

-- Weaker food and drink than PLAIN's, and buff food with the box for its buff kind.
local WEAKER = {
  classic = { food = HAUNCH_OF_MEAT, drink = ICE_COLD_MILK },
  forever = { food = HAUNCH_OF_MEAT, drink = ICE_COLD_MILK },
  retail = { food = 264992, drink = 260258 }, -- Blood Knight Burger (80% health), Purified Cordial (80% mana)
}
local BUFF_FOOD = {
  classic = { item = GRILLED_SQUID, kind = "Agility" },
  forever = { item = GRILLED_SQUID, kind = "Critical Strike" },
  retail = { item = 242747, kind = "Primary Stat" }, -- Hearty Royal Roast
}

-- The three macros' texts.
local function macros(client)
  return {
    AutoFood = client:macroText("AutoFood"),
    AutoDrink = client:macroText("AutoDrink"),
    AutoFoodDrink = client:macroText("AutoFoodDrink"),
  }
end

for _, flavor in ipairs(FLAVORS) do
  local plain, weaker, buff = PLAIN[flavor], WEAKER[flavor], BUFF_FOOD[flavor]

  test(flavor .. ": the page's Weakest Food First and Weakest Drink First change only AutoFoodDrink", function()
    local client = withMacro(flavor, { [plain.food] = 5, [weaker.food] = 5, [plain.drink] = 5, [weaker.drink] = 5 })
    click(client, "Weakest Food First")
    assertEqual(macros(client), {
      AutoFood = uses(plain.food), AutoDrink = uses(plain.drink), AutoFoodDrink = uses(weaker.food, plain.drink),
    })
    click(client, "Weakest Drink First")
    assertEqual(macros(client), {
      AutoFood = uses(plain.food), AutoDrink = uses(plain.drink), AutoFoodDrink = uses(weaker.food, weaker.drink),
    })
  end)

  test(flavor .. ": a setting changed in combat shows in the page's preview at once, in the macro once combat ends", function()
    local client = withMacro(flavor, { [plain.food] = 5, [plain.drink] = 5, [weaker.drink] = 5 })
    client:enterCombat()
    click(client, "Weakest Drink First")
    assertEqual(previewOf(client, "Food Priority"), icons(plain.food))
    assertEqual(previewOf(client, "Drink Priority"), icons(weaker.drink, plain.drink))
    assertEqual(client:macroText("AutoFoodDrink"), uses(plain.food, plain.drink), "in combat")
    assertEqual(#client.blockedActions, 0, "blocked actions")
    client:leaveCombat()
    client:nextFrame()
    assertEqual(client:macroText("AutoFoodDrink"), uses(plain.food, weaker.drink), "after combat")
  end)

  test(flavor .. ": AutoFood's and AutoDrink's Weakest ... First leave AutoFoodDrink alone", function()
    local client = withMacro(flavor, { [plain.food] = 5, [weaker.food] = 5, [plain.drink] = 5, [weaker.drink] = 5 })
    client:openSettings("AutoPotion", "AutoFood")
    click(client, "Weakest Food First")
    client:openSettings("AutoPotion", "AutoDrink")
    click(client, "Weakest Drink First")
    assertEqual(macros(client), {
      AutoFood = uses(weaker.food), AutoDrink = uses(weaker.drink), AutoFoodDrink = uses(plain.food, plain.drink),
    })
    client:openSettings("AutoPotion", "AutoFoodDrink")
    assertEqual(client:isChecked("Weakest Food First"), false)
    assertEqual(client:isChecked("Weakest Drink First"), false)
  end)

  test(flavor .. ": the page's Include Buff Food and buff kinds change only AutoFoodDrink", function()
    local client = withMacro(flavor, { [buff.item] = 5, [plain.drink] = 5 })
    assertEqual(client:isEnabled(buff.kind), false, "greyed out without Include Buff Food")
    click(client, "Include Buff Food")
    assertEqual(macros(client), {
      AutoFood = "#showtooltip", AutoDrink = uses(plain.drink), AutoFoodDrink = uses(buff.item, plain.drink),
    })
    click(client, buff.kind)
    assertEqual(client:macroText("AutoFoodDrink"), uses(plain.drink), "with its buff kind unticked")

    client:openSettings("AutoPotion", "AutoFood")
    assertEqual(client:isChecked("Include Buff Food"), false)
    click(client, "Include Buff Food")
    assertEqual(client:isChecked(buff.kind), true, "AutoFood's box for the kind")
    assertEqual(macros(client), {
      AutoFood = uses(buff.item), AutoDrink = uses(plain.drink), AutoFoodDrink = uses(plain.drink),
    })
  end)

  test(flavor .. ": the page's settings stay set after a reload", function()
    local client = withMacro(flavor, { [plain.food] = 5, [weaker.food] = 5, [plain.drink] = 5 })
    click(client, "Weakest Food First")
    click(client, "Include Buff Food")
    click(client, buff.kind)
    client = client:reload()
    client:openSettings("AutoPotion", "AutoFoodDrink")
    for label, checked in pairs({ [MACRO_BOX] = true, ["Weakest Food First"] = true, ["Include Buff Food"] = true,
        [buff.kind] = false, ["Weakest Drink First"] = false }) do
      assertEqual(client:isChecked(label), checked, label)
    end
    assertEqual(client:macroText("AutoFoodDrink"), uses(weaker.food, plain.drink))
  end)
end

-- Classic Era and Forever: the food buff; Retail: Relaxed for drinks too.
local FOOD_BUFF = 1232585    -- a Well Fed, as a food leaves it
local RELAXED_NAME = 1269152 -- the spell the addon reads Relaxed's translated name from
local RELAXED = 1269167      -- a Relaxed, as a tea leaves it
local BUFF_SPELLS = {
  [WELL_FED] = { name = "Well Fed" }, [FOOD_BUFF] = { name = "Well Fed" },
  [RELAXED_NAME] = { name = "Relaxed" }, [RELAXED] = { name = "Relaxed" },
}
local CONJURED_SWEET_ROLL = 8076

local function preferBuffFood(client)
  click(client, "Include Buff Food")
  click(client, "Only when the buff is missing")
end

for _, flavor in ipairs({ "classic", "forever" }) do
  test(flavor .. ": with the page's only-when-missing, the food buff moves buff food behind conjured food", function()
    local client = withMacro(flavor, { [CONJURED_SWEET_ROLL] = 5, [GRILLED_SQUID] = 5, [MORNING_GLORY_DEW] = 5 },
      { spells = BUFF_SPELLS })
    preferBuffFood(client)
    assertEqual(client:macroText("AutoFoodDrink"), uses(GRILLED_SQUID, MORNING_GLORY_DEW))
    assertEqual(client:macroText("AutoFood"), uses(CONJURED_SWEET_ROLL), "AutoFood leaves buff food out")
    client:gainAura(FOOD_BUFF)
    client:nextFrame()
    assertEqual(client:macroText("AutoFoodDrink"), uses(CONJURED_SWEET_ROLL, MORNING_GLORY_DEW), "with the food buff")
    client:loseAura(FOOD_BUFF)
    client:nextFrame()
    assertEqual(client:macroText("AutoFoodDrink"), uses(GRILLED_SQUID, MORNING_GLORY_DEW), "after it fell off")
  end)

  test(flavor .. ": AutoFood's only-when-missing and buff kinds leave AutoFoodDrink alone", function()
    local client = withMacro(flavor, { [CONJURED_SWEET_ROLL] = 5, [GRILLED_SQUID] = 5, [MORNING_GLORY_DEW] = 5 },
      { spells = BUFF_SPELLS })
    client:openSettings("AutoPotion", "AutoFood")
    preferBuffFood(client)
    assertEqual(client:macroText("AutoFood"), uses(GRILLED_SQUID))
    assertEqual(client:macroText("AutoFoodDrink"), uses(CONJURED_SWEET_ROLL, MORNING_GLORY_DEW))
    client:openSettings("AutoPotion", "AutoFoodDrink")
    click(client, "Include Buff Food")
    assertEqual(client:macroText("AutoFoodDrink"), uses(CONJURED_SWEET_ROLL, MORNING_GLORY_DEW),
      "buff food keeps its place without the page's only-when-missing")
    client:openSettings("AutoPotion", "AutoFood")
    click(client, BUFF_FOOD[flavor].kind)
    assertEqual(client:macroText("AutoFood"), uses(CONJURED_SWEET_ROLL))
    client:openSettings("AutoPotion", "AutoFoodDrink")
    assertEqual(client:isChecked(BUFF_FOOD[flavor].kind), true, "the page's box for the kind")
    assertEqual(client:isChecked("Only when the buff is missing"), false)
  end)

  test(flavor .. ": with the macro off, the page's preview still follows the food buff", function()
    local client = character(flavor, { [CONJURED_SWEET_ROLL] = 5, [GRILLED_SQUID] = 5 }, { spells = BUFF_SPELLS })
    client:openSettings("AutoPotion", "AutoFoodDrink")
    preferBuffFood(client)
    assertEqual(previewOf(client, "Food Priority"), icons(GRILLED_SQUID, CONJURED_SWEET_ROLL))
    client:gainAura(FOOD_BUFF)
    assertEqual(previewOf(client, "Food Priority"), icons(CONJURED_SWEET_ROLL, GRILLED_SQUID), "with the food buff")
    assertEqual(client:macroText("AutoFoodDrink"), nil)
  end)
end

test("retail: with the page's only-when-missing, Relaxed moves buff drinks behind normal drink", function()
  local ARGENTLEAF_TEA = 242298 -- buff drink
  local client = withMacro("retail", { [AKILSTEW] = 5, [ARGENTLEAF_TEA] = 5, [MANA_LILY_TEA] = 5 },
    { spells = BUFF_SPELLS })
  preferBuffFood(client)
  assertEqual(client:macroText("AutoFoodDrink"), uses(AKILSTEW, ARGENTLEAF_TEA))
  client:gainAura(RELAXED)
  client:nextFrame()
  assertEqual(client:macroText("AutoFoodDrink"), uses(AKILSTEW, MANA_LILY_TEA), "with Relaxed")
  client:loseAura(RELAXED)
  client:nextFrame()
  assertEqual(client:macroText("AutoFoodDrink"), uses(AKILSTEW, ARGENTLEAF_TEA), "after it fell off")
end)
