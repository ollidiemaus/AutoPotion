-- Worn mana items in the AutoManaPotion macro: off by default; with the "Use worn mana items" box
-- on the mana potion page ticked, each one the player wears gets a /use line of its own, apart
-- from the sequence of mana spells, mana gem and potion. One in the bags never counts, as /use
-- would put it on. Offered to classes with mana on Classic Era and Forever, not on Retail.
local Client = require("fake.client")
local Api = require("fake.api")

-- Classic Era and Forever (wow-data: wow.py item, SpellCooldowns)
local ROBE_OF_THE_ARCHMAGE, WARMTH_OF_FORGIVENESS, EARTHEN_SIGIL = 14152, 23027, 20525
local MARLIS_EYE = 19930 -- Classic Era only
local MANA_RUBY, MAJOR_MANA_POTION = 8008, 13444
local EVOCATION = 12051
local CHEST, TRINKET1, TRINKET2, HEAD = 5, 13, 14, 1

local ITEMS = {
  [MANA_RUBY] = { spell = { name = "Replenish Mana", id = 10058 } },
}

local LABEL = "Use worn mana items"

local function character(flavor, options)
  options.flavor = flavor
  options.class = options.class or "MAGE"
  options.items = ITEMS
  options.spells = options.spells or {
    [10058] = { name = "Replenish Mana", baseCooldown = 60000 },
    [EVOCATION] = { name = "Evocation", baseCooldown = 480000 },
  }
  local client = Client.new(options)
  client:login()
  return client
end

-- Opens the AutoManaPotion page and ticks the given boxes.
local function tick(client, ...)
  client:openSettings("AutoPotion", "AutoManaPotion")
  for _, label in ipairs({ ... }) do client:clickCheckbox(label) end
  client:nextFrame()
end

local function lines(...)
  return table.concat({ "#showtooltip", ... }, "\n")
end

local function use(itemId)
  return "/use item:" .. itemId
end

local function previewOf(client)
  local icons = {}
  for i, shown in ipairs(client:previewIcons()) do icons[i] = shown.icon end
  return icons
end

local function hasBox(client)
  client:openSettings("AutoPotion", "AutoManaPotion")
  for _, label in ipairs(client:checkboxLabels()) do
    if label == LABEL then return true end
  end
  return false
end

