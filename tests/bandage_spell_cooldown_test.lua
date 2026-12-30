-- AutoBandage follows the bandage spell's cooldown on Forever: outside combat the macro casts Rapid
-- Regeneration while it's ready and uses the best bandage while it isn't. In combat, where the
-- macro can't change, a castsequence goes from the spell to the bandage.
local Client = require("fake.client")
local Api = require("fake.api")

local RAPID_REGENERATION = 1260270
local EVOCATION = 12051 -- another channeled spell
local SPELLS = {
  [RAPID_REGENERATION] = { name = "Rapid Regeneration", baseCooldown = 180000 },
  [EVOCATION] = { name = "Evocation", baseCooldown = 480000 },
}
local HEAVY_RUNECLOTH, RUNECLOTH = 14530, 14529 -- best first
local BAGS = { [RUNECLOTH] = 5, [HEAVY_RUNECLOTH] = 5 }
local LABEL = "Use Rapid Regeneration (Troll racial) before bandages"

local function spellThen(bandage)
  local item = "item:" .. bandage
  return "#showtooltip\n/cast [nocombat] Rapid Regeneration\n"
    .. "/castsequence [combat,@player] reset=combat/180 Rapid Regeneration, " .. item .. ", " .. item .. ", " .. item
end
local function uses(bandage) return "#showtooltip\n/use [@player] item:" .. bandage end
local SPELL_ONLY = "#showtooltip\n/cast Rapid Regeneration"
local READY, ON_COOLDOWN = spellThen(HEAVY_RUNECLOTH), uses(HEAVY_RUNECLOTH)

local function troll(options)
  options = options or {}
  options.flavor = options.flavor or "forever"
  options.bags = options.bags or BAGS
  options.spells = SPELLS
  options.knownSpells = options.knownSpells or { RAPID_REGENERATION }
  local client = Client.new(options)
  client:login()
  return client
end

local function macro(client) return client:macroText("AutoBandage") end
local function bandageWrites(client) return client:macroWrites({ "AutoBandage" }).AutoBandage end

local function assertClean(client)
  assertEqual(client.blockedActions, {}, "blocked actions")
  assertEqual(client.errors, {}, "Lua errors")
end

-- `seconds` pass at once, then a frame for what the timers asked for.
local function wait(client, seconds)
  client:nextFrame(seconds)
  client:nextFrame()
end

-- The spell cast and its 6-second channel, to the end.
local function castAndChannel(client)
  client:startChannel(RAPID_REGENERATION)
  wait(client, 6)
  client:stopChannel()
  client:nextFrame()
end

-- Outside combat ------------------------------------------------------------------------------

test("forever: the macro casts the ready spell, and in combat goes on to three bandages", function()
  assertEqual(macro(troll()), READY)
end)

test("forever: the macro uses the bandage after the channel and the spell again after the cooldown", function()
  local client = troll()
  client:startChannel(RAPID_REGENERATION)
  wait(client, 5)
  assertEqual(macro(client), READY, "during the channel")
  client:stopChannel()
  client:nextFrame()
  assertEqual(macro(client), ON_COOLDOWN, "after the channel")
  wait(client, 170)
  assertEqual(macro(client), ON_COOLDOWN, "5 seconds before the cooldown ends")
  wait(client, 6)
  assertEqual(macro(client), READY, "after the cooldown")
  assertClean(client)
end)

test("forever: looting during the channel doesn't put a bandage on the button", function()
  local client = troll()
  client:startChannel(RAPID_REGENERATION)
  client:addToBags(HEAVY_RUNECLOTH, 1)
  client:nextFrame()
  assertEqual(macro(client), READY)
end)

test("forever: a channel cancelled right away puts the bandage on the button", function()
  local client = troll()
  client:startChannel(RAPID_REGENERATION)
  client:nextFrame()
  client:stopChannel()
  client:nextFrame()
  assertEqual(macro(client), ON_COOLDOWN)
end)

