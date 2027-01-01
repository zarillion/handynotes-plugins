-------------------------------------------------------------------------------
---------------------------------- NAMESPACE ----------------------------------
-------------------------------------------------------------------------------
local ADDON_NAME, ns = ...
if select(4, GetBuildInfo()) < 120200 then return end

local Class = ns.Class
local L = ns.locale
local Map = ns.Map

local Collectible = ns.node.Collectible
local Rare = ns.node.Rare
local RareElite = ns.node.RareElite
local SkyridingGlyph = ns.node.SkyridingGlyph
local Treasure = ns.node.Treasure

local Achievement = ns.reward.Achievement
local Currency = ns.reward.Currency
local Decor = ns.reward.Decor
local Item = ns.reward.Item
local Mount = ns.reward.Mount
local Pet = ns.reward.Pet
local Recipe = ns.reward.Recipe
local Reputation = ns.reward.Reputation
local Section = ns.reward.Section
local Spacer = ns.reward.Spacer
local Toy = ns.reward.Toy
local Transmog = ns.reward.Transmog

local Entrance = ns.poi.Entrance
local POI = ns.poi.POI

-------------------------------------------------------------------------------

local map = Map({id = 2587, settings = true})
local corewayUpper = Map({id = 2728, secret = true})
local corewayLower = Map({id = 2729, secret = true})

-------------------------------------------------------------------------------
------------------------------------ RARES ------------------------------------
-------------------------------------------------------------------------------

local sharedRareDrops = {
    Spacer(),
    Section(L['shared_drops']),
    Mount({item = 291497, id = 3210}), -- Fractalite Flyer
    Mount({item = 276463, id = 3049}) -- Raging Bloodshard
}

map.nodes[81205110] = Rare({
    id = 262567,
    quest = 98207,
    rewards = {
        Achievement({id = 63209, criteria = 114827}),
        Reputation({id = 2810, gain = 50, quest = 99716}),
        Transmog({item = 288648, type = L['1h_axe']}), -- Lenticle's Right Hand
        Transmog({item = 288634, type = L['cloth']}), -- Lenticle's Distorted Robes
        unpack(sharedRareDrops)
    }
}) -- Lenticle, the Manifest Abyss

map.nodes[84506330] = Rare({
    id = 262568,
    quest = 99311,
    note = L['deep_lost_captive_note'],
    rewards = {
        Achievement({id = 63209, criteria = 114828}),
        Reputation({id = 2810, gain = 50, quest = 99311}),
        unpack(sharedRareDrops)
    }
}) -- Deep-Lost Captive

map.nodes[67206910] = Rare({
    id = 262569,
    quest = 98211,
    rewards = {
        Achievement({id = 63209, criteria = 114829}),
        Reputation({id = 2810, gain = 50, quest = 99725}),
        Transmog({item = 288639, type = L['leather']}), -- Glowworm Galoshes
        unpack(sharedRareDrops)
    }
}) -- Fractzhon

map.nodes[71308500] = Rare({
    id = 262570,
    quest = 99314,
    rewards = {
        Achievement({id = 63209, criteria = 114830}),
        Reputation({id = 2810, gain = 50, quest = 99732}),
        Transmog({item = 288654, type = L['polearm']}), -- Crystalline Halberd
        Transmog({item = 288644, type = L['mail']}), -- Crystal-Gorger's Bracelets
        unpack(sharedRareDrops)
    }
}) -- Obsid the Fractured

map.nodes[55006820] = Rare({
    id = 262571,
    quest = 98214,
    note = L['protocrystallis_note'],
    rewards = {
        Achievement({id = 63209, criteria = 114831}),
        Reputation({id = 2810, gain = 50, quest = 99736}),
        Transmog({item = 288642, type = L['mail']}), -- Mantleglass Chainrobe
        unpack(sharedRareDrops)
    }
}) -- Protocrystallis

