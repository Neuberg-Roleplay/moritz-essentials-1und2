local function isDriver(ped)
    if not ped or ped == 0 then return false end
    if not IsPedInAnyVehicle(ped, false) then return false end

    local veh = GetVehiclePedIsIn(ped, false)
    if veh == 0 then return false end

    return GetPedInVehicleSeat(veh, -1) == ped
end

local function blockCombatControls()
    -- Schieﬂen / Zielen (auch im Fahrzeug)
    DisableControlAction(0, 24, true)   -- INPUT_ATTACK
    DisableControlAction(0, 25, true)   -- INPUT_AIM
    DisableControlAction(0, 68, true)   -- INPUT_VEH_AIM
    DisableControlAction(0, 69, true)   -- INPUT_VEH_ATTACK
    DisableControlAction(0, 70, true)   -- INPUT_VEH_ATTACK2
    DisableControlAction(0, 91, true)   -- INPUT_VEH_PASSENGER_AIM
    DisableControlAction(0, 92, true)   -- INPUT_VEH_PASSENGER_ATTACK

    -- Melee
    DisableControlAction(0, 140, true)  -- LIGHT MELEE
    DisableControlAction(0, 141, true)  -- HEAVY MELEE
    DisableControlAction(0, 142, true)  -- ALT MELEE
    DisableControlAction(0, 257, true)
    DisableControlAction(0, 263, true)
    DisableControlAction(0, 264, true)
end

CreateThread(function()
    while true do
        local waitMs = 250
        local ped = PlayerPedId()

        -- Idle Cam
        if Config.DisableIdleCam then
            DisableIdleCamera(true)
            DisableVehiclePassengerIdleCamera(true)
        end

        -- Unlimited Stamina
        if Config.UnlimitedStamina then
            RestorePlayerStamina(PlayerId(), 1.0)
            waitMs = 0
        end

        -- Fahrer Combat blocken
        if Config.BlockDriverCombat and isDriver(ped) then
            blockCombatControls()
            DisablePlayerFiring(PlayerId(), true)
            waitMs = 0
        end

        Wait(waitMs)
    end
end)
