function worldSoundsByThunderstorms(x, y, strike, light, rumble)
    print("Storm coordinates: " .. x)
    print("Storm coordinates: " .. y)
    print(strike)
    print(light)
    print(rumble)
    if strike and rumble then
        print("SandboxVars.SurvivingTheStorm.ThunderSoundRadius: " .. SandboxVars.SurvivingTheStorm.ThunderSoundRadius)
        addSound(nil, x, y, 0, SandboxVars.SurvivingTheStorm.ThunderSoundRadius, SandboxVars.SurvivingTheStorm.ThunderSoundRadius);
    end

end

Events.OnThunderEvent.Add(worldSoundsByThunderstorms)