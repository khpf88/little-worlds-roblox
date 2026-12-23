local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local ProjectProgress = require(script.Parent.ProjectProgress)

local progress = ProjectProgress.newState()
local cooldowns = {}
local actions = {}
local world = Workspace:FindFirstChild("LittleWorlds")
if world then
    world:Destroy()
end
world = Instance.new("Folder")
world.Name = "LittleWorlds"
world.Parent = Workspace

local remote = ReplicatedStorage:FindFirstChild("ProjectUpdate")
if not remote then
    remote = Instance.new("RemoteEvent")
    remote.Name = "ProjectUpdate"
    remote.Parent = ReplicatedStorage
end

local function part(parent, name, size, cframe, color, material, shape)
    local item = Instance.new("Part")
    item.Name = name
    item.Size = size
    item.CFrame = cframe
    item.Anchored = true
    item.Color = color
    item.Material = material
    item.TopSurface = Enum.SurfaceType.Smooth
    item.BottomSurface = Enum.SurfaceType.Smooth
    if shape then
        item.Shape = shape
    end
    item.Parent = parent
    return item
end

local function prompt(parent, actionText, objectText)
    local item = Instance.new("ProximityPrompt")
    item.ActionText = actionText
    item.ObjectText = objectText
    item.HoldDuration = 0
    item.MaxActivationDistance = 12
    item.RequiresLineOfSight = false
    item.Parent = parent
    return item
end

local function flower(parent, position, color, scale)
    local stem = part(parent, "FlowerStem", Vector3.new(0.3, 3 * scale, 0.3), CFrame.new(position + Vector3.new(0, 1.5 * scale, 0)), Color3.fromRGB(75, 145, 82), Enum.Material.Grass)
    stem.CanCollide = false
    local center = position + Vector3.new(0, 3 * scale, 0)
    for petal = 1, 5 do
        local angle = math.pi * 2 * petal / 5
        local offset = Vector3.new(math.cos(angle), 0, math.sin(angle)) * 0.8 * scale
        local bloom = part(parent, "FlowerPetal", Vector3.new(1.1, 0.65, 1.1) * scale, CFrame.new(center + offset), color, Enum.Material.SmoothPlastic, Enum.PartType.Ball)
        bloom.CanCollide = false
    end
    local heart = part(parent, "FlowerHeart", Vector3.new(0.7, 0.7, 0.7) * scale, CFrame.new(center), Color3.fromRGB(255, 220, 90), Enum.Material.Neon, Enum.PartType.Ball)
    heart.CanCollide = false
end

local function publish(player, message)
    local nextGoal = ProjectProgress.MILESTONE_THRESHOLDS[progress.stage + 1]
    remote:FireClient(player, {
        total = progress.total,
        stage = progress.stage,
        personalContributions = progress.contributors[tostring(player.UserId)] or 0,
        nextThreshold = nextGoal or progress.total,
        message = message or "Every little contribution helps the garden grow.",
    })
end

local function broadcast(message)
    for _, player in Players:GetPlayers() do
        publish(player, message)
    end
end

local function applyMilestone(stage)
    local folder = world:FindFirstChild("Milestones")
    if not folder then
        folder = Instance.new("Folder")
        folder.Name = "Milestones"
        folder.Parent = world
    end
    if stage >= 1 and not folder:FindFirstChild("FlowerBorder") then
        local border = Instance.new("Folder")
        border.Name = "FlowerBorder"
        border.Parent = folder
        for index = 1, 12 do
            local angle = math.pi * 2 * index / 12
            flower(border, Vector3.new(math.cos(angle) * 39, 6, math.sin(angle) * 39), Color3.fromRGB(255, 168, 111), 0.8)
        end
    end
    if stage >= 2 and not folder:FindFirstChild("GardenTree") then
        local trunk = part(folder, "GardenTree", Vector3.new(4, 18, 4), CFrame.new(0, 14, 12), Color3.fromRGB(112, 79, 51), Enum.Material.Wood)
        local canopy = part(folder, "TreeCanopy", Vector3.new(19, 19, 19), CFrame.new(0, 25, 12), Color3.fromRGB(83, 157, 91), Enum.Material.Grass, Enum.PartType.Ball)
        trunk.CanCollide = false
        canopy.CanCollide = false
    end
    if stage >= 3 and not folder:FindFirstChild("GardenPond") then
        local pond = part(folder, "GardenPond", Vector3.new(26, 1, 16), CFrame.new(0, 5.8, -51), Color3.fromRGB(91, 190, 220), Enum.Material.Glass)
        pond.Transparency = 0.25
        pond.CanCollide = false
    end
end

