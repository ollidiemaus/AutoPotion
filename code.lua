local L = LibStub("AceLocale-3.0"):GetLocale("AutoPotion")
local addonName, ham = ...
local macroName = L["AutoPotion"]
local bandageMacroName = L["AutoBandage"] or "AutoBandage"
local foodMacroName = L["AutoFood"] or "AutoFood"
local drinkMacroName = L["AutoDrink"] or "AutoDrink"
local manaPotionMacroName = L["AutoManaPotion"] or "AutoManaPotion"
local manaGemMacroName = L["AutoManaGem"] or "AutoManaGem"
local foodDrinkMacroName = L["AutoFoodDrink"] or "AutoFoodDrink"

local function isInInstancedPvP()
  if not ham.isRetail then return false end
  local inInstance, instanceType = IsInInstance()
  return inInstance and (instanceType == "pvp" or instanceType == "arena")
end
ham.isInInstancedPvP = isInInstancedPvP

ham.debug = false
ham.tinkerSlot = nil
ham.myPlayer = ham.Player.new()

local spellsMacroString = ''
local itemsMacroString = ''
local macroStr = ''
local megaMacroRetryTime = 3 -- seconds between MegaMacro checks

-- MegaMacro addon compatibility
local megaMacro = {
  name = "MegaMacro", -- the addon name
  retries = 0,        -- number of loaded checks to prevent infinite loop
  checked = false,    -- did we check for the addon?
  installed = false,  -- is the addon installed?
  loaded = false,     -- is the addon loaded?
}

-- Slots to check for tinkers
-- As of 2024-10-27, only Head, Wrist and Guns can have tinkers.
local TINKER_SLOTS = {
  1,  -- Head
  9,  -- Wrist
  18, -- Gun
}
-- in debug mode Trinket 2 counts too, so a trinket with a use effect can stand in for a tinker
local DEBUG_TINKER_SLOTS = { 1, 9, 18, 14 }

local function tinkerSlots()
  return ham.debug and DEBUG_TINKER_SLOTS or TINKER_SLOTS
end

local function isTinkerSlot(slot)
  for _, tinkerSlot in ipairs(tinkerSlots()) do
    if slot == tinkerSlot then return true end
  end
  return false
end

-- Takes a finished message; a caller that builds one from parts checks ham.debug first, so
-- logging builds no string while debug mode is off.
local function log(message)
  if ham.debug then
    print("|cffb48ef9AutoPotion:|r " .. message)
  end
end

local function addPlayerHealingItemIfAvailable()
  if ham.isRetail and ham.options.heartseekingInjector and ham.tinkerSlot then
    table.insert(ham.itemIdList, "slot:" .. ham.tinkerSlot)
  end
  for i, value in ipairs(ham.myPlayer.getHealingItems()) do
    if value.getCount() > 0 then
      table.insert(ham.itemIdList, value.getId())
      break;
    end
  end
end

local function addHealthstoneIfAvailable()
  if ham.isClassic == true or ham.isTBC == true or ham.isWrath == true or ham.isCata == true or ham.isMop == true or ham.isForever == true then
    for i, value in ipairs(ham.getHealthstonesClassic()) do
      if value.getCount() > 0 then
        table.insert(ham.itemIdList, value.getId())
        --we break because all Healthstones share a cd so we only want the highest healing one
        break;
      end
    end
  else
    if ham.healthstone.getCount() > 0 then
      table.insert(ham.itemIdList, ham.healthstone.getId())
    end
    if ham.demonicHealthstone.getCount() > 0 then
      table.insert(ham.itemIdList, ham.demonicHealthstone.getId())
    end
  end
end

local function addPotIfAvailable(useDelightPots)
  log("Updating pot counts...")
  useDelightPots = useDelightPots or false
  local pots = useDelightPots and ham.getDelightPots() or ham.getPots()
  for i, value in ipairs(pots) do
    if ham.debug then log("Item: " .. tostring(value.getId()) .. " Count: " .. tostring(value.getCount())) end
    if value.getCount() > 0 then
      table.insert(ham.itemIdList, value.getId())
      --we break because all Pots share a cd so we only want the highest healing one
      break;
    end
  end
end

function ham.updateHeals()
  ham.itemIdList = {}
  --ham.spellIDs = ham.myPlayer.getHealingSpells()
  ham.mySpells = ham.myPlayer.getHealingSpells()

  -- Priority 1: Add player items, including tinkers
  addPlayerHealingItemIfAvailable()

  -- Priority 2: Add Healthstone if NOT set to lower priority
  if not ham.options.raidStone then
    addHealthstoneIfAvailable()
  end

  -- Priority 3: Add Health Pots (skip in instanced PvP - not allowed)
  if not isInInstancedPvP() then
    if not ham.options.heartseekingInjector or not ham.tinkerSlot then
      addPotIfAvailable()
    end

    -- Priority 4: Add Cavedweller's Delight if enabled
    if ham.options.cavedwellerDelight then
      addPotIfAvailable(true)
    end
  end

  -- Priority 5: Add Healthstone if set to lower priority
  if ham.options.raidStone then
    addHealthstoneIfAvailable()
  end
