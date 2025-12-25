local function clamp(value, min, max)
  if value < min then return min end
  if value > max then return max end
  return value
end

CreateThread(function()
  while true do
    Wait(0)
    HideHudComponentThisFrame(7)  
    HideHudComponentThisFrame(9)  
    HideHudComponentThisFrame(3)  
    HideHudComponentThisFrame(4)  
    HideHudComponentThisFrame(13) 
    HideHudComponentThisFrame(2)  
  end
end)

CreateThread(function()
  while true do
    Wait(200) 

    local ped = PlayerPedId()
    if not DoesEntityExist(ped) then goto continue end

    local health = GetEntityHealth(ped) - 100
    local maxHealth = GetEntityMaxHealth(ped) - 100
    if maxHealth <= 0 then maxHealth = 100 end

    local healthPct = clamp((health / maxHealth) * 100.0, 0.0, 100.0)

    local armor = GetPedArmour(ped)
    local armorPct = clamp(armor, 0.0, 100.0)

    local staminaPct = 100.0
    if IsPedOnFoot(ped) and not IsPedInAnyVehicle(ped, false) then
      staminaPct = clamp(100.0 - GetPlayerSprintStaminaRemaining(PlayerId()), 0.0, 100.0)
    end

    local speedKmh = 0.0
    local inVehicle = IsPedInAnyVehicle(ped, false)
    if inVehicle then
      local veh = GetVehiclePedIsIn(ped, false)
      speedKmh = GetEntitySpeed(veh) * 3.6
    end

    SendNUIMessage({
      action = "hud:update",
      health = healthPct,
      armor = armorPct,
      hunger = 100,
      thirst = 100
    })

    ::continue::
  end
end)
