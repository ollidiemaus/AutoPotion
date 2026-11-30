-- Discolored potions (GLOSSARY.md) on Forever: off by default; with the "Discolored Potions" box
-- on the AutoPotion page ticked, they go after every regular health potion, the best one first.
-- "Weakest Potion First" turns them around too, and they still come after the regular ones.
local Client = require("fake.client")
local Api = require("fake.api")

local LABEL = "Discolored Potions"
local WEAKEST = "Weakest Potion First"

-- Forever (wow-data: the Forever client's ItemSparse)
local MAJOR_DISCOLORED, SUPERIOR_DISCOLORED = 241650, 247242
local LESSER_DISCOLORED, MINOR_DISCOLORED = 247239, 4596
local MAJOR_HEALING_POTION, MINOR_HEALING_POTION = 13446, 118
local MAJOR_HEALTHSTONE = 9421
local ZONE_MAJOR = 223913
local MAJOR_HEALING_DRAUGHT = 17348
local DUSKWOOD = 1431

local function drinksPotion(...)
  local items = {}
  for i, id in ipairs({ ... }) do items[i] = "item:" .. id end
  return "#showtooltip \n/castsequence [@player] reset=combat " .. table.concat(items, ", ")
end

local function previewOf(client)
  local icons = {}
  for i, shown in ipairs(client:previewIcons()) do icons[i] = shown.icon end
  return icons
end

-- A Forever character with these bags, on the AutoPotion page, who ticked these boxes.
local function character(bags, labels, options)
  options = options or {}
  options.flavor = options.flavor or "forever"
  options.class = options.class or "MAGE"
  options.bags = bags
  local client = Client.new(options)
  client:login()
  client:openSettings("AutoPotion", "AutoPotion")
  for _, label in ipairs(labels or {}) do client:clickCheckbox(label) end
  client:nextFrame()
  return client
end

test("forever: the box starts unticked and the macro ignores Discolored potions", function()
  local client = character({ [MAJOR_DISCOLORED] = 5, [MINOR_HEALING_POTION] = 5 })
  assertEqual(client:isChecked(LABEL), false)
  assertEqual(client:macroText("AutoPotion"), drinksPotion(MINOR_HEALING_POTION))

  client:addToBags(MINOR_HEALING_POTION, -5)
  client:nextFrame()
  assertEqual(client:macroText("AutoPotion"), "#showtooltip")
end)

test("forever: ticked, with only Discolored potions the macro and preview use the strongest", function()
  local client = character({ [MINOR_DISCOLORED] = 5, [SUPERIOR_DISCOLORED] = 5, [MAJOR_DISCOLORED] = 5,
    [LESSER_DISCOLORED] = 5 }, { LABEL })
  assertEqual(client:isChecked(LABEL), true)
  assertEqual(client:macroText("AutoPotion"), drinksPotion(MAJOR_DISCOLORED))
  assertEqual(previewOf(client), { Api.itemIcon(MAJOR_DISCOLORED) })
  assertEqual(client.errors, {})
end)

test("forever: ticked, a regular potion still goes first, even the weakest one", function()
  local client = character({ [MAJOR_DISCOLORED] = 5, [MINOR_HEALING_POTION] = 5 }, { LABEL })
  assertEqual(client:macroText("AutoPotion"), drinksPotion(MINOR_HEALING_POTION))
  assertEqual(previewOf(client), { Api.itemIcon(MINOR_HEALING_POTION) })

  client:addToBags(MINOR_HEALING_POTION, -5)
  client:nextFrame()
  assertEqual(client:macroText("AutoPotion"), drinksPotion(MAJOR_DISCOLORED))
end)

test("forever: the healthstone and Low Priority Healthstones work as before with a Discolored potion", function()
  local client = character({ [MAJOR_HEALTHSTONE] = 1, [MAJOR_DISCOLORED] = 5 }, { LABEL })
  assertEqual(client:macroText("AutoPotion"), drinksPotion(MAJOR_HEALTHSTONE, MAJOR_DISCOLORED))

  client:clickCheckbox("Low Priority Healthstones")
  client:nextFrame()
  assertEqual(client:macroText("AutoPotion"), drinksPotion(MAJOR_DISCOLORED, MAJOR_HEALTHSTONE))
end)

test("forever: with Weakest Potion First the weakest Discolored potion, still after the regular ones", function()
  local client = character({ [MAJOR_DISCOLORED] = 5, [SUPERIOR_DISCOLORED] = 5, [MINOR_DISCOLORED] = 5,
    [MAJOR_HEALING_POTION] = 5, [MINOR_HEALING_POTION] = 5 }, { LABEL, WEAKEST })
  assertEqual(client:macroText("AutoPotion"), drinksPotion(MINOR_HEALING_POTION))

  client:addToBags(MINOR_HEALING_POTION, -5)
  client:addToBags(MAJOR_HEALING_POTION, -5)
  client:nextFrame()
  assertEqual(client:macroText("AutoPotion"), drinksPotion(MINOR_DISCOLORED))
  assertEqual(previewOf(client), { Api.itemIcon(MINOR_DISCOLORED) })
end)

test("forever: a zone-locked potion still goes first in its zone with the box ticked", function()
  local client = character({ [ZONE_MAJOR] = 5, [MAJOR_DISCOLORED] = 5 }, { LABEL }, { mapId = DUSKWOOD })
  assertEqual(client:macroText("AutoPotion"), drinksPotion(ZONE_MAJOR))
end)

test("forever: a battleground draught still goes first in a battleground with the box ticked", function()
  local client = character({ [MAJOR_HEALING_DRAUGHT] = 5, [MAJOR_DISCOLORED] = 5 }, { LABEL },
    { instanceType = "pvp" })
  assertEqual(client:macroText("AutoPotion"), drinksPotion(MAJOR_HEALING_DRAUGHT))
end)

test("forever: a Discolored potion above the player's level is skipped for the next one", function()
  local client = character({ [MAJOR_DISCOLORED] = 5, [SUPERIOR_DISCOLORED] = 5 }, { LABEL }, {
    level = 40,
    items = { [MAJOR_DISCOLORED] = { requiredLevel = 45 }, [SUPERIOR_DISCOLORED] = { requiredLevel = 35 } },
  })
  assertEqual(client:macroText("AutoPotion"), drinksPotion(SUPERIOR_DISCOLORED))
end)

test("forever: ticking in combat changes the macro when combat ends; the choice survives a reload", function()
  local client = character({ [MAJOR_DISCOLORED] = 5 })
  client:enterCombat()
  client:clickCheckbox(LABEL)
  client:advance(1)
  assertEqual(client.blockedActions, {})
  assertEqual(client:macroText("AutoPotion"), "#showtooltip")

  client:leaveCombat()
  assertEqual(client:macroText("AutoPotion"), drinksPotion(MAJOR_DISCOLORED))

  client = client:reload()
  client:openSettings("AutoPotion", "AutoPotion")
  assertEqual(client:isChecked(LABEL), true)
  assertEqual(client:macroText("AutoPotion"), drinksPotion(MAJOR_DISCOLORED))

  client:clickCheckbox(LABEL)
  client:nextFrame()
  assertEqual(client:macroText("AutoPotion"), "#showtooltip")
end)

test("forever: the box shows the Major Discolored Healing Potion's tooltip", function()
  local client = character({})
  assertEqual(client:hoverCheckbox(LABEL), { "item:" .. MAJOR_DISCOLORED })
end)

for _, flavor in ipairs({ "retail", "classic" }) do
  test(flavor .. ": there is no Discolored Potions box", function()
    local client = character({}, nil, { flavor = flavor })
    for _, label in ipairs(client:checkboxLabels()) do
      assertEqual(label ~= LABEL, true, label)
    end
  end)
end
