local addonName, ham = ...

-- Retail - Mage-conjured (restores both health and mana)
ham.conjuredManaBun = ham.Item.new(113509, "Conjured Mana Bun", { conjured = true, hpPct = 100, mpPct = 100 })

-- Retail - Mage-conjured food (health only; the mana-restoring counterpart, Conjured Tea,
-- is declared in Core/Drink.lua). Reskins of the same conjured mechanic.
ham.conjuredSouffle = ham.Item.new(265096, "Conjured Souffle", { conjured = true, hpPct = 100 })
ham.conjuredCinnamonRoll2 = ham.Item.new(265097, "Conjured Cinnamon Roll", { conjured = true, hpPct = 100 })
ham.conjuredCroissant2 = ham.Item.new(265098, "Conjured Croissant", { conjured = true, hpPct = 100 })

-- Retail - communal feast: Well Fed with a secondary stat, restores both health and mana.
-- "Hearty" is the same recipe at a higher crafting quality (Hearty Well Fed also persists through death).
ham.heartyFeastOfKnowledge = ham.Item.new(275269, "Hearty Feast of Knowledge", { buffFood = true, buff = { other = true } })
ham.feastOfKnowledge = ham.Item.new(275266, "Feast of Knowledge", { buffFood = true, buff = { other = true } })

-- Retail - personal Well Fed food: flat primary stat, restores health only.
ham.heartyRoyalRoast = ham.Item.new(242747, "Hearty Royal Roast", { buffFood = true, buff = { primary = true }, hpPct = 140, mpPct = 140 })
ham.royalRoast = ham.Item.new(242275, "Royal Roast", { buffFood = true, buff = { primary = true }, hpPct = 140, mpPct = 140 })