map.nodes[37607050] = Rare({
    id = 262572,
    quest = 99285,
    location = L['in_cave'],
    rewards = {
        Achievement({id = 63209, criteria = 114832}),
        Reputation({id = 2810, gain = 50, quest = 99760}),
        Transmog({item = 288655, type = L['staff']}), -- The Unsleeping Crag's Toothpick
        Transmog({item = 288645, type = L['plate']}), -- Azerite Giant's Stompers
        unpack(sharedRareDrops)
    },
    pois = {Entrance({points = {40007120}, icon = 'door_down'})}
}) -- The Unsleeping Crag

map.nodes[18507470] = Rare({
    id = 262573,
    quest = 99315,
    note = L['gloog_note'],
    rewards = {
        Achievement({id = 63209, criteria = 114833}),
        Reputation({id = 2810, gain = 50, quest = 99761}),
        Transmog({item = 288635, type = L['cloth']}), -- Shimmering Nightcap
        Transmog({item = 288658, type = L['warglaive']}), -- Warglaive of Pain
        unpack(sharedRareDrops)
    }
}) -- Gloog

map.nodes[24104630] = Rare({
    id = 262574,
    quest = 99293,
    rewards = {
        Achievement({id = 63209, criteria = 114834}),
        Reputation({id = 2810, gain = 50, quest = 99762}),
        Transmog({item = 288640, type = L['leather']}), -- Flayerhide Epaulets
        Transmog({item = 288653, type = L['2h_mace']}), -- Titan Attendant's Enforcer
        unpack(sharedRareDrops)
    }
}) -- Aurak the Earthen-Bane

map.nodes[66503080] = Rare({
    id = 262575,
    quest = 99297,
    rewards = {
        Achievement({id = 63209, criteria = 114835}),
        Reputation({id = 2810, gain = 50, quest = 99763}),
        Transmog({item = 288656, type = L['offhand']}), -- Riftwatcher's Focus
        Transmog({item = 288643, type = L['mail']}), -- Riftwatcher's Mail Spaulders
        unpack(sharedRareDrops)
    }
}) -- Riftwatcher Chorlius

map.nodes[38803090] = Rare({
    id = 262576,
    quest = 99298,
    rewards = {
        Achievement({id = 63209, criteria = 114836}),
        Reputation({id = 2810, gain = 50, quest = 99764}),
        Item({item = 288632, type = L['ring']}), -- Riftbender's Annulet
        Transmog({item = 288647, type = L['plate']}), -- Riftbender's Plate Wristguards
        unpack(sharedRareDrops)
    }
}) -- Riftbender Tozhae

map.nodes[31405530] = Rare({
    id = 262577,
    quest = 99299,
    rewards = {
        Achievement({id = 63209, criteria = 114837}),
        Reputation({id = 2810, gain = 50, quest = 99765}),
        Item({item = 288633, type = L['neck']}), -- Eye of Lombercrysh
        Transmog({item = 288636, type = L['cloth']}), -- Azerite-Soaked Shoulderpads
        unpack(sharedRareDrops)
    }
}) -- Lombercrysh

map.nodes[30402100] = Rare({
    id = 262578,
    quest = 99316,
    rewards = {
        Achievement({id = 63209, criteria = 114838}),
        Reputation({id = 2810, gain = 50, quest = 99766}),
        Transmog({item = 288631, type = L['cloak']}), -- Drape of the Worldcore Wanderer
        Transmog({item = 288638, type = L['leather']}), -- Slabstone-Studded Tunic
        unpack(sharedRareDrops)
    }
}) -- Slabslate

map.nodes[58107150] = Rare({
    id = 262640,
    quest = 99302,
    location = L['in_building'],
    rewards = {
        -- Both enemies count toward one displayed achievement criterion.
        Achievement({id = 63209, criteria = {114844, 114845}, oneline = true}),
        Reputation({id = 2810, gain = 50, quest = 99767}),
        Transmog({item = 288641, type = L['leather']}), -- Studded Bracers of Maragaz
        Transmog({item = 288652, type = L['1h_sword']}), -- Ruined Maragaz Shortsword
        unpack(sharedRareDrops)
    },
    pois = {Entrance({points = {59807160}, icon = 'door_down'})}
}) -- Famished of Maragaz