test("forever: the macro stays on bandages when one is used during the cooldown", function()
  local client = troll()
  castAndChannel(client)
  client:addToBags(HEAVY_RUNECLOTH, -1)
  client:nextFrame()
  assertEqual(macro(client), ON_COOLDOWN)
end)

test("forever: another channeled spell changes nothing", function()
  local client = troll({ knownSpells = { RAPID_REGENERATION, EVOCATION } })
  local writes = bandageWrites(client)
  client:startChannel(EVOCATION)
  client:nextFrame()
  client:stopChannel()
  client:nextFrame()
  assertEqual(macro(client), READY)
  assertEqual(bandageWrites(client), writes, "macro writes")
end)

test("forever: logging in during the cooldown starts on the bandage, then goes back to the spell", function()
  local client = troll({ time = 1000, spellCooldowns = { [RAPID_REGENERATION] = { start = 900, duration = 180 } } })
  assertEqual(macro(client), ON_COOLDOWN)
  wait(client, 81)
  assertEqual(macro(client), READY)
end)

test("forever: a reload during the cooldown keeps the bandage, then goes back to the spell", function()
  local client = troll()
  castAndChannel(client)
  client = client:reload()
  assertEqual(macro(client), ON_COOLDOWN)
  wait(client, 175)
  assertEqual(macro(client), READY)
  assertClean(client)
end)

-- Bags -----------------------------------------------------------------------------------------

test("forever: during the cooldown the macro follows the bandages in the bags", function()
  local client = troll({ bags = {} })
  castAndChannel(client)
  assertEqual(macro(client), SPELL_ONLY, "no bandage")
  client:addToBags(RUNECLOTH, 1)
  client:nextFrame()
  assertEqual(macro(client), uses(RUNECLOTH), "looted one")
  client:addToBags(HEAVY_RUNECLOTH, 1)
  client:nextFrame()
  assertEqual(macro(client), ON_COOLDOWN, "looted a better one")
  client:addToBags(HEAVY_RUNECLOTH, -1)
  client:addToBags(RUNECLOTH, -1)
  client:nextFrame()
  assertEqual(macro(client), SPELL_ONLY, "used the last one")
end)

-- Combat -----------------------------------------------------------------------------------------

test("forever: the spell cast in a fight puts the bandage on the button when the fight ends", function()
  local client = troll()
  client:enterCombat()
  castAndChannel(client)
  assertEqual(macro(client), READY, "in combat")
  client:leaveCombat()
  client:nextFrame()
  assertEqual(macro(client), ON_COOLDOWN, "after combat")
  wait(client, 175)
  assertEqual(macro(client), READY, "after the cooldown")
  assertClean(client)
end)

test("forever: a fight that ends during the channel leaves the spell on the button until the channel ends", function()
  local client = troll()
  client:enterCombat()
  client:startChannel(RAPID_REGENERATION)
  client:nextFrame()
  client:leaveCombat()
  client:nextFrame()
  assertEqual(macro(client), READY, "during the channel")
  client:stopChannel()
  client:nextFrame()
  assertEqual(macro(client), ON_COOLDOWN, "after the channel")
end)

test("forever: a cooldown that ends in a fight brings the spell back when the fight ends", function()
  local client = troll()
  castAndChannel(client)
  client:enterCombat()
  local writes = bandageWrites(client)
  wait(client, 180)
  assertEqual(macro(client), ON_COOLDOWN, "in combat")
  assertEqual(bandageWrites(client), writes, "macro writes in combat")
  client:leaveCombat()
  client:nextFrame()
  assertEqual(macro(client), READY, "after combat")
  assertClean(client)
end)

test("forever: with cast, channel and cooldown over in one fight the spell is there after it", function()
  local client = troll()
  client:enterCombat()
  castAndChannel(client)
  wait(client, 180)
  client:leaveCombat()
  client:nextFrame()
  assertEqual(macro(client), READY)
  assertClean(client)
end)

