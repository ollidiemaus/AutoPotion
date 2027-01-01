local L = LibStub("AceLocale-3.0"):NewLocale("AutoPotion", "enUS", true)

-- InterfaceOptionsFrame
L["Addon Behaviour"] = "Addon Behaviour"
L["Auto Potion Settings"] = "Auto Potion Settings"
L["Cavedweller's Delight"] = "Cavedweller's Delight"
L["Refreshing Serum"] = "Refreshing Serum"
L["Discolored Potions"] = "Discolored Potions"
L["Class/Racial Spells"] = "Class/Racial Spells"
L["Configure the behavior of the addon. IE: if you want to include class spells"] =
"Configure the behavior of the addon. IE: if you want to include class spells"
L["Current Priority"] = "Current Priority"
L["Bandage Priority"] = "Bandage Priority"
L["Use Rapid Regeneration (Troll racial) before bandages"] = "Use Rapid Regeneration (Troll racial) before bandages"
L["Food Priority"] = "Food Priority"
L["Drink Priority"] = "Drink Priority"
L["Mana Potion Priority"] = "Mana Potion Priority"
L["Mana Spells"] = "Mana Spells"
L["Include Rejuvenation Potions"] = "Include Rejuvenation Potions"
L["Use mana gems"] = "Use mana gems"
L["Use your best mana gem first. The next press drinks the mana potion, since they don't share a cooldown. The macro goes back to the mana gem when combat ends, and when you haven't pressed it for as long as the mana gem's cooldown."] =
"Use your best mana gem first. The next press drinks the mana potion, since they don't share a cooldown. The macro goes back to the mana gem when combat ends, and when you haven't pressed it for as long as the mana gem's cooldown."
L["Show mana potion when mana gem is on cooldown"] = "Show mana potion when mana gem is on cooldown"
L["When your mana gem is on cooldown and a mana potion is ready (or comes off cooldown sooner), show and use the mana potion first until the mana gem is ready again. Because macros cannot be edited in combat, if the mana gem comes off cooldown mid-fight, the macro stays potion-only until combat ends."] =
"When your mana gem is on cooldown and a mana potion is ready (or comes off cooldown sooner), show and use the mana potion first until the mana gem is ready again. Because macros cannot be edited in combat, if the mana gem comes off cooldown mid-fight, the macro stays potion-only until combat ends."
L["Separate Mana Gem macro (AutoManaGem)"] = "Separate Mana Gem macro (AutoManaGem)"
L["Create a separate AutoManaGem macro for your best mana gem and keep AutoManaPotion for mana potions only."] =
"Create a separate AutoManaGem macro for your best mana gem and keep AutoManaPotion for mana potions only."
L["Also use potions that restore health and mana (Rejuvenation potions, Cavedweller's Delight, Refreshing Serum, ...). They are sorted by the amount of mana they restore."] =
"Also use potions that restore health and mana (Rejuvenation potions, Cavedweller's Delight, Refreshing Serum, ...). They are sorted by the amount of mana they restore."
L["Shows the mana potion that will currently be used, based on what is in your bags."] =
"Shows the mana potion that will currently be used, based on what is in your bags."
L["Include Buff Food"] = "Include Buff Food"
L["Include \"Well Fed\"/\"Relaxed\" buff food and drink items (with situational secondary-stat bonuses) in the food and drink priority lists."] =
"Include \"Well Fed\"/\"Relaxed\" buff food and drink items (with situational secondary-stat bonuses) in the food and drink priority lists."
L["Only when the buff is missing"] = "Only when the buff is missing"
-- buff kinds: the stat a buff food's buff raises, one box each below "Include Buff Food"
L["Attack Power"] = "Attack Power"
L["Spell Power"] = "Spell Power"
L["Healing"] = "Healing"
L["Stamina"] = "Stamina"
L["Strength"] = "Strength"
L["Agility"] = "Agility"
L["Intellect"] = "Intellect"
L["Spirit"] = "Spirit"
L["Primary Stat"] = "Primary Stat"
L["Health Regen"] = "Health Regen"
L["Mana Regen"] = "Mana Regen"
L["Hit"] = "Hit"
L["Critical Strike"] = "Critical Strike"
L["Haste"] = "Haste"
L["Mastery"] = "Mastery"
L["Versatility"] = "Versatility"
L["Expertise"] = "Expertise"
L["Armor Penetration"] = "Armor Penetration"
L["Dodge"] = "Dodge"
L["Parry"] = "Parry"
L["Armor"] = "Armor"
L["Resistance"] = "Resistance"
L["Fishing"] = "Fishing"
L["Other"] = "Other"
L["Eat buff food raising this stat. Untick it to keep that buff food in your bags; food raising another ticked stat too is still eaten."] =
"Eat buff food raising this stat. Untick it to keep that buff food in your bags; food raising another ticked stat too is still eaten."
L["Eat buff food whose buff raises no single stat: feasts, random buffs and the like. Untick it to keep that buff food in your bags."] =
"Eat buff food whose buff raises no single stat: feasts, random buffs and the like. Untick it to keep that buff food in your bags."
L["Eat buff food first while you don't have its buff (\"Well Fed\" for food, \"Relaxed\" for drinks), even before conjured food. While you have it, buff food comes last and is only eaten when nothing else is left."] =
"Eat buff food first while you don't have its buff (\"Well Fed\" for food, \"Relaxed\" for drinks), even before conjured food. While you have it, buff food comes last and is only eaten when nothing else is left."
L["Weakest Food First"] = "Weakest Food First"
L["Eat the food that restores the least health first and keep the better food for later. Meant for leveling. Any food in your bags counts, whatever its level. Conjured food still goes first, its weakest one first."] =
"Eat the food that restores the least health first and keep the better food for later. Meant for leveling. Any food in your bags counts, whatever its level. Conjured food still goes first, its weakest one first."
L["Weakest Drink First"] = "Weakest Drink First"
L["Drink what restores the least mana first and keep the better drinks for later. Meant for leveling. Any drink in your bags counts, whatever its level. Conjured drinks still go first, the weakest one first."] =
"Drink what restores the least mana first and keep the better drinks for later. Meant for leveling. Any drink in your bags counts, whatever its level. Conjured drinks still go first, the weakest one first."
L["Eats the best food and drinks the best drink with one press, with settings of its own."] =
"Eats the best food and drinks the best drink with one press, with settings of its own."
L["Create the AutoFoodDrink macro"] = "Create the AutoFoodDrink macro"
L["Create an AutoFoodDrink macro that eats your best food and drinks your best drink with one press. It takes one of your general macro slots; untick it to delete the macro."] =
"Create an AutoFoodDrink macro that eats your best food and drinks your best drink with one press. It takes one of your general macro slots; untick it to delete the macro."
L["Go back to your first heal once its cooldown is over"] = "Go back to your first heal once its cooldown is over"
L["If you don't press the macro for as long as your first heal's cooldown (talents included), the macro starts over with it. Works when the first heal is a spell or a Healthstone. A later heal with a longer cooldown can still make the macro wait."] =
"If you don't press the macro for as long as your first heal's cooldown (talents included), the macro starts over with it. Works when the first heal is a spell or a Healthstone. A later heal with a longer cooldown can still make the macro wait."
L["Heartseeking Health Injector (tinker)"] = "Heartseeking Health Injector (tinker)"
L["Include /stopcasting in the macro"] = "Include /stopcasting in the macro"
L["Invalid option: "] = "Invalid option: "
L["Items"] = "Items"
L["Soulburn Healthstone"] = "Soulburn Healthstone"
L["Casts Soulburn right before the macro in combat to empower your Healthstone. Costs a Soul Shard every time Soulburn is off cooldown, also on presses that use a potion or spell."] =
"Casts Soulburn right before the macro in combat to empower your Healthstone. Costs a Soul Shard every time Soulburn is off cooldown, also on presses that use a potion or spell."
L["Low Priority Healthstones"] = "Low Priority Healthstones"
L["Other / Racial"] = "Other / Racial"
L["Potion of Withering Dreams"] = "Potion of Withering Dreams"
L["Potion of Withering Vitality"] = "Potion of Withering Vitality"
L["Prioritize health potions over a healthstone."] = "Prioritize health potions over a healthstone."
L["Weakest Potion First"] = "Weakest Potion First"
L["Use your weakest health potion first and keep the stronger ones for later. Meant for leveling. Any health potion in your bags counts, whatever its level. Healthstones still come in their usual order."] =
"Use your weakest health potion first and keep the stronger ones for later. Meant for leveling. Any health potion in your bags counts, whatever its level. Healthstones still come in their usual order."
L["Weakest Mana Potion First"] = "Weakest Mana Potion First"
L["Use your weakest mana potion first and keep the stronger ones for later. Meant for leveling. Any mana potion in your bags counts, whatever its level. The mana gem is still your best one."] =
"Use your weakest mana potion first and keep the stronger ones for later. Meant for leveling. Any mana potion in your bags counts, whatever its level. The mana gem is still your best one."
L["Include Demonic Runes"] = "Include Demonic Runes"
L["Use a Demonic Rune or Dark Rune after the mana potion. It costs you health. It has a cooldown of its own, so the next press uses it."] =
"Use a Demonic Rune or Dark Rune after the mana potion. It costs you health. It has a cooldown of its own, so the next press uses it."
-- Classic Era, TBC and Forever
L["Use a Demonic Rune or Dark Rune after the mana potion. It costs you health. It shares its cooldown with the mana gems, so it is left out while the macro uses a mana gem."] =
"Use a Demonic Rune or Dark Rune after the mana potion. It costs you health. It shares its cooldown with the mana gems, so it is left out while the macro uses a mana gem."
L["Use worn mana items"] = "Use worn mana items"
L["Also use the gear you wear that restores mana, like Robe of the Archmage or Warmth of Forgiveness. Every press uses each one that is ready, together with the mana gem or potion."] =
"Also use the gear you wear that restores mana, like Robe of the Archmage or Warmth of Forgiveness. Every press uses each one that is ready, together with the mana gem or potion."
L["Reset successful!"] = "Reset successful!"
L["Reset to Default"] = "Reset to Default"
L["Shows the bandage that will currently be used, based on what is in your bags."] =
"Shows the bandage that will currently be used, based on what is in your bags."
L["Shows the food that will currently be used, based on what is in your bags."] =
"Shows the food that will currently be used, based on what is in your bags."
L["Shows the drink that will currently be used, based on what is in your bags."] =
"Shows the drink that will currently be used, based on what is in your bags."
L["Useful for casters."] = "Useful for casters."

