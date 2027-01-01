# AutoPotion

An addon that keeps the player's macros pointed at the best consumable in their bags, one macro
per category (potions and heals, bandages, food, drink, food and drink together, mana potions).

## Language

### Cast sequence

**First entry**:
What a macro's sequence starts with, a spell or an item. A sequence reset always goes back to it.
_Avoid_: First spell, top of the sequence

**Sequence reset**:
The macro's sequence starting over at its first entry: when combat ends, when the player dies, or
when the reset timer runs out. Combat starting is not one.
_Avoid_: Reset (also means Reset to Default), macro reset

**Reset timer**:
The number of seconds without a press of the macro after which a sequence reset happens.
_Avoid_: Reset, cooldown reset, reset condition

**Cooldown talent**:
A talent that takes a fixed number of seconds off the cooldown of one of the addon's spells, like
Angel's Mercy for Desperate Prayer. Talents that shorten a cooldown while it runs are not ones.
_Avoid_: Talent modifier, CD reduction

### Food and drink

**Food-and-drink macro**:
AutoFoodDrink: the macro that eats the best food and drinks the best drink with one press. It has
its own copy of the food and drink settings, apart from AutoFood's and AutoDrink's, and uses a
dual-restore item that is both picks only once. It exists only while the player has it turned on.
_Avoid_: Meal macro, combined macro, AutoEat

**Buff food**:
A food or drink whose main value is the stat buff it leaves after eating, not what it restores.
Covers Retail's "Relaxed" drinks too.
_Avoid_: Stat food, Well Fed food

**Food buff**:
The aura that buff food leaves on the player, whatever its strength or source. A weaker or older
one still counts. Forever's Nutritious drinks leave it too.
_Avoid_: Well Fed (only one of its names)

