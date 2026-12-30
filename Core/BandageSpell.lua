local addonName, ham = ...

-- The bandage spell (Rapid Regeneration on Forever) and its cooldown, which decides whether
-- AutoBandage uses the spell or a bandage. The macro and its preview both ask ham.pickBandageOrSpell.

-- Rapid Regeneration's cooldown in seconds
ham.BANDAGE_SPELL_COOLDOWN = 180

local channeling = false       -- the player is channeling the spell
local readyAt = 0              -- GetTime() when the cooldown ends, as last read or since the last cast seen
local hidden = false           -- the last look at the cooldown found secret values
local readyInCombat = nil      -- whether the spell was ready when the current fight began

-- Retail and Forever hand out secret values in restricted states; comparing one is an error.
local function usable(value)
  return not (issecretvalue and issecretvalue(value))
end

-- Seconds until the spell is ready, 0 when it is. While the client hides the cooldown this goes by
-- the last one read or the last cast seen; without either the spell passes for ready.
local function cooldownRemaining()
  local info = C_Spell.GetSpellCooldown(ham.rapidRegeneration.getId())
  hidden = not usable(info) or (info ~= nil and not (usable(info.startTime) and usable(info.duration)))
  if not hidden then
    -- the global cooldown isn't the spell's own
    readyAt = info and info.duration > 1.5 and info.startTime + info.duration or 0
  end
  return math.max(readyAt - GetTime(), 0)
end

-- Whether the macro should cast the spell, and if not, the seconds until it should. The cooldown
-- starts with the channel, but the spell stays on the macro until the channel is over: a bandage
-- pressed before that would cut the heal off.
local function readiness()
  if channeling then return true end
  local remaining = cooldownRemaining()
  return remaining == 0, remaining
end

-- The same for the preview in combat, where the macro can't change: the state from when the fight
-- began, or after a reload in combat, from the first look.
local function readinessInCombat()
  if readyInCombat == nil then readyInCombat = readiness() end
  return readyInCombat
end

-- The spell the AutoBandage macro casts before the bandage, or nil when there's none: Rapid
-- Regeneration on Forever, while its option is ticked and the player knows it.
function ham.getBandageSpell()
  local spell = ham.rapidRegeneration
  if spell and ham.options.rapidRegenerationBandage and spell.isKnown() then return spell end
end

-- What AutoBandage uses: the bandage spell (nil when there's none, or while it's on cooldown and
-- there is a bandage), the best bandage in the bags (nil without one), and while the cooldown
-- keeps the spell out, the seconds until it's back (nil in combat).
function ham.pickBandageOrSpell()
  local bandage = nil
  for _, item in ipairs(ham.getBandages()) do
    if item.getCount() > 0 then
      bandage = item
      break
    end
  end
  local spell = ham.getBandageSpell()
  if not spell or not bandage then return spell, bandage end
  local ready, remaining
  if InCombatLockdown() then ready = readinessInCombat() else ready, remaining = readiness() end
  if ready then return spell, bandage end
  return nil, bandage, remaining
end

-- The events code.lua passes on. All but the last are registered only where the bandage spell exists.

-- The player started to channel a spell, from any button. A secret spell ID says nothing.
function ham.onChannelStart(spellId)
  if not usable(spellId) or spellId ~= ham.rapidRegeneration.getId() then return end
  channeling = true
  readyAt = GetTime() + ham.BANDAGE_SPELL_COOLDOWN
end

-- The player's channel ended or was cancelled; there is only ever one at a time.
function ham.onChannelStop()
  if not channeling then return end
  channeling = false
  if ham.getBandageSpell() then ham.requestMacroUpdate() end
end

-- A fight begins; the macros can still be written until this event is over. A fight that starts
-- during the channel finds the spell on cooldown, and the macro would be stuck on it until the
-- fight ends, so the channel counts as over.
function ham.onCombatStart()
  ham.onChannelStop()
  readyInCombat = readiness()
end

-- The game started or stopped hiding things from addons: a hidden cooldown may be readable now.
function ham.onCooldownRestrictionChanged()
  if hidden and ham.getBandageSpell() then ham.requestMacroUpdate() end
end