for _, flavor in ipairs({ "classic", "forever" }) do
  test(flavor .. ": the box is off by default and a worn robe stays out of the macro", function()
    local client = character(flavor, {
      bags = { [MAJOR_MANA_POTION] = 5 }, equipped = { [CHEST] = ROBE_OF_THE_ARCHMAGE },
    })
    client:openSettings("AutoPotion", "AutoManaPotion")
    assertEqual(client:isChecked(LABEL), false)
    assertEqual(client:macroText("AutoManaPotion"), lines(use(MAJOR_MANA_POTION)))
    assertEqual(previewOf(client), { Api.itemIcon(MAJOR_MANA_POTION) })
  end)

  test(flavor .. ": with the box ticked the worn robe gets a line below the gem and potion sequence", function()
    local client = character(flavor, {
      bags = { [MANA_RUBY] = 1, [MAJOR_MANA_POTION] = 5 }, equipped = { [CHEST] = ROBE_OF_THE_ARCHMAGE },
    })
    tick(client, LABEL)
    assertEqual(client:macroText("AutoManaPotion"), lines(
      "/castsequence reset=combat/60 item:" .. MANA_RUBY .. ", item:" .. MAJOR_MANA_POTION,
      use(ROBE_OF_THE_ARCHMAGE)))
    assertEqual(previewOf(client),
      { Api.itemIcon(MANA_RUBY), Api.itemIcon(MAJOR_MANA_POTION), Api.itemIcon(ROBE_OF_THE_ARCHMAGE) })
    assertEqual(client.errors, {})
  end)

  test(flavor .. ": with nothing else the worn robe stands alone", function()
    local client = character(flavor, { equipped = { [CHEST] = ROBE_OF_THE_ARCHMAGE } })
    tick(client, LABEL)
    assertEqual(client:macroText("AutoManaPotion"), lines(use(ROBE_OF_THE_ARCHMAGE)))
  end)

  test(flavor .. ": a robe in the bags isn't used", function()
    local client = character(flavor, { bags = { [MAJOR_MANA_POTION] = 5, [ROBE_OF_THE_ARCHMAGE] = 1 } })
    tick(client, LABEL)
    assertEqual(client:macroText("AutoManaPotion"), lines(use(MAJOR_MANA_POTION)))
    assertEqual(previewOf(client), { Api.itemIcon(MAJOR_MANA_POTION) })
  end)

  test(flavor .. ": every worn mana item gets its line", function()
    local client = character(flavor, {
      class = "PRIEST", bags = { [MAJOR_MANA_POTION] = 5 },
      equipped = { [TRINKET1] = EARTHEN_SIGIL, [TRINKET2] = WARMTH_OF_FORGIVENESS },
    })
    tick(client, LABEL)
    assertEqual(client:macroText("AutoManaPotion"),
      lines(use(MAJOR_MANA_POTION), use(WARMTH_OF_FORGIVENESS), use(EARTHEN_SIGIL)))
  end)

  test(flavor .. ": putting one on or taking it off updates the macro", function()
    local client = character(flavor, { bags = { [MAJOR_MANA_POTION] = 5 } })
    tick(client, LABEL)
    client:equip({ [CHEST] = ROBE_OF_THE_ARCHMAGE, [TRINKET2] = WARMTH_OF_FORGIVENESS })
    client:nextFrame()
    assertEqual(client:macroText("AutoManaPotion"),
      lines(use(MAJOR_MANA_POTION), use(ROBE_OF_THE_ARCHMAGE), use(WARMTH_OF_FORGIVENESS)))

    client:equip({ [CHEST] = false })
    client:nextFrame()
    assertEqual(client:macroText("AutoManaPotion"), lines(use(MAJOR_MANA_POTION), use(WARMTH_OF_FORGIVENESS)))
    assertEqual(client.errors, {})
  end)

  test(flavor .. ": other gear changes rebuild nothing, nor does any with the box off", function()
    local client = character(flavor, { bags = { [MAJOR_MANA_POTION] = 5 } })
    local function rebuilds(slots)
      local before = client:apiCallCount("C_Item.GetItemCount")
      client:equip(slots)
      client:nextFrame()
      return client:apiCallCount("C_Item.GetItemCount") > before
    end
    assertEqual(rebuilds({ [CHEST] = ROBE_OF_THE_ARCHMAGE }), false)
    tick(client, LABEL)
    assertEqual(rebuilds({ [HEAD] = 1 }), false)
    assertEqual(rebuilds({ [CHEST] = false }), true)
  end)

  test(flavor .. ": with a mana spell the worn items come first and the macro shows the spell", function()
    local client = character(flavor, {
      knownSpells = { EVOCATION }, bags = { [MAJOR_MANA_POTION] = 5 }, equipped = { [CHEST] = ROBE_OF_THE_ARCHMAGE },
    })
    tick(client, "Evocation", LABEL)
    assertEqual(client:macroText("AutoManaPotion"), "#showtooltip Evocation\n" .. use(ROBE_OF_THE_ARCHMAGE)
      .. "\n/castsequence [@player] reset=combat/480 Evocation, item:" .. MAJOR_MANA_POTION)
  end)

  test(flavor .. ": worn items that don't fit in the macro's 255 characters are left out", function()
    local name = ("x"):rep(95) -- twice in the macro: 236 characters with one worn item, 252 with two
    local client = character(flavor, {
      knownSpells = { EVOCATION }, spells = { [EVOCATION] = { name = name, baseCooldown = 480000 } },
      equipped = { [CHEST] = ROBE_OF_THE_ARCHMAGE, [TRINKET1] = WARMTH_OF_FORGIVENESS, [TRINKET2] = EARTHEN_SIGIL },
    })
    tick(client, name, LABEL)
    assertEqual(client:macroText("AutoManaPotion"), "#showtooltip " .. name .. "\n" .. use(ROBE_OF_THE_ARCHMAGE)
      .. "\n" .. use(WARMTH_OF_FORGIVENESS) .. "\n/cast [@player] " .. name)
  end)

  test(flavor .. ": ticking the box in combat reaches the macro when combat ends", function()
    local client = character(flavor, {
      bags = { [MAJOR_MANA_POTION] = 5 }, equipped = { [CHEST] = ROBE_OF_THE_ARCHMAGE },
    })
    client:openSettings("AutoPotion", "AutoManaPotion")
    client:enterCombat()
    client:clickCheckbox(LABEL)
    client:advance(1)
    assertEqual(client.blockedActions, {})
    assertEqual(client:macroText("AutoManaPotion"), lines(use(MAJOR_MANA_POTION)))

    client:leaveCombat()
    assertEqual(client:macroText("AutoManaPotion"), lines(use(MAJOR_MANA_POTION), use(ROBE_OF_THE_ARCHMAGE)))
  end)

  test(flavor .. ": the box stays ticked after a reload", function()
    local client = character(flavor, {
      bags = { [MAJOR_MANA_POTION] = 5 }, equipped = { [CHEST] = ROBE_OF_THE_ARCHMAGE },
    })
    tick(client, LABEL)
    client = client:reload()
    client:openSettings("AutoPotion", "AutoManaPotion")
    assertEqual(client:isChecked(LABEL), true)
    assertEqual(client:macroText("AutoManaPotion"), lines(use(MAJOR_MANA_POTION), use(ROBE_OF_THE_ARCHMAGE)))
    assertEqual(client.errors, {})
  end)

  test(flavor .. ": classes without mana get no box, and a trinket they wear isn't used", function()
    for _, class in ipairs({ "WARRIOR", "ROGUE" }) do
      local client = character(flavor, {
        class = class, equipped = { [TRINKET1] = WARMTH_OF_FORGIVENESS },
        savedVariables = { HAMDB = { useWornManaItems = true } },
      })
      assertEqual(hasBox(client), false, class)
      assertEqual(client:macroText("AutoManaPotion"), "#showtooltip", class)
      assertEqual(client.errors, {})
    end
  end)
end

test("classic: Mar'li's Eye counts, which Forever doesn't have", function()
  local client = character("classic", { class = "DRUID", equipped = { [TRINKET1] = MARLIS_EYE } })
  tick(client, LABEL)
  assertEqual(client:macroText("AutoManaPotion"), lines(use(MARLIS_EYE)))
end)

test("retail: no box, and a worn robe never reaches the macro", function()
  local client = character("retail", {
    equipped = { [CHEST] = ROBE_OF_THE_ARCHMAGE },
    savedVariables = { HAMDB = { useWornManaItems = true } },
  })
  assertEqual(hasBox(client), false)
  assertEqual(client:macroText("AutoManaPotion"), "#showtooltip")
  assertEqual(client.errors, {})
end)