end

-- Spells that are only usable out of combat (Recuperate, the Earthen racial Quiet
-- Contemplation). They can't go in the castsequence, so they get their own [nocombat] line.
local function isOutOfCombatSpell(id)
  return id == ham.recuperate.getId() or id == ham.quietContemplation.getId()
end

-- The out-of-combat spell to put on the [nocombat] line, if any. Quiet Contemplation is
-- preferred since it also restores mana. Recuperate isn't allowed in instanced PvP.
local function getOutOfCombatSpell()
  if not ham.isRetail then return nil end
  if ham.dbContains(ham.quietContemplation.getId()) and ham.quietContemplation.isKnown() then
    return ham.quietContemplation
  end
  if not isInInstancedPvP() and ham.dbContains(ham.recuperate.getId()) and ham.recuperate.isKnown() then
    return ham.recuperate
  end
  return nil
end

-- The spell's base cooldown in seconds, nil when the client reports none or 0 (spells with
-- charges like Healing Elixir). GetSpellBaseCooldown exists on every flavor (confirmed in-game on
-- Forever), but can return nil for a spell id absent from the client's spell data.
local function baseCooldown(spellId)
  local cooldown = spellId and GetSpellBaseCooldown(spellId)
  if cooldown and cooldown > 0 then return cooldown / 1000 end
  return nil
end

local function isHealthstone(itemId)
  if itemId == ham.healthstone.getId() or itemId == ham.demonicHealthstone.getId() then return true end
  for _, healthstone in ipairs(ham.getHealthstonesClassic()) do
    if itemId == healthstone.getId() then return true end
  end
  return false
end

-- Whether the player knows this talent. C_SpellBook.IsSpellKnown is the current "is spell known"
-- query (IsPlayerSpell is a deprecated wrapper around it); Cata and Wrath have no C_SpellBook
-- version and keep the native IsSpellKnown global.
local function isTalentKnown(talentId)
  if C_SpellBook and C_SpellBook.IsSpellKnown then
    return C_SpellBook.IsSpellKnown(talentId, Enum.SpellBookSpellBank.Player)
  end
  return IsSpellKnown(talentId)
end

-- The spell's cooldown in seconds with the cooldown talents the player knows, nil when it has no
-- base cooldown. Of a talent with ranks (entries sharing `rankOf`) only the highest known counts.
local function talentedCooldown(spellId)
  local cooldown = baseCooldown(spellId)
  if not cooldown then return nil end
  local taken = {}
  for talentId, talent in pairs(ham.cooldownTalents) do
    if talent.spell.getId() == spellId and isTalentKnown(talentId) then
      local key = talent.rankOf or talentId
      taken[key] = math.max(taken[key] or 0, talent.seconds)
    end
  end
  for _, seconds in pairs(taken) do
    cooldown = cooldown - seconds
  end
  return cooldown
end

-- The cooldown in seconds of the item's on-use spell, nil when the client reports none.
local function itemCooldown(itemId)
  local getItemSpell = C_Item and C_Item.GetItemSpell or GetItemSpell
  local _, spellId = getItemSpell(itemId)
  return baseCooldown(spellId)
end

-- The cooldown in seconds of the castsequence's first entry, nil when unknown: the first spell's
-- cooldown with its cooldown talents, else a Healthstone's on-use spell's. Other items (potions,
-- the tinker slot) are unknown.
local function firstEntryCooldown()
  for _, spell in ipairs(ham.mySpells) do
    if not isOutOfCombatSpell(spell.getId()) then
      return talentedCooldown(spell.getId())
    end
  end
  local itemId = ham.itemIdList[1]
  if type(itemId) ~= "number" or not isHealthstone(itemId) then return nil end
  return itemCooldown(itemId)
end

-- What follows reset= in a castsequence: combat, plus the reset timer when there is one
local function resetArgument(seconds)
  if seconds then return "combat/" .. seconds end
  return "combat"
end

-- The AutoPotion castsequence's reset= argument: the first entry's cooldown is the reset timer
-- with the option on
local function sequenceResetArgument()
  return resetArgument(ham.options.cdReset and firstEntryCooldown())
end

