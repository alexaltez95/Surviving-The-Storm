function worldSoundsByThunderstorms(x, y, strike, light, rumble)
    print("Storm coordinates: " .. x)
    print("Storm coordinates: " .. y)
    print(strike)
    print(light)
    print(rumble)
    if strike and rumble then
        addSound(nil, x, y, 0, 500, 500);
    end

end

Events.OnThunderEvent.Add(worldSoundsByThunderstorms)