**Buff kind**:
The stat a buff food's buff raises, like Attack Power, Stamina, Haste or Fishing, or Other when
the buff names none (feasts' "highest secondary stat", random buffs). Food raising several stats
has several kinds. The player ticks which kinds they want: buff food with no ticked kind is never
eaten, and stays in the bags. All kinds start ticked, and the choice covers buff drinks too.
_Avoid_: Buff type, stat category, buff food priority

**Relaxed**:
The buff that Retail's buff drinks leave. It is separate from the food buff: having one says
nothing about the other.
_Avoid_: Drink buff, Well Fed

**Nutritious food**:
Forever's buff food: it restores what plain food of its level does, and leaves the food buff after
10 seconds of eating. Its drinks work the same way.
_Avoid_: Well Fed food, stat food

**Conjured food**:
Free food a mage creates. It goes first in the food priority unless buff food is preferred.

**Dual-restore food**:
Food or drink that restores both health and mana and leaves no buff. It is on both the food and
the drink priority.
_Avoid_: Mana food, dual food

**Older food**:
On Retail, plain and dual-restore food and drink from an expansion before the current one, for
characters that are still leveling. It goes below all of the current expansion's food, the newest
expansion first. What it restores mostly follows the player's level, so its expansion stands in for
its strength. Buff food from earlier expansions is not part of it.
_Avoid_: Legacy food, old food, leveling food

**Weakest food first**:
A setting that turns the food priority around: the food restoring the least health first, for
leveling, to eat up the weak food in the bags and keep the good food. What counts is the total
over the whole eat: a flat amount, or on Retail, where the current expansion's food restores a share
of maximum health, that share. Conjured food still goes first, its weakest one first. Dual-restore
food ranks by its health among the rest. Retail's older food counts as weaker than the current
expansion's and goes before it, the oldest expansion first. Other food that can't be compared with
the rest, like Forever's Restorative Bread (a share among flat amounts), goes last. Food restoring
the same keeps its usual order, and buff food keeps its place. The ranking covers every expansion's
food the list holds.
Its twin, Weakest drink first, does the same for drinks by the mana they restore.
_Avoid_: Reverse food order, leveling mode

### Spells

**Heal spell**:
A player spell that heals the caster, which AutoPotion casts before the healthstone and the
potions. Every one is on until the player unticks it.
_Avoid_: Self heal, healing cooldown

### Potion priority

**Potion priority**:
The order in which a macro picks one potion from the bags: the strongest first. All potions share
one cooldown, so a macro holds only one of them. A potion that expires (Fleeting, Perishable) goes
before the plain one of the same strength, and a zone-locked item goes before all others where it
works.
_Avoid_: Potion list, pot order

**Weakest potion first**:
A setting that turns the potion priority around for health potions: the weakest potion in the
bags first, for leveling, when a big heal matters less than saving the good potions. Only the
strength order turns around: within one strength the usual order stays (an expiring potion before
the plain one, a plain mana potion before a rejuvenation potion), zone-locked items still go
first, and discolored potions still go last, the weakest one first among them. Its twin, Weakest mana potion first, does the same for mana potions. Healthstones and mana
gems keep their order: the best one first.
_Avoid_: Reverse order, leveling mode, lowest potion first

**Discolored potion**:
Forever's health potion that heals at once and then deals a share of that heal back over time,
as a poison or a disease. It heals more at once than the plain potion of its name, but less in
total. It is off unless the player turns it on, and then it goes after every other health potion,
the best one first.
_Avoid_: Unstable potion, poison potion, backlash potion

### Mana potions

**Mana gem**:
An item a mage conjures that restores mana at once, like Mana Ruby or Retail's Mana Gem. All mana
gems share one cooldown, apart from the mana potions' one, so AutoManaPotion uses the best one
first and the mana potion on the next press.
_Avoid_: Mana stone, gem (also means socket gems)

**Demonic rune**:
Demonic Rune or Dark Rune: an item that restores mana at a cost of health. Both share one
cooldown, apart from the mana potions' one, so AutoManaPotion can use one after the mana potion,
as the last resort. On Classic Era, TBC and Forever the mana gems share that cooldown too, so
there AutoManaPotion leaves the rune out while it uses a mana gem. It is off unless the player
turns it on, and not offered on Retail, where its flat amount is worthless.
_Avoid_: Rune (also means death knight runes), Dark Rune (only one of the two)

**Worn mana item**:
A piece of gear whose use effect restores the wearer's mana, at once or over some seconds, like
Robe of the Archmage or Warmth of Forgiveness. One that costs health, is channeled, has a random
or other main effect, or has a cooldown over 5 minutes is not one. It counts only while worn, and
AutoManaPotion uses every one the player wears along with its normal press. It is off unless the
player turns it on.
_Avoid_: Mana trinket (the robe is none), equipped item, on-use item

**Mana spell**:
A player spell with a cooldown that brings the caster's own mana back within seconds of a press,
as an amount or a short regen buff, which AutoManaPotion casts on the player before the mana gem.
Evocation is the model. One that restores the party's mana too still counts; one that only
restores others' does not. Spells without a cooldown (Life Tap, Mana Tea), stances and buffs kept
up (Aspect of the Viper, Water Shield) and restores too small to matter are not. A channel or a
downside (health, healing done, a knockback) doesn't rule one out: each is off until the player
ticks it.
_Avoid_: Mana cooldown, regen spell, heal spell

### Bandages

**Bandage**:
A bandage item: a channeled first-aid heal that leaves the Recently Bandaged debuff.
_Avoid_: Using it for spells that heal like one

**Bandage spell**:
A free, channeled self-heal that taking damage cancels, so it plays the part of a bandage and the
AutoBandage macro uses it alongside bandages. Today only Rapid Regeneration, the Forever Troll
racial.
_Avoid_: Bandage, heal spell

### Availability

**Zone-locked item**:
A consumable the game only lets the player use in one place, like Windstone on Zephras Isle or a
battleground's draughts. A macro only uses it there, and there it goes first.
_Avoid_: Zone item, area item

**Unusable item**:
A consumable the game refuses this character until the character changes: below its required
level, or short of the profession skill it needs (First Aid for a bandage). Every macro and the
preview treat it as if it weren't in the bags. Being in combat, on cooldown or mounted doesn't
make an item unusable.
_Avoid_: Locked item, restricted item, level-locked