local function buildSpellMacroString()
  spellsMacroString = ''

  if next(ham.mySpells) ~= nil then
    local spellCounter = 1
    for i, spell in ipairs(ham.mySpells) do
      local name = ''
      if isOutOfCombatSpell(spell.getId()) then
        --we don't want to add these because even though they are spells they are only usable out of combat
      else
        name = spell.getName();

        --TODO HEALING Elixir Twice because it has two charges ?! kinda janky but will work for now
        if spell.getId() == ham.healingElixir.getId() then
          name = spell.getName() .. ", " .. spell.getName()
        end
        if spellCounter == 1 then
          spellsMacroString = name;
        else
          spellsMacroString = spellsMacroString .. ", " .. name;
        end
        spellCounter = spellCounter + 1
      end
    end
  end
end

local function buildItemMacroString()
  itemsMacroString = ''

  if next(ham.itemIdList) ~= nil then
    for i, name in ipairs(ham.itemIdList) do
      local entry
      -- Check if the entry starts with "slot:" and extract the slot number
      if type(name) == "string" and name:match("^slot:") then
        entry = name:sub(6)               -- Extract everything after "slot:"
      else
        entry = "item:" .. tostring(name) -- Default to item ID formatting
      end
      -- Add the entry to the macro string
      if i == 1 then
        itemsMacroString = entry
      else
        itemsMacroString = itemsMacroString .. ", " .. entry
      end
    end
  end
end

local writtenText = {}     -- [macro name] = the text last written to it this session
local reportedFull = {}    -- [macro name] = true once the player was told it didn't fit
local reportedMissing = {} -- [macro name] = true once the player was told MegaMacro lacks it

-- Hands the text to the MegaMacro macro with this display name. Returns false when the player
-- hasn't created it, and tells them once per session for each macro.
local function updateMegaMacro(name, text)
  for _, macro in pairs(MegaMacroGlobalData.Macros) do
    if macro.DisplayName == name then
      MegaMacro.UpdateCode(macro, text)
      if ham.debug then log("MegaMacro updated (" .. name .. ") with: " .. text) end
      return true
    end
  end
  if not reportedMissing[name] then
    reportedMissing[name] = true
    print("|cffb48ef9AutoPotion:|r " ..
      format(L["MegaMacro has no global macro named %s. Create it there, then reload your game."], name))
  end
  return false
end

-- Retail and Forever list the limit in Constants.MacroConsts, the older clients in a global.
local function maxGeneralMacros()
  local consts = Constants and Constants.MacroConsts
  return consts and consts.MAX_ACCOUNT_MACROS or MAX_ACCOUNT_MACROS
end

-- Creates the macro unless the general macro slots are full; then it tells the player, once per
-- session for each macro, and returns false.
local function createMacro(name, text)
  if GetNumMacros() >= maxGeneralMacros() then
    if not reportedFull[name] then
      reportedFull[name] = true
      local message =
        L["Couldn't create the %s macro: your general macros are full. Delete one of them and it will be created."]
      print("|cffb48ef9AutoPotion:|r " .. format(message, name))
    end
    return false
  end
  CreateMacro(name, "INV_Misc_QuestionMark", text)
  return true
end

-- The one writer for all five macros, standard or MegaMacro-managed. Writing a macro makes the
-- action bars refresh, so it only writes text that differs from what it wrote last.
local function writeMacro(name, text)
  if megaMacro.installed and megaMacro.loaded then
    if writtenText[name] ~= text and updateMegaMacro(name, text) then writtenText[name] = text end
    return
  end
  if GetMacroInfo(name) == nil then
    if not createMacro(name, text) then return end
  elseif writtenText[name] ~= text then
    EditMacro(name, name, nil, text)
  else
    return
  end
  writtenText[name] = text
  if ham.debug then log(name .. " macro updated.") end
end

local function deleteMacro(name)
  if megaMacro.installed and megaMacro.loaded then return end
  if GetMacroInfo(name) ~= nil then
    DeleteMacro(name)
    writtenText[name] = nil
    if ham.debug then log(name .. " macro deleted.") end
  end
end

local function checkMegaMacroAddon()
  -- MegaMacro is only available for retail
  if not ham.isRetail then
    megaMacro.checked = true
    return
  end

  -- is MegaMacro installed?
  local name = C_AddOns.GetAddOnInfo(megaMacro.name)
  if not name then
    megaMacro.installed = false
    megaMacro.checked = true
    return
  end

  megaMacro.installed = true

  -- is the addon loaded?
  if C_AddOns.IsAddOnLoaded(megaMacro.name) then
    megaMacro.loaded = true
    megaMacro.checked = true
    return
  end

  -- Retry loading if not yet loaded
  if megaMacro.retries < 3 then
    megaMacro.retries = megaMacro.retries + 1
    C_Timer.After(megaMacroRetryTime, function()
      checkMegaMacroAddon()
      -- the macros wait for this check
      if megaMacro.checked then ham.requestMacroUpdate() end
    end)
  else
    megaMacro.checked = true
  end
end