-- Retail - other current-tier "Well Fed" food (communal feast or personal, either primary or
-- secondary stat). Wowhead's Food & Drinks category lists dozens of cosmetic name/icon reskins
-- of the same few mechanics at the current level cap; these are the confirmed Well Fed ones,
-- included individually since a given player only ever owns one specific reskin.
-- (Spirit Sprouts (280422) was checked and excluded: it restores spirit while dead, not
-- health/mana, so it's a different mechanic entirely and out of scope for this macro.)
ham.beledarsBounty = ham.Item.new(222728, "Beledar's Bounty", { buffFood = true, buff = { other = true }, scaled = true })
ham.heartyAuthenticUndermineClamChowder = ham.Item.new(235853, "Hearty Authentic Undermine Clam Chowder", { buffFood = true, buff = { other = true }, scaled = true })
ham.pocketPizza = ham.Item.new(233062, "Pocket Pizza", { buffFood = true, buff = { other = true }, scaled = true })
ham.incontinentalTakeout = ham.Item.new(233118, "Incontinental Takeout", { buffFood = true, buff = { other = true }, scaled = true })
ham.amaniCornucopia = ham.Item.new(275264, "Amani Cornucopia", { buffFood = true, buff = { other = true } })
ham.arcanoCutlets = ham.Item.new(242287, "Arcano Cutlets", { buffFood = true, buff = { crit = true }, hpPct = 140 })
ham.bakedLuckyLoa = ham.Item.new(242279, "Baked Lucky Loa", { buffFood = true, buff = { primary = true }, hpPct = 140 })
ham.bloodthistleWrappedCutlets = ham.Item.new(242296, "Bloodthistle-Wrapped Cutlets", { buffFood = true, buff = { haste = true, mastery = true }, hpPct = 120 })
ham.bloomSkewers = ham.Item.new(242302, "Bloom Skewers", { buffFood = true, buff = { primary = true }, hpPct = 100 })
ham.bloomingFeast = ham.Item.new(242273, "Blooming Feast", { buffFood = true, buff = { other = true } })
ham.braisedBloodHunter = ham.Item.new(242276, "Braised Blood Hunter", { buffFood = true, buff = { vers = true }, hpPct = 140 })
ham.butteredRootCrab = ham.Item.new(242280, "Buttered Root Crab", { buffFood = true, buff = { vers = true }, hpPct = 140 })
ham.championsBento = ham.Item.new(242274, "Champion's Bento", { buffFood = true, buff = { other = true }, hpPct = 140, mpPct = 140 })
ham.crimsonCalamari = ham.Item.new(242277, "Crimson Calamari", { buffFood = true, buff = { haste = true }, hpPct = 140 })
ham.eversongPudding = ham.Item.new(242292, "Eversong Pudding", { buffFood = true, buff = { crit = true, mastery = true }, hpPct = 120 })
ham.farstriderRations = ham.Item.new(242309, "Farstrider Rations", { buffFood = true, buff = { haste = true, mastery = true }, hpPct = 100 })
ham.felKissedFilet = ham.Item.new(242286, "Fel-Kissed Filet", { buffFood = true, buff = { haste = true }, hpPct = 140 })
ham.felberryFigs = ham.Item.new(242294, "Felberry Figs", { buffFood = true, buff = { vers = true }, hpPct = 140 })
ham.floraFrenzy = ham.Item.new(255848, "Flora Frenzy", { buffFood = true, buff = { other = true }, hpPct = 140, mpPct = 140 })
ham.foragersMedley = ham.Item.new(242306, "Forager's Medley", { buffFood = true, buff = { crit = true, mastery = true }, hpPct = 100 })
ham.friedBloomtail = ham.Item.new(242291, "Fried Bloomtail", { buffFood = true, buff = { mastery = true, vers = true }, hpPct = 120 })
ham.glitterSkewers = ham.Item.new(242281, "Glitter Skewers", { buffFood = true, buff = { mastery = true }, hpPct = 140 })
ham.harandarCelebration = ham.Item.new(255846, "Harandar Celebration", { buffFood = true, buff = { other = true } })
ham.hearthflameSupper = ham.Item.new(242295, "Hearthflame Supper", { buffFood = true, buff = { crit = true, haste = true }, hpPct = 120 })
ham.heartyAmaniCornucopia = ham.Item.new(275267, "Hearty Amani Cornucopia", { buffFood = true, buff = { other = true } })
ham.heartyArcanoCutlets = ham.Item.new(242759, "Hearty Arcano Cutlets", { buffFood = true, buff = { crit = true }, hpPct = 140 })
ham.heartyBloodthistleWrappedCutlets = ham.Item.new(242768, "Hearty Bloodthistle-Wrapped Cutlets", { buffFood = true, buff = { haste = true, mastery = true }, hpPct = 120 })
ham.heartyBloomSkewers = ham.Item.new(242769, "Hearty Bloom Skewers", { buffFood = true, buff = { primary = true }, hpPct = 100 })
ham.heartyBloomingFeast = ham.Item.new(242745, "Hearty Blooming Feast", { buffFood = true, buff = { other = true } })
ham.heartyBraisedBloodHunter = ham.Item.new(242748, "Hearty Braised Blood Hunter", { buffFood = true, buff = { vers = true }, hpPct = 140 })
ham.heartyButteredRootCrab = ham.Item.new(242752, "Hearty Buttered Root Crab", { buffFood = true, buff = { vers = true }, hpPct = 140 })
ham.heartyChampionsBento = ham.Item.new(242746, "Hearty Champion's Bento", { buffFood = true, buff = { other = true }, hpPct = 140, mpPct = 140 })
ham.heartyCrimsonCalamari = ham.Item.new(242749, "Hearty Crimson Calamari", { buffFood = true, buff = { haste = true }, hpPct = 140 })
ham.heartyEversongPudding = ham.Item.new(242764, "Hearty Eversong Pudding", { buffFood = true, buff = { crit = true, mastery = true }, hpPct = 120 })
ham.heartyFarstriderRations = ham.Item.new(242776, "Hearty Farstrider Rations", { buffFood = true, buff = { haste = true, mastery = true }, hpPct = 100 })
ham.heartyFelKissedFilet = ham.Item.new(242758, "Hearty Fel-Kissed Filet", { buffFood = true, buff = { haste = true }, hpPct = 140 })
ham.heartyFelberryFigs = ham.Item.new(242766, "Hearty Felberry Figs", { buffFood = true, buff = { vers = true }, hpPct = 140 })
ham.heartyFloraFrenzy = ham.Item.new(267000, "Hearty Flora Frenzy", { buffFood = true, buff = { other = true }, hpPct = 140, mpPct = 140 })
ham.heartyFloraFrenzy2 = ham.Item.new(268680, "Hearty Flora Frenzy", { buffFood = true, buff = { other = true }, hpPct = 140, mpPct = 140 })
ham.heartyForagersMedley = ham.Item.new(242773, "Hearty Forager's Medley", { buffFood = true, buff = { crit = true, mastery = true }, hpPct = 100 })
ham.heartyFriedBloomtail = ham.Item.new(242763, "Hearty Fried Bloomtail", { buffFood = true, buff = { mastery = true, vers = true }, hpPct = 120 })
ham.heartyGlitterSkewers = ham.Item.new(242753, "Hearty Glitter Skewers", { buffFood = true, buff = { mastery = true }, hpPct = 140 })
ham.heartyHarandarCelebration = ham.Item.new(266996, "Hearty Harandar Celebration", { buffFood = true, buff = { other = true } })
ham.heartyHearthflameSupper = ham.Item.new(242767, "Hearty Hearthflame Supper", { buffFood = true, buff = { crit = true, haste = true }, hpPct = 120 })
ham.heartyImpossiblyRoyalRoast = ham.Item.new(268679, "Hearty Impossibly Royal Roast", { buffFood = true, buff = { primary = true }, hpPct = 140, mpPct = 140 })
ham.heartyLoasGathering = ham.Item.new(275268, "Hearty Loa's Gathering", { buffFood = true, buff = { other = true } })
ham.heartyManaInfusedStew = ham.Item.new(242770, "Hearty Mana-Infused Stew", { buffFood = true, buff = { primary = true }, hpPct = 120, mpPct = 120 })
ham.heartyNullAndVoidPlate = ham.Item.new(242754, "Hearty Null and Void Plate", { buffFood = true, buff = { haste = true }, hpPct = 140 })
ham.heartyPortableSnack = ham.Item.new(242775, "Hearty Portable Snack", { buffFood = true, buff = { crit = true, haste = true }, hpPct = 100 })
ham.heartyPufferPlate = ham.Item.new(275262, "Hearty Puffer Plate", { buffFood = true, buff = { other = true }, hpPct = 140, mpPct = 140 })
ham.heartyQueldoreiMedley = ham.Item.new(242744, "Hearty Quel'dorei Medley", { buffFood = true, buff = { other = true } })
ham.heartyQueldoreiMedley2 = ham.Item.new(266986, "Hearty Quel'dorei Medley", { buffFood = true, buff = { other = true } })
ham.heartyQuickSandwich = ham.Item.new(242774, "Hearty Quick Sandwich", { buffFood = true, buff = { haste = true, vers = true }, hpPct = 100 })
ham.heartyRootlandSurprise = ham.Item.new(242751, "Hearty Rootland Surprise", { buffFood = true, buff = { primary = true }, hpPct = 140 })
ham.heartySilvermoonParade = ham.Item.new(266985, "Hearty Silvermoon Parade", { buffFood = true, buff = { other = true } })
ham.heartySilvermoonStandard = ham.Item.new(242772, "Hearty Silvermoon Standard", { buffFood = true, buff = { mastery = true, vers = true }, hpPct = 100 })
ham.heartySpellfireFilet = ham.Item.new(242761, "Hearty Spellfire Filet", { buffFood = true, buff = { primary = true }, hpPct = 140, mpPct = 140 })
ham.heartySpicedBiscuits = ham.Item.new(242771, "Hearty Spiced Biscuits", { buffFood = true, buff = { crit = true, vers = true }, hpPct = 100 })
ham.heartySunSearedLumifin = ham.Item.new(242755, "Hearty Sun-Seared Lumifin", { buffFood = true, buff = { crit = true }, hpPct = 140 })
ham.heartySunwellDelight = ham.Item.new(242765, "Hearty Sunwell Delight", { buffFood = true, buff = { haste = true, vers = true }, hpPct = 120 })
ham.heartySweetAndSourSkewers = ham.Item.new(275263, "Hearty Sweet-And-Sour Skewers", { buffFood = true, buff = { other = true }, hpPct = 140, mpPct = 140 })
ham.heartyTastySmokedTetra = ham.Item.new(242750, "Hearty Tasty Smoked Tetra", { buffFood = true, buff = { crit = true }, hpPct = 140 })
ham.heartyTwilightAnglersMedley = ham.Item.new(242760, "Hearty Twilight Angler's Medley", { buffFood = true, buff = { primary = true }, hpPct = 140, mpPct = 140 })
ham.heartyVenomSpicedCutlets = ham.Item.new(275259, "Hearty Venom-Spiced Cutlets", { buffFood = true, buff = { other = true }, hpPct = 140, mpPct = 140 })
ham.heartyVoidKissedFishRolls = ham.Item.new(242756, "Hearty Void-Kissed Fish Rolls", { buffFood = true, buff = { vers = true }, hpPct = 140 })
ham.heartyWarpedWiseWings = ham.Item.new(242757, "Hearty Warped Wise Wings", { buffFood = true, buff = { mastery = true }, hpPct = 140 })
ham.heartyWiseTails = ham.Item.new(242762, "Hearty Wise Tails", { buffFood = true, buff = { crit = true, vers = true }, hpPct = 120 })
ham.impossiblyRoyalRoast = ham.Item.new(255847, "Impossibly Royal Roast", { buffFood = true, buff = { primary = true }, hpPct = 140, mpPct = 140 })
ham.loasGathering = ham.Item.new(275265, "Loa's Gathering", { buffFood = true, buff = { other = true } })
ham.manaInfusedStew = ham.Item.new(242303, "Mana-Infused Stew", { buffFood = true, buff = { primary = true }, hpPct = 120, mpPct = 120 })
ham.nullAndVoidPlate = ham.Item.new(242282, "Null and Void Plate", { buffFood = true, buff = { haste = true }, hpPct = 140 })
ham.portableSnack = ham.Item.new(242308, "Portable Snack", { buffFood = true, buff = { crit = true, haste = true }, hpPct = 100 })
ham.pufferPlate = ham.Item.new(275260, "Puffer Plate", { buffFood = true, buff = { other = true }, hpPct = 140, mpPct = 140 })
ham.queldoreiMedley = ham.Item.new(242272, "Quel'dorei Medley", { buffFood = true, buff = { other = true } })
ham.quickSandwich = ham.Item.new(242307, "Quick Sandwich", { buffFood = true, buff = { haste = true, vers = true }, hpPct = 100 })
ham.silvermoonParade = ham.Item.new(255845, "Silvermoon Parade", { buffFood = true, buff = { other = true } })
ham.silvermoonStandard = ham.Item.new(242305, "Silvermoon Standard", { buffFood = true, buff = { mastery = true, vers = true }, hpPct = 100 })
ham.spellfireFilet = ham.Item.new(242289, "Spellfire Filet", { buffFood = true, buff = { primary = true }, hpPct = 140, mpPct = 140 })
ham.spicedBiscuits = ham.Item.new(242304, "Spiced Biscuits", { buffFood = true, buff = { crit = true, vers = true }, hpPct = 100 })
ham.sunSearedLumifin = ham.Item.new(242283, "Sun-Seared Lumifin", { buffFood = true, buff = { crit = true }, hpPct = 140 })
ham.sunwellDelight = ham.Item.new(242293, "Sunwell Delight", { buffFood = true, buff = { haste = true, vers = true }, hpPct = 120 })
ham.sweetAndSourSkewers = ham.Item.new(275261, "Sweet-And-Sour Skewers", { buffFood = true, buff = { other = true }, hpPct = 140, mpPct = 140 })
ham.tastySmokedTetra = ham.Item.new(242278, "Tasty Smoked Tetra", { buffFood = true, buff = { crit = true }, hpPct = 140 })
ham.twilightAnglersMedley = ham.Item.new(242288, "Twilight Angler's Medley", { buffFood = true, buff = { primary = true }, hpPct = 140, mpPct = 140 })
ham.venomSpicedCutlets = ham.Item.new(275258, "Venom-Spiced Cutlets", { buffFood = true, buff = { other = true }, hpPct = 140, mpPct = 140 })
ham.voidKissedFishRolls = ham.Item.new(242284, "Void-Kissed Fish Rolls", { buffFood = true, buff = { vers = true }, hpPct = 140 })
ham.warpedWiseWings = ham.Item.new(242285, "Warped Wise Wings", { buffFood = true, buff = { mastery = true }, hpPct = 140 })
ham.wiseTails = ham.Item.new(242290, "Wise Tails", { buffFood = true, buff = { crit = true, vers = true }, hpPct = 120 })

-- Retail - plain vendor food (no stats). Same reskin situation as above: dozens of cosmetic
-- flavor/zone variants of the same restore-only mechanic, included individually for coverage.
ham.bloodKnightBurger = ham.Item.new(264992, "Blood Knight Burger", { hpPct = 80 })
ham.akilstew = ham.Item.new(260276, "Akil'stew", { hpPct = 120 })
ham.alndustInfusedFeast = ham.Item.new(260288, "Alndust-Infused Feast", { hpPct = 120 })
ham.asteroidSoup = ham.Item.new(260292, "Asteroid Soup", { hpPct = 100 })
ham.astralApplePie = ham.Item.new(260298, "Astral Apple Pie", { hpPct = 100, mpPct = 100 })
ham.bogLegs = ham.Item.new(260270, "Bog Legs", { hpPct = 100 })
ham.coiledCurry = ham.Item.new(280182, "Coiled Curry", { hpPct = 120 })
ham.coreRations = ham.Item.new(276121, "Core Rations", { hpPct = 100 })
ham.delicateDartLegs = ham.Item.new(264993, "Delicate Dart Legs", { hpPct = 80 })
ham.fairbreezeFeast = ham.Item.new(260262, "Fairbreeze Feast", { hpPct = 120 })
ham.ghostlandsPepper = ham.Item.new(260257, "Ghostlands Pepper", { hpPct = 100 })
ham.goldenboughPreserves = ham.Item.new(264995, "Goldenbough Preserves", { hpPct = 80 })
ham.goldenmistGouda = ham.Item.new(264973, "Goldenmist Gouda", { hpPct = 80 })
ham.harrierHotcakes = ham.Item.new(280183, "Harrier Hotcakes", { hpPct = 120 })
ham.jerkBoarJerky = ham.Item.new(260269, "Jerk Boar Jerky", { hpPct = 100 })
ham.kalethasSunsalad = ham.Item.new(260254, "Kale'thas Sunsalad", { hpPct = 80 })
ham.lightbloominOnion = ham.Item.new(260279, "Lightbloomin' Onion", { hpPct = 80 })
ham.luxuriousOmelette = ham.Item.new(260256, "Luxurious Omelette", { hpPct = 100 })
ham.machosMagnificentFishTacos = ham.Item.new(238896, "Macho's Magnificent \"Fish\" Tacos", { scaled = true })
ham.managiRoll = ham.Item.new(260255, "Managi Roll", { hpPct = 80 })
ham.mukleechCurry = ham.Item.new(260275, "Mukleech Curry", { hpPct = 120 })
ham.murderRoe = ham.Item.new(264991, "Murder Roe", { hpPct = 100 })
ham.outpostStew = ham.Item.new(276120, "Outpost Stew", { hpPct = 120 })
ham.pangoAndMash = ham.Item.new(260268, "Pango and Mash", { hpPct = 80 })
ham.pickledBloomShoots = ham.Item.new(264994, "Pickled Bloom Shoots", { hpPct = 80 })
ham.potatoadSalad = ham.Item.new(260278, "Potatoad Salad", { hpPct = 80 })
ham.quarriersHandPie = ham.Item.new(288316, "Quarrier's Hand Pie", { hpPct = 120 })
ham.queldanasRations = ham.Item.new(260264, "Quel'Danas Rations", { hpPct = 120 })
ham.quelthalasCheese = ham.Item.new(260290, "Quel'Thalas Cheese", { hpPct = 80 })
ham.reheatedStoneSoup = ham.Item.new(288314, "Reheated Stone Soup", { hpPct = 120 })
ham.rendoreiRations = ham.Item.new(260289, "Ren'dorei Rations", { hpPct = 80 })
ham.roastedAbyssalEel = ham.Item.new(260299, "Roasted Abyssal Eel", { hpPct = 100, mpPct = 100 })
ham.sauteedFungalTubers = ham.Item.new(260280, "Sauteed Fungal Tubers", { hpPct = 100 })
ham.screeRolls = ham.Item.new(288315, "Scree Rolls", { hpPct = 120 })
ham.sedgeCrawlerGumbo = ham.Item.new(260277, "Sedge Crawler Gumbo", { hpPct = 120 })
ham.shroomsAndNectar = ham.Item.new(260286, "Shrooms and Nectar", { hpPct = 120 })
ham.silvermoonSoireeSpread = ham.Item.new(260263, "Silvermoon Soiree Spread", { hpPct = 120 })
ham.stargazerPudding = ham.Item.new(260291, "Stargazer Pudding", { hpPct = 100 })
ham.steamedHexxalorLobster = ham.Item.new(260267, "Steamed Hexx'alor Lobster", { hpPct = 80 })
ham.stirFriedSaptorSirloin = ham.Item.new(260281, "Stir-Fried Saptor Sirloin", { hpPct = 100 })
ham.sunBastedCeviche = ham.Item.new(246383, "Sun-Basted Ceviche", { hpPct = 100 })
ham.sweetsawSurprise = ham.Item.new(280184, "Sweetsaw Surprise", { hpPct = 120 })
ham.tastyMeat = ham.Item.new(265674, "Tasty Meat", { hpPct = 100 })
ham.voidfarersRespite = ham.Item.new(260297, "Voidfarer's Respite", { hpPct = 100, mpPct = 100 })
ham.worldRootsBanquet = ham.Item.new(260287, "World Roots Banquet", { hpPct = 120 })

-- Classic - vendor/cooked food (no stats)
ham.toughJerky = ham.Item.new(117, "Tough Jerky", { hp = 61.2, forever = { hp = 75.6 }, retail = { scaled = true } })
ham.haunchOfMeat = ham.Item.new(2287, "Haunch of Meat", { hp = 243.6, forever = { hp = 306.6 }, retail = { scaled = true } })
ham.muttonChop = ham.Item.new(3770, "Mutton Chop", { hp = 552, forever = { hp = 691.2 }, retail = { scaled = true } })
ham.wildHogShank = ham.Item.new(3771, "Wild Hog Shank", { hp = 874.8, mists = { scaled = true }, forever = { hp = 1096.2 }, retail = { hpPct = 80 } })
ham.curedHamSteak = ham.Item.new(4599, "Cured Ham Steak", { hp = 1392, forever = { hp = 1740 }, retail = { scaled = true } })
ham.roastedQuail = ham.Item.new(8952, "Roasted Quail", { hp = 2148, forever = { hp = 2688 }, retail = { hpPct = 100 } })
ham.roastedQuailForever = ham.Item.new(287963, "Roasted Quail", { hp = 2688 }) -- Forever only, level 1 version

-- Classic - stat ("Well Fed") food, highly situational, opt-in via the includeBuffFood option
ham.grilledSquid = ham.Item.new(13928, "Grilled Squid", { buffFood = true, buff = { agi = true }, hp = 874.8, forever = { buff = { crit = true }, hp = 2688 } }) -- Agility
ham.grilledSquidForever = ham.Item.new(287974, "Grilled Squid", { buffFood = true, buff = { crit = true }, hp = 2688 }) -- Forever only, level 1 version
ham.nightfinSoup = ham.Item.new(13931, "Nightfin Soup", { buffFood = true, buff = { mpRegen = true }, hp = 874.8, forever = { buff = { sp = true }, hp = 1740 } }) -- Mana regen
ham.runnTumTuberSurprise = ham.Item.new(18254, "Runn Tum Tuber Surprise", { buffFood = true, buff = { int = true }, hp = 1933.2, forever = { hp = 1740 } }) -- Intellect
ham.smokedDesertDumplings = ham.Item.new(20452, "Smoked Desert Dumplings", { buffFood = true, buff = { str = true }, hp = 2148, forever = { hp = 2688 } }) -- Strength
ham.dirgesKickinChimaerokChops = ham.Item.new(21023, "Dirge's Kickin' Chimaerok Chops", { buffFood = true, buff = { sta = true }, hp = 4320, classic = { hp = 2550 }, forever = { hp = 3186 } }) -- Stamina

-- Classic - conjured (Mage), prioritized first: free and doesn't consume bag/gold
ham.conjuredMuffin = ham.Item.new(5349, "Conjured Muffin", { conjured = true, hp = 61.2, forever = { hp = 75.6 } })
ham.conjuredBread = ham.Item.new(1113, "Conjured Bread", { conjured = true, hp = 243.6, forever = { hp = 306.6 } })
ham.conjuredRye = ham.Item.new(1114, "Conjured Rye", { conjured = true, hp = 552, forever = { hp = 691.2 } })
ham.conjuredPumpernickel = ham.Item.new(1487, "Conjured Pumpernickel", { conjured = true, hp = 874.8, mists = { scaled = true }, forever = { hp = 1096.2 } })
ham.conjuredSourdough = ham.Item.new(8075, "Conjured Sourdough", { conjured = true, hp = 1392, forever = { hp = 1740 } })
ham.conjuredSweetRoll = ham.Item.new(8076, "Conjured Sweet Roll", { conjured = true, hp = 2148, forever = { hp = 2688 } })
ham.conjuredCinnamonRoll = ham.Item.new(22895, "Conjured Cinnamon Roll", { conjured = true, hp = 4320, classic = { hp = 3180 }, forever = { hp = 3978 } })

-- Classic - more stat ("Well Fed") food, classified from Wowhead's actual tooltip effect text
-- (well fed / stat-granting wording) rather than guesswork, opt-in via the includeBuffFood option
ham.badEggNog = ham.Item.new(17199, "Bad Egg Nog", { buffFood = true, buff = { sta = true, spi = true }, hp = 61.2, mists = { buff = { sta = true } }, forever = { hp = 75.6 } })
ham.barbecuedBuzzardWing = ham.Item.new(4457, "Barbecued Buzzard Wing", { buffFood = true, buff = { sta = true, spi = true }, hp = 874.8, forever = { buff = { int = true }, hp = 1096.2 } })
ham.beerBastedBoarRibs = ham.Item.new(2888, "Beer Basted Boar Ribs", { buffFood = true, buff = { sta = true, spi = true }, hp = 61.2, mists = { buff = { sta = true } }, forever = { buff = { str = true }, hp = 75.6 } })
ham.bigBearSteak = ham.Item.new(3726, "Big Bear Steak", { buffFood = true, buff = { sta = true, spi = true }, hp = 552, forever = { buff = { str = true }, hp = 306.6 } })
ham.blessedSunfruit = ham.Item.new(13810, "Blessed Sunfruit", { buffFood = true, buff = { str = true }, hp = 1933.2, forever = { hp = 2419.2 } })
ham.bloodSausage = ham.Item.new(3220, "Blood Sausage", { buffFood = true, buff = { sta = true, spi = true }, hp = 243.6, forever = { buff = { str = true }, hp = 306.6 } })
ham.boiledClams = ham.Item.new(5525, "Boiled Clams", { buffFood = true, buff = { sta = true, spi = true }, hp = 243.6 })
ham.cactusAppleSurprise = ham.Item.new(11584, "Cactus Apple Surprise", { buffFood = true, buff = { sta = true, spi = true }, hp = 61.2, mists = { buff = { sta = true } }, forever = { hp = 75.6 } })
ham.candyBar = ham.Item.new(7807, "Candy Bar", { buffFood = true, buff = { sta = true, spi = true }, hp = 61.2, mists = { buff = { sta = true } }, forever = { hp = 75.6 } })
ham.carrionSurprise = ham.Item.new(12213, "Carrion Surprise", { buffFood = true, buff = { sta = true, spi = true }, hp = 874.8, forever = { buff = { sta = true }, hp = 306.6 } })
ham.chocolateSquare = ham.Item.new(7808, "Chocolate Square", { buffFood = true, buff = { sta = true, spi = true }, hp = 61.2, mists = { buff = { sta = true } }, forever = { hp = 75.6 } })
ham.clamletteSurprise = ham.Item.new(16971, "Clamlette Surprise", { buffFood = true, buff = { sta = true, spi = true }, hp = 1392, forever = { hp = 1740 } })
ham.cookedGlossyMightfish = ham.Item.new(13927, "Cooked Glossy Mightfish", { buffFood = true, buff = { sta = true }, hp = 874.8, forever = { buff = { ap = true }, hp = 1740 } })
ham.coyoteSteak = ham.Item.new(2684, "Coyote Steak", { buffFood = true, buff = { sta = true, spi = true }, hp = 243.6, forever = { buff = { agi = true }, hp = 306.6 } })
ham.crabCake = ham.Item.new(2683, "Crab Cake", { buffFood = true, buff = { sta = true, spi = true }, hp = 243.6, forever = { buff = { int = true }, hp = 306.6 } })
ham.crispyBatWing = ham.Item.new(12224, "Crispy Bat Wing", { buffFood = true, buff = { sta = true, spi = true }, hp = 61.2, mists = { buff = { sta = true } }, forever = { buff = { int = true }, hp = 75.6 } })
ham.crispyLizardTail = ham.Item.new(5479, "Crispy Lizard Tail", { buffFood = true, buff = { sta = true, spi = true }, hp = 552, forever = { buff = { sta = true }, hp = 306.6 } })
ham.crocoliskGumbo = ham.Item.new(3664, "Crocolisk Gumbo", { buffFood = true, buff = { sta = true, spi = true }, hp = 552, forever = { buff = { agi = true }, hp = 691.2 } })
ham.crocoliskSteak = ham.Item.new(3662, "Crocolisk Steak", { buffFood = true, buff = { sta = true, spi = true }, hp = 243.6, forever = { buff = { agi = true }, hp = 306.6 } })
ham.curiouslyTastyOmelet = ham.Item.new(3665, "Curiously Tasty Omelet", { buffFood = true, buff = { sta = true, spi = true }, hp = 552, forever = { buff = { sta = true }, hp = 691.2 } })
ham.dryPorkRibs = ham.Item.new(2687, "Dry Pork Ribs", { buffFood = true, buff = { sta = true, spi = true }, hp = 243.6, forever = { buff = { str = true }, hp = 306.6 } })
ham.eggNog = ham.Item.new(17198, "Egg Nog", { buffFood = true, buff = { sta = true, spi = true }, hp = 61.2, mists = { buff = { sta = true } }, forever = { hp = 75.6 } })
ham.filletOfFrenzy = ham.Item.new(5476, "Fillet of Frenzy", { buffFood = true, buff = { sta = true, spi = true }, hp = 243.6, forever = { buff = { fishing = true }, hp = 306.6 } })
ham.giantClamScorcho = ham.Item.new(6038, "Giant Clam Scorcho", { buffFood = true, buff = { sta = true, spi = true }, hp = 874.8, forever = { buff = { sta = true }, hp = 1096.2 } })
ham.gingerbreadCookie = ham.Item.new(17197, "Gingerbread Cookie", { buffFood = true, buff = { sta = true, spi = true }, hp = 61.2, mists = { buff = { sta = true } }, forever = { hp = 75.6 } })
ham.goblinDeviledClams = ham.Item.new(5527, "Goblin Deviled Clams", { buffFood = true, buff = { sta = true, spi = true }, hp = 552, forever = { buff = { sta = true }, hp = 691.2 } })
ham.gooeySpiderCake = ham.Item.new(3666, "Gooey Spider Cake", { buffFood = true, buff = { sta = true, spi = true }, hp = 552, forever = { buff = { sta = true }, hp = 691.2 } })
ham.goretuskLiverPie = ham.Item.new(724, "Goretusk Liver Pie", { buffFood = true, buff = { sta = true, spi = true }, hp = 243.6, forever = { buff = { str = true }, hp = 306.6 } })
ham.heavyCrocoliskStew = ham.Item.new(20074, "Heavy Crocolisk Stew", { buffFood = true, buff = { sta = true, spi = true }, hp = 874.8, forever = { buff = { agi = true }, hp = 1096.2 } })
ham.heavyKodoStew = ham.Item.new(12215, "Heavy Kodo Stew", { buffFood = true, buff = { sta = true, spi = true }, hp = 1392, forever = { buff = { sta = true }, hp = 1096.2 } })
ham.herbBakedEgg = ham.Item.new(6888, "Herb Baked Egg", { buffFood = true, buff = { sta = true, spi = true }, hp = 61.2, mists = { buff = { sta = true } }, forever = { buff = { sta = true }, hp = 75.6 } })
ham.hotLionChops = ham.Item.new(3727, "Hot Lion Chops", { buffFood = true, buff = { sta = true, spi = true }, hp = 552, forever = { buff = { agi = true }, hp = 691.2 } })
ham.hotSmokedBass = ham.Item.new(13929, "Hot Smoked Bass", { buffFood = true, buff = { spi = true }, hp = 874.8, forever = { buff = { crit = true }, hp = 2688 } })
ham.hotWolfRibs = ham.Item.new(13851, "Hot Wolf Ribs", { buffFood = true, buff = { sta = true, spi = true }, hp = 874.8, forever = { buff = { agi = true }, hp = 1096.2 } })
ham.jungleStew = ham.Item.new(12212, "Jungle Stew", { buffFood = true, buff = { sta = true, spi = true }, hp = 874.8, forever = { buff = { agi = true }, hp = 1740 } })
ham.kaldoreiSpiderKabob = ham.Item.new(5472, "Kaldorei Spider Kabob", { buffFood = true, buff = { sta = true, spi = true }, hp = 61.2, mists = { buff = { sta = true } }, forever = { buff = { sta = true }, hp = 75.6 } })
ham.leanVenison = ham.Item.new(5480, "Lean Venison", { buffFood = true, buff = { sta = true, spi = true }, hp = 552, forever = { buff = { str = true }, hp = 691.2 } })
ham.leanWolfSteak = ham.Item.new(12209, "Lean Wolf Steak", { buffFood = true, buff = { sta = true, spi = true }, hp = 552, forever = { buff = { agi = true }, hp = 691.2 } })
ham.lollipop = ham.Item.new(7806, "Lollipop", { buffFood = true, buff = { sta = true, spi = true }, hp = 61.2, mists = { buff = { sta = true } }, forever = { hp = 75.6 } })
ham.mightfishSteak = ham.Item.new(13934, "Mightfish Steak", { buffFood = true, buff = { sta = true }, hp = 4320, classic = { hp = 1933.2 }, forever = { buff = { ap = true }, hp = 2688 } })
ham.monsterOmelet = ham.Item.new(12218, "Monster Omelet", { buffFood = true, buff = { sta = true, spi = true }, hp = 1392, forever = { buff = { sta = true }, hp = 1740 } })
ham.murlocFinSoup = ham.Item.new(3663, "Murloc Fin Soup", { buffFood = true, buff = { sta = true, spi = true }, hp = 552, forever = { buff = { sta = true }, hp = 306.6 } })
ham.mysteryStew = ham.Item.new(12214, "Mystery Stew", { buffFood = true, buff = { sta = true, spi = true }, hp = 874.8, forever = { buff = { sta = true }, hp = 691.2 } })
ham.redridgeGoulash = ham.Item.new(1082, "Redridge Goulash", { buffFood = true, buff = { sta = true, spi = true }, hp = 552, forever = { buff = { int = true }, hp = 306.6 } })
ham.roastRaptor = ham.Item.new(12210, "Roast Raptor", { buffFood = true, buff = { sta = true, spi = true }, hp = 874.8, forever = { buff = { int = true }, hp = 691.2 } })
ham.roastedKodoMeat = ham.Item.new(5474, "Roasted Kodo Meat", { buffFood = true, buff = { sta = true, spi = true }, hp = 61.2, mists = { buff = { sta = true } }, forever = { buff = { sta = true }, hp = 75.6 } })
ham.sagefishDelight = ham.Item.new(21217, "Sagefish Delight", { buffFood = true, buff = { mpRegen = true }, hp = 840, mp = 1260, forever = { buff = { sp = true }, hp = 691.2 } })
ham.seasonedWolfKabob = ham.Item.new(1017, "Seasoned Wolf Kabob", { buffFood = true, buff = { sta = true, spi = true }, hp = 552, forever = { buff = { agi = true }, hp = 691.2 } })
ham.smokedSagefish = ham.Item.new(21072, "Smoked Sagefish", { buffFood = true, buff = { mpRegen = true }, hp = 378, mp = 567, forever = { buff = { sp = true }, hp = 306.6 } })
ham.soothingTurtleBisque = ham.Item.new(3729, "Soothing Turtle Bisque", { buffFood = true, buff = { sta = true, spi = true }, hp = 874.8, forever = { buff = { sta = true }, hp = 691.2 } })
ham.spicedChiliCrab = ham.Item.new(12216, "Spiced Chili Crab", { buffFood = true, buff = { sta = true, spi = true }, hp = 1392, forever = { buff = { int = true }, hp = 1096.2 } })
ham.spicedWolfMeat = ham.Item.new(2680, "Spiced Wolf Meat", { buffFood = true, buff = { sta = true, spi = true }, hp = 61.2, mists = { buff = { sta = true } }, forever = { buff = { agi = true }, hp = 75.6 } })
ham.spicedWolfRibs = ham.Item.new(12211, "Spiced Wolf Ribs", { buffFood = true, buff = { sta = true, spi = true }, hp = 874.8, forever = { hp = 1096.2 } })
ham.spiderSausage = ham.Item.new(17222, "Spider Sausage", { buffFood = true, buff = { sta = true, spi = true }, hp = 1392, forever = { buff = { sta = true }, hp = 1740 } })
ham.striderStew = ham.Item.new(5477, "Strider Stew", { buffFood = true, buff = { sta = true, spi = true }, hp = 243.6, forever = { buff = { int = true }, hp = 75.6 } })
ham.tastyLionSteak = ham.Item.new(3728, "Tasty Lion Steak", { buffFood = true, buff = { sta = true, spi = true }, hp = 874.8, forever = { buff = { agi = true }, hp = 1096.2 } })
ham.tenderWolfSteak = ham.Item.new(18045, "Tender Wolf Steak", { buffFood = true, buff = { sta = true, spi = true }, hp = 1392, forever = { buff = { agi = true }, hp = 1740 } })
ham.tenderWolfSteakForever = ham.Item.new(287973, "Tender Wolf Steak", { buffFood = true, buff = { agi = true }, hp = 1740 }) -- Forever only, level 1 version
ham.winterVeilCookie = ham.Item.new(21254, "Winter Veil Cookie", { buffFood = true, buff = { other = true }, hpPct = 48, mists = { buff = { sta = true, str = true, agi = true, int = true, spi = true }, scaled = true } })

-- Classic - dual restore (health AND mana, no stats). Shared with Core/Drink.lua's priority
-- list since these satisfy either need; referencing the same ham.Item object from both lists
-- is safe (same underlying item, whichever macro runs first uses it).
ham.alteracMannaBiscuit = ham.Item.new(19301, "Alterac Manna Biscuit", { hp = 4410, mp = 4410, forever = { hp = 5514, mp = 4410 }, retail = { scaled = true } })
ham.bobbingApple = ham.Item.new(20516, "Bobbing Apple", { hpPct = 48, cata = { hpPct = 75 }, mists = { hpPct = 75 }, retail = { scaled = true } })
ham.cookedCrabClaw = ham.Item.new(2682, "Cooked Crab Claw", { hp = 294, mp = 294, retail = { scaled = true } })
ham.enrichedMannaBiscuit = ham.Item.new(13724, "Enriched Manna Biscuit", { hp = 2148, mp = 4410, forever = { hp = 2688, mp = 4410 }, retail = { scaled = true } })
ham.essenceMango = ham.Item.new(20031, "Essence Mango", { hp = 4320, mp = 4410, classic = { hp = 2550, mp = 4410 }, forever = { hp = 3186, mp = 4410 }, retail = { scaled = true } })
ham.graccusMinceMeatFruitcake = ham.Item.new(21215, "Graccu's Mince Meat Fruitcake", { hpPct = 100, wrath = { hpPct = 100, mpPct = 100 }, cata = { hpPct = 100, mpPct = 100 }, mists = { hpPct = 100, mpPct = 100 }, retail = { scaled = true } })
ham.greenTeaLeaf = ham.Item.new(1401, "Green Tea Leaf", { hp = 30, mp = 60, retail = { scaled = true } })
ham.refreshingRedApple = ham.Item.new(23172, "Refreshing Red Apple", { hpPct = 100 })
ham.sengginRoot = ham.Item.new(3448, "Senggin Root", { hp = 294, mp = 294, retail = { scaled = true } })

-- Classic - more plain vendor/cooked food (no stats). Wowhead's Classic Era food & drinks
-- category lists dozens of race/zone/fishing reskins of the same restore-only mechanic;
-- included individually for coverage since a given player only ever owns one specific reskin.
ham.alteracSwiss = ham.Item.new(8932, "Alterac Swiss", { hp = 2148, forever = { hp = 2688 }, retail = { scaled = true } })
ham.bakedSalmon = ham.Item.new(13935, "Baked Salmon", { hp = 2148, retail = { scaled = true } })
ham.beanSoup = ham.Item.new(16166, "Bean Soup", { hp = 61.2, forever = { hp = 75.6 }, retail = { scaled = true } })
ham.bellarasNutterbar = ham.Item.new(18635, "Bellara's Nutterbar", { hp = 1392, forever = { hp = 1740 }, retail = { scaled = true } })
ham.bloodbellyFish = ham.Item.new(13546, "Bloodbelly Fish", { hp = 1392, forever = { hp = 1740 }, retail = { scaled = true } })
ham.brilliantSmallfish = ham.Item.new(6290, "Brilliant Smallfish", { hp = 61.2, retail = { scaled = true } })
ham.bristleWhiskerCatfish = ham.Item.new(4593, "Bristle Whisker Catfish", { hp = 552, retail = { scaled = true } })
ham.cabbageKimchi = ham.Item.new(21031, "Cabbage Kimchi", { hp = 2148, forever = { hp = 2688 }, retail = { scaled = true } })
ham.candyCane = ham.Item.new(17344, "Candy Cane", { hp = 61.2, forever = { hp = 75.6 }, retail = { scaled = true } })
ham.charredWolfMeat = ham.Item.new(2679, "Charred Wolf Meat", { hp = 61.2, forever = { hp = 75.6 }, retail = { scaled = true } })
ham.clamChowder = ham.Item.new(5526, "Clam Chowder", { hp = 552, retail = { scaled = true } })
ham.crunchyFrog = ham.Item.new(19306, "Crunchy Frog", { hp = 1392, forever = { hp = 1740 }, retail = { scaled = true } })
ham.dalaranSharp = ham.Item.new(414, "Dalaran Sharp", { hp = 243.6, forever = { hp = 306.6 }, retail = { scaled = true } })
ham.darkmoonDog = ham.Item.new(19223, "Darkmoon Dog", { hp = 61.2, forever = { hp = 75.6 }, retail = { scaled = true } })
ham.darkshoreGrouper = ham.Item.new(12238, "Darkshore Grouper", { hp = 243.6, forever = { hp = 306.6 }, retail = { scaled = true } })
ham.darnassianBleu = ham.Item.new(2070, "Darnassian Bleu", { hp = 61.2, forever = { hp = 75.6 }, retail = { scaled = true } })
ham.darnassusKimchiPie = ham.Item.new(21030, "Darnassus Kimchi Pie", { hp = 1392, forever = { hp = 1740 }, retail = { scaled = true } })
ham.deepFriedCandybar = ham.Item.new(19225, "Deep Fried Candybar", { hp = 2148, forever = { hp = 2688 }, retail = { scaled = true } })
ham.deepFriedPlantains = ham.Item.new(8953, "Deep Fried Plantains", { hp = 2148, forever = { hp = 2688 }, retail = { hpPct = 60 } })
ham.deeprunRatKabob = ham.Item.new(17119, "Deeprun Rat Kabob", { hp = 243.6, forever = { hp = 306.6 }, retail = { scaled = true } })
ham.deliciousCaveMold = ham.Item.new(4607, "Delicious Cave Mold", { hp = 874.8, mists = { scaled = true }, forever = { hp = 1096.2 }, retail = { scaled = true } })
ham.digRatStew = ham.Item.new(5478, "Dig Rat Stew", { hp = 552, forever = { hp = 691.2 }, retail = { scaled = true } })
ham.driedKingBolete = ham.Item.new(8948, "Dried King Bolete", { hp = 2148, forever = { hp = 2688 }, retail = { scaled = true } })
ham.dwarvenMild = ham.Item.new(422, "Dwarven Mild", { hp = 552, forever = { hp = 691.2 }, retail = { scaled = true } })
ham.filetOfRedgill = ham.Item.new(13930, "Filet of Redgill", { hp = 1392, retail = { scaled = true } })
ham.fineAgedCheddar = ham.Item.new(3927, "Fine Aged Cheddar", { hp = 1392, forever = { hp = 1740 }, retail = { scaled = true } })
ham.fissurePlant = ham.Item.new(5066, "Fissure Plant", { hp = 243.6, forever = { hp = 306.6 }, retail = { scaled = true } })
ham.forestMushroomCap = ham.Item.new(4604, "Forest Mushroom Cap", { hp = 61.2, forever = { hp = 75.6 }, retail = { scaled = true } })
ham.freshlyBakedBread = ham.Item.new(4541, "Freshly Baked Bread", { hp = 243.6, forever = { hp = 306.6 }, retail = { hpPct = 60 } })
ham.friendshipBread = ham.Item.new(23160, "Friendship Bread", { hp = 2148, forever = { hp = 2688 }, retail = { scaled = true } })
ham.frogLegStew = ham.Item.new(6807, "Frog Leg Stew", { hp = 874.8, mists = { scaled = true }, forever = { hp = 1096.2 }, retail = { scaled = true } })
ham.goldenbarkApple = ham.Item.new(4539, "Goldenbark Apple", { hp = 874.8, mists = { scaled = true }, forever = { hp = 1096.2 }, retail = { hpPct = 60 } })
ham.graccusHomemadeMeatPie = ham.Item.new(17407, "Graccu's Homemade Meat Pie", { hp = 874.8, mists = { scaled = true }, forever = { hp = 1096.2 }, retail = { scaled = true } })
ham.grilledKingCrawlerLegs = ham.Item.new(9681, "Grilled King Crawler Legs", { hp = 1392, forever = { hp = 1740 }, retail = { scaled = true } })
ham.grimGuzzlerBoar = ham.Item.new(11444, "Grim Guzzler Boar", { hp = 2148, forever = { hp = 2688 }, retail = { scaled = true } })
ham.harvestBoar = ham.Item.new(19995, "Harvest Boar", { hpPct = 50, retail = { scaled = true } })
ham.harvestBread = ham.Item.new(19696, "Harvest Bread", { hpPct = 50, retail = { scaled = true } })
ham.harvestFish = ham.Item.new(19996, "Harvest Fish", { hpPct = 50, retail = { scaled = true } })
ham.harvestFruit = ham.Item.new(19994, "Harvest Fruit", { hpPct = 50, retail = { scaled = true } })
ham.healingHerb = ham.Item.new(961, "Healing Herb", { hp = 61.2, forever = { hp = 75.6 }, retail = { scaled = true } })
ham.heavenPeach = ham.Item.new(16168, "Heaven Peach", { hp = 1392, forever = { hp = 1740 }, retail = { scaled = true } })
ham.holidayCheesewheel = ham.Item.new(17406, "Holiday Cheesewheel", { hp = 243.6, forever = { hp = 306.6 }, retail = { scaled = true } })
ham.homemadeCherryPie = ham.Item.new(8950, "Homemade Cherry Pie", { hp = 2148, forever = { hp = 2688 }, retail = { hpPct = 60 } })
ham.largeRawMightfish = ham.Item.new(13893, "Large Raw Mightfish", { hp = 1392, forever = { hp = 1740 }, retail = { scaled = true } })
ham.legMeat = ham.Item.new(7097, "Leg Meat", { hp = 61.2, forever = { hp = 75.6 }, retail = { scaled = true } })
ham.lobsterStew = ham.Item.new(13933, "Lobster Stew", { hp = 2148, retail = { scaled = true } })
ham.lochFrenzyDelight = ham.Item.new(6316, "Loch Frenzy Delight", { hp = 243.6, retail = { scaled = true } })
ham.longjawMudSnapper = ham.Item.new(4592, "Longjaw Mud Snapper", { hp = 243.6, retail = { scaled = true } })
ham.mithrilHeadTrout = ham.Item.new(8364, "Mithril Head Trout", { hp = 874.8, mists = { scaled = true }, retail = { scaled = true } })
ham.mixedBerries = ham.Item.new(11415, "Mixed Berries", { hp = 2148, forever = { hp = 2688 }, retail = { scaled = true } })
ham.moistCornbread = ham.Item.new(4542, "Moist Cornbread", { hp = 552, forever = { hp = 691.2 }, retail = { hpPct = 60 } })
ham.moonHarvestPumpkin = ham.Item.new(4602, "Moon Harvest Pumpkin", { hp = 1392, forever = { hp = 1740 }, retail = { hpPct = 60 } })
ham.moonbrookRiotTaffy = ham.Item.new(18632, "Moonbrook Riot Taffy", { hp = 874.8, mists = { scaled = true }, forever = { hp = 1096.2 }, retail = { scaled = true } })
ham.mulgoreSpiceBread = ham.Item.new(4544, "Mulgore Spice Bread", { hp = 874.8, mists = { scaled = true }, forever = { hp = 1096.2 }, retail = { hpPct = 60 } })
ham.pickledKodoFoot = ham.Item.new(19305, "Pickled Kodo Foot", { hp = 552, forever = { hp = 691.2 }, retail = { scaled = true } })
ham.poachedSunscaleSalmon = ham.Item.new(13932, "Poached Sunscale Salmon", { hp = 874.8, retail = { scaled = true } })
ham.radishKimchi = ham.Item.new(21033, "Radish Kimchi", { hp = 2148, forever = { hp = 2688 }, retail = { scaled = true } })
ham.rainbowFinAlbacore = ham.Item.new(5095, "Rainbow Fin Albacore", { hp = 243.6, retail = { scaled = true } })
ham.rawBlackTruffle = ham.Item.new(4608, "Raw Black Truffle", { hp = 1392, forever = { hp = 1740 }, retail = { scaled = true } })
ham.redHotWings = ham.Item.new(19224, "Red Hot Wings", { hp = 874.8, mists = { scaled = true }, forever = { hp = 1096.2 }, retail = { scaled = true } })
ham.redSpeckledMushroom = ham.Item.new(4605, "Red-speckled Mushroom", { hp = 243.6, forever = { hp = 306.6 }, retail = { scaled = true } })
ham.ripeWatermelon = ham.Item.new(5057, "Ripe Watermelon", { hp = 61.2, forever = { hp = 75.6 }, retail = { scaled = true } })
ham.roastedBoarMeat = ham.Item.new(2681, "Roasted Boar Meat", { hp = 61.2, retail = { scaled = true } })
ham.rockscaleCod = ham.Item.new(4594, "Rockscale Cod", { hp = 874.8, mists = { scaled = true }, retail = { scaled = true } })
ham.runnTumTuber = ham.Item.new(18255, "Runn Tum Tuber", { hp = 1392, forever = { hp = 1740 }, retail = { scaled = true } })
ham.sauteedSunfish = ham.Item.new(1326, "Sauteed Sunfish", { hp = 243.6, forever = { hp = 306.6 }, retail = { scaled = true } })
ham.scorpidSurprise = ham.Item.new(5473, "Scorpid Surprise", { hp = 294, retail = { scaled = true } }) -- rarely inflicts a minor, brief poison
ham.shinsollo = ham.Item.new(16171, "Shinsollo", { hp = 2148, forever = { hp = 2688 }, retail = { scaled = true } })
ham.shinyRedApple = ham.Item.new(4536, "Shiny Red Apple", { hp = 61.2, forever = { hp = 75.6 }, retail = { hpPct = 60 } })
ham.sicklyLookingFish = ham.Item.new(6299, "Sickly Looking Fish", { hp = 30, forever = { hp = 39 }, retail = { scaled = true } })
ham.slitherskinMackerel = ham.Item.new(787, "Slitherskin Mackerel", { hp = 61.2, retail = { scaled = true } })
ham.smallPumpkin = ham.Item.new(4656, "Small Pumpkin", { hp = 61.2, forever = { hp = 75.6 }, retail = { scaled = true } })
ham.smokedBearMeat = ham.Item.new(6890, "Smoked Bear Meat", { hp = 243.6, retail = { scaled = true } })
ham.snapvineWatermelon = ham.Item.new(4538, "Snapvine Watermelon", { hp = 552, forever = { hp = 691.2 }, retail = { hpPct = 60 } })
ham.softBananaBread = ham.Item.new(4601, "Soft Banana Bread", { hp = 1392, forever = { hp = 1740 }, retail = { hpPct = 60 } })
ham.specialChickenFeed = ham.Item.new(11109, "Special Chicken Feed", { hp = 30, forever = { hp = 39 }, retail = { scaled = true } })
ham.spicedBeefJerky = ham.Item.new(19304, "Spiced Beef Jerky", { hp = 243.6, forever = { hp = 306.6 }, retail = { scaled = true } })
ham.spicyBeefstick = ham.Item.new(17408, "Spicy Beefstick", { hp = 1392, forever = { hp = 1740 }, retail = { scaled = true } })
ham.spinefinHalibut = ham.Item.new(8957, "Spinefin Halibut", { hp = 2148, retail = { scaled = true } })
ham.spongyMorel = ham.Item.new(4606, "Spongy Morel", { hp = 552, forever = { hp = 691.2 }, retail = { scaled = true } })
ham.spottedYellowtail = ham.Item.new(6887, "Spotted Yellowtail", { hp = 1392, retail = { scaled = true } })
ham.steamedMandu = ham.Item.new(16170, "Steamed Mandu", { hp = 552, forever = { hp = 691.2 }, retail = { scaled = true } })
ham.stormwindBrie = ham.Item.new(1707, "Stormwind Brie", { hp = 874.8, mists = { scaled = true }, forever = { hp = 1096.2 }, retail = { scaled = true } })
ham.stripedYellowtail = ham.Item.new(21552, "Striped Yellowtail", { hp = 1392, forever = { hp = 1740 }, retail = { scaled = true } })
ham.styleensSourSuckerpop = ham.Item.new(18633, "Styleen's Sour Suckerpop", { hp = 243.6, forever = { hp = 306.6 }, retail = { scaled = true } })
ham.succulentPorkRibs = ham.Item.new(2685, "Succulent Pork Ribs", { hp = 552, retail = { scaled = true } })
ham.telabimBanana = ham.Item.new(4537, "Tel'Abim Banana", { hp = 243.6, forever = { hp = 306.6 }, retail = { hpPct = 60 } })
ham.tigulesStrawberryIceCream = ham.Item.new(7228, "Tigule's Strawberry Ice Cream", { hp = 552, forever = { hp = 691.2 }, retail = { scaled = true } })
ham.toughHunkOfBread = ham.Item.new(4540, "Tough Hunk of Bread", { hp = 61.2, forever = { hp = 75.6 }, retail = { hpPct = 60 } })
ham.ungoroEtherfruit = ham.Item.new(12763, "Un'Goro Etherfruit", { hp = 2148, forever = { hp = 2688 } })
ham.undermineClamChowder = ham.Item.new(16766, "Undermine Clam Chowder", { hp = 1392, retail = { scaled = true } })
ham.versicolorTreat = ham.Item.new(16167, "Versicolor Treat", { hp = 243.6, forever = { hp = 306.6 }, retail = { scaled = true } })
ham.westfallStew = ham.Item.new(733, "Westfall Stew", { hp = 552, retail = { scaled = true } })
ham.whipperRootTuber = ham.Item.new(11951, "Whipper Root Tuber", { hp = 800, forever = { hp = 1000 } })
ham.wildRicecake = ham.Item.new(16169, "Wild Ricecake", { hp = 874.8, mists = { scaled = true }, forever = { hp = 1096.2 }, retail = { scaled = true } })
ham.winterKimchi = ham.Item.new(22324, "Winter Kimchi", { hp = 2148, forever = { hp = 2688 }, retail = { scaled = true } })
ham.winterSquid = ham.Item.new(13755, "Winter Squid", { hp = 874.8, mists = { scaled = true }, forever = { hp = 1096.2 }, retail = { scaled = true } })
ham.winterVeilCandy = ham.Item.new(21240, "Winter Veil Candy", { hpPct = 50 })
ham.winterVeilLoaf = ham.Item.new(21236, "Winter Veil Loaf", { hpPct = 50 })
ham.winterVeilRoast = ham.Item.new(21235, "Winter Veil Roast", { hpPct = 50, retail = { scaled = true } })

-- TBC - stat ("Well Fed") food, classified from Wowhead's actual tooltip effect text,
-- opt-in via the includeBuffFood option
ham.batBites = ham.Item.new(27636, "Bat Bites", { buffFood = true, buff = { sta = true, spi = true }, hp = 243.6 })
ham.blackenedBasilisk = ham.Item.new(27657, "Blackened Basilisk", { buffFood = true, buff = { sp = true, healing = true, spi = true }, hp = 7500, tbc = { buff = { sp = true, spi = true } } })
ham.blackenedSporefish = ham.Item.new(27663, "Blackened Sporefish", { buffFood = true, buff = { sta = true, mpRegen = true }, hp = 4320 })
ham.bonestripperBuzzardHotwings = ham.Item.new(29293, "Bonestripper Buzzard Hotwings", { buffFood = true, buff = { sta = true, spi = true }, hp = 2148 })
ham.broiledBloodfin = ham.Item.new(33867, "Broiled Bloodfin", { buffFood = true, buff = { resist = true }, hp = 4320, mists = { buff = { sta = true, spi = true } } })
ham.buzzardBites = ham.Item.new(27651, "Buzzard Bites", { buffFood = true, buff = { sta = true, spi = true }, hp = 4320 })
ham.charredBearKabobs = ham.Item.new(35563, "Charred Bear Kabobs", { buffFood = true, buff = { ap = true }, hp = 1933.2 })
ham.clamBar = ham.Item.new(30155, "Clam Bar", { buffFood = true, buff = { sta = true, spi = true }, hp = 4320 })
ham.clamletteSurprise2 = ham.Item.new(33004, "Clamlette Surprise", { buffFood = true, buff = { ap = true, int = true }, hp = 2148, mp = 2934, tbc = { buff = { sta = true, spi = true }, hp = 1392 }, wrath = { buff = { ap = true, sp = true, healing = true } } })
ham.cookiesJumboGumbo = ham.Item.new(23756, "Cookie's Jumbo Gumbo", { buffFood = true, buff = { sta = true, spi = true }, hp = 61.2, mists = { buff = { sta = true } } })
ham.crunchySerpent = ham.Item.new(31673, "Crunchy Serpent", { buffFood = true, buff = { sp = true, healing = true, spi = true }, hp = 7500, tbc = { buff = { sp = true, spi = true } } })
ham.crunchySpiderSurprise = ham.Item.new(22645, "Crunchy Spider Surprise", { buffFood = true, buff = { sta = true, spi = true }, hp = 243.6 })
ham.driedFruitRations = ham.Item.new(24009, "Dried Fruit Rations", { buffFood = true, buff = { sta = true }, hp = 4320 })
ham.driedMushroomRations = ham.Item.new(24008, "Dried Mushroom Rations", { buffFood = true, buff = { sta = true }, hp = 4320 })
ham.feltailDelight = ham.Item.new(27662, "Feltail Delight", { buffFood = true, buff = { sta = true, spi = true }, hp = 4320 })
ham.fishermansFeast = ham.Item.new(33052, "Fisherman's Feast", { buffFood = true, buff = { sta = true, spi = true }, hp = 7500 })
ham.goldenFishSticks = ham.Item.new(27666, "Golden Fish Sticks", { buffFood = true, buff = { sp = true, healing = true, spi = true }, hp = 7500, tbc = { buff = { healing = true, spi = true } } })
ham.grilledMudfish = ham.Item.new(27664, "Grilled Mudfish", { buffFood = true, buff = { agi = true, spi = true }, hp = 7500 })
ham.helboarBacon = ham.Item.new(29292, "Helboar Bacon", { buffFood = true, buff = { str = true }, hp = 2148 })
ham.hotAppleCider = ham.Item.new(34411, "Hot Apple Cider", { buffFood = true, buff = { sta = true, spi = true }, mp = 7200 })
ham.juicyBearBurger = ham.Item.new(35565, "Juicy Bear Burger", { buffFood = true, buff = { sp = true, healing = true }, hp = 1933.2, cata = { buff = { int = true } }, mists = { buff = { int = true } } })
ham.lynxSteak = ham.Item.new(27635, "Lynx Steak", { buffFood = true, buff = { sta = true, spi = true }, hp = 61.2, mists = { buff = { sta = true } } })
ham.marshLichen = ham.Item.new(24539, "Marsh Lichen", { buffFood = true, buff = { spi = true }, hp = 4320 })
ham.moknathalShortribs = ham.Item.new(31672, "Mok'Nathal Shortribs", { buffFood = true, buff = { sta = true, spi = true }, hp = 7500 })
ham.oronoksTuberOfAgility = ham.Item.new(30358, "Oronok's Tuber of Agility", { buffFood = true, buff = { agi = true, spi = true }, hp = 7500 })
ham.oronoksTuberOfHealing = ham.Item.new(30357, "Oronok's Tuber of Healing", { buffFood = true, buff = { sp = true, healing = true, spi = true }, hp = 7500, tbc = { buff = { healing = true, spi = true } } })
ham.oronoksTuberOfSpellPower = ham.Item.new(30361, "Oronok's Tuber of Spell Power", { buffFood = true, buff = { sp = true, healing = true, spi = true }, hp = 7500, tbc = { buff = { sp = true, spi = true } } })
ham.oronoksTuberOfStrength = ham.Item.new(30359, "Oronok's Tuber of Strength", { buffFood = true, buff = { str = true, spi = true }, hp = 7500 })
ham.poachedBluefish = ham.Item.new(27665, "Poached Bluefish", { buffFood = true, buff = { sp = true, healing = true, spi = true }, hp = 7500, tbc = { buff = { sp = true, spi = true } } })
ham.ravagerDog = ham.Item.new(27655, "Ravager Dog", { buffFood = true, buff = { ap = true, spi = true }, hp = 4320 })
ham.ravagerEggOmelet = ham.Item.new(28501, "Ravager Egg Omelet", { buffFood = true, buff = { sta = true }, hp = 4320 })
ham.roastedClefthoof = ham.Item.new(27658, "Roasted Clefthoof", { buffFood = true, buff = { str = true, spi = true }, hp = 7500 })
ham.roastedMoongrazeTenderloin = ham.Item.new(24105, "Roasted Moongraze Tenderloin", { buffFood = true, buff = { sta = true, spi = true }, hp = 61.2, mists = { buff = { sta = true } } })
ham.skullfishSoup = ham.Item.new(33825, "Skullfish Soup", { buffFood = true, buff = { spi = true, crit = true }, mp = 7200 })
ham.skyguardRations = ham.Item.new(32721, "Skyguard Rations", { buffFood = true, buff = { sta = true, spi = true }, hp = 6000 })
ham.spicyCrawdad = ham.Item.new(27667, "Spicy Crawdad", { buffFood = true, buff = { sta = true, spi = true }, hp = 7500 })
ham.spicyHotTalbuk = ham.Item.new(33872, "Spicy Hot Talbuk", { buffFood = true, buff = { spi = true, hit = true }, hp = 7500 })
ham.talbukSteak = ham.Item.new(27660, "Talbuk Steak", { buffFood = true, buff = { sta = true, spi = true }, hp = 7500 })
ham.warpBurger = ham.Item.new(27659, "Warp Burger", { buffFood = true, buff = { agi = true, spi = true }, hp = 7500 })

-- TBC - dual restore (health AND mana, no stats)
ham.conjuredMannaBiscuit = ham.Item.new(34062, "Conjured Manna Biscuit", { conjured = true, hp = 7500, mp = 7200 })
ham.enrichedTeroconeJuice = ham.Item.new(32722, "Enriched Terocone Juice", { hp = 4320, mp = 5100, retail = { scaled = true } })
ham.hotButteredTrout = ham.Item.new(33053, "Hot Buttered Trout", { hp = 7500, mp = 7200, retail = { scaled = true } })
ham.naaruRation = ham.Item.new(34780, "Naaru Ration", { hp = 7500, mp = 7200, retail = { scaled = true } })
ham.undersporePod = ham.Item.new(28112, "Underspore Pod", { hp = 4410, mp = 4410, retail = { scaled = true } })

-- TBC - plain food (no stats), reskins of the same restore-only mechanic
ham.blackenedTrout = ham.Item.new(27661, "Blackened Trout", { hp = 4320, retail = { scaled = true } })
ham.bladespireBagel = ham.Item.new(29449, "Bladespire Bagel", { hp = 7500, retail = { scaled = true } })
ham.clefthoofRibs = ham.Item.new(29451, "Clefthoof Ribs", { hp = 7500, retail = { hpPct = 80 } })
ham.conjuredCroissant = ham.Item.new(22019, "Conjured Croissant", { conjured = true, hp = 7500 })
ham.deliciousBakedHam = ham.Item.new(35710, "Delicious Baked Ham", { hp = 7800 })
ham.diamondBerries = ham.Item.new(29393, "Diamond Berries", { hp = 4320, retail = { scaled = true } })
ham.garadarSharp = ham.Item.new(27857, "Garadar Sharp", { hp = 4320, retail = { scaled = true } })
ham.grilledShadowmoonTuber = ham.Item.new(30355, "Grilled Shadowmoon Tuber", { hp = 7500, retail = { scaled = true } })
ham.hellfireSpineleaf = ham.Item.new(24338, "Hellfire Spineleaf", { hp = 2148, retail = { scaled = true } })
ham.honeyBread = ham.Item.new(20857, "Honey Bread", { hp = 61.2, retail = { scaled = true } })
ham.jessensSpecialSlop = ham.Item.new(29412, "Jessen's Special Slop", { hp = 4320, retail = { scaled = true } })
ham.jessensSpecialSlopOld = ham.Item.new(29402, "Jessen's Special Slop OLD", { hp = 4320 })
ham.lyribread = ham.Item.new(29394, "Lyribread", { hp = 7500, retail = { scaled = true } })
ham.magharGrainbread = ham.Item.new(27855, "Mag'har Grainbread", { hp = 4320, retail = { hpPct = 80 } })
ham.magharMildCheese = ham.Item.new(29448, "Mag'har Mild Cheese", { hp = 7500, retail = { scaled = true } })
ham.mingosFortuneGiblets = ham.Item.new(32686, "Mingo's Fortune Giblets", { hp = 7500, retail = { scaled = true } })
ham.mosersMagnificentMuffin = ham.Item.new(28486, "Moser's Magnificent Muffin", { hp = 4320, retail = { scaled = true } })
ham.ogrilaChickenFingers = ham.Item.new(32685, "Ogri'la Chicken Fingers", { hp = 7500, retail = { scaled = true } })
ham.pickledEgg = ham.Item.new(38427, "Pickled Egg", { hp = 4320, retail = { scaled = true } })
ham.rockSaltedPretzel = ham.Item.new(38428, "Rock-Salted Pretzel", { hp = 7500, retail = { scaled = true } })
ham.sandPearPie = ham.Item.new(24072, "Sand Pear Pie", { hp = 243.6, retail = { scaled = true } })
ham.skethylBerries = ham.Item.new(27856, "Skethyl Berries", { hp = 4320, retail = { hpPct = 80 } })
ham.smokedBlackBearMeat = ham.Item.new(30610, "Smoked Black Bear Meat", { hp = 4320, retail = { scaled = true } })
ham.smokedTalbukVenison = ham.Item.new(27854, "Smoked Talbuk Venison", { hp = 4320, retail = { scaled = true } })
ham.spiceBread = ham.Item.new(30816, "Spice Bread", { hp = 61.2, retail = { scaled = true } })
ham.sporeggarMushroom = ham.Item.new(29453, "Sporeggar Mushroom", { hp = 7500, retail = { scaled = true } })
ham.springpawAppetizer = ham.Item.new(23495, "Springpaw Appetizer", { hp = 61.2, retail = { scaled = true } })
ham.stewedTrout = ham.Item.new(33048, "Stewed Trout", { hp = 7500, retail = { scaled = true } })
ham.stromgardeMuenster = ham.Item.new(30458, "Stromgarde Muenster", { hp = 4320, retail = { scaled = true } })
ham.sunspringCarp = ham.Item.new(27858, "Sunspring Carp", { hp = 4320, retail = { scaled = true } })
ham.telaariGrapes = ham.Item.new(29450, "Telaari Grapes", { hp = 7500, retail = { scaled = true } })
ham.zangarCaps = ham.Item.new(27859, "Zangar Caps", { hp = 4320, retail = { scaled = true } })
ham.zangarTrout = ham.Item.new(29452, "Zangar Trout", { hp = 7500, retail = { scaled = true } })

-- Wrath - stat ("Well Fed") food, classified from Wowhead's actual tooltip effect text,
-- opt-in via the includeBuffFood option
ham.bakedMantaRay = ham.Item.new(42942, "Baked Manta Ray", { buffFood = true, buff = { sta = true, haste = true }, hp = 22500, mp = 19200 })
ham.blackenedDragonfin = ham.Item.new(42999, "Blackened Dragonfin", { buffFood = true, buff = { sta = true, agi = true }, hp = 22500, mp = 19200 })
ham.blackenedWorgSteak = ham.Item.new(42997, "Blackened Worg Steak", { buffFood = true, buff = { other = true }, hp = 22500 })
ham.bountifulFeast = ham.Item.new(46887, "Bountiful Feast", { buffFood = true, buff = { other = true } })
ham.candiedSweetPotato = ham.Item.new(44839, "Candied Sweet Potato", { buffFood = true, buff = { other = true }, mists = { scaled = true } })
ham.cranberryChutney = ham.Item.new(44840, "Cranberry Chutney", { buffFood = true, buff = { other = true }, mists = { scaled = true } })
ham.cuttlesteak = ham.Item.new(42998, "Cuttlesteak", { buffFood = true, buff = { sta = true, spi = true }, hp = 22500, mp = 19200 })
ham.dalaranClamChowder = ham.Item.new(43268, "Dalaran Clam Chowder", { buffFood = true, buff = { ap = true, sp = true, healing = true, sta = true }, hp = 22500, mp = 19200 })
ham.dragonfinFilet = ham.Item.new(43000, "Dragonfin Filet", { buffFood = true, buff = { sta = true, str = true }, hp = 22500, mp = 19200 })
ham.firecrackerSalmon = ham.Item.new(34767, "Firecracker Salmon", { buffFood = true, buff = { sp = true, healing = true, sta = true }, hp = 22500, mp = 19200 })
ham.fishFeast = ham.Item.new(43015, "Fish Feast", { buffFood = true, buff = { other = true } })
ham.greatFeast = ham.Item.new(34753, "Great Feast", { buffFood = true, buff = { other = true } })
ham.grilledSculpin = ham.Item.new(34762, "Grilled Sculpin", { buffFood = true, buff = { ap = true, sta = true }, hp = 22500, mp = 19200 })
ham.heartyRhino = ham.Item.new(42995, "Hearty Rhino", { buffFood = true, buff = { sta = true, crit = true }, hp = 22500, wrath = { buff = { sta = true, armorPen = true } } })
ham.imperialMantaSteak = ham.Item.new(34769, "Imperial Manta Steak", { buffFood = true, buff = { sta = true, haste = true }, hp = 22500, mp = 19200 })
ham.jilliansGourmetFishFeast = ham.Item.new(45279, "Jillian's Gourmet Fish Feast", { buffFood = true, buff = { other = true } })
ham.mammothMeal = ham.Item.new(34748, "Mammoth Meal", { buffFood = true, buff = { ap = true, sta = true }, hp = 22500 })
ham.megaMammothMeal = ham.Item.new(34754, "Mega Mammoth Meal", { buffFood = true, buff = { ap = true, sta = true }, hp = 22500 })
ham.mightyRhinoDogs = ham.Item.new(34758, "Mighty Rhino Dogs", { buffFood = true, buff = { sta = true, spi = true }, hp = 22500, wrath = { buff = { sta = true, mpRegen = true } } })
ham.noblegardenChocolate = ham.Item.new(44791, "Noblegarden Chocolate", { buffFood = true, buff = { other = true }, hpPct = 48 })
ham.pickledFangtooth = ham.Item.new(34765, "Pickled Fangtooth", { buffFood = true, buff = { sta = true, spi = true }, hp = 22500, mp = 19200, wrath = { buff = { sta = true, mpRegen = true } } })
ham.poachedNettlefish = ham.Item.new(34764, "Poached Nettlefish", { buffFood = true, buff = { sta = true, crit = true }, hp = 22500, mp = 19200 })
ham.poachedNorthernSculpin = ham.Item.new(34766, "Poached Northern Sculpin", { buffFood = true, buff = { ap = true, sta = true }, hp = 22500, mp = 19200 })
ham.pumpkinPie = ham.Item.new(44836, "Pumpkin Pie", { buffFood = true, buff = { other = true }, mists = { scaled = true } })
ham.rhinoDogs = ham.Item.new(34752, "Rhino Dogs", { buffFood = true, buff = { sta = true, spi = true }, hp = 22500, wrath = { buff = { sta = true, mpRegen = true } } })
ham.rhinoliciousWormsteak = ham.Item.new(42994, "Rhinolicious Wormsteak", { buffFood = true, buff = { sta = true, expertise = true }, hp = 22500 })
ham.roastedWorg = ham.Item.new(34751, "Roasted Worg", { buffFood = true, buff = { sta = true, haste = true }, hp = 22500 })
ham.shoveltuskSoup = ham.Item.new(34125, "Shoveltusk Soup", { buffFood = true, buff = { sta = true, haste = true }, hp = 22500 })
ham.shoveltuskSteak = ham.Item.new(34749, "Shoveltusk Steak", { buffFood = true, buff = { sp = true, healing = true, sta = true }, hp = 22500 })
ham.slowRoastedTurkey = ham.Item.new(44838, "Slow-Roasted Turkey", { buffFood = true, buff = { other = true }, mists = { scaled = true } })
ham.smokedSalmon = ham.Item.new(34763, "Smoked Salmon", { buffFood = true, buff = { sp = true, healing = true, sta = true }, hp = 22500, mp = 19200 })
ham.snapperExtreme = ham.Item.new(42996, "Snapper Extreme", { buffFood = true, buff = { sta = true, hit = true }, hp = 22500, mp = 19200 })
ham.spiceBreadStuffing = ham.Item.new(44837, "Spice Bread Stuffing", { buffFood = true, buff = { other = true }, mists = { scaled = true } })
ham.spicedWormBurger = ham.Item.new(34756, "Spiced Worm Burger", { buffFood = true, buff = { sta = true, crit = true }, hp = 22500 })
ham.spicyBlueNettlefish = ham.Item.new(34768, "Spicy Blue Nettlefish", { buffFood = true, buff = { sta = true, crit = true }, hp = 22500, mp = 19200 })
ham.spicyFriedHerring = ham.Item.new(42993, "Spicy Fried Herring", { buffFood = true, buff = { sta = true, spi = true }, hp = 22500, mp = 19200, wrath = { buff = { sta = true, mpRegen = true } } })
ham.steamingChickenSoup = ham.Item.new(42779, "Steaming Chicken Soup", { buffFood = true, buff = { sta = true, spi = true }, hp = 18480 })
ham.succulentOrcaStew = ham.Item.new(39691, "Succulent Orca Stew", { buffFood = true, buff = { sta = true, crit = true }, hp = 22500 })
ham.tenderShoveltuskSteak = ham.Item.new(34755, "Tender Shoveltusk Steak", { buffFood = true, buff = { sp = true, healing = true, sta = true }, hp = 22500 })
ham.trackerSnacks = ham.Item.new(43001, "Tracker Snacks", { buffFood = true, buff = { other = true }, hp = 22500 })
ham.veryBurntWorg = ham.Item.new(34757, "Very Burnt Worg", { buffFood = true, buff = { sta = true, haste = true }, hp = 22500 })
ham.worgTartare = ham.Item.new(44953, "Worg Tartare", { buffFood = true, buff = { sta = true, hit = true }, hp = 22500, mp = 19200 })
ham.wormDelight = ham.Item.new(34750, "Worm Delight", { buffFood = true, buff = { sta = true, crit = true }, hp = 22500 })

-- Wrath - dual restore (health AND mana, no stats)
ham.blackJelly = ham.Item.new(45932, "Black Jelly", { hp = 45000, mp = 38400, retail = { hpPct = 60, mpPct = 60 } })
ham.conjuredManaPie = ham.Item.new(43518, "Conjured Mana Pie", { conjured = true, hp = 18480, mp = 12840, retail = { hpPct = 100, mpPct = 100 } })
ham.conjuredManaStrudel = ham.Item.new(43523, "Conjured Mana Strudel", { conjured = true, hp = 67500, mp = 45000, wrath = { hp = 22500, mp = 19200 }, retail = { hpPct = 100, mpPct = 100 } })
ham.giganticFeast = ham.Item.new(43478, "Gigantic Feast")
ham.grilledBonescale = ham.Item.new(34760, "Grilled Bonescale", { hp = 22500, mp = 19200, retail = { hpPct = 60, mpPct = 60 } })
ham.sauteedGoby = ham.Item.new(34761, "Sauteed Goby", { hp = 22500, mp = 19200, retail = { hpPct = 60, mpPct = 60 } })
ham.smallFeast = ham.Item.new(43480, "Small Feast")
ham.smokedRockfin = ham.Item.new(34759, "Smoked Rockfin", { hp = 22500, mp = 19200, retail = { hpPct = 60, mpPct = 60 } })

-- Wrath - plain food (no stats), reskins of the same restore-only mechanic
ham.agedDalaranSharp = ham.Item.new(44607, "Aged Dalaran Sharp", { hp = 22500, retail = { scaled = true } })
ham.agedYolk = ham.Item.new(44722, "Aged Yolk", { hp = 22500, retail = { scaled = true } })
ham.berryPieSlice = ham.Item.new(42432, "Berry Pie Slice", { hp = 18480, retail = { scaled = true } })
ham.blackMushroom = ham.Item.new(41751, "Black Mushroom", { hp = 4320, retail = { scaled = true } })
ham.bowelsNBrains = ham.Item.new(38706, "Bowels 'n' Brains", { hp = 22500, retail = { scaled = true } })
ham.breadOfTheDead = ham.Item.new(46691, "Bread of the Dead", { hpPct = 48, retail = { scaled = true } })
ham.breadOfTheDeadMists = ham.Item.new(46691, "Bread of the Dead", { buffFood = true, buff = { sta = true, str = true, agi = true, int = true, spi = true }, scaled = true }) -- leaves Well Fed on Mists only
ham.brinyHardcheese = ham.Item.new(35952, "Briny Hardcheese", { hp = 22500, retail = { scaled = true } })
ham.candySkull = ham.Item.new(46690, "Candy Skull", { hp = 61.2, retail = { scaled = true } })
ham.carrotCupcake = ham.Item.new(42428, "Carrot Cupcake", { hp = 18480, retail = { scaled = true } })
ham.chocolateCakeSlice = ham.Item.new(42433, "Chocolate Cake Slice", { hp = 18480, retail = { scaled = true } })
ham.cornBreadedSausage = ham.Item.new(44940, "Corn-Breaded Sausage", { hp = 22500, retail = { scaled = true } })
ham.crispDalaranApple = ham.Item.new(43087, "Crisp Dalaran Apple", { hp = 22500, retail = { scaled = true } })
ham.crusadersRations = ham.Item.new(42778, "Crusader's Rations", { hp = 22500, retail = { scaled = true } })
ham.crustyFlatbread = ham.Item.new(33449, "Crusty Flatbread", { hp = 18480, retail = { hpPct = 80 } })
ham.dalaranBrownie = ham.Item.new(42431, "Dalaran Brownie", { hp = 22500, retail = { scaled = true } })
ham.dalaranDoughnut = ham.Item.new(42430, "Dalaran Doughnut", { hp = 18480, retail = { scaled = true } })
ham.dalaranSwiss = ham.Item.new(44608, "Dalaran Swiss", { hp = 18480, retail = { scaled = true } })
ham.fattyBluefin = ham.Item.new(37452, "Fatty Bluefin", { hp = 18480, retail = { scaled = true } })
ham.filletOfIcefin = ham.Item.new(33451, "Fillet of Icefin", { hp = 18480, retail = { scaled = true } })
ham.freshDalaranBreadSlice = ham.Item.new(44609, "Fresh Dalaran Bread Slice", { hp = 18480, retail = { scaled = true } })
ham.freshEagleMeat = ham.Item.new(40359, "Fresh Eagle Meat", { hp = 18480, retail = { scaled = true } })
ham.freshlySpearedEmperorSalmon = ham.Item.new(44049, "Freshly-Speared Emperor Salmon", { hp = 22500, retail = { scaled = true } })
ham.frostberries = ham.Item.new(37252, "Frostberries", { hp = 18480, retail = { scaled = true } })
ham.grizzleberries = ham.Item.new(40356, "Grizzleberries", { hp = 18480, retail = { scaled = true } })
ham.homemadeFishFry = ham.Item.new(45901, "Homemade Fish Fry", { hp = 22500, retail = { scaled = true } })
ham.honeySpicedLichen = ham.Item.new(33452, "Honey-Spiced Lichen", { hp = 18480, retail = { scaled = true } })
ham.lovelyCakeSlice = ham.Item.new(42434, "Lovely Cake Slice", { hp = 22500, retail = { scaled = true } })
ham.meadBastedCaribou = ham.Item.new(35953, "Mead Basted Caribou", { hp = 22500, retail = { scaled = true } })
ham.mulgoreSweetPotato = ham.Item.new(46797, "Mulgore Sweet Potato", { hp = 61.2, retail = { scaled = true } })
ham.northernStew = ham.Item.new(34747, "Northern Stew", { hp = 22500, retail = { scaled = true } })
ham.poachedEmperorSalmon = ham.Item.new(35951, "Poached Emperor Salmon", { hp = 22500, retail = { scaled = true } })
ham.rawTallhornChunk = ham.Item.new(40358, "Raw Tallhorn Chunk", { hp = 18480, retail = { scaled = true } })
ham.redVelvetCupcake = ham.Item.new(42429, "Red Velvet Cupcake", { hp = 22500, retail = { scaled = true } })
ham.ripeElwynnPumpkin = ham.Item.new(46784, "Ripe Elwynn Pumpkin", { hp = 61.2, retail = { scaled = true } })
ham.ripeTirisfalPumpkin = ham.Item.new(46796, "Ripe Tirisfal Pumpkin", { hp = 61.2, retail = { scaled = true } })
ham.roastedMysteryBeast = ham.Item.new(44072, "Roasted Mystery Beast", { hp = 22500, retail = { scaled = true } })
ham.saltedVenison = ham.Item.new(33454, "Salted Venison", { hp = 18480, retail = { scaled = true } })
ham.saltedYetiCheese = ham.Item.new(44749, "Salted Yeti Cheese", { hp = 18480, retail = { scaled = true } })
ham.savorySnowplum = ham.Item.new(35948, "Savory Snowplum", { hp = 22500, retail = { hpPct = 80 } })
ham.sizzlingGrizzlyFlank = ham.Item.new(40202, "Sizzling Grizzly Flank", { hp = 22500, retail = { scaled = true } })
ham.slowRoastedEel = ham.Item.new(44071, "Slow-Roasted Eel", { hp = 22500, retail = { scaled = true } })
ham.sourGoatCheese = ham.Item.new(33443, "Sour Goat Cheese", { hp = 18480, retail = { scaled = true } })
ham.sparklingFrostcap = ham.Item.new(35947, "Sparkling Frostcap", { hp = 22500, retail = { scaled = true } })
ham.stewedDrakeflesh = ham.Item.new(41729, "Stewed Drakeflesh", { hp = 22500, retail = { scaled = true } })
ham.stolenRibs = ham.Item.new(36831, "Stolen Ribs", { hp = 7500 })
ham.sweetPotatoBread = ham.Item.new(35950, "Sweet Potato Bread", { hp = 22500, retail = { hpPct = 80 } })
ham.tangySouthfuryCranberries = ham.Item.new(46793, "Tangy Southfury Cranberries", { hp = 61.2, retail = { scaled = true } })
ham.tangyWetlandCranberries = ham.Item.new(44854, "Tangy Wetland Cranberries", { hp = 61.2, retail = { scaled = true } })
ham.teldrassilSweetPotato = ham.Item.new(44855, "Teldrassil Sweet Potato", { hp = 61.2, retail = { scaled = true } })
ham.tundraBerries = ham.Item.new(35949, "Tundra Berries", { hp = 18480, retail = { hpPct = 80 } })

-- Cata - stat ("Well Fed") food, classified from Wowhead's actual tooltip effect text,
-- opt-in via the includeBuffFood option
ham.bakedRockfish = ham.Item.new(62661, "Baked Rockfish", { buffFood = true, buff = { sta = true, crit = true }, hp = 96000, mp = 96000 })
ham.basiliskLiverdog = ham.Item.new(62665, "Basilisk Liverdog", { buffFood = true, buff = { sta = true, haste = true }, hp = 96000, mp = 96000 })
ham.beerBastedCrocolisk = ham.Item.new(62670, "Beer-Basted Crocolisk", { buffFood = true, buff = { sta = true, str = true }, hp = 96000, mp = 96000 })
ham.blackbellySushi = ham.Item.new(62668, "Blackbelly Sushi", { buffFood = true, buff = { sta = true, parry = true }, hp = 96000, mp = 96000 })
ham.broiledDragonFeast = ham.Item.new(62289, "Broiled Dragon Feast", { buffFood = true, buff = { other = true } })
ham.broiledMountainTrout = ham.Item.new(62655, "Broiled Mountain Trout", { buffFood = true, buff = { sta = true, haste = true }, hp = 67500, mp = 45000 })
ham.cookiesSpecialRamlette = ham.Item.new(57519, "Cookie's Special Ramlette", { buffFood = true, buff = { sta = true, spi = true }, hp = 61.2, mists = { buff = { sta = true } } })
ham.crocoliskAuGratin = ham.Item.new(62664, "Crocolisk Au Gratin", { buffFood = true, buff = { sta = true, expertise = true }, hp = 96000, mp = 96000 })
ham.deliciousSagefishTail = ham.Item.new(62666, "Delicious Sagefish Tail", { buffFood = true, buff = { sta = true, spi = true }, hp = 96000, mp = 96000 })
ham.eternalEyeOfElune = ham.Item.new(70924, "Eternal Eye of Elune", { buffFood = true, buff = { sta = true, int = true }, hp = 120000, mp = 24000 })
ham.eternalLunarPear = ham.Item.new(70925, "Eternal Lunar Pear", { buffFood = true, buff = { sta = true, agi = true }, hp = 120000, mp = 24000 })
ham.eternalMoonberry = ham.Item.new(70926, "Eternal Moonberry", { buffFood = true, buff = { sta = true, spi = true }, hp = 120000, mp = 24000 })
ham.eternalSunfruit = ham.Item.new(70927, "Eternal Sunfruit", { buffFood = true, buff = { sta = true, str = true }, hp = 120000, mp = 24000 })
ham.fortuneCookie = ham.Item.new(62649, "Fortune Cookie", { buffFood = true, buff = { other = true }, hp = 96000 })
ham.goblinBarbecue = ham.Item.new(60858, "Goblin Barbecue", { buffFood = true, buff = { other = true } })
ham.grilledDragon = ham.Item.new(62662, "Grilled Dragon", { buffFood = true, buff = { sta = true, hit = true }, hp = 96000, mp = 96000 })
ham.heartySeafoodSoup = ham.Item.new(62659, "Hearty Seafood Soup", { buffFood = true, buff = { sta = true, str = true }, hp = 67500, mp = 45000 })
ham.lavascaleFillet = ham.Item.new(62654, "Lavascale Fillet", { buffFood = true, buff = { sta = true, expertise = true }, hp = 67500, mp = 45000 })
ham.lavascaleMinestrone = ham.Item.new(62663, "Lavascale Minestrone", { buffFood = true, buff = { sta = true, mastery = true }, hp = 96000, mp = 96000 })
ham.lightlyFriedLurker = ham.Item.new(62651, "Lightly Fried Lurker", { buffFood = true, buff = { sta = true, crit = true }, hp = 67500, mp = 45000 })
ham.lurkerLunch = ham.Item.new(62657, "Lurker Lunch", { buffFood = true, buff = { sta = true, dodge = true }, hp = 67500, mp = 45000 })
ham.mushroomSauceMudfish = ham.Item.new(62667, "Mushroom Sauce Mudfish", { buffFood = true, buff = { sta = true, dodge = true }, hp = 96000, mp = 96000 })
ham.pickledGuppy = ham.Item.new(62660, "Pickled Guppy", { buffFood = true, buff = { sta = true, int = true }, hp = 67500, mp = 45000 })
ham.saltedEye = ham.Item.new(62653, "Salted Eye", { buffFood = true, buff = { sta = true, mastery = true }, hp = 67500, mp = 45000 })
ham.seafoodMagnifiqueFeast = ham.Item.new(62290, "Seafood Magnifique Feast", { buffFood = true, buff = { other = true } })
ham.seasonedCrab = ham.Item.new(62652, "Seasoned Crab", { buffFood = true, buff = { sta = true, hit = true }, hp = 67500, mp = 45000 })
ham.severedSagefishHead = ham.Item.new(62671, "Severed Sagefish Head", { buffFood = true, buff = { sta = true, int = true }, hp = 96000, mp = 96000 })
ham.skeweredEel = ham.Item.new(62669, "Skewered Eel", { buffFood = true, buff = { sta = true, agi = true }, hp = 96000, mp = 96000 })
ham.tenderBakedTurtle = ham.Item.new(62658, "Tender Baked Turtle", { buffFood = true, buff = { sta = true, agi = true }, hp = 67500, mp = 45000 })
ham.venisonSteak = ham.Item.new(46392, "Venison Steak", { buffFood = true, buff = { sta = true, spi = true }, hp = 552 })
ham.whitecrestGumbo = ham.Item.new(62656, "Whitecrest Gumbo", { buffFood = true, buff = { sta = true, spi = true }, hp = 67500, mp = 45000 })

-- Cata - dual restore (health AND mana, no stats)
ham.conjuredManaBrownie = ham.Item.new(65515, "Conjured Mana Brownie", { conjured = true, hp = 1392, mp = 1992, retail = { hpPct = 100, mpPct = 100 } })
ham.conjuredManaCake = ham.Item.new(65499, "Conjured Mana Cake", { conjured = true, hp = 96000, mp = 96000, retail = { hpPct = 100, mpPct = 100 } })
ham.conjuredManaCookie = ham.Item.new(65500, "Conjured Mana Cookie", { conjured = true, hp = 972, mp = 1494, retail = { hpPct = 100, mpPct = 100 } })
ham.conjuredManaCupcake = ham.Item.new(65516, "Conjured Mana Cupcake", { conjured = true, hp = 2148, mp = 2934, retail = { hpPct = 100, mpPct = 100 } })
ham.conjuredManaLollipop = ham.Item.new(65517, "Conjured Mana Lollipop", { conjured = true, hp = 4320, mp = 4200, retail = { hpPct = 100, mpPct = 100 } })
ham.scaldingMurglesnout = ham.Item.new(68687, "Scalding Murglesnout", { hp = 67500, mp = 45000, retail = { hpPct = 100, mpPct = 100 } })

-- Cata - plain food (no stats), reskins of the same restore-only mechanic
ham.bearSteaks = ham.Item.new(62909, "\"Bear\" Steaks", { hp = 243.6, retail = { scaled = true } })
ham.deliciousWormSteak = ham.Item.new(64641, "\"Delicious\" Worm Steak", { buffFood = true, buff = { sta = true, spi = true }, hp = 874.8 })
ham.acidicDrink = ham.Item.new(67378, "Acidic Drink", { hp = 61.2, retail = { scaled = true } })
ham.acidicFood = ham.Item.new(67384, "Acidic Food", { hp = 61.2, retail = { scaled = true } })
ham.beerBastedShortRibs = ham.Item.new(75029, "Beer-Basted Short Ribs", { hpPct = 50, retail = { scaled = true } })
ham.bitterDrink = ham.Item.new(67374, "Bitter Drink", { hp = 61.2, retail = { scaled = true } })
ham.bitterFood = ham.Item.new(67380, "Bitter Food", { hp = 61.2, retail = { scaled = true } })
ham.blackenedSurprise = ham.Item.new(62676, "Blackened Surprise", { hp = 67500, retail = { scaled = true } })
ham.brivelthwerpsCrunchyIceCreamBar = ham.Item.new(63691, "Brivelthwerp's Crunchy Ice Cream Bar", { hp = 1392, retail = { scaled = true } })
ham.bubblingDrink = ham.Item.new(67373, "Bubbling Drink", { hp = 61.2, retail = { scaled = true } })
ham.bubblingFood = ham.Item.new(67379, "Bubbling Food", { hp = 61.2, retail = { scaled = true } })
ham.butteryWheatRoll = ham.Item.new(58261, "Buttery Wheat Roll", { hp = 96000, retail = { hpPct = 80 } })
ham.cheeryCherryPie = ham.Item.new(60375, "Cheery Cherry Pie", { hp = 61.2, retail = { scaled = true } })
ham.chillwindOmelet = ham.Item.new(67273, "Chillwind Omelet", { hp = 2148, retail = { scaled = true } })
ham.countryPumpkin = ham.Item.new(60267, "Country Pumpkin", { hp = 61.2, retail = { scaled = true } })
ham.darkmoonDoughnut = ham.Item.new(74921, "Darkmoon Doughnut", { hp = 96000, retail = { scaled = true } })
ham.draenicDumplings = ham.Item.new(75031, "Draenic Dumplings", { hpPct = 50, retail = { scaled = true } })
ham.exoticDrink = ham.Item.new(67371, "Exotic Drink", { hp = 61.2, retail = { scaled = true } })
ham.exoticFood = ham.Item.new(67365, "Exotic Food", { hp = 61.2, retail = { scaled = true } })
ham.fishFry = ham.Item.new(62677, "Fish Fry", { hp = 96000, retail = { scaled = true } })
ham.forsakenFoieGras = ham.Item.new(75034, "Forsaken Foie Gras", { hpPct = 50, retail = { scaled = true } })
ham.foulDrink = ham.Item.new(67376, "Foul Drink", { hp = 61.2, retail = { scaled = true } })
ham.foulFood = ham.Item.new(67382, "Foul Food", { hp = 61.2, retail = { scaled = true } })
ham.frozenCreamCustard = ham.Item.new(63692, "Frozen \"Cream\" Custard", { hp = 874.8, mists = { scaled = true }, retail = { scaled = true } })
ham.garrsKeyLimePie = ham.Item.new(61383, "Garr's Key Lime Pie", { hp = 874.8, mists = { scaled = true }, retail = { scaled = true } })
ham.gilneanWhite = ham.Item.new(58276, "Gilnean White", { hp = 22500, retail = { scaled = true } })
ham.gnomereganGnuggets = ham.Item.new(75030, "Gnomeregan Gnuggets", { hpPct = 50, retail = { scaled = true } })
ham.goblinShortbread = ham.Item.new(49600, "Goblin Shortbread", { hp = 243.6, retail = { scaled = true } })
ham.greenHamEggs = ham.Item.new(75033, "Green Ham & Eggs", { hpPct = 50, retail = { scaled = true } })
ham.grilledShark = ham.Item.new(58263, "Grilled Shark", { hp = 96000, retail = { scaled = true } })
ham.halfEatenRat = ham.Item.new(49397, "Half-Eaten Rat", { hp = 243.6, retail = { scaled = true } })
ham.hardtack = ham.Item.new(58275, "Hardtack", { hp = 22500, retail = { scaled = true } })
ham.hellHootBarbecue = ham.Item.new(67271, "Hell-Hoot Barbecue", { hp = 2148, retail = { scaled = true } })
ham.highlandPomegranate = ham.Item.new(58265, "Highland Pomegranate", { hp = 96000, retail = { hpPct = 80 } })
ham.highlandSheepCheese = ham.Item.new(58259, "Highland Sheep Cheese", { hp = 96000, retail = { scaled = true } })
ham.hoboSurprise = ham.Item.new(60268, "Hobo Surprise", { hp = 61.2, retail = { scaled = true } })
ham.hotCrossBuns = ham.Item.new(49603, "Hot Cross Buns", { hp = 243.6, retail = { scaled = true } })
ham.iceCreamBar = ham.Item.new(69244, "Ice Cream Bar", { hp = 1392, retail = { hpPct = 60 } })
ham.iceCreamCakeSlice = ham.Item.new(69243, "Ice Cream Cake Slice", { hp = 18480, retail = { hpPct = 60 } })
ham.lambShank = ham.Item.new(49361, "Lamb Shank", { hp = 243.6, retail = { scaled = true } })
ham.leftoverBoarMeat = ham.Item.new(57544, "Leftover Boar Meat", { hp = 61.2, retail = { scaled = true } })
ham.lotsOMeatPie = ham.Item.new(60377, "Lots 'o Meat Pie", { hp = 61.2, retail = { scaled = true } })
ham.massiveTurkeyLeg = ham.Item.new(58269, "Massive Turkey Leg", { hp = 96000, retail = { scaled = true } })
ham.mrBubblesShockinglyDeliciousIceCream = ham.Item.new(57518, "Mr. Bubble's Shockingly Delicious Ice Cream", { hp = 552, retail = { scaled = true } })
ham.mudPie = ham.Item.new(60379, "Mud Pie", { hp = 61.2, retail = { scaled = true } })
ham.mulgoreMeatPie = ham.Item.new(75032, "Mulgore Meat Pie", { hpPct = 50, retail = { scaled = true } })
ham.oilyGiblets = ham.Item.new(59231, "Oily Giblets", { hp = 22500, retail = { scaled = true } })
ham.ooeyGooeyGelato = ham.Item.new(63693, "Ooey Gooey Gelato", { hp = 552, retail = { scaled = true } })
ham.pineNutBread = ham.Item.new(58260, "Pine Nut Bread", { hp = 67500, retail = { hpPct = 80 } })
ham.plumpkinPie = ham.Item.new(60378, "Plumpkin Pie", { hp = 61.2, retail = { scaled = true } })
ham.puzzlingDrink = ham.Item.new(67369, "Puzzling Drink", { hp = 61.2, retail = { scaled = true } })
ham.puzzlingFood = ham.Item.new(67363, "Puzzling Food", { hp = 61.2, retail = { scaled = true } })
ham.roastedBeef = ham.Item.new(58268, "Roasted Beef", { hp = 67500, retail = { scaled = true } })
ham.rockHardBiscuit = ham.Item.new(59227, "Rock-Hard Biscuit", { hp = 22500, retail = { scaled = true } })
ham.saltySeaDog = ham.Item.new(73260, "Salty Sea Dog", { hp = 96000, retail = { scaled = true } })
ham.scarletPolypore = ham.Item.new(58267, "Scarlet Polypore", { hp = 96000, retail = { scaled = true } })
ham.shyRotamSteak = ham.Item.new(67272, "Shy-Rotam Steak", { hp = 2148, retail = { scaled = true } })
ham.silithidFreeSorbet = ham.Item.new(63694, "Silithid-Free Sorbet", { hp = 552, retail = { scaled = true } })
ham.silvermoonSteak = ham.Item.new(75036, "Silvermoon Steak", { hpPct = 50, retail = { scaled = true } })
ham.simmeredSquid = ham.Item.new(58277, "Simmered Squid", { hp = 22500, retail = { scaled = true } })
ham.slicedRawBillfish = ham.Item.new(58262, "Sliced Raw Billfish", { hp = 67500, retail = { scaled = true } })
ham.slightlyWormEatenHardtack = ham.Item.new(49253, "Slightly Worm-Eaten Hardtack", { hp = 61.2, retail = { scaled = true } })
ham.smokedStringCheese = ham.Item.new(58258, "Smoked String Cheese", { hp = 67500, retail = { scaled = true } })
ham.steamingDrink = ham.Item.new(67377, "Steaming Drink", { hp = 61.2, retail = { scaled = true } })
ham.steamingFood = ham.Item.new(67383, "Steaming Food", { hp = 61.2, retail = { scaled = true } })
ham.stewedRabbit = ham.Item.new(58280, "Stewed Rabbit", { hp = 22500, retail = { scaled = true } })
ham.strangeDrink = ham.Item.new(67367, "Strange Drink", { hp = 61.2, retail = { scaled = true } })
ham.strangeFood = ham.Item.new(67361, "Strange Food", { hp = 61.2, retail = { scaled = true } })
ham.stuffedBushChicken = ham.Item.new(62910, "Stuffed Bush Chicken", { hp = 552, retail = { scaled = true } })
ham.sweetDrink = ham.Item.new(67375, "Sweet Drink", { hp = 61.2, retail = { scaled = true } })
ham.sweetFood = ham.Item.new(67381, "Sweet Food", { hp = 61.2, retail = { scaled = true } })
ham.tastyPuffball = ham.Item.new(58279, "Tasty Puffball", { hp = 22500, retail = { scaled = true } })
ham.teldrassilTenderloin = ham.Item.new(75027, "Teldrassil Tenderloin", { hpPct = 50, retail = { scaled = true } })
ham.thriceSpicedCrunchyStew = ham.Item.new(69920, "Thrice-Spiced Crunchy Stew", { hp = 243.6, retail = { scaled = true } })
ham.trollTartare = ham.Item.new(75035, "Troll Tartare", { hpPct = 50, retail = { scaled = true } })
ham.tropicalSunfruit = ham.Item.new(58278, "Tropical Sunfruit", { hp = 22500, retail = { scaled = true } })
ham.unidentifiableMeatDish = ham.Item.new(59232, "Unidentifiable Meat Dish", { hp = 67500, retail = { scaled = true } })
ham.ursiusFlank = ham.Item.new(67270, "Ursius Flank", { hp = 2148, retail = { scaled = true } })
ham.vegetarianDrink = ham.Item.new(67370, "Vegetarian Drink", { hp = 61.2, retail = { scaled = true } })
ham.vegetarianFood = ham.Item.new(67364, "Vegetarian Food", { hp = 61.2, retail = { scaled = true } })
ham.venisonJerky = ham.Item.new(67230, "Venison Jerky", { hp = 243.6, retail = { scaled = true } })
ham.vilePurpleFungus = ham.Item.new(59228, "Vile Purple Fungus", { hp = 67500, retail = { scaled = true } })
ham.violetMorel = ham.Item.new(58266, "Violet Morel", { hp = 67500, retail = { scaled = true } })
ham.weirdDrink = ham.Item.new(67368, "Weird Drink", { hp = 61.2, retail = { scaled = true } })
ham.weirdFood = ham.Item.new(67362, "Weird Food", { hp = 61.2, retail = { scaled = true } })
ham.wrigglingDrink = ham.Item.new(67372, "Wriggling Drink", { hp = 61.2, retail = { scaled = true } })
ham.wrigglingFood = ham.Item.new(67366, "Wriggling Food", { hp = 61.2, retail = { scaled = true } })
ham.yetichokeHearts = ham.Item.new(65731, "Yetichoke Hearts", { hp = 552, retail = { scaled = true } })

-- Mists - stat ("Well Fed") food, classified from Wowhead's actual tooltip effect text,
-- opt-in via the includeBuffFood option
ham.banquetOfTheBrew = ham.Item.new(87246, "Banquet of the Brew", { buffFood = true, buff = { other = true } })
ham.banquetOfTheGrill = ham.Item.new(87226, "Banquet of the Grill", { buffFood = true, buff = { other = true } })
ham.banquetOfTheOven = ham.Item.new(87242, "Banquet of the Oven", { buffFood = true, buff = { other = true } })
ham.banquetOfThePot = ham.Item.new(87234, "Banquet of the Pot", { buffFood = true, buff = { other = true } })
ham.banquetOfTheSteamer = ham.Item.new(87238, "Banquet of the Steamer", { buffFood = true, buff = { other = true } })
ham.banquetOfTheWok = ham.Item.new(87230, "Banquet of the Wok", { buffFood = true, buff = { other = true } })
ham.blackPepperRibsAndShrimp = ham.Item.new(74646, "Black Pepper Ribs and Shrimp", { buffFood = true, buff = { str = true }, hp = 300000, mp = 300000 })
ham.blanchedNeedleMushrooms = ham.Item.new(81412, "Blanched Needle Mushrooms", { buffFood = true, buff = { dodge = true }, hp = 300000 })
ham.bloodberryTart = ham.Item.new(98124, "Bloodberry Tart", { buffFood = true, buff = { parry = true }, hp = 300000 })
ham.boiledSilkwormPupa = ham.Item.new(81405, "Boiled Silkworm Pupa", { buffFood = true, buff = { hit = true }, hp = 200000 })
ham.braisedTurtle = ham.Item.new(74649, "Braised Turtle", { buffFood = true, buff = { int = true }, hp = 300000, mp = 300000 })
ham.brewCurriedWhitefish = ham.Item.new(105719, "Brew-Curried Whitefish", { buffFood = true, buff = { crit = true }, hp = 300000 })
ham.camembertDuClefthoof = ham.Item.new(98122, "Camembert du Clefthoof", { buffFood = true, buff = { haste = true }, hp = 300000 })
ham.candiedApple = ham.Item.new(105720, "Candied Apple", { buffFood = true, buff = { parry = true }, hp = 300000 })
ham.chaoCookies = ham.Item.new(88586, "Chao Cookies", { buffFood = true, buff = { other = true }, hp = 300000, mp = 300000 })
ham.charbroiledTigerSteak = ham.Item.new(74642, "Charbroiled Tiger Steak", { buffFood = true, buff = { str = true }, hp = 200000, mp = 200000 })
ham.chunTianSpringRolls = ham.Item.new(74656, "Chun Tian Spring Rolls", { buffFood = true, buff = { sta = true }, hp = 300000, mp = 300000 })
ham.crazySnakeNoodles = ham.Item.new(104340, "Crazy Snake Noodles", { buffFood = true, buff = { dodge = true }, hp = 300000 })
ham.deluxeNoodleCartKit = ham.Item.new(101661, "Deluxe Noodle Cart Kit", { buffFood = true, buff = { other = true } })
ham.deluxeNoodleSoup = ham.Item.new(101617, "Deluxe Noodle Soup", { buffFood = true, buff = { other = true }, hp = 300000, mp = 300000 })
ham.dentedCanOfKajacola = ham.Item.new(98127, "Dented Can of Kaja'Cola", { buffFood = true, buff = { mastery = true }, hp = 300000, mp = 300000 })
ham.driedNeedleMushrooms = ham.Item.new(81404, "Dried Needle Mushrooms", { buffFood = true, buff = { dodge = true }, hp = 200000 })
ham.driedPeaches = ham.Item.new(81403, "Dried Peaches", { buffFood = true, buff = { parry = true }, hp = 200000 })
ham.eternalBlossomFish = ham.Item.new(74645, "Eternal Blossom Fish", { buffFood = true, buff = { str = true }, hp = 300000, mp = 300000 })
ham.farmersDelight = ham.Item.new(101747, "Farmer's Delight", { buffFood = true, buff = { spi = true }, hp = 300000, mp = 300000 })
ham.fireSpiritSalmon = ham.Item.new(74652, "Fire Spirit Salmon", { buffFood = true, buff = { spi = true }, hp = 300000, mp = 300000 })
ham.fluffySilkfeatherOmelet = ham.Item.new(101750, "Fluffy Silkfeather Omelet", { buffFood = true, buff = { str = true }, hp = 300000, mp = 300000 })
ham.friedCheeseDumplings = ham.Item.new(105724, "Fried Cheese Dumplings", { buffFood = true, buff = { haste = true }, hp = 300000 })
ham.goldenDragonNoodles = ham.Item.new(104343, "Golden Dragon Noodles", { buffFood = true, buff = { expertise = true }, hp = 300000 })
ham.grandDeluxeNoodleCartKit = ham.Item.new(101729, "Grand Deluxe Noodle Cart Kit", { buffFood = true, buff = { other = true } })
ham.grandNoodleCartKit = ham.Item.new(101727, "Grand Noodle Cart Kit", { buffFood = true, buff = { other = true } })
ham.grandPandarenTreasureNoodleCartKit = ham.Item.new(101740, "Grand Pandaren Treasure Noodle Cart Kit", { buffFood = true, buff = { other = true } })
ham.greatBanquetOfTheBrew = ham.Item.new(87248, "Great Banquet of the Brew", { buffFood = true, buff = { other = true } })
ham.greatBanquetOfTheGrill = ham.Item.new(87228, "Great Banquet of the Grill", { buffFood = true, buff = { other = true } })
ham.greatBanquetOfTheOven = ham.Item.new(87244, "Great Banquet of the Oven", { buffFood = true, buff = { other = true } })
ham.greatBanquetOfThePot = ham.Item.new(87236, "Great Banquet of the Pot", { buffFood = true, buff = { other = true } })
ham.greatBanquetOfTheSteamer = ham.Item.new(87240, "Great Banquet of the Steamer", { buffFood = true, buff = { other = true } })
ham.greatBanquetOfTheWok = ham.Item.new(87232, "Great Banquet of the Wok", { buffFood = true, buff = { other = true } })
ham.greatPandarenBanquet = ham.Item.new(75016, "Great Pandaren Banquet", { buffFood = true, buff = { other = true } })
ham.greenCurryFish = ham.Item.new(81410, "Green Curry Fish", { buffFood = true, buff = { crit = true }, hp = 300000 })
ham.grilledDinosaurHaunch = ham.Item.new(94535, "Grilled Dinosaur Haunch", { buffFood = true, buff = { mastery = true }, hp = 300000, mp = 300000 })
ham.grummlecake = ham.Item.new(88379, "Grummlecake", { buffFood = true, buff = { other = true }, hp = 200000 })
ham.halfALovelyApple = ham.Item.new(79320, "Half a Lovely Apple", { buffFood = true, buff = { sta = true }, hp = 120000, mp = 48000 })
ham.harmoniousRiverNoodles = ham.Item.new(104339, "Harmonious River Noodles", { buffFood = true, buff = { parry = true }, hp = 300000 })
ham.hotPapayaMilk = ham.Item.new(105721, "Hot Papaya Milk", { buffFood = true, buff = { mastery = true }, hp = 300000, mp = 300000 })
ham.initiatesSerpentBrew = ham.Item.new(89589, "Initiate's Serpent Brew", { buffFood = true, buff = { int = true }, hp = 2000, mp = 2000 })
ham.initiatesTigerBrew = ham.Item.new(89596, "Initiate's Tiger Brew", { buffFood = true, buff = { agi = true }, hp = 2000, mp = 2000 })
ham.luckyMushroomNoodles = ham.Item.new(104344, "Lucky Mushroom Noodles", { buffFood = true, buff = { crit = true }, hp = 300000 })
ham.mahsWarmYakTailStew = ham.Item.new(90457, "Mah's Warm Yak-Tail Stew", { buffFood = true, buff = { mastery = true }, hp = 200000, mp = 200000 })
ham.mangoIce = ham.Item.new(101745, "Mango Ice", { buffFood = true, buff = { mastery = true }, hp = 300000, mp = 300000 })
ham.mechanopeepFoieGras = ham.Item.new(98126, "Mechanopeep Foie Gras", { buffFood = true, buff = { hit = true }, hp = 300000 })
ham.moguFishStew = ham.Item.new(74650, "Mogu Fish Stew", { buffFood = true, buff = { int = true }, hp = 300000, mp = 300000 })
ham.noodleCartKit = ham.Item.new(101630, "Noodle Cart Kit", { buffFood = true, buff = { other = true } })
ham.noodleSoup = ham.Item.new(101616, "Noodle Soup", { buffFood = true, buff = { other = true }, hp = 300000, mp = 300000 })
ham.novicesSerpentBrew = ham.Item.new(89588, "Novice's Serpent Brew", { buffFood = true, buff = { int = true }, hp = 1300, mp = 1300 })
ham.novicesTigerBrew = ham.Item.new(89595, "Novice's Tiger Brew", { buffFood = true, buff = { agi = true }, hp = 1300, mp = 1300 })
ham.nuttyBrewBun = ham.Item.new(105722, "Nutty Brew-Bun", { buffFood = true, buff = { expertise = true }, hp = 300000 })
ham.pandarenBanquet = ham.Item.new(74919, "Pandaren Banquet", { buffFood = true, buff = { other = true } })
ham.pandarenTreasureNoodleCartKit = ham.Item.new(101662, "Pandaren Treasure Noodle Cart Kit", { buffFood = true, buff = { other = true } })
ham.pandarenTreasureNoodleSoup = ham.Item.new(101618, "Pandaren Treasure Noodle Soup", { buffFood = true, buff = { other = true }, hp = 300000, mp = 300000 })
ham.peachPie = ham.Item.new(81411, "Peach Pie", { buffFood = true, buff = { parry = true }, hp = 300000 })
ham.peanutPorkChops = ham.Item.new(105723, "Peanut Pork Chops", { buffFood = true, buff = { hit = true }, hp = 300000 })
ham.pearlMilkTea = ham.Item.new(81414, "Pearl Milk Tea", { buffFood = true, buff = { mastery = true }, hp = 300000, mp = 300000 })
ham.poundedRiceCake = ham.Item.new(81400, "Pounded Rice Cake", { buffFood = true, buff = { expertise = true }, hp = 200000 })
ham.redBeanBun = ham.Item.new(81408, "Red Bean Bun", { buffFood = true, buff = { expertise = true }, hp = 300000 })
ham.ricePudding = ham.Item.new(86069, "Rice Pudding", { buffFood = true, buff = { expertise = true }, hp = 300000, mp = 300000 })
ham.riceWineMushrooms = ham.Item.new(105717, "Rice-Wine Mushrooms", { buffFood = true, buff = { dodge = true }, hp = 300000 })
ham.roastedBarleyTea = ham.Item.new(81406, "Roasted Barley Tea", { buffFood = true, buff = { mastery = true }, hp = 200000, mp = 200000 })
ham.sauteedCarrots = ham.Item.new(74643, "Sauteed Carrots", { buffFood = true, buff = { agi = true }, hp = 200000, mp = 200000 })
ham.seaMistRiceNoodles = ham.Item.new(74648, "Sea Mist Rice Noodles", { buffFood = true, buff = { agi = true }, hp = 300000, mp = 300000 })
ham.seasonedPomfruitSlices = ham.Item.new(101746, "Seasoned Pomfruit Slices", { buffFood = true, buff = { agi = true }, hp = 300000, mp = 300000 })
ham.serpentBrewOfAdversity = ham.Item.new(89590, "Serpent Brew of Adversity", { buffFood = true, buff = { int = true }, hp = 3000, mp = 3000 })
ham.serpentBrewOfFallenBlossoms = ham.Item.new(89593, "Serpent Brew of Fallen Blossoms", { buffFood = true, buff = { int = true }, hp = 19000, mp = 13000 })
ham.serpentBrewOfMeditation = ham.Item.new(89592, "Serpent Brew of Meditation", { buffFood = true, buff = { int = true }, hp = 7500, mp = 7200 })
ham.serpentBrewOfPilgrimage = ham.Item.new(89591, "Serpent Brew of Pilgrimage", { buffFood = true, buff = { int = true }, hp = 6500, mp = 4200 })
ham.serpentBrewOfSerenity = ham.Item.new(89594, "Serpent Brew of Serenity", { buffFood = true, buff = { int = true }, hp = 67500, mp = 45000 })
ham.shavedZangarTruffles = ham.Item.new(98125, "Shaved Zangar Truffles", { buffFood = true, buff = { dodge = true }, hp = 300000 })
ham.shrimpDumplings = ham.Item.new(74651, "Shrimp Dumplings", { buffFood = true, buff = { spi = true }, hp = 200000, mp = 200000 })
ham.skeweredPeanutChicken = ham.Item.new(81413, "Skewered Peanut Chicken", { buffFood = true, buff = { hit = true }, hp = 300000 })
ham.smallBambooShoot = ham.Item.new(77264, "Small Bamboo Shoot", { buffFood = true, buff = { int = true }, hp = 61.2 })
ham.smallRiceCake = ham.Item.new(77273, "Small Rice Cake", { buffFood = true, buff = { str = true }, hp = 61.2 })
ham.smallSugarcaneStalk = ham.Item.new(77272, "Small Sugarcane Stalk", { buffFood = true, buff = { agi = true }, hp = 61.2 })
ham.spicedBlossomSoup = ham.Item.new(101748, "Spiced Blossom Soup", { buffFood = true, buff = { int = true }, hp = 300000, mp = 300000 })
ham.spicyMushanNoodles = ham.Item.new(104342, "Spicy Mushan Noodles", { buffFood = true, buff = { hit = true }, hp = 300000 })
ham.spicySalmon = ham.Item.new(86073, "Spicy Salmon", { buffFood = true, buff = { hit = true }, hp = 300000, mp = 300000 })
ham.spicyVegetableChips = ham.Item.new(86074, "Spicy Vegetable Chips", { buffFood = true, buff = { expertise = true }, hp = 300000, mp = 300000 })
ham.squirmyDelight = ham.Item.new(88388, "Squirmy Delight", { buffFood = true, buff = { other = true } })
ham.steamedCrabSurprise = ham.Item.new(74653, "Steamed Crab Surprise", { buffFood = true, buff = { spi = true }, hp = 300000, mp = 300000 })
ham.steamingGoatNoodles = ham.Item.new(104341, "Steaming Goat Noodles", { buffFood = true, buff = { haste = true }, hp = 300000 })
ham.stuffedLushrooms = ham.Item.new(101749, "Stuffed Lushrooms", { buffFood = true, buff = { sta = true }, hp = 300000, mp = 300000 })
ham.swirlingMistSoup = ham.Item.new(74644, "Swirling Mist Soup", { buffFood = true, buff = { int = true }, hp = 200000, mp = 200000 })
ham.tangyYogurt = ham.Item.new(81409, "Tangy Yogurt", { buffFood = true, buff = { haste = true }, hp = 300000 })
ham.tigerBrewOfAdversity = ham.Item.new(89597, "Tiger Brew of Adversity", { buffFood = true, buff = { agi = true }, hp = 3000, mp = 3000 })
ham.tigerBrewOfFallenBlossoms = ham.Item.new(89600, "Tiger Brew of Fallen Blossoms", { buffFood = true, buff = { agi = true }, hp = 19000, mp = 13000 })
ham.tigerBrewOfMeditation = ham.Item.new(89599, "Tiger Brew of Meditation", { buffFood = true, buff = { agi = true }, hp = 7500, mp = 7200 })
ham.tigerBrewOfPilgrimage = ham.Item.new(89598, "Tiger Brew of Pilgrimage", { buffFood = true, buff = { agi = true }, hp = 6500, mp = 4200 })
ham.tigerBrewOfSerenity = ham.Item.new(89601, "Tiger Brew of Serenity", { buffFood = true, buff = { agi = true }, hp = 67500, mp = 45000 })
ham.toastedFishJerky = ham.Item.new(81402, "Toasted Fish Jerky", { buffFood = true, buff = { crit = true }, hp = 200000 })
ham.twinFishPlatter = ham.Item.new(74655, "Twin Fish Platter", { buffFood = true, buff = { sta = true }, hp = 300000, mp = 300000 })
ham.valleyStirFry = ham.Item.new(74647, "Valley Stir Fry", { buffFood = true, buff = { agi = true }, hp = 300000, mp = 300000 })
ham.whaleSharkCaviar = ham.Item.new(98123, "Whale Shark Caviar", { buffFood = true, buff = { crit = true }, hp = 300000 })
ham.wildfowlGinsengSoup = ham.Item.new(86070, "Wildfowl Ginseng Soup", { buffFood = true, buff = { hit = true }, hp = 300000, mp = 300000 })
ham.wildfowlRoast = ham.Item.new(74654, "Wildfowl Roast", { buffFood = true, buff = { sta = true }, hp = 200000, mp = 200000 })
ham.yakCheeseCurds = ham.Item.new(81401, "Yak Cheese Curds", { buffFood = true, buff = { haste = true }, hp = 200000 })

-- Mists - dual restore (health AND mana, no stats)
ham.conjuredManaBuns = ham.Item.new(80618, "Conjured Mana Buns", { conjured = true, hp = 300000, mp = 300000, retail = { hpPct = 100, mpPct = 100 } }) -- Conjured Mana Fritter on Retail
ham.conjuredManaPudding = ham.Item.new(80610, "Conjured Mana Pudding", { conjured = true, hp = 300000, mp = 300000, retail = { hpPct = 100, mpPct = 100 } })
ham.freezeDriedHyenaJerky = ham.Item.new(98116, "Freeze-Dried Hyena Jerky", { hp = 200000, mp = 200000, retail = { hpPct = 60, mpPct = 60 } })
ham.ginsengTea = ham.Item.new(75026, "Ginseng Tea", { hp = 200000, mp = 200000, retail = { scaled = true } })
ham.kRE = ham.Item.new(98111, "K.R.E.", { hp = 200000, mp = 200000, retail = { hpPct = 60, mpPct = 60 } })
ham.lemonFlowerPudding = ham.Item.new(108920, "Lemon Flower Pudding", { hp = 300000, mp = 300000, retail = { hpPct = 100, mpPct = 100 } })
ham.madBrewersBreakfast = ham.Item.new(75038, "Mad Brewer's Breakfast", { buffFood = true, buff = { str = true }, hp = 300000, mp = 300000 })
ham.megaFood4000 = ham.Item.new(80239, "Mega Food 4000", { buffFood = true, buff = { int = true }, scaled = true })
ham.perfectlyCookedInstantNoodles = ham.Item.new(86026, "Perfectly Cooked Instant Noodles", { hp = 200000, mp = 200000, retail = { hpPct = 100, mpPct = 100 } })
ham.perpetualLeftovers = ham.Item.new(87253, "Perpetual Leftovers")
ham.scorpionCrunchies = ham.Item.new(98118, "Scorpion Crunchies", { hp = 200000, mp = 200000, retail = { hpPct = 60, mpPct = 60 } })

-- Mists - plain food (no stats), reskins of the same restore-only mechanic
ham.ancientShawl = ham.Item.new(103644, "Ancient Shawl")
ham.barnacleBouillabaisse = ham.Item.new(82449, "Barnacle Bouillabaisse", { hp = 300000, retail = { hpPct = 80 } })
ham.batteredCarp = ham.Item.new(74609, "Battered Carp", { hp = 22500, retail = { scaled = true } })
ham.chiltonStilton = ham.Item.new(81921, "Chilton Stilton", { hp = 300000, retail = { hpPct = 80 } })
ham.cornmealBiscuit = ham.Item.new(82450, "Cornmeal Biscuit", { hp = 200000, retail = { hpPct = 80 } })
ham.crispyDojaniEel = ham.Item.new(81175, "Crispy Dojani Eel", { hp = 200000, retail = { scaled = true } })
ham.fishCake = ham.Item.new(74641, "Fish Cake", { hp = 300000, retail = { hpPct = 80 } })
ham.freshBread = ham.Item.new(86508, "Fresh Bread", { hp = 200000, retail = { scaled = true } })
ham.frybread = ham.Item.new(82451, "Frybread", { hp = 300000, retail = { hpPct = 80 } })
ham.humongousFungus = ham.Item.new(81916, "Humongous Fungus", { hp = 300000, retail = { hpPct = 80 } })
ham.krasarangFritters = ham.Item.new(85504, "Krasarang Fritters", { hp = 200000, retail = { scaled = true } })
ham.muttonStew = ham.Item.new(81917, "Mutton Stew", { hp = 200000, retail = { scaled = true } })
ham.pepperedPuffball = ham.Item.new(81889, "Peppered Puffball", { hp = 200000, retail = { scaled = true } })
ham.pickledPigsSnout = ham.Item.new(81918, "Pickled Pig's Snout", { hp = 300000, retail = { hpPct = 80 } })
ham.plumpFig = ham.Item.new(81920, "Plump Fig", { hp = 300000, retail = { hpPct = 80 } })
ham.redRaspberry = ham.Item.new(81919, "Red Raspberry", { hp = 200000, retail = { hpPct = 80 } })
ham.redridgeRoquefort = ham.Item.new(81922, "Redridge Roquefort", { hp = 200000, retail = { scaled = true } })
ham.rootVeggieStew = ham.Item.new(88398, "Root Veggie Stew", { hp = 300000, retail = { hpPct = 80 } })
ham.slicedPeaches = ham.Item.new(86057, "Sliced Peaches", { hp = 200000, retail = { scaled = true } })
ham.smokedSquidBelly = ham.Item.new(82448, "Smoked Squid Belly", { hp = 200000, retail = { scaled = true } })
ham.sourGreenApple = ham.Item.new(58264, "Sour Green Apple", { hp = 67500, retail = { hpPct = 80 } })
ham.thickCutBacon = ham.Item.new(90135, "Thick-Cut Bacon", { hp = 300000, retail = { hpPct = 80 } })
ham.tortoiseJerky = ham.Item.new(83097, "Tortoise Jerky", { hp = 200000, retail = { scaled = true } })

-- Forever - plain food
ham.carrotSalad = ham.Item.new(278122, "Carrot Salad", { hp = 2688 }) -- Forever only
ham.savoryShendralarSteak = ham.Item.new(260627, "Savory Shen'dralar Steak", { hp = 2688 }) -- Forever only
ham.stuffedPumpkin = ham.Item.new(260628, "Stuffed Pumpkin", { hp = 2688 }) -- Forever only
ham.garnishedRiceCake = ham.Item.new(260625, "Garnished Rice Cake", { hp = 1740 }) -- Forever only
ham.hyjalBerries = ham.Item.new(249796, "Hyjal Berries", { hp = 1740 }) -- Forever only
ham.pristinePeach = ham.Item.new(260624, "Pristine Peach", { hp = 1740 }) -- Forever only
ham.candiedFruitSampler = ham.Item.new(260623, "Candied Fruit Sampler", { hp = 1096.2 }) -- Forever only
ham.fruitPlatter = ham.Item.new(278120, "Fruit Platter", { hp = 1096.2 }) -- Forever only
ham.richBroth = ham.Item.new(278118, "Rich Broth", { hp = 1096.2 }) -- Forever only
ham.lightningInABottle = ham.Item.new(248613, "Lightning in a Bottle", { hp = 691.2 }) -- Forever only
ham.smokedSausage = ham.Item.new(278121, "Smoked Sausage", { hp = 691.2 }) -- Forever only
ham.gustberryPie = ham.Item.new(252026, "Gustberry Pie", { hp = 306.6 }) -- Forever only
ham.hardBoiledEggs = ham.Item.new(278117, "Hard Boiled Eggs", { hp = 306.6 }) -- Forever only
ham.hippogryphFlank = ham.Item.new(252029, "Hippogryph Flank", { hp = 306.6 }) -- Forever only
ham.pungentSkycheddar = ham.Item.new(252030, "Pungent Skycheddar", { hp = 306.6 }) -- Forever only
ham.redDeliciousStormapple = ham.Item.new(252032, "Red Delicious Stormapple", { hp = 306.6 }) -- Forever only
ham.breadWithButter = ham.Item.new(278119, "Bread with Butter", { hp = 75.6 }) -- Forever only
ham.freshGustberryBread = ham.Item.new(252028, "Fresh Gustberry Bread", { hp = 75.6 }) -- Forever only
ham.galestriderJerky = ham.Item.new(252022, "Galestrider Jerky", { hp = 75.6 }) -- Forever only
ham.galesweptForestshroom = ham.Item.new(267474, "Galeswept Forestshroom", { hp = 75.6 }) -- Forever only
ham.yesterdaysLeftovers = ham.Item.new(278569, "Yesterday's Leftovers", { hp = 75.6 }) -- Forever only
ham.zaalanarrSharp = ham.Item.new(252023, "Zaalanarr Sharp", { hp = 75.6 }) -- Forever only
ham.nutritiousSlimeSludge = ham.Item.new(278265, "Nutritious Slime Sludge", { hp = 39 }) -- Forever only

-- Forever - Nutritious food and Filet o' Flank, buff food
ham.filetOFlank = ham.Item.new(238638, "Filet o' Flank", { buffFood = true, buff = { sta = true, agi = true }, hp = 2550 }) -- Forever only
ham.soaringPamplona = ham.Item.new(250066, "Soaring Pamplona", { buffFood = true, buff = { int = true }, hp = 2688 }) -- Forever only
ham.batHachee = ham.Item.new(250067, "Bat Hachee", { buffFood = true, buff = { int = true }, hp = 2688 }) -- Forever only
ham.savoryTurtleStew = ham.Item.new(250068, "Savory Turtle Stew", { buffFood = true, buff = { sta = true }, hp = 2688 }) -- Forever only
ham.flankAuPoivre = ham.Item.new(250069, "Flank au Poivre", { buffFood = true, buff = { agi = true }, hp = 2688 }) -- Forever only
ham.bearBruscitti = ham.Item.new(250070, "Bear Bruscitti", { buffFood = true, buff = { str = true }, hp = 2688 }) -- Forever only
ham.steamingStagSteak = ham.Item.new(250071, "Steaming Stag Steak", { buffFood = true, buff = { str = true }, hp = 2688 }) -- Forever only
ham.swiftstrikeSteak = ham.Item.new(250072, "Swiftstrike Steak", { buffFood = true, buff = { agi = true }, hp = 2688 }) -- Forever only
ham.prehistoricPulledRaptor = ham.Item.new(250075, "Prehistoric Pulled Raptor", { buffFood = true, buff = { int = true }, hp = 2688 }) -- Forever only
ham.sweetpawJam = ham.Item.new(267341, "Sweetpaw Jam", { buffFood = true, buff = { other = true }, hp = 2688 }) -- Forever only
ham.savoryStagSliders = ham.Item.new(250065, "Savory Stag Sliders", { buffFood = true, buff = { str = true }, hp = 1740 }) -- Forever only
ham.raptorRouladen = ham.Item.new(250076, "Raptor Rouladen", { buffFood = true, buff = { int = true }, hp = 1740 }) -- Forever only
ham.platedArmorfish = ham.Item.new(286152, "Plated Armorfish", { buffFood = true, buff = { armor = true }, hp = 1740 }) -- Forever only
ham.ragingRaptorRibs = ham.Item.new(250073, "Raging Raptor Ribs", { buffFood = true, buff = { int = true }, hp = 1096.2 }) -- Forever only
ham.bearBrisket = ham.Item.new(250074, "Bear Brisket", { buffFood = true, buff = { str = true }, hp = 1096.2 }) -- Forever only
ham.giantScrambledEggs = ham.Item.new(250078, "Giant Scrambled Eggs", { buffFood = true, buff = { sta = true }, hp = 1096.2 }) -- Forever only
ham.brinySeafoodStew = ham.Item.new(274971, "Briny Seafood Stew", { buffFood = true, buff = { sp = true }, hp = 1096.2 }) -- Forever only
ham.plainOlPaletusk = ham.Item.new(274976, "Plain Ol' Paletusk", { buffFood = true, buff = { str = true }, hp = 1096.2 }) -- Forever only
ham.expiringCrabCake = ham.Item.new(268912, "Expiring Crab Cake", { buffFood = true, buff = { sta = true }, hp = 306.6 }) -- Forever only
ham.expiringCrocoliskSteak = ham.Item.new(268913, "Expiring Crocolisk Steak", { buffFood = true, buff = { sta = true }, hp = 306.6 }) -- Forever only
ham.twiceSpicedRaptorSlice = ham.Item.new(250077, "Twice-Spiced Raptor Slice", { buffFood = true, buff = { int = true }, hp = 306.6 }) -- Forever only
ham.breakfastOmelette = ham.Item.new(250080, "Breakfast Omelette", { buffFood = true, buff = { sta = true }, hp = 306.6 }) -- Forever only
ham.tastyRaptorBites = ham.Item.new(250079, "Tasty Raptor Bites", { buffFood = true, buff = { int = true }, hp = 75.6 }) -- Forever only
ham.skywallSouffle = ham.Item.new(263509, "Skywall Souffle", { buffFood = true, buff = { sta = true }, hp = 75.6 }) -- Forever only
ham.pincerBites = ham.Item.new(263512, "Pincer Bites", { buffFood = true, buff = { int = true }, hp = 75.6 }) -- Forever only
ham.clamLinguine = ham.Item.new(250081, "Clam Linguine", { buffFood = true, buff = { sta = true }, hp = 2688 }) -- Forever only
-- Nutritious on Forever, plain or with another buff on the other flavors
ham.undermineClamChowderForever = ham.Item.new(16766, "Undermine Clam Chowder", { buffFood = true, buff = { sta = true }, hp = 1740 })
ham.clamChowderForever = ham.Item.new(5526, "Clam Chowder", { buffFood = true, buff = { sta = true }, hp = 306.6 })
ham.boiledClamsForever = ham.Item.new(5525, "Boiled Clams", { buffFood = true, buff = { sta = true }, hp = 75.6 })
ham.cookedCrabClawForever = ham.Item.new(2682, "Cooked Crab Claw", { buffFood = true, buff = { int = true }, hp = 75.6 })
ham.bakedSalmonForever = ham.Item.new(13935, "Baked Salmon", { buffFood = true, buff = { sp = true }, hp = 2688 })
ham.lobsterStewForever = ham.Item.new(13933, "Lobster Stew", { buffFood = true, buff = { sp = true }, hp = 2688 })
ham.poachedSunscaleSalmonForever = ham.Item.new(13932, "Poached Sunscale Salmon", { buffFood = true, buff = { ap = true }, hp = 2688 })
ham.spinefinHalibutForever = ham.Item.new(8957, "Spinefin Halibut", { buffFood = true, buff = { fishing = true }, hp = 1740 })
ham.filetOfRedgillForever = ham.Item.new(13930, "Filet of Redgill", { buffFood = true, buff = { fishing = true }, hp = 1740 })
ham.spottedYellowtailForever = ham.Item.new(6887, "Spotted Yellowtail", { buffFood = true, buff = { sp = true }, hp = 1740 })
ham.mithrilHeadTroutForever = ham.Item.new(8364, "Mithril Head Trout", { buffFood = true, buff = { ap = true }, hp = 1096.2 })
ham.rockscaleCodForever = ham.Item.new(4594, "Rockscale Cod", { buffFood = true, buff = { fishing = true }, hp = 1096.2 })
ham.bristleWhiskerCatfishForever = ham.Item.new(4593, "Bristle Whisker Catfish", { buffFood = true, buff = { fishing = true }, hp = 691.2 })
ham.succulentPorkRibsForever = ham.Item.new(2685, "Succulent Pork Ribs", { buffFood = true, buff = { str = true }, hp = 691.2 })
ham.longjawMudSnapperForever = ham.Item.new(4592, "Longjaw Mud Snapper", { buffFood = true, buff = { ap = true }, hp = 691.2 })
ham.westfallStewForever = ham.Item.new(733, "Westfall Stew", { buffFood = true, buff = { other = true }, hp = 306.6 })
ham.slitherskinMackerelForever = ham.Item.new(787, "Slitherskin Mackerel", { buffFood = true, buff = { ap = true }, hp = 306.6 })
ham.lochFrenzyDelightForever = ham.Item.new(6316, "Loch Frenzy Delight", { buffFood = true, buff = { fishing = true }, hp = 75.6 })
ham.rainbowFinAlbacoreForever = ham.Item.new(5095, "Rainbow Fin Albacore", { buffFood = true, buff = { sp = true }, hp = 75.6 })
ham.smokedBearMeatForever = ham.Item.new(6890, "Smoked Bear Meat", { buffFood = true, buff = { str = true }, hp = 75.6 })
ham.brilliantSmallfishForever = ham.Item.new(6290, "Brilliant Smallfish", { buffFood = true, buff = { ap = true }, hp = 75.6 })
ham.roastedBoarMeatForever = ham.Item.new(2681, "Roasted Boar Meat", { buffFood = true, buff = { str = true }, hp = 75.6 })

-- Forever - health and mana, shared with Core/Drink.lua's Forever list
ham.ketharasHyjalStew = ham.Item.new(262433, "Ketharas' Hyjal Stew", { hp = 5514, mp = 5514 }) -- Forever only
ham.restorativeBread = ham.Item.new(282018, "Restorative Bread", { hpPct = 100, mpPct = 100 }) -- Forever only

-- Older food (GLOSSARY.md), Retail only: by stat ("hp" for food, "mp" for drink) its items by id,
-- and each item's place in the normal and in the weakest-first order. Built once, the lists never
-- change.
local olderFood

-- The items of an entry in an expansion block: one item, or a { } group of the same strength.
local function itemsIn(entry)
  return entry.getId and { entry } or entry
end

-- From a list of expansion blocks, newest first, each strongest first with { } groups of the same
-- strength (Core/Food/Retail.lua). Normally each expansion's dual-restore items, those on the other
-- list too, go before its plain ones. Weakest first starts with the oldest expansion's last group;
-- a group shares one place.
local function orderOlder(blocks, onOtherList)
  local items = {}
  for _, block in ipairs(blocks) do
    local plain = {}
    for _, entry in ipairs(block) do
      for _, item in ipairs(itemsIn(entry)) do
        table.insert(onOtherList[item] and items or plain, item)
      end
    end
    for _, item in ipairs(plain) do table.insert(items, item) end
  end

  local byId, normalPlaces = {}, {}
  for i, item in ipairs(items) do byId[item.getId()], normalPlaces[item] = item, i end

  local weakestPlaces, place = {}, 0
  for b = #blocks, 1, -1 do
    for e = #blocks[b], 1, -1 do
      place = place + 1
      for _, item in ipairs(itemsIn(blocks[b][e])) do weakestPlaces[item] = place end
    end
  end
  return { byId = byId, normalPlaces = normalPlaces, weakestPlaces = weakestPlaces }
end

local function itemsOf(blocks)
  local set = {}
  for _, block in ipairs(blocks) do
    for _, entry in ipairs(block) do
      for _, item in ipairs(itemsIn(entry)) do set[item] = true end
    end
  end
  return set
end

local function olderFoodOf(stat)
  if not olderFood then
    local food, drink = ham.getOlderFoodForRetail(), ham.getOlderDrinkForRetail()
    olderFood = { hp = orderOlder(food, itemsOf(drink)), mp = orderOlder(drink, itemsOf(food)) }
  end
  return olderFood[stat]
end

-- The ids of the items in the bags, the reagent bag included: { [itemId] = true }. The bags don't
-- change within a frame, so all the macros of an update share one look at them.
local heldIds, heldAt
local function idsInBags()
  local now = GetTime()
  if heldAt == now then return heldIds end
  heldIds, heldAt = {}, now
  for bag = 0, NUM_TOTAL_EQUIPPED_BAG_SLOTS do
    for slot = 1, C_Container.GetContainerNumSlots(bag) do
      local id = C_Container.GetContainerItemID(bag, slot)
      if id then heldIds[id] = true end
    end
  end
  return heldIds
end

-- Adds the older food (stat "hp") or drink ("mp") the bags hold below the current expansion's list.
-- Only what they hold: the older lists are far longer than the current one, and asking the client
-- about each of their items made a bag change several times slower.
function ham.withOlderFood(list, stat)
  local older, held = olderFoodOf(stat), {}
  for id in pairs(idsInBags()) do
    if older.byId[id] then table.insert(held, older.byId[id]) end
  end
  table.sort(held, function(a, b) return older.normalPlaces[a] < older.normalPlaces[b] end)
  for _, item in ipairs(held) do table.insert(list, item) end
  return list
end

-- The flavor's whole food list, best first, before any option; of Retail's older food only what the
-- bags hold.
function ham.allFood()
  if ham.isRetail and ham.getFoodForRetail then return ham.withOlderFood(ham.getFoodForRetail(), "hp") end
  if ham.isClassic and ham.getFoodForClassic then return ham.getFoodForClassic() end
  if ham.isTBC and ham.getFoodForTBC then return ham.getFoodForTBC() end
  if ham.isWrath and ham.getFoodForWrath then return ham.getFoodForWrath() end
  if ham.isCata and ham.getFoodForCata then return ham.getFoodForCata() end
  if ham.isMop and ham.getFoodForMists then return ham.getFoodForMists() end
  if ham.isForever and ham.getFoodForForever then return ham.getFoodForForever() end
  return {}
end

-- What an item restores under this key ("hp", "mpPct", ...), nil when it follows the level.
local function amountOf(item, key)
  if item.restores.scaled then return nil end
  return item.restores[key]
end

-- By group (conjured, older, the rest; comparable before not), the lowest rank first, then list order.
local function weaker(a, b)
  if a.group ~= b.group then return a.group < b.group end
  if a.rank ~= b.rank then return a.rank < b.rank end
  return a.index < b.index
end

-- Weakest food first (and drink, by mana): a copy of a food or drink list with its items that
-- aren't buff food ranked by what they restore of stat ("hp" or "mp"), the least first. Conjured
-- items go first, their weakest first, then Retail's older food, the oldest expansion first, then
-- the rest that can be compared, then those that can't, in list order. Ties keep the list order. A
-- list is ranked by flat amounts, or by shares where it has none (Retail); a share in a list of flat
-- amounts, a level-scaled amount or none at all can't be compared. Buff food keeps its place in the list: ham.orderBuffFood places it afterwards.
function ham.weakestFirst(list, stat)
  local key = stat .. "Pct"
  local olderPlaces = ham.isRetail and olderFoodOf(stat).weakestPlaces or {}
  for _, item in ipairs(list) do
    if not olderPlaces[item] and amountOf(item, stat) then
      key = stat
      break
    end
  end

  local slots, ranked = {}, {}
  for i, item in ipairs(list) do
    if not item.hasTag("buffFood") then
      -- groups: 0 and 1 conjured, 2 older food by its place, 3 and 4 the rest by amount; 1 and 4
      -- can't be compared
      local rank, group = olderPlaces[item], 2
      if not rank then
        rank = amountOf(item, key)
        group = item.hasTag("conjured") and 0 or 3
        if rank == nil then group = group + 1 end
      end
      table.insert(slots, i)
      table.insert(ranked, { item = item, group = group, rank = rank or 0, index = i })
    end
  end
  table.sort(ranked, weaker)

  local result = {}
  for i, item in ipairs(list) do result[i] = item end
  for n, slot in ipairs(slots) do result[slot] = ranked[n].item end
  return result
end

-- Return a prioritized list of food items for the current client, best first or, with "Weakest
-- Food First", weakest first, buff food placed by the food buff. `settings` is the set of food and
-- drink settings to pick with (Core/DB.lua), ham.FOOD_SETTINGS when nil.
function ham.getFood(settings)
  local list = ham.allFood()
  if ham.foodOption(settings, "weakestFoodFirst") then list = ham.weakestFirst(list, "hp") end
  return ham.orderBuffFood(list, ham.hasFoodBuff, settings)
end