map.nodes[32306580] = Rare({
    id = 262651,
    quest = 99304,
    rewards = {
        Achievement({id = 63209, criteria = 120288}),
        Reputation({id = 2810, gain = 50, quest = 99768}),
        Item({item = 288660, type = L['trinket']}), -- Crystalline Snail's Shell
        Item({item = 288661, type = L['trinket']}), -- Vial of Snail Slime
        Mount({item = 288956, id = 3181}), -- Spawn of Quicksliver
        unpack(sharedRareDrops)
    }
}) -- Quicksliver

map.nodes[24203740] = Rare({
    id = 262581,
    quest = 99305,
    rewards = {
        Achievement({id = 63209, criteria = 114839}),
        Reputation({id = 2810, gain = 50, quest = 99769}),
        Transmog({item = 288649, type = L['1h_axe']}), -- Mantleglass Labrys
        Transmog({item = 288650, type = L['dagger']}), -- Mantleglass Stiletto
        unpack(sharedRareDrops)
    }
}) -- Pressurewrought

map.nodes[68903830] = RareElite({
    id = 262664,
    quest = 100135,
    note = L['kyanaxx_note'],
    rewards = {
        Item({item = 290287, quest = 100135}),
        Reputation({id = 2810, gain = 50, quest = 100220}),
        Transmog({item = 291851, type = L['mail']}) -- Wandering Drake's Boots
    }
}) -- Kyanaxx

-------------------------------------------------------------------------------
---------------------------------- TREASURES ----------------------------------
-------------------------------------------------------------------------------

map.nodes[59202670] = Treasure({
    quest = 96551,
    rewards = {
        Achievement({id = 63232, criteria = 114870}),
        Reputation({id = 2810, gain = 50, quest = 96551}),
        Toy({item = 286718}) -- Peculiar Pocket Portal
    }
}) -- Peculiar Void Anomaly

map.nodes[46103910] = Treasure({
    quest = 95633,
    rewards = {
        Achievement({id = 63232, criteria = 114871}),
        Reputation({id = 2810, gain = 50, quest = 95633}),
        Decor({item = 291769}) -- Chipped Titan Orb
    }
}) -- Cracked Titan Orb

map.nodes[41001800] = Treasure({
    quest = 95634,
    location = L['in_cave'],
    rewards = {
        Achievement({id = 63232, criteria = 114872}),
        Reputation({id = 2810, gain = 50, quest = 95634}),
        Item({item = 286723, type = L['trinket']}) -- Vintage Gleaming Libram
    }
}) -- Makeshift Healing Kit

map.nodes[23505690] = Treasure({
    quest = 95635,
    rewards = {
        Achievement({id = 63232, criteria = 114873}),
        Reputation({id = 2810, gain = 50, quest = 95635}),
        Pet({item = 286557, id = 5182}) -- Crush
    }
}) -- Secret Stockpile

map.nodes[66600640] = Treasure({
    quest = 95636,
    rewards = {
        Achievement({id = 63232, criteria = 114874}),
        Reputation({id = 2810, gain = 50, quest = 95636}),
        Item({item = 291773}) -- A Letter to the Future
    }
}) -- Timeworn Capsule

map.nodes[81904640] = Treasure({
    quest = 95876,
    rewards = {
        Achievement({id = 63232, criteria = 114875}),
        Reputation({id = 2810, gain = 50, quest = 95876}),
        Currency({id = 3316, count = 200}) -- Voidlight Marl
    }
}) -- Void Locker

map.nodes[73206530] = Treasure({
    quest = 95877,
    rewards = {
        Achievement({id = 63232, criteria = 114876}),
        Reputation({id = 2810, gain = 50, quest = 95877}),
        Transmog({item = 287052, type = L['bow']}) -- Recurve of the Lost Edict
    }
}) -- Misplaced Acquisant's Lockbox