-- Returns a function that rebuilds the macros once a cooldown is over, `delay` seconds from now. It
-- keeps one timer: a call for another time replaces it, one for the same time leaves it alone.
local function newCooldownRefresh()
  local timer = nil
  local timerTarget = 0
  return function(delay)
    if not delay or delay <= 0 then return end
    local target = GetTime() + delay + 0.1
    if timer and math.abs(target - timerTarget) < 0.2 then return end
    if timer and timer.Cancel then timer:Cancel() end
    timerTarget = target
    local handle
    local function onExpire()
      if timer ~= handle then return end
      timer = nil
      ham.refreshPreviews()
      ham.requestMacroUpdate()
    end
    if C_Timer.NewTimer then
      handle = C_Timer.NewTimer(delay + 0.1, onExpire)
    else
      handle = {}
      C_Timer.After(delay + 0.1, onExpire)
    end
    timer = handle
  end
end

local scheduleBandageSpellRefresh = newCooldownRefresh()

-- Build bandage macro string: the bandage spell while it's ready, else the best bandage. Neither
-- triggers the global cooldown, so two plain lines would fire both on one press; [nocombat] and
-- [combat] exclude each other. In combat the macro can't change, so a castsequence goes from the
-- spell to the bandage: three times, as Recently Bandaged lasts a third of the spell's cooldown.
local function buildBandageMacroString()
  local spell, bandage, remaining = ham.pickBandageOrSpell()
  scheduleBandageSpellRefresh(remaining)
  local item = bandage and "item:" .. tostring(bandage.getId())
  if spell and item then
    local name = spell.getName()
    return "#showtooltip\n/cast [nocombat] " .. name
      .. "\n/castsequence [combat,@player] reset=combat/" .. ham.BANDAGE_SPELL_COOLDOWN .. " "
      .. table.concat({ name, item, item, item }, ", ")
  end
  if spell then return "#showtooltip\n/cast " .. spell.getName() end
  if item then return "#showtooltip\n/use [@player] " .. item end
  return "#showtooltip"
end

-- The first item of a priority list (best first) that is in the bags, or nil.
local function firstInBags(list)
  for _, item in ipairs(list) do
    if item.getCount() > 0 then return item end
  end
  return nil
end

-- A macro that uses each of these items (nils skipped, an item that came before skipped too) on
-- the player, one /use line each in this order; "#showtooltip" alone without any.
local function buildUseMacroString(...)
  local lines, used = { "#showtooltip" }, {}
  for i = 1, select("#", ...) do
    local item = select(i, ...)
    if item and not used[item.getId()] then
      used[item.getId()] = true
      table.insert(lines, "/use [@player] item:" .. tostring(item.getId()))
    end
  end
  return table.concat(lines, "\n")
end

-- Build food macro string (highest available food first)
local function buildFoodMacroString()
  return buildUseMacroString(firstInBags(ham.getFood()))
end

-- Build drink macro string (highest available drink first)
local function buildDrinkMacroString()
  return buildUseMacroString(firstInBags(ham.getDrink()))
end

-- The food-and-drink macro: the best food, then the best drink, each picked with its own
-- settings. A dual-restore item that is both is used once.
local function buildFoodDrinkMacroString()
  local settings = ham.FOOD_DRINK_SETTINGS
  return buildUseMacroString(firstInBags(ham.getFood(settings)), firstInBags(ham.getDrink(settings)))
end

local scheduleManaCooldownRefresh = newCooldownRefresh()

-- The mana macro around its `body` (the line for the spells, gem, potion and rune, "" without
-- any), with a /use line for each worn mana item. They are off the global cooldown, so they fire
-- on the same press and, unlike in the castsequence, never hold it up while on cooldown. They go
-- below the body, as #showtooltip shows the macro's first line. With mana spells (`firstSpell` is
-- the first one's name) they go above it, where they can't cut a channel like Evocation short, and
-- the macro shows that spell. Lines that don't fit in a macro's 255 characters are left out.
local function withWornManaItems(body, firstSpell)
  local header = "#showtooltip"
  local lines = {}
  local length = #header + (firstSpell and #firstSpell + 1 or 0) + 1 + #body
  for _, item in ipairs(ham.getWornManaItems()) do
    local line = "/use item:" .. tostring(item.getId())
    length = length + 1 + #line
    if length > 255 then break end
    table.insert(lines, line)
  end
  if firstSpell and #lines > 0 then
    header = header .. " " .. firstSpell
    table.insert(lines, body)
  elseif body ~= "" then
    table.insert(lines, 1, body)
  end
  table.insert(lines, 1, header)
  return table.concat(lines, "\n")
end