-- InfoOptionsFrame
L["AutoPotion keeps your macros up to date, so one key always uses the best you have right now: healing spells, potions, food, drink and bandages."] =
"AutoPotion keeps your macros up to date, so one key always uses the best you have right now: healing spells, potions, food, drink and bandages."
L["Version %s"] = "Version %s"
L["How it works"] = "How it works"
L["AutoPotion creates the macros listed below. You find them under General Macros (/macro)."] =
"AutoPotion creates the macros listed below. You find them under General Macros (/macro)."
L["Drag the macros you want onto your action bars and bind a key."] =
"Drag the macros you want onto your action bars and bind a key."
L["That's it. The macros update themselves out of combat whenever your bags, talents or gear change. You still press the key yourself - AutoPotion never casts anything for you."] =
"That's it. The macros update themselves out of combat whenever your bags, talents or gear change. You still press the key yourself - AutoPotion never casts anything for you."
L["Each macro has its own settings page in the list on the left."] =
"Each macro has its own settings page in the list on the left."
L["Macros"] = "Macros"
L["Healthstones, healing potions and class/racial self-heals."] =
"Healthstones, healing potions and class/racial self-heals."
L["The mana potion that restores the most mana."] = "The mana potion that restores the most mana."
L["Your best conjured mana gem."] = "Your best conjured mana gem."
L["The best food in your bags."] = "The best food in your bags."
L["The best drink in your bags."] = "The best drink in your bags."
L["Your strongest bandage, including battleground bandages."] =
"Your strongest bandage, including battleground bandages."
L["Commands"] = "Commands"
L["Opens these settings."] = "Opens these settings."
L["Toggles debug messages in the chat."] = "Toggles debug messages in the chat."
L["More addons by %s"] = "More addons by %s"
L["Applies the right Edit Mode layout, UI scale and AddOn set for your screen resolution. Made for switching between PC, laptop and Steam Deck."] =
"Applies the right Edit Mode layout, UI scale and AddOn set for your screen resolution. Made for switching between PC, laptop and Steam Deck."
L["An automatic journal of your adventures: level ups, dungeon runs, first boss kills, professions and your routes on the world map."] =
"An automatic journal of your adventures: level ups, dungeon runs, first boss kills, professions and your routes on the world map."
L["Small quality of life features in one addon: a smaller viewport, junk selling and repairs, quests accepted and turned in for you, IDs and vendor prices in tooltips, a square minimap and dungeons on the world map."] =
"Small quality of life features in one addon: a smaller viewport, junk selling and repairs, quests accepted and turned in for you, IDs and vendor prices in tooltips, a square minimap and dungeons on the world map."
L["Installed"] = "Installed"
L["Click and press %s to copy"] = "Click and press %s to copy"
L["Ctrl+C"] = "Ctrl+C"

-- DO NOT TRANSLATE
L["AutoPotion"] = "AutoPotion"   -- DO NOT TRANSLATE
L["AutoBandage"] = "AutoBandage" -- DO NOT TRANSLATE
L["AutoFood"] = "AutoFood"       -- DO NOT TRANSLATE
L["AutoDrink"] = "AutoDrink"     -- DO NOT TRANSLATE
L["AutoFoodDrink"] = "AutoFoodDrink" -- DO NOT TRANSLATE
L["AutoManaPotion"] = "AutoManaPotion" -- DO NOT TRANSLATE
L["AutoManaGem"] = "AutoManaGem" -- DO NOT TRANSLATE

-- InfoOptionsFrame.lua, /ap in combat
L["The settings can't be opened in combat. Try again after the fight."] =
"The settings can't be opened in combat. Try again after the fight."

-- code.lua
L["MegaMacro has no global macro named %s. Create it there, then reload your game."] =
"MegaMacro has no global macro named %s. Create it there, then reload your game."
L["Couldn't create the %s macro: your general macros are full. Delete one of them and it will be created."] =
"Couldn't create the %s macro: your general macros are full. Delete one of them and it will be created."