map.nodes[63706600] = Treasure({
    quest = 95878,
    location = L['in_building'],
    rewards = {
        Achievement({id = 63232, criteria = 114877}),
        Reputation({id = 2810, gain = 50, quest = 95878}),
        Recipe({item = 289313, profession = 202}) -- Schematic: Titan Energy Pylon
    },
    pois = {Entrance({points = {65206530}, icon = 'door_down'})}
}) -- Ancient Construct Tome

map.nodes[66107340] = Treasure({
    quest = 95879,
    rewards = {
        Achievement({id = 63232, criteria = 114878}),
        Reputation({id = 2810, gain = 50, quest = 95879}),
        Item({item = 286769, type = L['ring']}) -- Illuminated Signet
    }
}) -- Last Light in the Dark

map.nodes[57005460] = Treasure({
    quest = 95880,
    rewards = {
        Achievement({id = 63232, criteria = 114879}),
        Reputation({id = 2810, gain = 50, quest = 95880}),
        Item({item = 291772}) -- Dilapidated Statue Head
    }
}) -- Titan Watcher's Head

map.nodes[39207220] = Treasure({
    quest = 96330,
    location = L['in_cave'],
    rewards = {
        Achievement({id = 63232, criteria = 114880}),
        Reputation({id = 2810, gain = 50, quest = 96330}),
        Item({item = 287051}) -- Auspicious Geopearl
    },
    pois = {Entrance({points = {40007120}, icon = 'door_down'})}
}) -- Auspicious Geopearl

map.nodes[34507700] = Treasure({
    quest = 96331,
    location = L['in_cave'],
    rewards = {
        Achievement({id = 63232, criteria = 114881}),
        Reputation({id = 2810, gain = 50, quest = 96331}),
        Toy({item = 286763}) -- Reusable Azerite Geode
    },
    pois = {Entrance({points = {37207290}, icon = 'door_down'})}
}) -- Lone Azerite Vein

map.nodes[88903800] = Treasure({
    quest = 96869,
    note = L['last_vow_of_the_fallen_note'],
    rewards = {
        Achievement({id = 63232, criteria = 114882}),
        Reputation({id = 2810, gain = 50, quest = 96869}),
        Transmog({item = 287048, type = L['shield']}) -- Bulwark of the Last Vow
    }
}) -- Last Vow of the Fallen

map.nodes[84106570] = Treasure({
    quest = 96870,
    rewards = {
        Achievement({id = 63232, criteria = 114883}),
        Reputation({id = 2810, gain = 50, quest = 96870}),
        Transmog({item = 286564, type = L['cloak']}) -- Builder's Lost Towel
    }
}) -- Builder's Lost Towel

map.nodes[21405490] = Treasure({
    quest = 96871,
    rewards = {
        Achievement({id = 63232, criteria = 114884}),
        Reputation({id = 2810, gain = 50, quest = 96871}),
        Currency({id = 3316, count = 200}) -- Voidlight Marl
    }
}) -- Skull of the Outcast

map.nodes[02505650] = Treasure({
    quest = 95637,
    location = L['in_cave'],
    note = L['hidden_deepskar_hoard_note'],
    rewards = {
        Achievement({id = 63232, criteria = 114885}),
        Reputation({id = 2810, gain = 50, quest = 95637}),
        Mount({item = 223500, id = 2206}) -- Waxter
    },
    pois = {Entrance({points = {05205810}, icon = 'door_down'})}
}) -- Hidden Deepskar Hoard

map.nodes[62706380] = Treasure({
    quest = 96448,
    note = L['unstable_shadow_singularity_note'],
    rewards = {
        Achievement({id = 63232, criteria = 114888}),
        Reputation({id = 2810, gain = 50, quest = 96448}),
        Decor({item = 264511}) -- Singularity Core
    },
    pois = {
        POI({points = {74304790}, color = 'Blue', label = L['voidglass_defense_shard']})
    }
}) -- Unstable Shadow Singularity

