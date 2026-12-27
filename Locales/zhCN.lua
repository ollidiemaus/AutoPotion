local L = LibStub("AceLocale-3.0"):NewLocale("AutoPotion", "zhCN")
if not L then return end

-- InterfaceOptionsFrame
L["Addon Behaviour"] = "插件功能"
L["Auto Potion Settings"] = "Auto Potion 设置"
L["Cavedweller's Delight"] = "洞穴住民的挚爱"
L["Refreshing Serum"] = "复苏血清"
L["Discolored Potions"] = "透明/褪色药水"
L["Class/Racial Spells"] = "职业/种族技能"
L["Configure the behavior of the addon. IE: if you want to include class spells"] =
"您可以在此设置技能。例如：是否包含职业/种族回血技能"
L["Current Priority"] = "当前优先级"
L["Bandage Priority"] = "绷带优先级"
L["Use Rapid Regeneration (Troll racial) before bandages"] = "绷带前先使用极速再生（巨魔种族技能-无限）"
L["Food Priority"] = "食物优先级"
L["Drink Priority"] = "饮料优先级"
L["Mana Potion Priority"] = "法力药水优先级"
L["Mana Spells"] = "法力技能"
L["Include Rejuvenation Potions"] = "包含复原药水"
L["Use mana gems"] = "使用法力宝石"
L["Use your best mana gem first. The next press drinks the mana potion, since they don't share a cooldown. The macro goes back to the mana gem when combat starts or ends, and when you haven't pressed it for as long as the mana gem's cooldown."] =
"优先使用最好的法力宝石。两者不共享冷却，下次按键会改喝法力药水。战斗开始或结束、或停按达到法力宝石冷却后，宏会回到法力宝石。"
L["Show mana potion when mana gem is on cooldown"] = "法力宝石冷却时显示法力药水"
L["When your mana gem is on cooldown and a mana potion is ready (or comes off cooldown sooner), show and use the mana potion first until the mana gem is ready again. Because macros cannot be edited in combat, if the mana gem comes off cooldown mid-fight, the macro stays potion-only until combat ends."] =
"当法力宝石处于冷却中，而法力药水已就绪（或会更早冷却完毕）时，优先显示并使用法力药水，直到法力宝石再次就绪。由于战斗中无法编辑宏，若法力宝石在战斗中途冷却完毕，宏会保持只使用药水，直到战斗结束。"
L["Separate Mana Gem macro (AutoManaGem)"] = "单独的法力宝石宏（AutoManaGem）"
L["Create a separate AutoManaGem macro for your best mana gem and keep AutoManaPotion for mana potions only."] =
"为您最好的法力宝石单独创建一个 AutoManaGem 宏，并让 AutoManaPotion 只负责法力药水。"
L["Also use potions that restore health and mana (Rejuvenation potions, Cavedweller's Delight, Refreshing Serum, ...). They are sorted by the amount of mana they restore."] =
"也会使用同时恢复生命和法力的药水（复原药水、洞穴住民的挚爱、复苏血清等），按恢复法力排序。"
L["Shows the mana potion that will currently be used, based on what is in your bags."] =
"根据背包显示当前会使用的法力药水。"
L["Include Buff Food"] = "包含增益食物"
L["Include \"Well Fed\"/\"Relaxed\" buff food and drink items (with situational secondary-stat bonuses) in the food and drink priority lists."] =
"将带情境性副属性加成的“进食充分”/“悠闲”食物和饮料纳入优先级列表。"
L["Only when the buff is missing"] = "仅在缺少增益时"
-- buff kinds: the stat a buff food's buff raises, one box each below "Include Buff Food"
L["Attack Power"] = "攻击强度"
L["Spell Power"] = "法术强度"
L["Healing"] = "治疗"
L["Stamina"] = "耐力"
L["Strength"] = "力量"
L["Agility"] = "敏捷"
L["Intellect"] = "智力"
L["Spirit"] = "精神"
L["Primary Stat"] = "主属性"
L["Health Regen"] = "生命值回复"
L["Mana Regen"] = "法力值回复"
L["Hit"] = "命中"
L["Critical Strike"] = "爆击"
L["Haste"] = "急速"
L["Mastery"] = "精通"
L["Versatility"] = "全能"
L["Expertise"] = "精准"
L["Armor Penetration"] = "护甲穿透"
L["Dodge"] = "躲闪"
L["Parry"] = "招架"
L["Armor"] = "护甲"
L["Resistance"] = "抗性"
L["Fishing"] = "钓鱼"
L["Other"] = "其他"
L["Eat buff food raising this stat. Untick it to keep that buff food in your bags; food raising another ticked stat too is still eaten."] =
"使用提升此属性的增益食物。取消勾选可将该类增益食物保留在背包中；同时提升另一项已勾选属性的食物仍会被使用。"
L["Eat buff food whose buff raises no single stat: feasts, random buffs and the like. Untick it to keep that buff food in your bags."] =
"使用增益不提升单一属性的增益食物：盛宴、随机增益等。取消勾选可将该类增益食物保留在背包中。"
L["Eat buff food first while you don't have its buff (\"Well Fed\" for food, \"Relaxed\" for drinks), even before conjured food. While you have it, buff food comes last and is only eaten when nothing else is left."] =
"缺少对应增益时优先吃增益食物（食物为“进食充分”，饮料为“悠闲”），甚至先于法师造食；已有增益时排最后，仅在没有其他选择时食用。"
L["Weakest Food First"] = "最弱食物优先"
L["Eat the food that restores the least health first and keep the better food for later. Meant for leveling. Any food in your bags counts, whatever its level. Conjured food still goes first, its weakest one first."] =
"优先使用恢复生命最少的食物，更好的留到后面。适用于升级。任意等级的食物都计入。法师造食仍优先，也先吃最弱的。"
L["Weakest Drink First"] = "最弱饮料优先"
L["Drink what restores the least mana first and keep the better drinks for later. Meant for leveling. Any drink in your bags counts, whatever its level. Conjured drinks still go first, the weakest one first."] =
"优先使用恢复法力最少的饮料，更好的留到后面。适用于升级。任意等级的饮料都计入。法师造水仍优先，也先喝最弱的。"
L["Eats the best food and drinks the best drink with one press, with settings of its own."] =
"一次按键即可食用最好的食物并饮用最好的饮料，拥有独立设置。"
L["Create the AutoFoodDrink macro"] = "创建 AutoFoodDrink 宏"
L["Create an AutoFoodDrink macro that eats your best food and drinks your best drink with one press. It takes one of your general macro slots; untick it to delete the macro."] =
"创建一个 AutoFoodDrink 宏，点击即可食用最好的食物并饮用最好的饮料。它会占用一个通用宏栏位；取消勾选即可删除该宏。"
L["Go back to your first heal once its cooldown is over"] = "首个治疗技能冷却结束后，重新从它开始使用"
L["If you don't press the macro for as long as your first heal's cooldown (talents included), the macro starts over with it. Works when the first heal is a spell or a Healthstone. A later heal with a longer cooldown can still make the macro wait."] =
"停按达到首个治疗技能冷却（含天赋）后，宏会重新从它开始。首个治疗为法术或治疗石均有效。后续冷却更长的治疗仍可能让宏等待。"
L["Heartseeking Health Injector (tinker)"] = "觅心生命注射器（匠械）"
L["Include /stopcasting in the macro"] = "在宏中加入 /stopcasting（停止施法）（需重载界面）"
L["Invalid option: "] = "无效选项："
L["Items"] = "物品"
L["Soulburn Healthstone"] = "灵魂燃烧治疗石"
L["Casts Soulburn right before the macro in combat to empower your Healthstone. Costs a Soul Shard every time Soulburn is off cooldown, also on presses that use a potion or spell."] =
"战斗中会在宏生效前施放灵魂燃烧，以强化治疗石。灵魂燃烧每次冷却完毕都会消耗一枚灵魂碎片，即使当次按键使用的是药水或法术，也是如此。"
L["Low Priority Healthstones"] = "降低治疗石使用优先级"
L["Other / Racial"] = "其他 / 种族"
L["Potion of Withering Dreams"] = "凋零梦境药水"
L["Potion of Withering Vitality"] = "枯萎活力药水"
L["Prioritize health potions over a healthstone."] = "优先使用治疗药水而非治疗石。"
L["Weakest Potion First"] = "最弱治疗药水优先"
L["Use your weakest health potion first and keep the stronger ones for later. Meant for leveling. Any health potion in your bags counts, whatever its level. Healthstones still come in their usual order."] =
"优先使用最弱的治疗药水，更强的留到后面。适用于升级。任意等级的治疗药水都计入。治疗石仍按通常顺序。"
L["Weakest Mana Potion First"] = "最弱法力药水优先"
L["Use your weakest mana potion first and keep the stronger ones for later. Meant for leveling. Any mana potion in your bags counts, whatever its level. The mana gem is still your best one."] =
"优先使用最弱的法力药水，更强的留到后面。适用于升级。任意等级的法力药水都计入。法力宝石仍是你最好的选择。"
L["Include Demonic Runes"] = "包含恶魔符文"
L["Use a Demonic Rune or Dark Rune after the mana potion. It costs you health. It has a cooldown of its own, so the next press uses it."] =
"法力药水之后使用恶魔符文或黑暗符文，会消耗生命值。它有独立冷却，下次按键会使用。"
L["Reset successful!"] = "重置成功！"
L["Reset to Default"] = "重置为默认"
L["Shows the bandage that will currently be used, based on what is in your bags."] =
"根据背包显示当前会使用的绷带。"
L["Shows the food that will currently be used, based on what is in your bags."] =
"根据背包显示当前会使用的食物。"
L["Shows the drink that will currently be used, based on what is in your bags."] =
"根据背包显示当前会使用的饮料。"
L["Useful for casters."] = "对法系职业有用。"