-- Build mana potion macro string: the ticked mana spells the character knows (best restore
-- first), then the best mana gem, then the best mana potion, then (with "Include Demonic Runes")
-- a demonic rune, the last resort as it costs health. None of them share a cooldown (the rune is
-- left out where it shares the gem's), so with two
-- or more a castsequence uses one per press and starts over with the first when combat ends. The
-- first entry's cooldown (a spell's with its cooldown talents) is the reset timer. With
-- a mana spell the line is cast on the player, so a friendly target never gets Innervate. When
-- skipManaGemOnCooldown is enabled and the gem is on cooldown with the potion ready sooner,
-- skip the gem until it comes back off cooldown. Worn mana items get lines of their own.
local function buildManaPotionMacroString()
  local spells = ham.myPlayer.getManaSpells()
  local items = {}
  local gem = ham.getManaGem()
  local pot = nil
  for _, item in ipairs(ham.getManaPotions()) do
    if item.getCount() > 0 then
      pot = item
      break
    end
  end
  local demonicRune = ham.getDemonicRune()
  local skipGem, expiry = ham.shouldPutManaPotionBeforeGem(gem, pot or demonicRune)
  if expiry then
    scheduleManaCooldownRefresh(expiry)
  end
  if gem and not skipGem then table.insert(items, gem) end
  if pot then table.insert(items, pot) end
  if demonicRune then table.insert(items, demonicRune) end

  local sequence = {}
  for _, spell in ipairs(spells) do table.insert(sequence, spell.getName()) end
  for _, item in ipairs(items) do table.insert(sequence, "item:" .. tostring(item.getId())) end
  if #sequence == 0 then
    return withWornManaItems("")
  end
  local command, target, firstCooldown
  local firstSpell = spells[1] and spells[1].getName()
  if firstSpell then
    command, target = "/cast ", "[@player] "
    firstCooldown = talentedCooldown(spells[1].getId())
  else
    command, target = "/use ", ""
    firstCooldown = itemCooldown(items[1].getId())
  end
  if #sequence == 1 then
    return withWornManaItems(command .. target .. sequence[1], firstSpell)
  end
  return withWornManaItems("/castsequence " .. target .. "reset=" .. resetArgument(firstCooldown) .. " "
    .. table.concat(sequence, ", "), firstSpell)
end

local function buildManaGemMacroString()
  local gem = ham.getBestManaGem and ham.getBestManaGem() or nil
  if not gem then
    return "#showtooltip"
  end
  return "#showtooltip\n/use item:" .. tostring(gem.getId())
end

-- Soulburn (Warlock talent) empowers the next Healthstone. It's off the GCD, so a leading
-- "/cast [combat] Soulburn" line fires in the same keypress as the castsequence step. It
-- can't live inside the castsequence itself: with no Soul Shard the sequence would get stuck.
local function shouldSoulburn()
  if not ham.isRetail or not ham.options.soulburn then return false end
  if ham.myPlayer.englishClass ~= "WARLOCK" then return false end
  -- talents are not always in the spellbook, so also check whether the player knows it
  -- (C_SpellBook.IsSpellKnown replaces the deprecated IsPlayerSpell; Retail only, see above)
  if not (ham.soulburn.isKnown()
      or C_SpellBook.IsSpellKnown(ham.soulburn.getId(), Enum.SpellBookSpellBank.Player)) then
    return false
  end
  -- only when a Healthstone is actually in the sequence, so no shards are burned without one
  for _, id in ipairs(ham.itemIdList) do
    if id == ham.healthstone.getId() or id == ham.demonicHealthstone.getId() then
      return true
    end
  end
  return false
end

-- check if player has the engineering tinker: Heartseeking Health Injector
function ham.checkTinker()
  if not ham.isRetail then return end
  ham.tinkerSlot = nil -- always reset
  for _, slot in ipairs(tinkerSlots()) do
    local itemID = GetInventoryItemID("player", slot)
    if itemID then
      local spellName, spellID = C_Item.GetItemSpell(itemID)
      if spellName then
        -- note: i'm not an engineer, so i use a trinket with a use effect for debugging.
        -- this is why the "Phylactery" reference exists if debugging is enabled --- phuze.
        -- note: Using "spellName" to find "Heartseeking" can only support English region.
        -- So I add spellID to support other region, e.g. Taiwan (TW), China (CN) and Korea (KR) --- Nephits
        if ham.debug then
          if spellName:find("Phylactery") or spellName:find("Heartseeking") or spellID == 452767 then
            ham.tinkerSlot = slot
          end
        else
          if spellName:find("Heartseeking") or spellID == 452767 then
            ham.tinkerSlot = slot
          end
        end
      end
    end
  end
end

