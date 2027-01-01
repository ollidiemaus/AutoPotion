-- Mana gems in the AutoManaPotion macro: a mage's mana gem goes first, the best mana potion
-- follows in a cast sequence that starts over after the gem's cooldown, and the "Use mana gems"
-- box on the mana potion page turns it off.
local Client = require("fake.client")
local Api = require("fake.api")

-- Classic Era and Forever (wow-data: wow.py item, SpellCooldowns)
local MANA_RUBY, MANA_CITRINE, MANA_AGATE = 8008, 8007, 5514
local MAJOR_MANA_POTION, SUPERIOR_MANA_POTION = 13444, 13443
-- Retail
local MANA_GEM = 36799
local LIGHTFUSED_MANA_POTION, LIGHTFUSED_MANA_POTION_R1 = 241300, 241301

local ITEMS = {
  [MANA_RUBY] = { spell = { name = "Replenish Mana", id = 10058 } },
  [MANA_CITRINE] = { spell = { name = "Replenish Mana", id = 10057 } },
  [MANA_AGATE] = { spell = { name = "Replenish Mana", id = 5405 } },
  [MANA_GEM] = { spell = { name = "Replenish Mana", id = 5405 } },
}
local CLASSIC_ERA_SPELLS = {
  [10058] = { name = "Replenish Mana", baseCooldown = 60000 },
  [10057] = { name = "Replenish Mana", baseCooldown = 60000 },
  [5405] = { name = "Replenish Mana", baseCooldown = 60000 },
}
local SPELLS = {
  classic = CLASSIC_ERA_SPELLS,
  forever = CLASSIC_ERA_SPELLS,
  retail = { [5405] = { name = "Replenish Mana", baseCooldown = 90000 } },
}

local LABEL = "Use mana gems"
local SKIP_CD_LABEL = "Show mana potion when mana gem is on cooldown"
local SEPARATE_GEM_LABEL = "Separate Mana Gem macro (AutoManaGem)"

local function mage(flavor, bags, options)
  options = options or {}
  options.flavor = flavor
  options.class = "MAGE"
  options.bags = bags
  options.items = ITEMS
  options.spells = options.spells or SPELLS[flavor]
  local client = Client.new(options)
  client:login()
  return client
end

local function sequence(reset, gem, potion)
  return "#showtooltip\n/castsequence reset=" .. reset .. " item:" .. gem .. ", item:" .. potion
end

local function uses(itemId)
  return "#showtooltip\n/use item:" .. itemId
end

local function previewOf(client)
  local icons = {}
  for i, shown in ipairs(client:previewIcons()) do icons[i] = shown.icon end
  return icons
end

for _, flavor in ipairs({ "classic", "forever" }) do
  test(flavor .. ": a mana gem goes before the mana potion and the sequence resets after the gem's cooldown", function()
    local client = mage(flavor, { [MANA_RUBY] = 1, [MAJOR_MANA_POTION] = 5 })
    assertEqual(client:macroText("AutoManaPotion"), sequence("combat/60", MANA_RUBY, MAJOR_MANA_POTION))
    assertEqual(client.errors, {})
  end)

  test(flavor .. ": with several mana gems only the best one is used", function()
    local client = mage(flavor, { [MANA_AGATE] = 1, [MANA_RUBY] = 1, [MANA_CITRINE] = 1, [MAJOR_MANA_POTION] = 5 })
    assertEqual(client:macroText("AutoManaPotion"), sequence("combat/60", MANA_RUBY, MAJOR_MANA_POTION))
  end)

  test(flavor .. ": a mana gem and no mana potion is a plain use of the gem", function()
    local client = mage(flavor, { [MANA_CITRINE] = 1 })
    assertEqual(client:macroText("AutoManaPotion"), uses(MANA_CITRINE))
  end)

  test(flavor .. ": no mana gem leaves the potion macro as it was", function()
    local client = mage(flavor, { [MAJOR_MANA_POTION] = 5 })
    assertEqual(client:macroText("AutoManaPotion"), uses(MAJOR_MANA_POTION))
  end)
end

test("retail: the Mana Gem goes before the mana potion with its own cooldown as the reset timer", function()
  local client = mage("retail", { [MANA_GEM] = 1, [LIGHTFUSED_MANA_POTION] = 5 })
  assertEqual(client:macroText("AutoManaPotion"), sequence("combat/90", MANA_GEM, LIGHTFUSED_MANA_POTION))
  assertEqual(client.errors, {})
end)

test("retail: a MegaMacro AutoManaPotion gets the mana gem too", function()
  local client = mage("retail", { [MANA_GEM] = 1, [LIGHTFUSED_MANA_POTION] = 5 }, { megaMacro = { "AutoManaPotion" } })
  client:advance(10) -- the MegaMacro check
  assertEqual(client:megaMacroText("AutoManaPotion"), sequence("combat/90", MANA_GEM, LIGHTFUSED_MANA_POTION))
end)