-- The macro can't change once the fight is on, and with the spell on cooldown the castsequence
-- would be stuck on it for the whole fight.
test("forever: damage that ends the channel and starts a fight leaves the bandage on the button", function()
  local client = troll()
  client:startChannel(RAPID_REGENERATION)
  client:nextFrame()
  client:stopChannel()
  client:enterCombat()
  assertEqual(macro(client), ON_COOLDOWN, "the channel ends first")
  assertClean(client)

  client = troll()
  client:startChannel(RAPID_REGENERATION)
  client:nextFrame()
  client:enterCombat()
  client:stopChannel()
  assertEqual(macro(client), ON_COOLDOWN, "the fight starts first")
  client:leaveCombat()
  wait(client, 181)
  assertEqual(macro(client), READY, "after the cooldown")
  assertClean(client)
end)

-- Option and spell book --------------------------------------------------------------------------

test("forever: unticking and ticking the option during the cooldown", function()
  local client = troll()
  castAndChannel(client)
  client:openSettings("AutoPotion", "AutoBandage")
  client:clickCheckbox(LABEL)
  client:nextFrame()
  assertEqual(macro(client), ON_COOLDOWN, "unticked")
  wait(client, 181)
  assertEqual(macro(client), ON_COOLDOWN, "unticked, after the cooldown")
  client:clickCheckbox(LABEL)
  client:nextFrame()
  assertEqual(macro(client), READY, "ticked, after the cooldown")
  castAndChannel(client)
  client:clickCheckbox(LABEL)
  client:clickCheckbox(LABEL)
  client:nextFrame()
  assertEqual(macro(client), ON_COOLDOWN, "ticked again during the cooldown")
  wait(client, 181)
  assertEqual(macro(client), READY, "after the second cooldown")
end)

test("forever: with the option off or the spell unknown a cooldown leaves the macro alone", function()
  local characters = {
    off = troll({ savedVariables = { HAMDB = { rapidRegenerationBandage = false } } }),
    unknown = troll({ knownSpells = {} }),
  }
  for name, client in pairs(characters) do
    assertEqual(macro(client), ON_COOLDOWN, name)
    local writes = bandageWrites(client)
    castAndChannel(client)
    client:enterCombat()
    client:leaveCombat()
    wait(client, 181)
    assertEqual(macro(client), ON_COOLDOWN, name .. ", after the cooldown")
    assertEqual(bandageWrites(client), writes, name .. ", macro writes")
  end
end)

-- Hidden cooldowns -------------------------------------------------------------------------------

test("forever: with cooldowns hidden the macro counts 180 seconds from the cast", function()
  local client = troll()
  client:hideCooldowns()
  client:nextFrame()
  assertEqual(macro(client), READY, "no cast seen")
  castAndChannel(client)
  assertEqual(macro(client), ON_COOLDOWN, "after the channel")
  wait(client, 170)
  assertEqual(macro(client), ON_COOLDOWN, "176 seconds after the cast")
  wait(client, 5)
  assertEqual(macro(client), READY, "181 seconds after the cast")
  assertClean(client)
end)

test("forever: a hidden cooldown with no cast seen counts as ready until it can be read", function()
  local client = troll({
    time = 1000, spellCooldowns = { [RAPID_REGENERATION] = { start = 990, duration = 180 } }, cooldownsHidden = true,
  })
  assertEqual(macro(client), READY, "hidden")
  client:showCooldowns()
  client:nextFrame()
  assertEqual(macro(client), ON_COOLDOWN, "readable")
  assertClean(client)
end)

test("forever: a cooldown read before the game hid it still counts", function()
  local client = troll({ time = 1000, spellCooldowns = { [RAPID_REGENERATION] = { start = 900, duration = 180 } } })
  client:openSettings("AutoPotion", "AutoBandage")
  client:hideCooldowns()
  client:addToBags(HEAVY_RUNECLOTH, 1) -- a rebuild the start of the fight runs
  client:enterCombat()
  client:openSettings("AutoPotion", "AutoBandage")
  assertEqual(macro(client), ON_COOLDOWN, "in combat")
  assertEqual(client:previewIcons()[1].icon, Api.itemIcon(HEAVY_RUNECLOTH), "first preview icon")
  wait(client, 81)
  client:leaveCombat()
  client:nextFrame()
  assertEqual(macro(client), READY, "after the cooldown")
  assertClean(client)
end)