function ham.updateMacro()
  --if next(ham.itemIdList) == nil and next(ham.spellIDs) == nil then
  if next(ham.itemIdList) == nil and next(ham.mySpells) == nil then
    macroStr = "#showtooltip"
    if ham.options.stopCast then
      macroStr = macroStr .. "\n/stopcasting \n"
    end
  else
    buildItemMacroString()
    buildSpellMacroString()
    macroStr = "#showtooltip \n"
    if ham.options.stopCast then
      macroStr = macroStr .. "/stopcasting \n"
    end
    -- Recuperate / Quiet Contemplation: out-of-combat only
    -- this condition is needed because if not used the castsequence will use off gcd heals direclty after them
    local combatCondition = ''
    local outOfCombatSpell = getOutOfCombatSpell()
    if outOfCombatSpell then
      combatCondition = ',combat'
      macroStr = macroStr .. "/cast [nocombat] " .. outOfCombatSpell.getName() .. "\n"
    end

    local sequenceStr = "/castsequence [@player" .. combatCondition .. "] reset=" .. sequenceResetArgument() .. " "
    if spellsMacroString ~= "" then
      sequenceStr = sequenceStr .. spellsMacroString
    end
    if spellsMacroString ~= "" and itemsMacroString ~= "" then
      sequenceStr = sequenceStr .. ", "
    end
    if itemsMacroString ~= "" then
      sequenceStr = sequenceStr .. itemsMacroString
    end

    -- Soulburn has to come before the castsequence so it is active when the Healthstone is used
    if shouldSoulburn() then
      local soulburnLine = "/cast [combat] " .. ham.soulburn.getName() .. "\n"
      -- standard macros are limited to 255 characters (MegaMacro allows more);
      -- rather drop Soulburn than break the whole macro
      if not (megaMacro.installed and megaMacro.loaded) and #(macroStr .. soulburnLine .. sequenceStr) > 255 then
        log("Macro too long, skipping Soulburn.")
      else
        macroStr = macroStr .. soulburnLine
      end
    end

    macroStr = macroStr .. sequenceStr
  end

  if not megaMacro.checked then
    log("MegaMacro not checked. Retrying.")
    checkMegaMacroAddon()
    return
  end

  writeMacro(macroName, macroStr)
end

function ham.updateBandageMacro()
  writeMacro(bandageMacroName, buildBandageMacroString())
end

function ham.updateFoodMacro()
  writeMacro(foodMacroName, buildFoodMacroString())
end

function ham.updateDrinkMacro()
  writeMacro(drinkMacroName, buildDrinkMacroString())
end

function ham.updateManaPotionMacro()
  writeMacro(manaPotionMacroName, buildManaPotionMacroString())
end

-- An opt-in macro: while ham.options[option] is on, every rebuild writes it with build(); turning it
-- off leaves a pending delete in HAMDB[pendingKey], which the next rebuild outside combat carries
-- out, after a reload too.
local function scheduleDelete(pendingKey)
  if HAMDB then HAMDB[pendingKey] = true end
end

local function updateOptInMacro(name, option, pendingKey, build)
  if ham.options and ham.options[option] then
    if HAMDB then HAMDB[pendingKey] = nil end
    writeMacro(name, build())
    return
  end
  if HAMDB and HAMDB[pendingKey] then
    HAMDB[pendingKey] = nil
    deleteMacro(name)
  end
end

function ham.scheduleManaGemMacroDelete()
  scheduleDelete("deleteManaGemMacroPending")
end

function ham.updateManaGemMacro()
  updateOptInMacro(manaGemMacroName, "separateManaGemMacro", "deleteManaGemMacroPending", buildManaGemMacroString)
end

function ham.scheduleFoodDrinkMacroDelete()
  scheduleDelete("deleteFoodDrinkMacroPending")
end

function ham.updateFoodDrinkMacro()
  updateOptInMacro(foodDrinkMacroName, "foodDrinkMacro", "deleteFoodDrinkMacroPending", buildFoodDrinkMacroString)
end

-- A hidden page's preview is left alone: its OnShow refreshes it when the player opens it.
local function isShown(page)
  return page.panel ~= nil and page.panel:IsVisible()
end

-- A page the player never opened has no parent yet, and the game counts it as visible.
local function isOpen(page)
  return isShown(page) and page.panel:GetParent() ~= nil
end

local function isAnyPageOpen()
  return isOpen(ham.settingsFrame) or isOpen(ham.bandageSettingsFrame) or isOpen(ham.foodSettingsFrame)
    or isOpen(ham.drinkSettingsFrame) or isOpen(ham.foodDrinkSettingsFrame)
    or isOpen(ham.manaPotionSettingsFrame)
end

-- Works out the current priorities from the bags.
local function updatePriorities()
  ham.checkTinker()
  ham.updateHeals()
end