map.nodes[20501340] = Treasure({
    quest = 96648,
    location = L['in_cave'],
    note = L['sinters_gift_note'],
    rewards = {
        Achievement({id = 63232, criteria = 114889}),
        Reputation({id = 2810, gain = 50, quest = 96648}),
        Pet({item = 287053, id = 5189}) -- Adopted Azerite
    },
    pois = {
        Entrance({points = {18501740}, icon = 'door_down'}),
        POI({points = {17902000}, color = 'Blue', label = L['lost_azerite_pebble']})
    }
}) -- Sinter's Gift

map.nodes[98101580] = Treasure({
    quest = 95638,
    location = L['in_cave'],
    note = L['crystal_encased_bounty_note'],
    rewards = {
        Achievement({id = 64721, criteria = 114886}),
        Reputation({id = 2810, gain = 50, quest = 95638}),
        Recipe({item = 288953, profession = 185}) -- Recipe: Rock Candy
    },
    pois = {Entrance({points = {95301250}, icon = 'door_down'})}
}) -- Crystal-Encased Bounty

-------------------------------------------------------------------------------
------------------------- ONE MUST IMAGINE PORTY HAPPY ------------------------
-------------------------------------------------------------------------------

local portyLocations = {
    {npc = 279559, porty = 43704730, treasure = 39503950, quest = 100098, criteria = 119705},
    {npc = 279558, porty = 19705470, treasure = 15205960, quest = 100097, criteria = 119704},
    {npc = 279560, porty = 71707430, treasure = 73307540, quest = 100099, criteria = 119706},
    {npc = 279556, porty = 81506180, treasure = 84206460, quest = 100095, criteria = 119702},
    {npc = 279557, porty = 79001250, treasure = 82401240, quest = 100096, criteria = 119703}
}

for index, location in ipairs(portyLocations) do
    local focusGroup = 'porty_' .. index
    local number = ns.status.Gray('#' .. index)
    local achievement = Achievement({id = 64567, criteria = location.criteria, oneline = true})

    map.nodes[location.porty] = Collectible({
        id = location.npc,
        group = ns.groups.PORTY_HAPPY,
        icon = 1551374,
        fgroup = focusGroup,
        rlabel = number,
        note = L['porty_note']:format(location.npc),
        quest = location.quest,
        rewards = {achievement}
    })

    map.nodes[location.treasure] = Treasure({
        label = L['teleported_treasure'],
        group = ns.groups.PORTY_HAPPY,
        icon = 'star_chest_b',
        fgroup = focusGroup,
        rlabel = number,
        note = L['teleported_treasure_note']:format(location.npc),
        quest = location.quest,
        rewards = {achievement, Item({item = 287532, quest = location.quest})}
    })
end

-------------------------------------------------------------------------------
--------------------------- EXPLORE THE MANTLE VAULT --------------------------
-------------------------------------------------------------------------------

local explorationLocations = {
    [17601230] = 115438, -- The Piston Field
    [37801870] = 118672, -- Solace Point
    [53002010] = 118673, -- The Archaedas Gate
    [80101320] = 118674, -- Eastern Conduits
    [24003420] = 118675, -- The Bleedout
    [52704590] = 118676, -- Azerite Wastes
    [59703520] = 118677, -- The Devouring Ingress
    [81504440] = 118678, -- Darkwell Terminus
    [80006570] = 118679, -- The Infinite Deep
    [71105050] = 118680, -- Garelloch
    [64807900] = 118681, -- Fractalite Quarry
    [60806940] = 118682, -- Ruins of Maragaz
    [52807990] = 118683, -- Coreway Landing
    [35205390] = 118684, -- Shining Reach
    [27206490] = 118685 -- Rumbleskar (offset from the glyph pin)
}

for coord, criteria in pairs(explorationLocations) do
    map.nodes[coord] = Collectible({
        icon = 8452459,
        group = ns.groups.EXPLORE_MANTLE_VAULT,
        rewards = {Achievement({id = 63387, criteria = criteria})}
    })
end

