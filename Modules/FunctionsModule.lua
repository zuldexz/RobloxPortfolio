local TweenService = game:GetService("TweenService")
local Functions = {}

function Functions.CreateTween(Instance, Time, Props, EasingStyle, Directon)
	local Tween = TweenService:Create(Instance, TweenInfo.new(Time, Enum.EasingStyle[EasingStyle], Enum.EasingDirection[Directon]), Props)
	Tween:Play()
	
	return Tween
end

return Functions