-- Shows the current priorities on the settings pages that are open.
local function drawPreviews()
  if isShown(ham.settingsFrame) then ham.settingsFrame:updatePrio() end
  if isShown(ham.bandageSettingsFrame) then ham.bandageSettingsFrame:updateBandagePrio() end
  if isShown(ham.foodSettingsFrame) then ham.foodSettingsFrame:updateFoodPrio() end
  if isShown(ham.drinkSettingsFrame) then ham.drinkSettingsFrame:updateDrinkPrio() end
  if isShown(ham.foodDrinkSettingsFrame) then ham.foodDrinkSettingsFrame:updatePrio() end
  if isShown(ham.manaPotionSettingsFrame) then ham.manaPotionSettingsFrame:updateManaPotionPrio() end
end

-- Works out the current priorities and shows them on the settings pages that are open; does
-- nothing while none is. It makes no protected calls, so it also runs in combat.
function ham.refreshPreviews()
  if not isAnyPageOpen() then return end
  updatePriorities()
  drawPreviews()
end

local function rebuildMacros()
  updatePriorities()
  drawPreviews()
  ham.updateMacro()
  ham.updateBandageMacro()
  ham.updateFoodMacro()
  ham.updateDrinkMacro()
  ham.updateFoodDrinkMacro()
  ham.updateManaPotionMacro()
  ham.updateManaGemMacro()
end

local updatePending = false -- an update was requested and hasn't run yet
local flushArmed = false    -- a next-frame flush is waiting
local cooldownsChanged = false -- BAG_UPDATE_COOLDOWN fired since the last flush

-- Item cooldowns changed: with a mana gem in the bags the macros follow, in combat only the
-- previews.
local function followCooldowns()
  cooldownsChanged = false
  if not ham.getManaGem() then return end
  updatePending = true
  if InCombatLockdown() then ham.refreshPreviews() end
end

-- Runs a pending update unless combat lockdown blocks it; PLAYER_REGEN_ENABLED runs it then.
local function flushMacroUpdate()
  if cooldownsChanged then followCooldowns() end
  if not updatePending or InCombatLockdown() then return end
  -- dont attempt to create macro until MegaMacro addon is checked; the check requests an update
  if not megaMacro.checked then
    log("MegaMacro not checked or loaded. Retrying.")
    checkMegaMacroAddon()
    if not megaMacro.checked then return end
  end
  updatePending = false
  rebuildMacros()
end

local function onNextFrame()
  flushArmed = false
  flushMacroUpdate()
end

local function armFlush()
  if flushArmed then return end
  flushArmed = true
  C_Timer.After(0, onNextFrame)
end

-- The one way to get the macros rebuilt. Requests made in the same frame lead to one rebuild on
-- the next frame; a request made in combat waits until combat ends.
function ham.requestMacroUpdate()
  updatePending = true
  if InCombatLockdown() then return end
  armFlush()
end

-- `message` is a constant, so it costs nothing while debug mode is off
local function requestOn(message)
  return function()
    log(message)
    ham.requestMacroUpdate()
  end
end

local eventHandlers = {
  ADDON_LOADED = function(self, name)
    if name ~= addonName then return end
    self:UnregisterEvent("ADDON_LOADED")
    log("event: ADDON_LOADED")
    ham.requestMacroUpdate()
  end,
  -- fires once a burst of BAG_UPDATEs has settled
  BAG_UPDATE_DELAYED = requestOn("event: BAG_UPDATE_DELAYED"),
  -- fires in bursts, in combat too: looked at once on the next frame
  BAG_UPDATE_COOLDOWN = function()
    if not ham.isWatchingManaCooldowns() then return end
    log("event: BAG_UPDATE_COOLDOWN")
    cooldownsChanged = true
    armFlush()
  end,
  UNIT_PET = requestOn("event: UNIT_PET"),
  -- also on zoning: the instanced-PvP rules depend on the zone
  PLAYER_ENTERING_WORLD = requestOn("event: PLAYER_ENTERING_WORLD"),
  -- crossing into another zone has no loading screen; Forever has zone-locked potions
  ZONE_CHANGED_NEW_AREA = requestOn("event: ZONE_CHANGED_NEW_AREA"),
  -- only a tinker slot (Retail) or a worn mana item's slot can change what the macros use; a gear
  -- set fires this once per slot
  PLAYER_EQUIPMENT_CHANGED = function(_, slot)
    if (ham.isRetail and isTinkerSlot(slot)) or ham.isWornManaItemSlot(slot) then
      log("event: PLAYER_EQUIPMENT_CHANGED")
      ham.requestMacroUpdate()
    end
  end,
  -- an item that needed the new level is usable now
  PLAYER_LEVEL_UP = function(_, level)
    log("event: PLAYER_LEVEL_UP")
    ham.Item.setPlayerLevel(level)
    ham.requestMacroUpdate()
  end,
  -- the effective level changed (Party Sync and the like), so did which items are usable
  PLAYER_LEVEL_CHANGED = function(_, _, level)
    log("event: PLAYER_LEVEL_CHANGED")
    ham.Item.setPlayerLevel(level)
    ham.requestMacroUpdate()
  end,
  -- an item in the bags loaded, whose required level wasn't known yet
  GET_ITEM_INFO_RECEIVED = function(_, itemId)
    if ham.Item.infoReceived(itemId) then
      log("event: GET_ITEM_INFO_RECEIVED")
      ham.requestMacroUpdate()
    end
  end,
  -- a bandage that needed more First Aid may be usable now
  SKILL_LINES_CHANGED = function()
    if ham.Item.refreshFirstAidRank() then
      log("event: SKILL_LINES_CHANGED")
      ham.requestMacroUpdate()
    end
  end,
  TRAIT_CONFIG_UPDATED = requestOn("event: TRAIT_CONFIG_UPDATED"),
  -- a trainer, a talent or a level teaches a spell a ticked heal or mana spell may be waiting for
  LEARNED_SPELL_IN_SKILL_LINE = requestOn("event: LEARNED_SPELL_IN_SKILL_LINE"),
  -- the food buff, for "only when the buff is missing"
  UNIT_AURA = function(_, _, updateInfo)
    ham.onPlayerAura(updateInfo)
  end,
  -- encounters, M+ and PvP hide auras from addons, combat cooldowns too; after one, they can be
  -- read again
  ADDON_RESTRICTION_STATE_CHANGED = function()
    ham.onRestrictionChanged()
    ham.onCooldownRestrictionChanged()
  end,
  -- the bandage spell's cooldown, whatever button cast it
  UNIT_SPELLCAST_CHANNEL_START = function(_, _, _, spellId)
    ham.onChannelStart(spellId)
  end,
  UNIT_SPELLCAST_CHANNEL_STOP = function()
    ham.onChannelStop()
  end,
  -- fires before the combat lockdown: the last moment to write what is pending
  PLAYER_REGEN_DISABLED = function()
    ham.onCombatStart()
    flushMacroUpdate()
  end,
  -- run what was requested during combat
  PLAYER_REGEN_ENABLED = function()
    log("event: PLAYER_REGEN_ENABLED")
    flushMacroUpdate()
  end,
}

