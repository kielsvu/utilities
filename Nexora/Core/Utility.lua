return function()
    return function(callback, ...)
        if callback then
            local ok, err = pcall(callback, ...)
            if not ok then warn("[Nexora] " .. tostring(err)) end
        end
    end
end
