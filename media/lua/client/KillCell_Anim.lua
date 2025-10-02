----------------------------------------------------------------
-----  ▄▄▄   ▄    ▄   ▄  ▄▄▄▄▄   ▄▄▄   ▄   ▄   ▄▄▄    ▄▄▄  -----
----- █   ▀  █    █▄▄▄█    █    █   ▀  █▄▄▄█  ▀  ▄█  █ ▄▄▀ -----
----- █  ▀█  █      █      █    █   ▄  █   █  ▄   █  █   █ -----
-----  ▀▀▀▀  ▀▀▀▀   ▀      ▀     ▀▀▀   ▀   ▀   ▀▀▀   ▀   ▀ -----
----------------------------------------------------------------
--                                                            --
--   Project Zomboid Modding Commissions                      --
--   https://steamcommunity.com/id/glytch3r/myworkshopfiles   --
--                                                            --
--   ▫ Discord  ꞉   glytch3r                                  --
--   ▫ Support  ꞉   https://ko-fi.com/glytch3r                --
--   ▫ Youtube  ꞉   https://www.youtube.com/@glytch3r         --
--   ▫ Github   ꞉   https://github.com/Glytch3r               --
--                                                            --
----------------------------------------------------------------
----- ▄   ▄   ▄▄▄   ▄   ▄   ▄▄▄     ▄      ▄   ▄▄▄▄  ▄▄▄▄  -----
----- █   █  █   ▀  █   █  ▀   █    █      █      █  █▄  █ -----
----- ▄▀▀ █  █▀  ▄  █▀▀▀█  ▄   █    █    █▀▀▀█    █  ▄   █ -----
-----  ▀▀▀    ▀▀▀   ▀   ▀   ▀▀▀   ▀▀▀▀▀  ▀   ▀    ▀   ▀▀▀  -----
----------------------------------------------------------------
KillCell = KillCell or {}
-----------------------            ---------------------------
function KillCell.isUnarmed(pl)
    pl = pl or getPlayer()
   return tostring(WeaponType.getWeaponType(pl)) == 'barehand'    
end

function KillCell.isAltAnimWpn(wpn, pl)
    pl = pl or getPlayer()
    if not pl then return end 
    wpn = wpn or pl:getPrimaryHandItem() 
    if wpn then
        if wpn:getModData()['isAltAnim'] ~= nil then
            return true
        end
    end
    return false
end

function KillCell.check()
    local pl = getPlayer()
    if not pl then return end
    if KillCell.isUnarmed(pl) then
        KillCell.setAndSend()
    else
        local wpn = pl:getPrimaryHandItem() 
        if wpn and KillCell.isAltAnimWpn(wpn, pl) then
            KillCell.setAndSend('isAltAnim', true)
        else
            KillCell.setAndSend()
        end
    end
end
Events.OnEquipPrimary.Add(KillCell.check)
Events.OnEquipSecondary.Add(KillCell.check)
Events.OnCreatePlayer.Add(KillCell.check)
Events.OnMiniScoreboardUpdate.Add(KillCell.check)
Events.OnClothingUpdated.Add(KillCell.check)


function KillCell.setAndSend(strKey, val)
    local pl = getPlayer()
    if not pl then return end 
    strKey = strKey or 'isAltAnim'
    KillCell.setAltAnim(pl, strKey, val)
    KillCell.sendVar(pl, strKey, val)
end
-----------------------            ---------------------------

function KillCell.setAltAnim(targ, strKey, val)
    targ = targ or getPlayer()
    strKey = tostring(strKey) or 'isAltAnim'
    if targ then
        if val == nil or val == false then
            --if targ:getVariableString(strKey) ~= nil then   end
            targ:clearVariable(strKey)
        else
            targ:setVariable(strKey, tostring(val))
        end
    end
end

function KillCell.sendVar(pl, strKey, val)
    if isClient() then
        local data = {}
        data.strKey = strKey
        data.val = val or nil
        sendClientCommand('KillCell', 'SyncAltAnim', { data = data,  id = pl:getOnlineID() })
    end
end

-----------------------     debug func       ---------------------------
--[[ 

getPlayer():getModData()['isAltAnim'] = nil
getPlayer():getPrimaryHandItem():getModData()['isAltAnim'] = nil 
KillCell.check()


getPlayer():getModData()['isAltAnim'] = true
getPlayer():getPrimaryHandItem():getModData()['isAltAnim'] = true 
KillCell.check()

]]