-------------------------------------------------------------------------------
--------------------------------- BOULDERDASH! --------------------------------
-------------------------------------------------------------------------------

local BoulderDash = Class('BoulderDash', Collectible, {
    icon = 1385913,
    group = ns.groups.BOULDERDASH,
    note = L['boulderdash_note']
})

map.nodes[75485944] = BoulderDash({
    label = '{spell:1286886}',
    quest = 95620,
    fgroup = 'boulder_dash_stones',
    rewards = {Achievement({id = 64758, criteria = 120319})}
}) -- Falling Stones

map.nodes[74895896] = BoulderDash({
    id = 261845,
    fgroup = 'boulder_dash_stones',
    rewards = {
        Achievement({id = 64758, criteria = {120319, 120320}}),
        Decor({item = 293595}) -- Fractalite Pillar
    }
}) -- Capstone: Falling Stones and Falling Boulders

map.nodes[78745482] = BoulderDash({
    label = '{spell:1286886}',
    quest = 95796,
    fgroup = 'boulder_dash_water',
    rewards = {Achievement({id = 64758, criteria = 120318})}
}) -- Falling Water

map.nodes[77515674] = BoulderDash({
    id = 261845,
    quest = 95796,
    fgroup = 'boulder_dash_water',
    rewards = {Achievement({id = 64758, criteria = 120318})}
}) -- Capstone: Falling Water

-------------------------------------------------------------------------------
----------------------------- I JUST WANTED TO LOOK ----------------------------
-------------------------------------------------------------------------------

map.nodes[92903570] = Collectible({
    label = '{achievement:64717}',
    icon = 8469907,
    group = ns.groups.I_JUST_WANTED_TO_LOOK,
    note = L['i_just_wanted_to_look_note'],
    rewards = {Achievement({id = 64717, oneline = true})}
})

-------------------------------------------------------------------------------
-------------------------------- LIMINAL SPACES -------------------------------
-------------------------------------------------------------------------------

local liminalityLocations = {
    {coord = 64214083, quest = 97012, criteria = 115440}, -- Witness the End
    {coord = 86001520, quest = 97051, criteria = 115441}, -- Null Ingress
    {coord = 57467425, quest = 97044, criteria = 115442}, -- When One Door Opens
    {coord = 34015981, quest = 97033, criteria = 115443}, -- Infinite Race
    {coord = 44364254, quest = 97076, criteria = 115444}, -- Shattered Souls
    {coord = 15284004, quest = 98754, criteria = 118101}, -- Grasping a Memory
    {coord = 66495266, quest = 97325, criteria = 118102}, -- Culling the Void Taint
    {coord = 52742423, quest = 97239, criteria = 118103}, -- Enduring Echoes
    {coord = 67616720, quest = 97214, criteria = 118104}, -- Skardyn Night
    {coord = 75893888, quest = 98753, criteria = 118105} -- Eyes in the Darkness
}

for _, location in ipairs(liminalityLocations) do
    map.nodes[location.coord] = Collectible({
        icon = 4226157,
        group = ns.groups.LIMINAL_SPACES,
        note = L['liminal_spaces_note'],
        quest = location.quest,
        rewards = {Achievement({id = 63388, criteria = location.criteria})}
    })
end


-------------------------------------------------------------------------------
------------------------------- SKYRIDING GLYPHS ------------------------------
-------------------------------------------------------------------------------

map.nodes[64507490] = SkyridingGlyph({
    rewards = {Achievement({id = 62848, criteria = 113895})}
}) -- Fractalite Quarry

map.nodes[80906800] = SkyridingGlyph({
    rewards = {Achievement({id = 62848, criteria = 113896})}
}) -- The Infinite Deep

map.nodes[57905040] = SkyridingGlyph({
    rewards = {Achievement({id = 62848, criteria = 113897})}
}) -- Devouring Ingress

map.nodes[28706490] = SkyridingGlyph({
    rewards = {Achievement({id = 62848, criteria = 113898})}
}) -- Rumbleskar

