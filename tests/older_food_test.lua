-- Older food: on Retail, AutoFood, AutoDrink and AutoFoodDrink also use plain and dual-restore food
-- and drink of the expansions before the current one, below all of the current expansion's.
local Client = require("fake.client")
local Api = require("fake.api")

local TWICE_BAKED_POTATO = 197758 -- Dragonflight food
local LEGION_RATIONS = 132753     -- Legion food the client files under Classic

local function uses(...)
  local lines = { "#showtooltip" }
  for _, itemId in ipairs({ ... }) do table.insert(lines, "/use [@player] item:" .. itemId) end
  return table.concat(lines, "\n")
end

local function character(bags, options)
  options = options or {}
  options.flavor = options.flavor or "retail"
  options.class = "MAGE"
  options.bags = bags
  local client = Client.new(options)
  client:login()
  return client
end

for name, id in pairs({ ["Twice-Baked Potato"] = TWICE_BAKED_POTATO, ["Legion Rations"] = LEGION_RATIONS }) do
  test("retail: AutoFood uses " .. name .. " when it is the only food", function()
    local client = character({ [id] = 5 })
    assertEqual(client:macroText("AutoFood"), uses(id))
    assertEqual(client.errors, {})
  end)
end

local AZURE_LEYWINE = 194684      -- Dragonflight drink
local SUGARWING_CUPCAKE = 194681  -- Dragonflight, dual restore
local STORMWING_EGG_BREAKFAST = 195465 -- Dragonflight, dual restore like the cupcake
local ARGALI_CHEESE = 195455      -- Dragonflight food, weaker than Twice-Baked Potato
local ROCK_LOBSTER = 227272       -- The War Within food
local TITANSHAKE = 227309         -- The War Within drink
local VALLEY_TRUFFLE = 162010     -- Battle for Azeroth food restoring a share, 100% health
local FILTERED_GLOOMWATER = 163786 -- Battle for Azeroth drink
-- The current expansion's
local AKILSTEW = 260276           -- 120% health
local BLOOD_KNIGHT_BURGER = 264992 -- 80% health
local MANA_LILY_TEA = 242297      -- 160% mana
local PURIFIED_CORDIAL = 260258   -- 80% mana
local ROYAL_ROAST = 242275        -- buff food
local CONJURED_MANA_BUN = 113509  -- conjured, health and mana

local WELL_FED = 19705 -- the spell the addon reads the food buff's translated name from
local OLDER_BUFF_FOOD = 197784    -- Dragonflight food that leaves the food buff

local function click(client, page, label)
  client:openSettings("AutoPotion", page)
  client:clickCheckbox(label)
  client:nextFrame()
end

local function eatUp(client, itemId)
  client:addToBags(itemId, -5)
  client:nextFrame()
end

-- The macro uses these items in turn as each runs out.
local function assertEatenInOrder(client, macro, order)
  for _, itemId in ipairs(order) do
    assertEqual(client:macroText(macro), uses(itemId))
    eatUp(client, itemId)
  end
  assertEqual(client:macroText(macro), "#showtooltip")
end

local function bagsOf(items)
  local bags = {}
  for _, itemId in ipairs(items) do bags[itemId] = 5 end
  return bags
end

local function previewOf(client)
  local icons = {}
  for i, shown in ipairs(client:previewIcons()) do icons[i] = shown.icon end
  return icons
end

local function icons(items)
  local list = {}
  for i, id in ipairs(items) do list[i] = Api.itemIcon(id) end
  return list
end

test("retail: AutoDrink uses an older drink, AutoFood doesn't", function()
  local client = character({ [AZURE_LEYWINE] = 5 })
  assertEqual(client:macroText("AutoDrink"), uses(AZURE_LEYWINE))
  assertEqual(client:macroText("AutoFood"), "#showtooltip")
end)

test("retail: an older dual-restore item is on both macros, and AutoFoodDrink uses it once", function()
  local client = character({ [SUGARWING_CUPCAKE] = 5 })
  click(client, "AutoFoodDrink", "Create the AutoFoodDrink macro")
  assertEqual(client:macroText("AutoFood"), uses(SUGARWING_CUPCAKE))
  assertEqual(client:macroText("AutoDrink"), uses(SUGARWING_CUPCAKE))
  assertEqual(client:macroText("AutoFoodDrink"), uses(SUGARWING_CUPCAKE))
end)

test("retail: AutoFoodDrink uses older food and drink", function()
  local client = character({ [TWICE_BAKED_POTATO] = 5, [AZURE_LEYWINE] = 5 })
  click(client, "AutoFoodDrink", "Create the AutoFoodDrink macro")
  assertEqual(client:macroText("AutoFoodDrink"), uses(TWICE_BAKED_POTATO, AZURE_LEYWINE))
end)

test("retail: conjured, then current food, then older food, the newest expansion and the strongest first", function()
  local order = { CONJURED_MANA_BUN, AKILSTEW, BLOOD_KNIGHT_BURGER, ROCK_LOBSTER, SUGARWING_CUPCAKE,
    TWICE_BAKED_POTATO, ARGALI_CHEESE, VALLEY_TRUFFLE, LEGION_RATIONS }
  assertEatenInOrder(character(bagsOf(order)), "AutoFood", order)
end)