test("classic: when the client reports no cooldown for the gem the sequence resets on combat only", function()
  local client = mage("classic", { [MANA_RUBY] = 1, [MAJOR_MANA_POTION] = 5 }, { spells = {} })
  assertEqual(client:macroText("AutoManaPotion"), sequence("combat", MANA_RUBY, MAJOR_MANA_POTION))
end)

-- Per flavor: the best mana gem, its reset timer, and the two best mana potions.
local FLAVOR_ITEMS = {
  classic = { gem = MANA_RUBY, reset = "combat/60", potion = MAJOR_MANA_POTION, second = SUPERIOR_MANA_POTION },
  forever = { gem = MANA_RUBY, reset = "combat/60", potion = MAJOR_MANA_POTION, second = SUPERIOR_MANA_POTION },
  retail = { gem = MANA_GEM, reset = "combat/90", potion = LIGHTFUSED_MANA_POTION, second = LIGHTFUSED_MANA_POTION_R1 },
}

for _, flavor in ipairs({ "classic", "forever", "retail" }) do
  local items = FLAVOR_ITEMS[flavor]

  test(flavor .. ": the \"Use mana gems\" box is on by default, turns the gem off and stays off after a reload", function()
    local client = mage(flavor, { [items.gem] = 1, [items.potion] = 5 })
    client:openSettings("AutoPotion", "AutoManaPotion")
    assertEqual(client:isChecked(LABEL), true)

    client:clickCheckbox(LABEL)
    client:nextFrame()
    assertEqual(client:isChecked(LABEL), false)
    assertEqual(client:macroText("AutoManaPotion"), uses(items.potion))

    client = client:reload()
    client:openSettings("AutoPotion", "AutoManaPotion")
    assertEqual(client:isChecked(LABEL), false)
    assertEqual(client:macroText("AutoManaPotion"), uses(items.potion))
    assertEqual(client.errors, {})
  end)

  test(flavor .. ": the preview shows the mana gem in front of the potions, and drops it with the box off", function()
    local client = mage(flavor, { [items.gem] = 1, [items.potion] = 5, [items.second] = 5 })
    client:openSettings("AutoPotion", "AutoManaPotion")
    assertEqual(previewOf(client),
      { Api.itemIcon(items.gem), Api.itemIcon(items.potion), Api.itemIcon(items.second) })

    client:clickCheckbox(LABEL)
    client:nextFrame()
    assertEqual(previewOf(client), { Api.itemIcon(items.potion), Api.itemIcon(items.second) })
    assertEqual(client.errors, {})
  end)

  test(flavor .. ": a mana gem conjured in combat gets into the macro when combat ends", function()
    local client = mage(flavor, { [items.potion] = 5 })
    client:enterCombat()
    client:addToBags(items.gem, 1)
    client:advance(1)
    assertEqual(client.blockedActions, {})
    assertEqual(client:macroText("AutoManaPotion"), uses(items.potion))

    client:leaveCombat()
    assertEqual(client:macroText("AutoManaPotion"), sequence(items.reset, items.gem, items.potion))
  end)

  test(flavor .. ": skips a mana gem on cooldown when enabled and returns to it on expiry", function()
    local client = mage(flavor, { [items.gem] = 1, [items.potion] = 5 }, {
      itemCooldowns = { [items.gem] = { start = 1, duration = 60 } },
    })
    assertEqual(client:macroText("AutoManaPotion"), sequence(items.reset, items.gem, items.potion))

    client:openSettings("AutoPotion", "AutoManaPotion")
    assertEqual(client:isChecked(SKIP_CD_LABEL), false)
    assertEqual(previewOf(client), { Api.itemIcon(items.gem), Api.itemIcon(items.potion) })

    client:clickCheckbox(SKIP_CD_LABEL)
    client:nextFrame()
    assertEqual(client:macroText("AutoManaPotion"), uses(items.potion))
    assertEqual(previewOf(client), { Api.itemIcon(items.potion) })

    client:clickCheckbox(SKIP_CD_LABEL)
    client:nextFrame()
    assertEqual(client:macroText("AutoManaPotion"), sequence(items.reset, items.gem, items.potion))

    client:clickCheckbox(SKIP_CD_LABEL)
    client:nextFrame()
    assertEqual(client:macroText("AutoManaPotion"), uses(items.potion))

    client:advance(65)
    assertEqual(client:macroText("AutoManaPotion"), sequence(items.reset, items.gem, items.potion))
    assertEqual(client.errors, {})
  end)

  test(flavor .. ": restores mana gem at once when its cooldown resets early", function()
    local client = mage(flavor, { [items.gem] = 1, [items.potion] = 5 }, {
      itemCooldowns = { [items.gem] = { start = 1, duration = 60 } },
    })
    client:openSettings("AutoPotion", "AutoManaPotion")
    client:clickCheckbox(SKIP_CD_LABEL)
    client:nextFrame()
    assertEqual(client:macroText("AutoManaPotion"), uses(items.potion))

    client:setItemCooldown(items.gem, 0)
    client:nextFrame()
    assertEqual(client:macroText("AutoManaPotion"), sequence(items.reset, items.gem, items.potion))
    assertEqual(client.errors, {})
  end)

  test(flavor .. ": existing AutoManaGem macro survives login when separate macro is off", function()
    local client = Client.new({
      flavor = flavor,
      class = "WARRIOR",
      accountMacros = { "AutoManaGem" },
    })
    client.env.EditMacro("AutoManaGem", "AutoManaGem", nil, "#showtooltip\n/say my macro")
    client:login()
    assertEqual(client:macroText("AutoManaGem"), "#showtooltip\n/say my macro")
    assertEqual(client.errors, {})
  end)

  test(flavor .. ": Separate Mana Gem macro creates AutoManaGem and keeps AutoManaPotion for potions", function()
    local client = mage(flavor, { [items.gem] = 1, [items.potion] = 5, [items.second] = 5 })
    client:openSettings("AutoPotion", "AutoManaPotion")
    assertEqual(client:isChecked(SEPARATE_GEM_LABEL), false)
    assertEqual(client:macroText("AutoManaGem"), nil)

    client:clickCheckbox(SEPARATE_GEM_LABEL)
    client:nextFrame()
    assertEqual(client:macroText("AutoManaGem"), uses(items.gem))
    assertEqual(client:macroText("AutoManaPotion"), uses(items.potion))
    assertEqual(previewOf(client), { Api.itemIcon(items.potion), Api.itemIcon(items.second) })
    assertEqual(client:isEnabled(LABEL), false)
    assertEqual(client:isEnabled(SKIP_CD_LABEL), false)

    client:clickCheckbox(SEPARATE_GEM_LABEL)
    client:nextFrame()
    assertEqual(client:macroText("AutoManaGem"), nil)
    assertEqual(client:macroText("AutoManaPotion"), sequence(items.reset, items.gem, items.potion))

    -- Unticking in combat and reloading before combat ends still deletes AutoManaGem once combat ends
    client:clickCheckbox(SEPARATE_GEM_LABEL)
    client:nextFrame()
    assertEqual(client:macroText("AutoManaGem"), uses(items.gem))
    client:enterCombat()
    client:clickCheckbox(SEPARATE_GEM_LABEL)
    client:nextFrame()
    assertEqual(client:macroText("AutoManaGem"), uses(items.gem))
    client = client:reload()
    assertEqual(client:macroText("AutoManaGem"), uses(items.gem))
    client:leaveCombat()
    assertEqual(client:macroText("AutoManaGem"), nil)

    -- Reset to Default deletes AutoManaGem when separate macro was enabled
    client:openSettings("AutoPotion", "AutoManaPotion")
    client:clickCheckbox(SEPARATE_GEM_LABEL)
    client:nextFrame()
    assertEqual(client:macroText("AutoManaGem"), uses(items.gem))
    client:openSettings("AutoPotion", "AutoPotion")
    client:clickButton("Reset to Default")
    client:nextFrame()
    assertEqual(client:macroText("AutoManaGem"), nil)

    -- Unticking in combat and then resetting in the same combat still deletes AutoManaGem once combat ends
    client:openSettings("AutoPotion", "AutoManaPotion")
    client:clickCheckbox(SEPARATE_GEM_LABEL)
    client:nextFrame()
    assertEqual(client:macroText("AutoManaGem"), uses(items.gem))
    client:enterCombat()
    client:clickCheckbox(SEPARATE_GEM_LABEL)
    client:openSettings("AutoPotion", "AutoPotion")
    client:clickButton("Reset to Default")
    client:nextFrame()
    assertEqual(client:macroText("AutoManaGem"), uses(items.gem))
    client:leaveCombat()
    assertEqual(client:macroText("AutoManaGem"), nil)
    assertEqual(client.errors, {})
  end)
