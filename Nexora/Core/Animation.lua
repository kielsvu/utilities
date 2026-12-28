-- Central tween creation so reduced-motion behavior stays consistent.
return function(TweenService, Library)
    return function(object, properties, duration)
        local info = TweenInfo.new(
            Library.ReducedMotion and 0 or duration or 0.15,
            Enum.EasingStyle.Quad,
            Enum.EasingDirection.Out
        )
        local tween = TweenService:Create(object, info, properties)
        tween:Play()
        return tween
    end
end
