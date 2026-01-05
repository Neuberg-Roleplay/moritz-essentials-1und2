local crouched = false
local handsup = false
local highReadyEnabled = false

local function dbg(msg)
    if Config.Debug then
        print('[moritz-essentials] ' .. msg)
    end
end


-- =========================
-- Handsup (H)
-- =========================
CreateThread(function()
    local dict = 'missminuteman_1ig_2'
    RequestAnimDict(dict)
    while not HasAnimDictLoaded(dict) do Wait(0) end

    lib.addKeybind({
        name = 'moritz_essentials_handsup',
        description = 'Handsup Toggle',
        defaultKey = Config.Keys.HandsUp,
        onPressed = function()
            local ped = PlayerPedId()
            if IsEntityDead(ped) then return end
            if IsPedInAnyVehicle(ped, false) then return end

            handsup = not handsup
            if handsup then
                TaskPlayAnim(ped, dict, 'handsup_enter', 8.0, 8.0, -1, 50, 0, false, false, false)
            else
                ClearPedTasks(ped)
            end
        end
    })
end)


-- =========================
-- Vehicle threads (deins 1:1)
-- =========================

-- Disable Vehicle Air Control
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(0)
        local veh = GetVehiclePedIsIn(PlayerPedId(), false)
        if DoesEntityExist(veh) and not IsEntityDead(veh) then
            local model = GetEntityModel(veh)
            if not IsThisModelABoat(model) and not IsThisModelAHeli(model) and not IsThisModelAPlane(model) and IsEntityInAir(veh) then
                DisableControlAction(0, 59)
                DisableControlAction(0, 60)
            end
        end
    end
end)

-- Disable Vehicle Roll
Citizen.CreateThread(function()
	while true do
		Citizen.Wait(0)
		local vehicle = GetVehiclePedIsIn(PlayerPedId(), false)
		local roll = GetEntityRoll(vehicle)
		if (roll > 75.0 or roll < -75.0) and GetEntitySpeed(vehicle) < 2 then
			DisableControlAction(2, 59, true)
			DisableControlAction(2, 60, true)
		end
	end
end)