test("retail: conjured, then current drinks, then older drinks, the newest expansion first", function()
  local order = { CONJURED_MANA_BUN, MANA_LILY_TEA, PURIFIED_CORDIAL, TITANSHAKE, SUGARWING_CUPCAKE,
    AZURE_LEYWINE, FILTERED_GLOOMWATER }
  assertEatenInOrder(character(bagsOf(order)), "AutoDrink", order)
end)

test("retail: with Weakest Food First older food goes before current food, the oldest expansion first", function()
  -- Valley Truffle's share is more than Blood Knight Burger's, it still counts as older food
  local order = { CONJURED_MANA_BUN, LEGION_RATIONS, VALLEY_TRUFFLE, ARGALI_CHEESE, SUGARWING_CUPCAKE,
    TWICE_BAKED_POTATO, ROCK_LOBSTER, BLOOD_KNIGHT_BURGER, AKILSTEW }
  local client = character(bagsOf(order))
  click(client, "AutoFood", "Weakest Food First")
  assertEatenInOrder(client, "AutoFood", order)
end)

test("retail: with Weakest Drink First older drinks go before current ones, the oldest expansion first", function()
  local order = { CONJURED_MANA_BUN, FILTERED_GLOOMWATER, AZURE_LEYWINE, SUGARWING_CUPCAKE, TITANSHAKE,
    PURIFIED_CORDIAL, MANA_LILY_TEA }
  local client = character(bagsOf(order))
  click(client, "AutoDrink", "Weakest Drink First")
  assertEatenInOrder(client, "AutoDrink", order)
end)

test("retail: older food restoring the same keeps its order with Weakest Food First", function()
  local bags = bagsOf({ SUGARWING_CUPCAKE, STORMWING_EGG_BREAKFAST })
  local client = character(bags)
  local usual = client:macroText("AutoFood")
  click(client, "AutoFood", "Weakest Food First")
  assertEqual(client:macroText("AutoFood"), usual)
end)

test("retail: older food above the player's level is skipped", function()
  local client = character({ [ROCK_LOBSTER] = 5, [TWICE_BAKED_POTATO] = 5 },
    { level = 20, items = { [ROCK_LOBSTER] = { requiredLevel = 70 }, [TWICE_BAKED_POTATO] = { requiredLevel = 10 } } })
  assertEqual(client:macroText("AutoFood"), uses(TWICE_BAKED_POTATO))
end)

test("retail: older buff food is never eaten, with Include Buff Food on too", function()
  local client = character({ [OLDER_BUFF_FOOD] = 5 }, { spells = { [WELL_FED] = { name = "Well Fed" } } })
  assertEqual(client:macroText("AutoFood"), "#showtooltip")
  click(client, "AutoFood", "Include Buff Food")
  assertEqual(client:macroText("AutoFood"), "#showtooltip")
  client:addToBags(TWICE_BAKED_POTATO, 5)
  client:nextFrame()
  assertEqual(client:macroText("AutoFood"), uses(TWICE_BAKED_POTATO))
end)

test("retail: with Weakest Food First, current buff food still goes before older food", function()
  local order = { CONJURED_MANA_BUN, ROYAL_ROAST, TWICE_BAKED_POTATO, AKILSTEW }
  local client = character(bagsOf(order), { spells = { [WELL_FED] = { name = "Well Fed" } } })
  click(client, "AutoFood", "Weakest Food First")
  client:clickCheckbox("Include Buff Food")
  client:nextFrame()
  assertEatenInOrder(client, "AutoFood", order)
end)

test("retail: the preview shows older food in the macro's order", function()
  local client = character(bagsOf({ AKILSTEW, ROCK_LOBSTER, TWICE_BAKED_POTATO, LEGION_RATIONS }))
  client:openSettings("AutoPotion", "AutoFood")
  assertEqual(previewOf(client), icons({ AKILSTEW, ROCK_LOBSTER, TWICE_BAKED_POTATO, LEGION_RATIONS }))
  client:clickCheckbox("Weakest Food First")
  client:nextFrame()
  assertEqual(previewOf(client), icons({ LEGION_RATIONS, TWICE_BAKED_POTATO, ROCK_LOBSTER, AKILSTEW }))
end)

for _, flavor in ipairs({ "classic", "forever" }) do
  test(flavor .. ": Retail's older food isn't used", function()
    local client = character({ [TWICE_BAKED_POTATO] = 5, [AZURE_LEYWINE] = 5 }, { flavor = flavor })
    assertEqual(client:macroText("AutoFood"), "#showtooltip")
    assertEqual(client:macroText("AutoDrink"), "#showtooltip")
  end)
end

-- The older lists hold about a thousand items, so an update asks the client only about those the
-- bags hold: the current lists' items as before, and each bag slot once for all the macros.
test("retail: a bag change reads each bag slot once and doesn't ask about older food the bags don't hold", function()
  local client = Client.new({ flavor = "retail", class = "MAGE", bags = {} })
  client:login()
  client:nextFrame()
  local counts, slots = client:apiCallCount("C_Item.GetItemCount"), client:apiCallCount("C_Container.GetContainerItemID")
  client:addToBags(6948, 1) -- Hearthstone
  client:nextFrame()
  counts = client:apiCallCount("C_Item.GetItemCount") - counts
  slots = client:apiCallCount("C_Container.GetContainerItemID") - slots
  assertEqual(slots, 180, "bag slots read")
  assertEqual(counts < 700, true, "fewer than 700 items asked about, not " .. counts)
end)