map.nodes[24005660] = SkyridingGlyph({
    rewards = {Achievement({id = 62848, criteria = 113899})}
}) -- Shining Reach

map.nodes[22903000] = SkyridingGlyph({
    rewards = {Achievement({id = 62848, criteria = 113900})}
}) -- The Bleedout

map.nodes[72300830] = SkyridingGlyph({
    rewards = {Achievement({id = 62848, criteria = 113901})}
}) -- The Eastern Conduits

map.nodes[73304480] = SkyridingGlyph({
    rewards = {Achievement({id = 62848, criteria = 113902})}
}) -- Darkwell Terminus

-------------------------------------------------------------------------------
-------------------------------- DATA RECOVERY --------------------------------
-------------------------------------------------------------------------------

local MantleVaultLoreObject = Class('MantleVaultLoreObject', ns.node.LoreObject,
    {group = ns.groups.DATA_RECOVERY})

map.nodes[41101800] = MantleVaultLoreObject({
    quest = 99392,
    location = L['in_cave'],
    rewards = {
        Achievement({id = 64484, criteria = 119582}),
        Reputation({id = 2810, gain = 250, quest = 99392})
    }
}) -- Azerite-Smeared Tablet

map.nodes[74708180] = MantleVaultLoreObject({
    quest = 99393,
    location = L['in_cave'],
    note = L['immured_miner_note'],
    rewards = {
        Achievement({id = 64484, criteria = 119583}),
        Reputation({id = 2810, gain = 250, quest = 99393})
    },
    pois = {
        Entrance({72107890}),
        POI({points = {51508180}, color = 'Blue', label = '{npc:262859}'})
    }
}) -- Immured Miner

map.nodes[55508800] = MantleVaultLoreObject({
    quest = 99394,
    location = L['in_building'],
    note = L['ancient_foremans_log_note'],
    rewards = {
        Achievement({id = 64484, criteria = 119584}),
        Reputation({id = 2810, gain = 250, quest = 99394})
    }
}) -- Ancient Foreman's Log

map.nodes[88603820] = MantleVaultLoreObject({
    quest = 99395,
    rewards = {
        Achievement({id = 64484, criteria = 119585}),
        Reputation({id = 2810, gain = 250, quest = 99395})
    }
}) -- Consecrated Shovel

map.nodes[69904940] = MantleVaultLoreObject({
    quest = 99396,
    location = L['in_building'],
    rewards = {
        Achievement({id = 64484, criteria = 119586}),
        Reputation({id = 2810, gain = 250, quest = 99396})
    }
}) -- Dornogali Correspondence

map.nodes[23007400] = MantleVaultLoreObject({
    quest = 99397,
    rewards = {
        Achievement({id = 64484, criteria = 119587}),
        Reputation({id = 2810, gain = 250, quest = 99397})
    }
}) -- Deepskar Dekreez

map.nodes[64206590] = MantleVaultLoreObject({
    quest = 99398,
    location = L['in_building'],
    rewards = {
        Achievement({id = 64484, criteria = 119588}),
        Reputation({id = 2810, gain = 250, quest = 99398})
    },
    pois = {Entrance({65306220})}
}) -- Crumbling Recipe Sheet

map.nodes[47005420] = MantleVaultLoreObject({
    quest = 99399,
    location = L['in_building'],
    rewards = {
        Achievement({id = 64484, criteria = 119589}),
        Reputation({id = 2810, gain = 250, quest = 99399})
    }
}) -- Tainted Transmission Port

map.nodes[35205670] = MantleVaultLoreObject({
    quest = 100043,
    rewards = {
        Achievement({id = 64484, criteria = 119652}),
        Reputation({id = 2810, gain = 250, quest = 100043})
    }
}) -- Flickering Display

map.nodes[71107280] = MantleVaultLoreObject({
    quest = 100044,
    rewards = {
        Achievement({id = 64484, criteria = 119653}),
        Reputation({id = 2810, gain = 250, quest = 100044})
    }
}) -- Notice to Builders


