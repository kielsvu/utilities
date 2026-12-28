-- Tracks shared signal connections and provides deterministic cleanup.
return function(owner)
    local manager = {}

    function manager:Connect(signal, callback)
        local connection = signal:Connect(callback)
        table.insert(owner._conns, connection)
        return connection
    end

    function manager:DisconnectAll()
        for index = #owner._conns, 1, -1 do
            local connection = owner._conns[index]
            if connection then
                pcall(function() connection:Disconnect() end)
            end
            owner._conns[index] = nil
        end
    end

    return manager
end
