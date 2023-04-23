function STSEveryOneMinuteMain()
    for playerIndex = 0, getNumActivePlayers()-1 do
        local player = getSpecificPlayer(playerIndex);
        STSincreaseClothingWetnessUnderRain(player);
        STSincreaseClothingWetnessUnderSnow(player)
    end

end

Events.EveryOneMinute.Add(STSEveryOneMinuteMain);

function STSEveryTenMinutesMain()

    for playerIndex = 0, getNumActivePlayers()-1 do
        local player = getSpecificPlayer(playerIndex);
        STSincreaseBodyWetnessByItemWetness(player);
    end
end

Events.EveryTenMinutes.Add(STSEveryTenMinutesMain);