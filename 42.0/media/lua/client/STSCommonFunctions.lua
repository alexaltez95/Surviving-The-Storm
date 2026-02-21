function STSincreaseBodyWetnessByItemWetness(player)
    --print("Logger: running STSincreaseBodyWetnessByItemWetness function");
    local wornItems = player:getWornItems();
    local wetnessByClothes = 0;
    for i=0, wornItems:size()-1 do
        local item = wornItems:get(i):getItem();
        if item:IsClothing() then
            wetnessByClothes = wetnessByClothes + item:getWetness();
        end
    end
    STSincreasePlayerWetness(player, wetnessByClothes / 100);
end

function STSincreasePlayerWetness(player, wetness)
    --print("Logger: running STSincreaseWetness function");
    --print("Logger: wetness: " .. wetness);
    player:getBodyDamage():increaseBodyWetness(wetness);
end