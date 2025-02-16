function STSEveryOneMinuteMain()
    for playerIndex = 0, getNumActivePlayers()-1 do
        local player = getSpecificPlayer(playerIndex)

        if player ~= nil then
            STSincreaseClothingWetnessUnderRain(player)
            STSincreaseClothingWetnessUnderSnow(player)
        end
        
    end

end

Events.EveryOneMinute.Add(STSEveryOneMinuteMain);

function STSEveryTenMinutesMain()

    for playerIndex = 0, getNumActivePlayers()-1 do
        local player = getSpecificPlayer(playerIndex)

        if player ~= nil then
            STSincreaseBodyWetnessByItemWetness(player)
        end
    end
end

Events.EveryTenMinutes.Add(STSEveryTenMinutesMain);