end

for _, flavor in ipairs({ "classic", "forever" }) do
  -- the demonic rune shares the gem's cooldown, so it isn't ready any sooner
  test(flavor .. ": doesn't skip a mana gem on cooldown for a demonic rune", function()
    local DEMONIC_RUNE = 12662
    local client = mage(flavor, { [MANA_RUBY] = 1, [DEMONIC_RUNE] = 2 }, {
      itemCooldowns = {
        [MANA_RUBY] = { start = 1, duration = 60 },
        [DEMONIC_RUNE] = { start = 1, duration = 60 },
      },
    })
    client:openSettings("AutoPotion", "AutoManaPotion")
    client:clickCheckbox(SKIP_CD_LABEL)
    client:clickCheckbox("Include Demonic Runes")
    client:nextFrame()
    assertEqual(client:macroText("AutoManaPotion"), uses(MANA_RUBY))
    assertEqual(previewOf(client), { Api.itemIcon(MANA_RUBY) })
    assertEqual(client.errors, {})
  end)

  test(flavor .. ": keeps mana gem first when potion has longer CD, without the demonic rune", function()
    local DEMONIC_RUNE = 12662
    local client = mage(flavor, { [MANA_RUBY] = 1, [MAJOR_MANA_POTION] = 5, [DEMONIC_RUNE] = 2 }, {
      itemCooldowns = {
        [MANA_RUBY] = { start = 1, duration = 60 },
        [MAJOR_MANA_POTION] = { start = 1, duration = 120 },
      },
    })
    client:openSettings("AutoPotion", "AutoManaPotion")
    client:clickCheckbox(SKIP_CD_LABEL)
    client:clickCheckbox("Include Demonic Runes")
    client:nextFrame()
    assertEqual(client:macroText("AutoManaPotion"),
      "#showtooltip\n/castsequence reset=combat/60 item:" .. MANA_RUBY
        .. ", item:" .. MAJOR_MANA_POTION)
    assertEqual(previewOf(client), { Api.itemIcon(MANA_RUBY), Api.itemIcon(MAJOR_MANA_POTION) })
    assertEqual(client.errors, {})
  end)
