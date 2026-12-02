--!strict

local handler = {}
handler.__index = handler

-- modules
local raycaster = require("./Raycaster")

-- services
local http = game:GetService("HttpService")

-- types
type params = {
	position: Vector3,
	velocity: number,
	direction: Vector3,
	canCollide: boolean?,
	simulate: boolean?,
}

type projectile = {
	position: Vector3,
	velocity: Vector3,
	canCollide: boolean?,
	simulate: boolean?,
	model: Model,
	t0: number,
}

-- main
local projectiles: {[string]: projectile} = {}

local level = workspace.Level
local gravity = Vector3.new(0, -196.2, 0)


local params = RaycastParams.new()
params.FilterType = Enum.RaycastFilterType.Exclude
params.FilterDescendantsInstances = {level.Characters, level.Projectiles}

function handler.newParams(): params
	return {
		position = Vector3.zero,
		velocity = 0,
		direction = Vector3.zero,
		canCollide = true,
		simulate = true,
	}
end

function handler.new(params: params): string?
	if not params then warn("Projectile parameters required to create new projectile instance.") return nil end
	
	local projectile: projectile = {
		position = params.position,
		velocity = params.velocity * params.direction,
		canCollide = params.canCollide,
		simulate = params.simulate,
		model = script.Projectile:Clone(),
		t0 = 0
	}
	
	local id = http:GenerateGUID()
	projectiles[id] = projectile
	projectile.model.Parent = level.Projectiles
	
	return id
end

function handler.remove(id: string)
	local projectile = projectiles[id]
	
	if projectile and projectile.model then projectile.model:Destroy() end
	projectile = nil
	projectiles[id] = nil
end

function handler:update(dt: number)
	for id: string, projectile: projectile in projectiles do
		if projectile.t0 >= 30 then handler.remove(id) continue end		
		if projectile.velocity.Magnitude < 4 then projectile.simulate = false end
		if not projectile.model then warn(`Projectile model for projectile {id} does not exist.`); handler.remove(id) continue end
		
		local v, x = projectile.velocity, projectile.position
		if projectile.simulate then
			v += gravity * dt
			x += v * dt
			
			local ray = if projectile.canCollide then raycaster.cast(projectile.position, x - projectile.position, params) else nil
			if ray and ray.Instance then
				local n = ray.Normal

				v = (v - 2 * (v:Dot(n)) * n) * 0.85
				x = ray.Position + n * 0.05
			end
			projectile.model:PivotTo(CFrame.new(x))
		end
		
		projectile.velocity = v
		projectile.position = x
		projectile.t0 += dt
	end
end

return handler