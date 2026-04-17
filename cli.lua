exports('myMenuHandler', function(menu, item)
    print(menu, item)
 
    if menu == 'police_menu' and item == 1 then
        print('Handcuffs')
    end
end)
SetAudioFlag("PoliceScannerDisabled", false)
 
lib.registerRadial({
  id = 'police_menu',
  items = {
    {
      label = 'SpikeStrip',
      icon = 'road-spikes',
      onSelect = function()
        exports.ND_Police.deploySpikestrip()
      end
    },
    {
      label = 'CAD Tablet',
      icon = 'tablet',
      onSelect = function()
        ExecuteCommand( "tablet" )
      end
    }
  }
})
lib.registerRadial({
  id = 'civilian_menu',
  items = {
    {
      label = 'Change Character',
      icon = 'person',
      onSelect = function()
        ExecuteCommand( "changecharacter" )
      end
    },
    {
      label = 'Drop Weapon',
      icon = 'hand',
      onSelect = function()
      local ped = PlayerPedId()
      local wep = GetSelectedPedWeapon(ped)
      SetPedDropsWeaponsWhenDead(ped, true)
      RequestAnimDict("mp_weapon_drop")
      TaskPlayAnim(ped, "mp_weapon_drop", "drop_bh", 8.0, 2.0, -1, 0, 2.0, 0, 0, 0 )
      SetPedDropsInventoryWeapon(ped, wep, 0, 2.0, 0, -1)
      SetCurrentPedWeapon(ped, GetHashKey("WEAPON_UNARMED"), true)
      end
    },
    {
      label = 'CAD Tablet',
      icon = 'tablet',
      onSelect = function()
        ExecuteCommand( "tablet" )
      end
    }
  }
})
lib.addRadialItem({
  {
    id = 'police',
    label = 'Police',
    icon = 'shield-halved',
    menu = 'police_menu'
  },
  {
    id = 'civilian',
    label = 'Civilian',
    icon = 'user',
    menu = 'civilian_menu'
  },
})
Citizen.CreateThread( function()
  while true do
    Citizen.Wait(1000)
    RestorePlayerStamina(PlayerId(), 1.0)
    exports.ox_target:removeGlobalPlayer("Toggle Lucas")
  end
end)


Citizen.CreateThread(function()
  local FullAuto = false
  while true do 
    Citizen.Wait(1);
    while not FullAuto do
      Citizen.Wait(1);
      if (IsControlJustPressed(0, 24)) then 
        while (IsControlPressed(0, 24) or IsDisabledControlPressed(0, 24)) do 
          DisablePlayerFiring(PlayerId(), true);
          Wait(0);
        end
      end
    end
  end
end)



Citizen.CreateThread(function()
    while true do


        if IsPedStill(GetPlayerPed(-1)) and not pediswalking and not IsPedFalling(GetPlayerPed(-1)) and not IsPlayerClimbing(GetPlayerPed(-1)) and not IsPedRagdoll(GetPlayerPed(-1)) and not IsPedInAnyVehicle(GetPlayerPed(-1, false)) and not IsEntityAttached(GetPlayerPed(-1)) then
            if DoesEntityExist(GetPlayerPed(-1)) then
                SetEntityCollision(GetPlayerPed(-1), true, false)
                -- SetEntityVisible(GetPlayerPed(-1), true)
            end

        else
            SetEntityCollision(GetPlayerPed(-1), true, true)
        end


        if IsPedWalking(GetPlayerPed(-1)) then
            pediswalking = true
        end

        if pediswalking and not IsPedWalking(GetPlayerPed(-1)) then

            pediswalking = false
        end
        Citizen.Wait(1)
    end
end)