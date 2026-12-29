OTAPBaseGameCharacterDetails = {}

OTAPBaseGameCharacterDetails.NewCharacterInit = function(playerNum)
    local player = getSpecificPlayer(playerNum) -- playerNum is like a player ID?

    if player:hasTrait(OTAP.CharacterTrait.God) then
        player:getInventory():AddItem("Base.Pistol")
    end
end

Events.OnCreatePlayer.Add(OTAPBaseGameCharacterDetails.NewCharacterInit)

------------ Nyctophobia ------------
OTAPBaseGameCharacterDetails.Nyctophobia = function()
    local player = getPlayer()
    local square = player:getSquare()
    local lightLevel = forageSystem.getLightLevelPenalty(player, square, true)

    if not player then
        return
    end

    if player:hasTrait(OTAP.CharacterTrait.Nyctophobia) then
        -- Lookup tables for the different panic levels
        local panicLevels = {
            [1] = function()
                player:getStats():add(CharacterStat.PANIC, 8)
                syncPlayerStats(player, 0x00000100)
            end,
            [2] = function()
                player:getStats():add(CharacterStat.PANIC, 12)
                syncPlayerStats(player, 0x00000100)
            end,
            [3] = function()
                player:getStats():add(CharacterStat.PANIC, 18)
                syncPlayerStats(player, 0x00000100)
            end,
        }
        -- Acting on lookup table
        if lightLevel < 0.5 and lightLevel >= 0.3 then
            panicLevels[1]()
        elseif lightLevel < 0.3 and lightLevel >= 0.2 then
            panicLevels[2]()
        elseif lightLevel < 0.2 and lightLevel >= 0 then
            panicLevels[3]()
        end
    end
end
Events.EveryOneMinute.Add(OTAPBaseGameCharacterDetails.Nyctophobia)

------------ Astraphobia ------------
OTAPBaseGameCharacterDetails.Astraphobia = function(x, y, lightning, rumble)
    local player = getPlayer()

    if not player then
        return
    end

    if player:hasTrait(OTAP.CharacterTrait.Astraphobia) then
        local xProx = math.abs(x - player:getX())
        local yProx = math.abs(y - player:getY())

        local lightningLevels = {
            [1] = function()
                player:getStats():add(CharacterStat.PANIC, 50)
                syncPlayerStats(player, 0x00000100)
            end,
            [2] = function()
                player:getStats():add(CharacterStat.PANIC, 33)
                syncPlayerStats(player, 0x00000100)
            end,
            [3] = function()
                player:getStats():add(CharacterStat.PANIC, 15)
                syncPlayerStats(player, 0x00000100)
            end,
        }

        if (xProx <= 1000 and yProx <= 1000) and (lightning == true and rumble == true) then
            lightningLevels[1]()
        elseif (xProx <= 3000 and yProx <= 1500) and (lightning == true and rumble == true) then
            lightningLevels[2]()
        elseif (xProx <= 6000 and yProx <= 3000) and (lightning == true and rumble == true) then
            lightningLevels[3]()
        end
    end
end

Events.OnThunderEvent.Add(OTAPBaseGameCharacterDetails.Astraphobia)

------------ Nyctophilia ------------
OTAPBaseGameCharacterDetails.Nyctophilia = function()
    local player = getPlayer()
    local square = player:getSquare()
    local lightLevel = forageSystem.getLightLevelPenalty(player, square, true)

    if not player then
        return
    end

    if player:hasTrait(OTAP.CharacterTrait.Nyctophilia) then
        -- Lookup tables for the different happiness levels
        local happinessLevels = {
            [1] = function()
                player:getStats():remove(CharacterStat.UNHAPPINESS, 8)
                player:getStats():remove(CharacterStat.PANIC, 4)
                syncPlayerStats(player, 0x00000100)
            end,
            [2] = function()
                player:getStats():remove(CharacterStat.UNHAPPINESS, 12)
                player:getStats():remove(CharacterStat.PANIC, 6)
                syncPlayerStats(player, 0x00000100)
            end,
            [3] = function()
                player:getStats():remove(CharacterStat.UNHAPPINESS, 18)
                player:getStats():remove(CharacterStat.PANIC, 9)
                syncPlayerStats(player, 0x00000100)
            end,
        }
        -- Acting on lookup table
        if lightLevel < 0.5 and lightLevel >= 0.3 then
            happinessLevels[1]()
        elseif lightLevel < 0.3 and lightLevel >= 0.2 then
            happinessLevels[2]()
        elseif lightLevel < 0.2 and lightLevel >= 0 then
            happinessLevels[3]()
        end
    end
end
Events.EveryOneMinute.Add(OTAPBaseGameCharacterDetails.Nyctophilia)

----- This is where swapping out the placeholder locked profession traits happens -----
OTAPBaseGameCharacterDetails.swapProfessionTraits = function()
    local player = getPlayer()

    if player:hasTrait(OTAP.CharacterTrait.Swap_AdrenalineJunkie) then
        player:getCharacterTraits():remove(OTAP.CharacterTrait.Swap_AdrenalineJunkie)
        player:getCharacterTraits():add(CharacterTrait.ADRENALINEJUNKIE)
    end

    if player:hasTrait(OTAP.CharacterTrait.Swap_Artisan) then
        player:getCharacterTraits():remove(OTAP.CharacterTrait.Swap_Artisan)
        player:getCharacterTraits():add(CharacterTrait.ARTISAN)
    end

    if player:hasTrait(OTAP.CharacterTrait.Swap_Crafty) then
        player:getCharacterTraits():remove(OTAP.CharacterTrait.Swap_Crafty)
        player:getCharacterTraits():add(CharacterTrait.CRAFTY)
    end

    if player:hasTrait(OTAP.CharacterTrait.Swap_Dextrous) then
        player:getCharacterTraits():remove(OTAP.CharacterTrait.Swap_Dextrous)
        player:getCharacterTraits():add(CharacterTrait.DEXTROUS)
    end

    if player:hasTrait(OTAP.CharacterTrait.Swap_FastMetabolism) then
        player:getCharacterTraits():remove(OTAP.CharacterTrait.Swap_FastMetabolism)
        player:getCharacterTraits():add(CharacterTrait.WEIGHTLOSS)
    end

    if player:hasTrait(OTAP.CharacterTrait.Swap_FastReader) then
        player:getCharacterTraits():remove(OTAP.CharacterTrait.Swap_FastReader)
        player:getCharacterTraits():add(CharacterTrait.FAST_READER)
    end

    if player:hasTrait(OTAP.CharacterTrait.Swap_Inventive) then
        player:getCharacterTraits():remove(OTAP.CharacterTrait.Swap_Inventive)
        player:getCharacterTraits():add(CharacterTrait.INVENTIVE)
    end

    if player:hasTrait(OTAP.CharacterTrait.Swap_Nutritionist) then
        player:getCharacterTraits():remove(OTAP.CharacterTrait.Swap_Nutritionist)
        player:getCharacterTraits():add(CharacterTrait.NUTRITIONIST)
    end

    if player:hasTrait(OTAP.CharacterTrait.Swap_Wakeful) then
        player:getCharacterTraits():remove(OTAP.CharacterTrait.Swap_Wakeful)
        player:getCharacterTraits():add(CharacterTrait.NEEDS_LESS_SLEEP)
    end
end
Events.OnNewGame.Add(OTAPBaseGameCharacterDetails.swapProfessionTraits)
