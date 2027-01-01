-- The key bindings (Bindings.xml): a key bound to one runs the macro, in and out of combat.
local Client = require("fake.client")

local HEALING_POTION = 13446 -- Major Healing Potion
local LINEN_BANDAGE = 1251
local LABELS = {
  "AutoPotion Macro", "AutoBandage Macro", "AutoFood Macro", "AutoDrink Macro", "AutoFoodDrink Macro",
  "AutoManaPotion Macro", "AutoManaGem Macro",
}

for _, flavor in ipairs(Client.FLAVOR_NAMES) do
  test(flavor .. ": the key binding list names a binding per macro", function()
    local client = Client.new({ flavor = flavor })
    client:login()
    local shown, expected = {}, {}
    for label in pairs(client:keyBindings()) do shown[label] = true end
    for _, label in ipairs(LABELS) do expected[label] = true end
    assertEqual(shown, expected)
  end)

  test(flavor .. ": a bound key runs its macro once, whichever way it casts", function()
    for _, castOnKeyDown in ipairs({ true, false }) do
      local client = Client.new({ flavor = flavor, castOnKeyDown = castOnKeyDown,
        bags = { [LINEN_BANDAGE] = 5 } })
      client:login()
      for _, name in ipairs({ "AutoPotion", "AutoBandage", "AutoFood", "AutoDrink", "AutoManaPotion" }) do
        assertEqual(client:pressKeyFor(name .. " Macro"), { client:macroText(name) }, name)
      end
      assertEqual(client:macroText("AutoBandage"):match("item:%d+"), "item:" .. LINEN_BANDAGE)
      assertEqual(client.errors, {})
    end
  end)

  test(flavor .. ": bound keys work in combat and after a /reload in combat", function()
    local client = Client.new({ flavor = flavor, bags = { [LINEN_BANDAGE] = 5 } })
    client:login()
    client:enterCombat()
    assertEqual(client:pressKeyFor("AutoBandage Macro"), { client:macroText("AutoBandage") })
    client = client:reload()
    assertEqual(client:pressKeyFor("AutoBandage Macro"), { client:macroText("AutoBandage") })
    assertEqual(client.blockedActions, {})
  end)

  test(flavor .. ": the key of a macro the player hasn't turned on does nothing", function()
    local client = Client.new({ flavor = flavor })
    client:login()
    assertEqual(client:pressKeyFor("AutoManaGem Macro"), {})
    assertEqual(client.errors, {})
  end)
end

-- Wrath's and Cata's secure buttons act on key down and key up: both would skip a castsequence step.
test("classic: secure buttons that act on every click run the macro once per press", function()
  local client = Client.new({ flavor = "classic", legacySecureButtons = true, bags = { [HEALING_POTION] = 1 } })
  client:login()
  assertEqual(client:pressKeyFor("AutoPotion Macro"), { client:macroText("AutoPotion") })
end)

-- zhTW translates the AutoPotion macro's name.
test("retail zhTW: the key runs the macro under its translated name", function()
  local client = Client.new({ locale = "zhTW" })
  client:login()
  assertEqual(client:pressKeyFor("AutoPotion Macro"), { client:macroText("自動藥水") })
  assertEqual(client:macroText("自動藥水") ~= nil, true)
end)
