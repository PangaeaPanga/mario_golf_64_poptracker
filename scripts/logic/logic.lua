-- put logic functions here using the Lua API: https://github.com/black-sliver/PopTracker/blob/master/doc/PACKS.md#lua-interface
-- don't be afraid to use custom logic functions. it will make many things a lot easier to maintain, for example by adding logging.
-- to see how this function gets called, check: locations/locations.json
-- example:
function has_more_then_n_consumable(n)
    local count = Tracker:ProviderCountForCode('consumable')
    local val = (count > tonumber(n))
    if ENABLE_DEBUG_LOG then
        print(string.format("called has_more_then_n_consumable: count: %s, n: %s, val: %s", count, n, val))
    end
    if val then
        return 1 -- 1 => access is in logic
    end
    return 0 -- 0 => no access
end

function has(item, amount)
    local count = Tracker:ProviderCountForCode(item)
    amount = tonumber(amount)
    if not amount then
        return count > 0
    else
        return count >= amount
    end
end

--------------------------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------------------------------
------------------------------------------------------YAML SETTINGS-------------------------------------------------------
--------------------------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------------------------------
function has_birdiesanity()
    return has("birdiesanity")
end

function has_parsanity()
    return has("parsanity")
end

function has_holesanity()
    return has("holesanity")
end

function has_ringshotsanity()
    return has("ringshotsanity")
end

function has_liesanity()
    return has("liesanity") or has("liesanity2")
end

function has_liesanity_no_water_oob()
    return has("liesanity")
end

--------------------------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------ITEM ACCESS--------------------------------------------------------
--------------------------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------------------------------
-- Tournament Tickets
function hasToadTournament()
    return has("toadtournament")
end

function hasKoopaCup()
    return has("koopacup")
end

function hasShyGuyInternational()
    return has("shyguyinternational")
end

function hasYoshiChampionship()
    return has("yoshichampionship")
end

function hasBooClassic()
    return has("booclassic")
end

function hasMarioOpen()
    return has("marioopen")
end

-- Ring Shot Tickets
function hasToadHighlands()
    return has("toadhighlands")
end

function hasKoopaPark()
    return has("koopapark")
end

function hasShyGuyDesert()
    return has("shyguydesert")
end

function hasYoshisIsland()
    return has("yoshisisland")
end

function hasBooValley()
    return has("boovalley")
end

function hasMariosStar()
    return has("mariosstar")
end

-- Characters
function hasPeach()
    return has("peach")
end

function hasMaple()
    return has("maple")
end

function hasMetalMario()
    return has("metalmario")
end

-- Club abilities
function hasShortPutter()
    return has("short")
end

function hasApproach()
    return has("approach")
end

function hasWedges()
    return has("wedges")
end

function hasIrons()
    return has("irons")
end

function hasWoods()
    return has("woods")
end

function hasPower()
    return has("power")
end

--------------------------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------------------------------
----------------------------------------------------------RULES-----------------------------------------------------------
--------------------------------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------------------------------
--[[
# Character/club rule patterns
#
# A: (Peach AND Woods) OR Maple OR Metal Mario
# B: (Peach AND Irons) OR Maple OR Metal Mario
# C: (Peach AND (Power Shot OR Woods)) OR Maple OR Metal Mario
# D: (Peach AND Power Shot AND Woods) OR (Maple AND Woods) OR Metal Mario
# E: Maple OR Metal Mario
# F: (Peach AND Woods) OR (Maple AND (Power Shot OR Woods)) OR Metal Mario
# G: Peach AND Approach Shot
# H: Wedges AND ((Peach AND Woods) OR Maple OR Metal Mario)
# I: (Maple AND Power Shot AND Woods) OR (Metal Mario AND Woods)
# J: Peach OR Maple OR Metal Mario
# K: Short Putter AND ((Maple AND Power Shot AND Woods) OR (Metal Mario AND Woods))
# PAR: Irons
--]]

function rule_a()
    return (
        (hasPeach() and hasWoods())
        or hasMaple()
        or hasMetalMario()
    )
end

function rule_b()
    return (
        (hasPeach() and hasIrons())
        or hasMaple()
        or hasMetalMario()
    )
end

function rule_c()
    return (
        (hasPeach() and (hasPower() or hasWoods()))
        or hasMaple()
        or hasMetalMario()
    )
end

function rule_d()
    return (
        (hasPeach() and hasPower() and hasWoods())
        or (hasMaple() and hasWoods())
        or hasMetalMario()
    )
end

function rule_e()
    return (
        hasMaple()
        or hasMetalMario()
    )
end

function rule_f()
    return (
        (hasPeach() and hasWoods())
        or (hasMaple() and (hasPower() or hasWoods()))
        or hasMetalMario()
    )
end

function rule_g()
    return (
        hasPeach() and hasApproach()
    )
end

function rule_h()
    return (
        hasWedges() and (
        (hasPeach() and hasWoods())
        or hasMaple()
        or hasMetalMario())
    )
end

function rule_i()
    return (
        (hasMaple() and hasPower() and hasWoods())
        or (hasMetalMario() and hasWoods())
    )
end

function rule_j()
    return (
        hasPeach()
        or hasMaple()
        or hasMetalMario()
    )
end

function rule_k()
    return (
        hasShortPutter() and (
        (hasMaple() and hasPower() and hasWoods())
        or (hasMetalMario() and hasWoods()))
    )
end

function rule_par()
    return (
        hasIrons()
    )
end

-- Liesanity

-- Most Lies
function rule_liesanity_a()
    return (
        rule_b()
    )
end

-- Rock
function rule_liesanity_b()
    return (
        rule_liesanity_a() and (
        hasKoopaCup()
        or hasShyGuyInternational()
        or hasYoshiChampionship()
        or hasBooClassic()
        or hasMarioOpen()
        or hasShyGuyDesert()
        or hasBooValley()
        or hasMariosStar()
        )
    )
end

-- Waste Area
function rule_liesanity_c()
    return (
        rule_liesanity_a() and (
        hasShyGuyInternational()
        or hasShyGuyDesert()
        )
    )
end

-- Water/Deep Rough
function rule_liesanity_d()
    return (
        rule_liesanity_a() and (
        hasToadTournament()
        or hasKoopaCup()
        or hasYoshiChampionship()
        or hasMarioOpen()
        or hasToadHighlands()
        or hasKoopaPark()
        or hasYoshisIsland()
        or hasMariosStar()
        )
    )
end