test("forever: a cast in a fight with cooldowns hidden puts the bandage on the button after it", function()
  local client = troll()
  client:hideCooldowns()
  client:enterCombat()
  castAndChannel(client)
  client:leaveCombat()
  client:nextFrame()
  assertEqual(macro(client), ON_COOLDOWN, "still hidden")
  client:showCooldowns()
  client:nextFrame()
  assertEqual(macro(client), ON_COOLDOWN, "readable")
  wait(client, 175)
  assertEqual(macro(client), READY, "after the cooldown")
  assertClean(client)
end)

test("forever: casts that hide their spell raise no error", function()
  local client = troll()
  client:hideCasts()
  castAndChannel(client)
  assertClean(client)
end)

-- Preview ----------------------------------------------------------------------------------------

local SPELL_ICON = Api.spellIcon(RAPID_REGENERATION)
local BANDAGE_ICONS = { Api.itemIcon(HEAVY_RUNECLOTH), Api.itemIcon(RUNECLOTH) }
local WITH_SPELL = { SPELL_ICON, BANDAGE_ICONS[1], BANDAGE_ICONS[2] }

local function previewOf(client)
  local icons = {}
  for i, shown in ipairs(client:previewIcons()) do icons[i] = shown.icon end
  return icons
end

test("forever: the preview leaves the spell out during its cooldown", function()
  local client = troll()
  client:openSettings("AutoPotion", "AutoBandage")
  assertEqual(previewOf(client), WITH_SPELL, "ready")
  castAndChannel(client)
  assertEqual(previewOf(client), BANDAGE_ICONS, "on cooldown")
  wait(client, 175)
  assertEqual(previewOf(client), WITH_SPELL, "ready again")
end)

test("forever: with no bandage the preview shows the spell the macro casts, on cooldown too", function()
  local client = troll({ bags = {} })
  castAndChannel(client)
  client:openSettings("AutoPotion", "AutoBandage")
  assertEqual(previewOf(client), { SPELL_ICON })
end)

test("forever: in combat the preview keeps the spell's state from when the fight began", function()
  local client = troll()
  client:openSettings("AutoPotion", "AutoBandage")
  client:enterCombat()
  castAndChannel(client)
  client:openSettings("AutoPotion", "AutoBandage")
  assertEqual(previewOf(client), WITH_SPELL, "cast in combat")
  client:leaveCombat()
  client:nextFrame()
  assertEqual(previewOf(client), BANDAGE_ICONS, "after combat")

  client:enterCombat()
  wait(client, 181)
  client:openSettings("AutoPotion", "AutoBandage")
  assertEqual(previewOf(client), BANDAGE_ICONS, "cooldown over in combat")
  client:leaveCombat()
  client:nextFrame()
  assertEqual(previewOf(client), WITH_SPELL, "after the second fight")
end)

test("forever: ticking the option in combat previews the spell's state from when the fight began", function()
  local client = troll({ savedVariables = { HAMDB = { rapidRegenerationBandage = false } } })
  client:openSettings("AutoPotion", "AutoBandage")
  client:enterCombat()
  castAndChannel(client)
  client:clickCheckbox(LABEL)
  assertEqual(previewOf(client), WITH_SPELL)
end)

-- Other flavors --------------------------------------------------------------------------------

for flavor, bandage in pairs({ retail = 239713, classic = HEAVY_RUNECLOTH }) do
  test(flavor .. ": casts, cooldowns and fights don't rebuild the macros", function()
    local client = troll({ flavor = flavor, bags = { [bandage] = 5 } })
    local writes, counts = bandageWrites(client), client:apiCallCount("C_Item.GetItemCount")
    castAndChannel(client)
    client:enterCombat()
    client:leaveCombat()
    wait(client, 181)
    assertEqual(macro(client), uses(bandage))
    assertEqual(bandageWrites(client), writes, "macro writes")
    assertEqual(client:apiCallCount("C_Item.GetItemCount"), counts, "bag lookups")
  end)
end
