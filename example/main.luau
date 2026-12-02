-- services
local rs = game:GetService("RunService")
local uis = game:GetService("UserInputService")

-- modules
local projectiles = require("@self/Modules/ProjectilePhysics")

-- vars
local camera = workspace.Camera
-- functions
local function newProjectile()
	local params = projectiles.newParams()
	params.position = camera.CFrame.Position + camera.CFrame.LookVector * 4
	params.direction = camera.CFrame.LookVector
	params.velocity = 40
	
	projectiles.new(params)
end

-- main
rs.RenderStepped:Connect(function(dt: number)
	projectiles:update(dt)
end)

uis.InputBegan:Connect(function(input: InputObject, gp: boolean)
	if gp then return end
	
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		newProjectile()
	end
	if input.KeyCode == Enum.KeyCode.E then  end
end)