-------------------------------------------------------------------------------
----------------------------- MANTLE VAULT SAFARI -----------------------------
-------------------------------------------------------------------------------

local MantleVaultSafari = Class('MantleVaultSafari', Collectible, {
    icon = 'paw_g',
    group = ns.groups.MANTLE_VAULT_SAFARI
})

local safariPets = {
    { -- Faulty Datacore (Titan Orb)
        npc = 234908,
        species = 4725,
        criteria = 115679,
        points = {47702140, 66003160}
    },
    { -- Voidglass Fragment
        npc = 268528,
        species = 5101,
        criteria = 115680,
        points = {60704090, 76703950, 76804810, 81905000}
    },
    { -- Worldsoul Spirit
        npc = 268529,
        species = 5102,
        criteria = 115681,
        points = {19107240, 44007230}
    },
    { -- Infused Shalecrawler
        npc = 268531,
        species = 5103,
        criteria = 115682,
        points = {70105390, 70305430}
    },
    { -- Worldblood Droplet
        npc = 268532,
        species = 5104,
        criteria = 115683,
        points = {25101620, 44602210}
    },
    { -- Bedrock Corecrawler
        npc = 268533,
        species = 5105,
        criteria = 115684,
        points = {21607310, 22806960, 24107310}
    },
    { -- Voidglass Swooper
        npc = 268535,
        species = 5107,
        criteria = 115686,
        points = {78706500, 73304470, 84806800}
    }
}

local safariCriteria = {}
for _, pet in ipairs(safariPets) do
    safariCriteria[#safariCriteria + 1] = pet.criteria
    map.nodes[pet.points[1]] = MantleVaultSafari({
        id = pet.npc,
        pois = {POI(pet.points)},
        rewards = {
            Achievement({id = 63414, criteria = pet.criteria, oneline = true}),
            Pet({id = pet.species})
        }
    })
end

safariCriteria[#safariCriteria + 1] = 115685 -- Radiant Burrower
map.nodes[54008400] = MantleVaultSafari({
    label = '{achievement:63414}',
    icon = 897131,
    minimap = false,
    note = L['mantle_vault_safari_overview_note'],
    rewards = {
        Achievement({id = 63414, criteria = safariCriteria}),
        Pet({item = 289561, id = 5209}) -- Cragmore
    }
}) -- Safari overview at Coreway Landing


-------------------------------------------------------------------------------
------------------------------- COREWAY DESCENT -------------------------------
-------------------------------------------------------------------------------

local CarvedSlab = Class('CarvedSlab', Collectible, {
    icon = 'scroll',
    group = ns.groups.CORE_CARVER,
    rewards = {Achievement({id = 64852})}
})

corewayUpper.nodes[46304096] = CarvedSlab({
    label = L['carved_slab_entry']:format(1),
    quest = 100594
})

corewayUpper.nodes[53424570] = CarvedSlab({
    label = L['carved_slab_entry']:format(2),
    quest = 100595
})

corewayUpper.nodes[53557420] = CarvedSlab({
    label = L['carved_slab_entry']:format(3),
    quest = 100596
})

corewayUpper.nodes[86214168] = CarvedSlab({
    label = L['carved_slab_entry']:format(4),
    quest = 100597
})

corewayUpper.nodes[80152348] = CarvedSlab({
    label = L['carved_slab_entry']:format(5),
    quest = 100598
})

corewayLower.nodes[42792055] = CarvedSlab({
    label = L['carved_slab_entry']:format(6),
    quest = 100599
})

corewayLower.nodes[58873823] = CarvedSlab({
    label = L['carved_slab_entry']:format(7),
    quest = 100600
})

corewayLower.nodes[38805757] = CarvedSlab({
    label = L['carved_slab_entry']:format(8),
    quest = 100601
})

corewayLower.nodes[40519005] = CarvedSlab({
    label = L['carved_slab_entry']:format(9),
    note = L['carved_slab_entry_9_note'],
    quest = 100602
})
