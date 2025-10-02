local SoundBefore, SoundBeforeRadius = 0,0
local timer = 0
local SilencerOnEquipPrimary = function(player)
    timer = timer + 1
    if not (timer>60) then return end --减少资源占用
    timer = 0

    local item = player:getPrimaryHandItem()
    if item == nil then
        return
    end
    if not item:IsWeapon() then
        return
    end

    if not item:isRanged() then
        return
    end

    local currentWeaponPart = nil

    for i = 0, item:getAllWeaponParts():size() - 1 do
        local parta = item:getAllWeaponParts():get(i)
        if instanceof(parta, "WeaponPart") and parta:getPartType() == "Canon" then
            currentWeaponPart = parta
            break
            
        end



    end

    if currentWeaponPart == nil then 
        item:setSwingSound(item:getScriptItem():getSwingSound())
        item:setSoundVolume(item:getScriptItem():getSoundVolume())
        item:setSoundRadius(item:getScriptItem():getSoundRadius())
        
        
        
        
        return 
    
    
    
    
    end

    -- if not instanceof(currentWeaponPart, "WeaponPart") then return end

    SoundBefore = item:getSoundVolume()
    SoundBeforeRadius = item:getSoundRadius()
    local SetFlag = false
    local scriptItem = item:getScriptItem()
    local soundVolume = scriptItem:getSoundVolume()
    local soundRadius = scriptItem:getSoundRadius()
    local swingSound = scriptItem:getSwingSound()

    if SoundBefore ~= soundVolume and SoundBeforeRadius ~= soundRadius then
        SetFlag = true
    end

    if currentWeaponPart:getType() == "M4A1_suppressor_tan" then
        soundVolume = soundVolume * (0.30)
        soundRadius = soundRadius * (0.30)
        swingSound = 'Rifle_s'
        SetFlag = true
        elseif currentWeaponPart:getType() == "M4A1_suppressor_black" then
            soundVolume = soundVolume * (0.40)
            soundRadius = soundRadius * (0.40)
            swingSound = 'Rifle_s'
            SetFlag = true
        elseif currentWeaponPart:getType() == "Sig_suppressor" then
            soundVolume = soundVolume * (0.40)
            soundRadius = soundRadius * (0.40)
            swingSound = 'Rifle_s'
            SetFlag = true
        elseif currentWeaponPart:getType() == "Silencer1" then
            soundVolume = soundVolume * (0.40)
            soundRadius = soundRadius * (0.40)
            swingSound = 'Rifle_s'
            SetFlag = true
        elseif currentWeaponPart:getType() == "Silencer2" then
            soundVolume = soundVolume * (0.40)
            soundRadius = soundRadius * (0.40)
            swingSound = 'Rifle_s'
            SetFlag = true
        elseif currentWeaponPart:getType() == "Silencer3" then
            soundVolume = soundVolume * (0.40)
            soundRadius = soundRadius * (0.40)
            swingSound = 'Rifle_s'
            SetFlag = true
        elseif currentWeaponPart:getType() == "Pistol_suppressor" then
            soundVolume = soundVolume * (0.40)
            soundRadius = soundRadius * (0.40)
            swingSound = 'Pistol_s'
            SetFlag = true
        elseif currentWeaponPart:getType() == "Silencer4" then
            soundVolume = soundVolume * (0.40)
            soundRadius = soundRadius * (0.40)
            swingSound = 'Rifle_s'
            SetFlag = true
        elseif currentWeaponPart:getType() == "Silencer5" then
            soundVolume = soundVolume * (0.40)
            soundRadius = soundRadius * (0.40)
            swingSound = 'Rifle_s'
            SetFlag = true
        elseif currentWeaponPart:getType() == "Silencer6" then
            soundVolume = soundVolume * (0.40)
            soundRadius = soundRadius * (0.40)
            swingSound = 'Rifle_s'
            SetFlag = true
        elseif currentWeaponPart:getType() == "silencer_cover" then
            soundVolume = soundVolume * (0.40)
            soundRadius = soundRadius * (0.40)
            swingSound = 'Rifle_s'
            SetFlag = true

    end
    if SetFlag then
        item:setSoundVolume(soundVolume)
        item:setSoundRadius(soundRadius)
        item:setSwingSound(swingSound)
    end

end

Events.OnPlayerUpdate.Add(SilencerOnEquipPrimary)


Events.OnGameStart.Add(function()
    local player = getSpecificPlayer(0)
    SilencerOnEquipPrimary(player, player:getPrimaryHandItem())
end)

