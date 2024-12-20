function STSincreaseBodyWetnessByItemWetness(player)
    --print("Logger: running STSincreaseBodyWetnessByItemWetness function");
    local wornItems = player:getWornItems();
    local wetnessByClothes = 0;
    for i = 0, wornItems:size() - 1 do
        local item = wornItems:get(i):getItem();
        if item:IsClothing() then
            wetnessByClothes = wetnessByClothes + item:getWetness();
        end
    end
    STSincreaseWetness(player, wetnessByClothes / 100);
end

function STSincreaseWetness(player, wetness)
    --print("Logger: running STSincreaseWetness function");
    local currentWetness = player:getBodyDamage():getWetness();
    player:getBodyDamage():setWetness(currentWetness + wetness);
    if player:getBodyDamage():getWetness() > 100 then
        player:getBodyDamage():setWetness(100);
    end
end