-- InfoOptionsFrame
L["AutoPotion keeps your macros up to date, so one key always uses the best you have right now: healing spells, potions, food, drink and bandages."] =
"AutoPotion 会持续更新你的宏，只需一个按键，即可使用你当前拥有的最优选择：治疗法术、药水、食物、饮料和绷带。"
L["Version %s"] = "版本 %s"
L["How it works"] = "使用说明"
L["AutoPotion creates the macros listed below. You find them under General Macros (/macro)."] =
"AutoPotion 会创建下列宏，可在通用宏（/macro）中找到。"
L["Drag the macros you want onto your action bars and bind a key."] =
"将需要的宏拖到动作条上并绑定按键即可。"
L["That's it. The macros update themselves out of combat whenever your bags, talents or gear change. You still press the key yourself - AutoPotion never casts anything for you."] =
"就这样。当背包、天赋或装备发生变化时，宏会在战斗外自动更新。您仍需自己点击——AutoPotion 绝不会替您施放任何技能。"
L["Each macro has its own settings page in the list on the left."] =
"每个宏在左侧列表中都有独立的设置页面。"
L["Macros"] = "宏"
L["Healthstones, healing potions and class/racial self-heals."] =
"治疗石、治疗药水以及职业/种族治疗技能。"
L["The mana potion that restores the most mana."] = "恢复法力值最多的法力药水。"
L["Your best conjured mana gem."] = "您制造最好的法力宝石。"
L["The best food in your bags."] = "背包中最好的食物。"
L["The best drink in your bags."] = "背包中最好的饮料。"
L["Your strongest bandage, including battleground bandages."] =
"您最强的绷带，包括战场绷带。"
L["Commands"] = "命令"
L["Opens these settings."] = "打开此设置界面。"
L["Toggles debug messages in the chat."] = "切换聊天中的调试信息。"
L["More addons by %s"] = "%s 的其他插件"
L["Applies the right Edit Mode layout, UI scale and AddOn set for your screen resolution. Made for switching between PC, laptop and Steam Deck."] =
"根据您的屏幕分辨率应用合适的编辑模式布局、UI 缩放和插件集，专为在 PC、笔记本和 Steam Deck 之间切换而设计。"
L["An automatic journal of your adventures: level ups, dungeon runs, first boss kills, professions and your routes on the world map."] =
"自动记录您的冒险历程：升级、地下城通关、首次击杀首领、专业技能以及您在世界地图上的路线。"
L["Small quality of life features in one addon: a smaller viewport, junk selling and repairs, quests accepted and turned in for you, IDs and vendor prices in tooltips, a square minimap and dungeons on the world map."] =
"将多种小型便利功能集于一身：更小的游戏画面区域、自动出售垃圾和修理、自动接取和交付任务、提示信息中显示 ID 和商人价格、方形小地图以及世界地图上的地下城标记。"
L["Installed"] = "已安装"
L["Click and press %s to copy"] = "点击并按 %s 复制"
L["Ctrl+C"] = "Ctrl+C"

-- DO NOT TRANSLATE
L["AutoPotion"] = "AutoPotion"   -- DO NOT TRANSLATE
L["AutoBandage"] = "AutoBandage" -- DO NOT TRANSLATE
L["AutoFood"] = "AutoFood"       -- DO NOT TRANSLATE
L["AutoDrink"] = "AutoDrink"     -- DO NOT TRANSLATE
L["AutoFoodDrink"] = "AutoFoodDrink" -- DO NOT TRANSLATE
L["AutoManaPotion"] = "AutoManaPotion" -- DO NOT TRANSLATE
L["AutoManaGem"] = "AutoManaGem" -- DO NOT TRANSLATE

-- code.lua
L["Couldn't create the %s macro: your general macros are full. Delete one of them and it will be created."] =
"无法创建 %s 宏：您的通用宏已满。删除其中一个后即可创建。"

