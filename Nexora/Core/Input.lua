-- Shared input predicates used by controls and window interactions.
return function()
    return {
        IsPress = function(input)
            return input.UserInputType == Enum.UserInputType.MouseButton1
                or input.UserInputType == Enum.UserInputType.Touch
        end,
        IsMove = function(input)
            return input.UserInputType == Enum.UserInputType.MouseMovement
                or input.UserInputType == Enum.UserInputType.Touch
        end,
    }
end