end

for flavor, gem in pairs({ retail = MANA_GEM, classic = MANA_RUBY, forever = MANA_RUBY }) do
  test(flavor .. ": the \"Use mana gems\" tooltip says when the macro goes back to the gem", function()
    local client = mage(flavor, { [gem] = 1 })
    client:openSettings("AutoPotion", "AutoManaPotion")
    local tooltip = table.concat(client:hoverCheckbox(LABEL), " ")
    assert(tooltip:find("goes back to the mana gem when combat ends, and when", 1, true), tooltip)
  end)
end

-- BAG_UPDATE_COOLDOWN fires many times in a fight.
for _, flavor in ipairs({ "classic", "forever", "retail" }) do
  local items = FLAVOR_ITEMS[flavor]
  local function skippingGem()
    local client = mage(flavor, { [items.gem] = 1, [items.potion] = 5 })
    client:openSettings("AutoPotion", "AutoManaPotion")
    client:clickCheckbox(SKIP_CD_LABEL)
    client:nextFrame()
    return client
  end

  local function itemCounts(client, events)
    local before = client:apiCallCount("C_Item.GetItemCount")
    for _ = 1, events do client:fireEvent("BAG_UPDATE_COOLDOWN") end
    client:nextFrame()
    return client:apiCallCount("C_Item.GetItemCount") - before
  end

  test(flavor .. ": in combat a burst of cooldown events with no page open only looks for the gem", function()
    local client = skippingGem()
    client:closeSettings()
    client:nextFrame()
    client:enterCombat()
    local counts = itemCounts(client, 10)
    assertEqual(counts <= 10, true, "item counts: " .. counts)
  end)

  test(flavor .. ": a burst of cooldown events costs as much as one", function()
    local client = skippingGem()
    assertEqual(itemCounts(client, 10), itemCounts(client, 1), "out of combat")
    client:enterCombat()
    assertEqual(itemCounts(client, 10), itemCounts(client, 1), "in combat")
  end)

  test(flavor .. ": a gem used in combat leaves the open preview at once and the macro after combat", function()
    local client = skippingGem()
    client:enterCombat()
    client:setItemCooldown(items.gem, 600)
    client:nextFrame()
    assertEqual(previewOf(client), { Api.itemIcon(items.potion) })
    assertEqual(client:macroText("AutoManaPotion"), sequence(items.reset, items.gem, items.potion))
    client:leaveCombat()
    assertEqual(client:macroText("AutoManaPotion"), uses(items.potion))
    assertEqual(client.blockedActions, {})
    assertEqual(client.errors, {})
  end)

  -- only Forever's client has the addon write pending updates as combat starts
  if flavor == "forever" then
    test(flavor .. ": a gem used in the frame combat starts is out of the macro in that combat", function()
      local client = skippingGem()
      client:setItemCooldown(items.gem, 600)
      client:enterCombat()
      client:nextFrame()
      assertEqual(client:macroText("AutoManaPotion"), uses(items.potion))
      assertEqual(client.blockedActions, {})
    end)
  end
end