local function buildWorld()
    local island = Instance.new("Folder")
    island.Name = "Island"
    island.Parent = world
    part(island, "FloatingRock", Vector3.new(180, 18, 180), CFrame.new(0, -8, 0) * CFrame.Angles(0, 0, math.rad(90)), Color3.fromRGB(91, 83, 77), Enum.Material.Slate, Enum.PartType.Cylinder)
    part(island, "GrassTop", Vector3.new(174, 5, 174), CFrame.new(0, 3, 0) * CFrame.Angles(0, 0, math.rad(90)), Color3.fromRGB(104, 177, 104), Enum.Material.Grass, Enum.PartType.Cylinder)

    local spawn = Instance.new("SpawnLocation")
    spawn.Name = "GardenSpawn"
    spawn.Size = Vector3.new(10, 1, 10)
    spawn.Position = Vector3.new(0, 6.5, 48)
    spawn.Anchored = true
    spawn.Neutral = true
    spawn.Duration = 0
    spawn.Parent = island

    local sign = part(island, "GardenSign", Vector3.new(18, 9, 1), CFrame.new(0, 10, 57), Color3.fromRGB(113, 76, 49), Enum.Material.Wood)
    local surface = Instance.new("SurfaceGui")
    surface.Face = Enum.NormalId.Front
    surface.Parent = sign
    local label = Instance.new("TextLabel")
    label.Size = UDim2.fromScale(1, 1)
    label.BackgroundTransparency = 1
    label.Text = "THE FLOATING ISLAND GARDEN"
    label.TextColor3 = Color3.fromRGB(255, 247, 218)
    label.TextScaled = true
    label.Font = Enum.Font.GothamBold
    label.Parent = surface

    local plots = Instance.new("Folder")
    plots.Name = "GardenPlots"
    plots.Parent = world
    local positions = {
        Vector3.new(-28, 6, -12),
        Vector3.new(-16, 6, -25),
        Vector3.new(0, 6, -29),
        Vector3.new(16, 6, -25),
        Vector3.new(28, 6, -12),
        Vector3.new(0, 6, -8),
    }
    local colors = {
        Color3.fromRGB(255, 117, 145),
        Color3.fromRGB(255, 190, 91),
        Color3.fromRGB(160, 135, 255),
        Color3.fromRGB(255, 238, 130),
        Color3.fromRGB(116, 202, 220),
        Color3.fromRGB(244, 145, 210),
    }
    for index, position in positions do
        local plot = part(plots, "FlowerPlot" .. index, Vector3.new(10, 1, 10), CFrame.new(position), Color3.fromRGB(113, 83, 61), Enum.Material.Ground, Enum.PartType.Cylinder)
        local plantPrompt = prompt(plot, "Plant a Flower", "Empty Garden Plot")
        local waterPrompt = prompt(plot, "Water Flower", "Help the Garden")
        waterPrompt.Enabled = false
        actions["plant-plot-" .. index] = {
            category = "create",
            prompt = plantPrompt,
            onAccepted = function()
                flower(world, position + Vector3.new(0, 1, 0), colors[index], 1)
                plantPrompt.Enabled = false
                waterPrompt.Enabled = true
            end,
        }
        actions["water-plot-" .. index] = {
            category = "help",
            prompt = waterPrompt,
            onAccepted = function()
                waterPrompt.Enabled = false
                local sparkle =
                    part(world, "WaterSparkle", Vector3.new(1.2, 1.2, 1.2), CFrame.new(position + Vector3.new(0, 4, 0)), Color3.fromRGB(112, 213, 255), Enum.Material.Neon, Enum.PartType.Ball)
                sparkle.CanCollide = false
                task.delay(2, function()
                    if sparkle.Parent then
                        sparkle:Destroy()
                    end
                end)
            end,
        }
    end

    local seeds = Instance.new("Folder")
    seeds.Name = "HiddenSeeds"
    seeds.Parent = world
    local seedPositions = {
        Vector3.new(-48, 8, 24),
        Vector3.new(45, 8, 18),
        Vector3.new(0, 8, -48),
    }
    for index, position in seedPositions do
        local seed = part(seeds, "HiddenSeed" .. index, Vector3.new(2, 2, 2), CFrame.new(position), Color3.fromRGB(255, 224, 92), Enum.Material.Neon, Enum.PartType.Ball)
        seed.CanCollide = false
        local seedPrompt = prompt(seed, "Discover Seed", "Hidden Garden Seed")
        actions["discover-seed-" .. index] = {
            category = "discover",
            prompt = seedPrompt,
            onAccepted = function()
                seed.Transparency = 1
                seedPrompt.Enabled = false
            end,
        }
    end
end

local function handleAction(player, actionId, action)
    local character = player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local target = action.prompt.Parent
    if not action.prompt.Enabled or not root or not humanoid or humanoid.Health <= 0 or not target then return end
    if (root.Position - target.Position).Magnitude > 16 then return end
    local now = os.clock()
    if now - (cooldowns[player.UserId] or 0) < 0.8 then return end
    cooldowns[player.UserId] = now

    local result = ProjectProgress.recordContribution(progress, player.UserId, actionId, action.category)
    if not result.accepted then
        publish(player, "That garden task has already been completed.")
        return
    end
    action.onAccepted()
    applyMilestone(result.stage)
    local message = "Lovely work! Your contribution helped the garden grow."
    if result.milestoneReached then
        message = "Community milestone reached! The island has grown."
    end
    broadcast(message)
end

buildWorld()
for actionId, action in actions do
    action.prompt.Triggered:Connect(function(player)
        handleAction(player, actionId, action)
    end)
end
Players.PlayerAdded:Connect(function(player)
    task.delay(2, function()
        if player.Parent == Players then
            publish(player, "Welcome! Plant, discover, or help the garden grow.")
        end
    end)
end)
Players.PlayerRemoving:Connect(function(player)
    cooldowns[player.UserId] = nil
end)
for _, player in Players:GetPlayers() do
    publish(player, "Welcome! Plant, discover, or help the garden grow.")
end