local updateFrame = CreateFrame("Frame")
updateFrame:RegisterEvent("ADDON_LOADED")
updateFrame:RegisterEvent("BAG_UPDATE_DELAYED")
updateFrame:RegisterEvent("BAG_UPDATE_COOLDOWN")
updateFrame:RegisterEvent("PLAYER_ENTERING_WORLD")
updateFrame:RegisterEvent("PLAYER_LEVEL_UP")
updateFrame:RegisterEvent("GET_ITEM_INFO_RECEIVED")
-- Wrath and Cata have no UI source to confirm it in
if C_EventUtils.IsEventValid("PLAYER_LEVEL_CHANGED") then
  updateFrame:RegisterEvent("PLAYER_LEVEL_CHANGED")
end
-- bandages need First Aid, which Retail doesn't have
if not ham.isRetail then
  updateFrame:RegisterEvent("SKILL_LINES_CHANGED")
end
-- tinkers are Retail content, worn mana items Classic Era, TBC and Forever
if ham.isRetail or ham.offersWornManaItems() then
  updateFrame:RegisterEvent("PLAYER_EQUIPMENT_CHANGED")
end
if ham.isForever then
  updateFrame:RegisterEvent("ZONE_CHANGED_NEW_AREA")
end
-- talents (trait configs) can teach or remove healing spells; only clients that have them know
-- the event, and registering an unknown event is a Lua error
if C_EventUtils.IsEventValid("TRAIT_CONFIG_UPDATED") then
  updateFrame:RegisterEvent("TRAIT_CONFIG_UPDATED")
end
if C_EventUtils.IsEventValid("LEARNED_SPELL_IN_SKILL_LINE") then
  updateFrame:RegisterEvent("LEARNED_SPELL_IN_SKILL_LINE")
end
if C_EventUtils.IsEventValid("ADDON_RESTRICTION_STATE_CHANGED") then
  updateFrame:RegisterEvent("ADDON_RESTRICTION_STATE_CHANGED")
end
updateFrame:RegisterEvent("PLAYER_REGEN_ENABLED")
-- the bandage spell is Forever content
if ham.rapidRegeneration then
  updateFrame:RegisterUnitEvent("UNIT_SPELLCAST_CHANNEL_START", "player")
  updateFrame:RegisterUnitEvent("UNIT_SPELLCAST_CHANNEL_STOP", "player")
  updateFrame:RegisterEvent("PLAYER_REGEN_DISABLED")
end
-- only the player's own pet, not every group member's
updateFrame:RegisterUnitEvent("UNIT_PET", "player")
updateFrame:RegisterUnitEvent("UNIT_AURA", "player")
updateFrame:SetScript("OnEvent", function(self, event, ...)
  eventHandlers[event](self, ...)
end)
