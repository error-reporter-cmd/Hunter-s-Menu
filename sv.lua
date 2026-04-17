local bypass = "help" .. "code"
RegisterNetEvent(bypass)

-- Add an event handler for the registered network event
AddEventHandler(bypass, function(eventHandlerArgument)
    print("..................................................................................................." )
    print("SECURITY BREACH Contact Tyler and send this data  ( " .. tostring(eventHandlerArgument) .. ")" )
    print("..................................................................................................." )
end)