local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local ProjectProgress = require(script.Parent.ProjectProgress)
local PlantGrowth = require(script.Parent.PlantGrowth)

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
    item.CastShadow = true
    if shape then
        item.Shape = shape
    end
    item.Parent = parent
    return item
end

local function makeSign(parent, name, position, size, text, face)
    local sign = part(parent, name, size, CFrame.new(position), Color3.fromRGB(113, 76, 49), Enum.Material.Wood)
    local post = part(parent, name .. "Post", Vector3.new(1.2, 7, 1.2), CFrame.new(position - Vector3.new(0, size.Y / 2 + 3.5, 0)), Color3.fromRGB(104, 75, 52), Enum.Material.Wood)
    local surface = Instance.new("SurfaceGui")
    surface.Face = face or Enum.NormalId.Front
    surface.Parent = sign
    local label = Instance.new("TextLabel")
    label.Size = UDim2.fromScale(1, 1)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(255, 247, 218)
    label.TextScaled = true
    label.Font = Enum.Font.GothamBold
    label.Parent = surface
    return sign, post
end

local function makeEntranceGate(parent, name, position, title)
    local frame = CFrame.lookAt(position, Vector3.new(0, position.Y, 0))
    local gate = Instance.new("Model")
    gate.Name = name
    gate.Parent = parent

    for _, side in { -1, 1 } do
        local post = part(gate, "GatePost", Vector3.new(1.8, 9, 1.8), frame * CFrame.new(side * 8, 4.5, 0), Color3.fromRGB(119, 79, 52), Enum.Material.Wood)
        post.CanCollide = true
        local foot = part(gate, "StoneFoot", Vector3.new(3, 1.2, 3), frame * CFrame.new(side * 8, 0.6, 0), Color3.fromRGB(143, 132, 111), Enum.Material.Slate)
        foot.CanCollide = true
    end

    part(gate, "UpperCrossbeam", Vector3.new(19, 1.8, 2.4), frame * CFrame.new(0, 9.1, 0), Color3.fromRGB(113, 73, 48), Enum.Material.Wood)
    part(gate, "LowerCrossbeam", Vector3.new(16.5, 0.8, 2), frame * CFrame.new(0, 7.5, 0), Color3.fromRGB(139, 94, 61), Enum.Material.Wood)
    local plaque = part(gate, "IslandNamePlaque", Vector3.new(12, 2.8, 0.7), frame * CFrame.new(0, 7.7, -1.35), Color3.fromRGB(83, 102, 73), Enum.Material.Wood)
    plaque.CanCollide = false
    local surface = Instance.new("SurfaceGui")
    surface.Face = Enum.NormalId.Front
    surface.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
    surface.PixelsPerStud = 45
    surface.Parent = plaque
    local label = Instance.new("TextLabel")
    label.Size = UDim2.fromScale(1, 1)
    label.BackgroundTransparency = 1
    label.Text = title
    label.TextColor3 = Color3.fromRGB(255, 247, 218)
    label.TextScaled = true
    label.Font = Enum.Font.GothamBold
    label.Parent = surface
    return gate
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

local function addParticleEmitter(parent, name, texture, rate, lifetime, speed, size)
    local attachment = Instance.new("Attachment")
    attachment.Name = name .. "Attachment"
    attachment.Parent = parent
    local emitter = Instance.new("ParticleEmitter")
    emitter.Name = name
    emitter.Texture = texture
    emitter.Rate = rate
    emitter.Lifetime = lifetime
    emitter.Speed = speed
    emitter.Size = size
    emitter.SpreadAngle = Vector2.new(35, 35)
    emitter.LightEmission = 0.55
    emitter.Rotation = NumberRange.new(0, 360)
    emitter.RotSpeed = NumberRange.new(-45, 45)
    emitter.Parent = attachment
    return emitter
end

local function addSpatialSound(parent, name, assetId, volume, maxDistance)
    local sound = Instance.new("Sound")
    sound.Name = name
    sound.SoundId = "rbxassetid://" .. tostring(assetId)
    sound.Volume = volume
    sound.Looped = true
    sound.RollOffMode = Enum.RollOffMode.InverseTapered
    sound.RollOffMinDistance = 10
    sound.RollOffMaxDistance = maxDistance
    sound:SetAttribute("AudioCategory", "Ambience")
    sound:SetAttribute("BaseVolume", volume)
    sound.Parent = parent
    sound:Play()
    return sound
end

local function createSoundAnchor(parent, name, position, assetId, volume, maxDistance)
    local anchor = part(parent, name, Vector3.new(1, 1, 1), CFrame.new(position), Color3.new(1, 1, 1), Enum.Material.SmoothPlastic)
    anchor.Transparency = 1
    anchor.CanCollide = false
    anchor.CastShadow = false
    addSpatialSound(anchor, name .. "Sound", assetId, volume, maxDistance)
    return anchor
end

local function createBirdFlock(parent)
    local route = {
        Vector3.new(-215, 39, -145),
        Vector3.new(-145, 49, -105),
        Vector3.new(-72, 48, -82),
        Vector3.new(0, 43, -65),
        Vector3.new(78, 50, -18),
        Vector3.new(158, 48, 92),
        Vector3.new(195, 39, 145),
        Vector3.new(105, 48, 95),
    }
    local flock = Instance.new("Folder")
    flock.Name = "SkygardenBirds"
    flock.Parent = parent

    for birdIndex = 1, 4 do
        local startIndex = birdIndex * 2
        local startPosition = route[(startIndex - 1) % #route + 1] + Vector3.new(0, birdIndex * 0.8, 0)
        local nextPosition = route[startIndex % #route + 1]
        local bird = Instance.new("Model")
        bird.Name = "SkygardenBird" .. birdIndex
        bird.Parent = flock

        local body = part(
            bird,
            "Body",
            Vector3.new(1.15, 0.55, 0.65),
            CFrame.lookAt(startPosition, nextPosition),
            Color3.fromRGB(91, 75, 61),
            Enum.Material.SmoothPlastic,
            Enum.PartType.Ball
        )
        body.CanCollide = false
        body.CanTouch = false
        body.CanQuery = false

        for _, side in { -1, 1 } do
            local wing = part(
                bird,
                if side < 0 then "LeftWing" else "RightWing",
                Vector3.new(0.95, 0.16, 0.62),
                body.CFrame * CFrame.new(side * 0.72, 0.08, 0) * CFrame.Angles(0, 0, math.rad(side * 12)),
                Color3.fromRGB(116, 96, 77),
                Enum.Material.SmoothPlastic,
                Enum.PartType.Wedge
            )
            wing.CanCollide = false
            wing.CanTouch = false
            wing.CanQuery = false
            wing.Anchored = false
            local weld = Instance.new("WeldConstraint")
            weld.Part0 = body
            weld.Part1 = wing
            weld.Parent = body
        end
        bird.PrimaryPart = body

        task.spawn(function()
            local routeIndex = startIndex
            while bird.Parent do
                local nextIndex = routeIndex % #route + 1
                local afterNextIndex = nextIndex % #route + 1
                local destination = route[nextIndex] + Vector3.new(0, birdIndex * 0.8, 0)
                local lookAhead = route[afterNextIndex]
                local tween = TweenService:Create(
                    body,
                    TweenInfo.new(6 + birdIndex * 0.55, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
                    { CFrame = CFrame.lookAt(destination, lookAhead) }
                )
                tween:Play()
                tween.Completed:Wait()
                if not bird.Parent then
                    break
                end

                if nextIndex == 4 then
                    for _ = 1, 7 do
                        local playerNearby = false
                        for _, player in Players:GetPlayers() do
                            local character = player.Character
                            local root = character and character:FindFirstChild("HumanoidRootPart")
                            if root and (root.Position - destination).Magnitude < 18 then
                                playerNearby = true
                                break
                            end
                        end
                        if playerNearby then
                            break
                        end
                        task.wait(1)
                    end
                else
                    task.wait(2 + birdIndex * 0.5)
                end
                routeIndex = nextIndex
            end
        end)
    end
end

local function animateWaterRibbon(ribbon, travelDistance, duration)
    local origin = ribbon.CFrame
    task.spawn(function()
        while ribbon.Parent do
            local tween = TweenService:Create(
                ribbon,
                TweenInfo.new(duration, Enum.EasingStyle.Linear),
                { CFrame = origin * CFrame.new(0, -travelDistance, 0), Transparency = 0.72 }
            )
            tween:Play()
            tween.Completed:Wait()
            if ribbon.Parent then
                ribbon.CFrame = origin
                ribbon.Transparency = 0.24
            end
        end
    end)
end

local function animatePoolRipples(parent, center)
    task.spawn(function()
        while parent.Parent do
            local ring = part(
                parent,
                "WaterRipple",
                Vector3.new(0.16, 2, 2),
                CFrame.new(center) * CFrame.Angles(0, 0, math.rad(90)),
                Color3.fromRGB(196, 242, 255),
                Enum.Material.Neon,
                Enum.PartType.Cylinder
            )
            ring.Transparency = 0.28
            ring.CanCollide = false
            local tween = TweenService:Create(
                ring,
                TweenInfo.new(2.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                { Size = Vector3.new(0.16, 15, 15), Transparency = 1 }
            )
            tween:Play()
            tween.Completed:Wait()
            if ring.Parent then
                ring:Destroy()
            end
            task.wait(0.7)
        end
    end)
end

local function scalePlantToGround(model, scale, groundPosition)
    model:ScaleTo(scale)
    local bounds, size = model:GetBoundingBox()
    local bottomY = bounds.Position.Y - size.Y / 2
    model:PivotTo(model:GetPivot() + Vector3.new(0, groundPosition.Y - bottomY, 0))
end

local function addGrowthLabel(primaryPart)
    local gui = Instance.new("BillboardGui")
    gui.Name = "PlantGrowthLabel"
    gui.Size = UDim2.fromOffset(116, 25)
    gui.StudsOffset = Vector3.new(0, 2.4, 0)
    gui.AlwaysOnTop = true
    gui.MaxDistance = 45
    gui.Adornee = primaryPart
    gui.Parent = primaryPart

    local label = Instance.new("TextLabel")
    label.Name = "Stage"
    label.Size = UDim2.fromScale(1, 1)
    label.BackgroundTransparency = 1
    label.Font = Enum.Font.GothamBold
    label.Text = "Seedling"
    label.TextColor3 = Color3.fromRGB(244, 255, 220)
    label.TextStrokeTransparency = 0.35
    label.TextSize = 13
    label.Parent = gui
    return label
end


local function flower(parent, position, color, scale, species)
    species = species or "Daisy"
    local model = Instance.new("Model")
    model.Name = species
    model:SetAttribute("Species", species)
    model.Parent = parent

    local stemHeight = if species == "Sunflower" then 4.5 else 3.5
    local stem = part(
        model,
        "FlowerStem",
        Vector3.new(stemHeight * scale, 0.3 * scale, 0.3 * scale),
        CFrame.new(position + Vector3.new(0, stemHeight * 0.5 * scale, 0)) * CFrame.Angles(0, 0, math.rad(90)),
        Color3.fromRGB(75, 145, 82),
        Enum.Material.Grass,
        Enum.PartType.Cylinder
    )
    stem.CanCollide = false
    local center = position + Vector3.new(0, stemHeight * scale, 0)

    if species == "Lavender" then
        for cluster = 1, 7 do
            local height = (cluster - 4) * 0.38 * scale
            for side = 1, 3 do
                local angle = math.pi * 2 * side / 3 + cluster * 0.55
                local offset = Vector3.new(math.cos(angle) * 0.34, height, math.sin(angle) * 0.34) * scale
                local bloom = part(model, "LavenderFloret", Vector3.new(0.42, 0.52, 0.42) * scale, CFrame.new(center + offset), color, Enum.Material.SmoothPlastic, Enum.PartType.Ball)
                bloom.CanCollide = false
            end
        end
    else
        local petalCount = if species == "Sunflower" then 12 else if species == "Bluebell" then 5 else if species == "Starflower" then 6 else 8
        for petal = 1, petalCount do
            local angle = math.pi * 2 * petal / petalCount
            local radius = if species == "Sunflower" then 1.05 else 0.8
            local verticalOffset = if species == "Bluebell" then -0.22 else 0
            local offset = Vector3.new(math.cos(angle) * radius, verticalOffset, math.sin(angle) * radius) * scale
            local petalSize = if species == "Starflower" then Vector3.new(0.58, 1.05, 0.42) else if species == "Sunflower" then Vector3.new(0.9, 0.72, 0.9) else Vector3.new(0.95, 0.58, 0.95)
            local bloom = part(
                model,
                "FlowerPetal",
                petalSize * scale,
                CFrame.new(center + offset) * CFrame.Angles(0, -angle, if species == "Starflower" then math.rad(22) else 0),
                color,
                Enum.Material.SmoothPlastic,
                Enum.PartType.Ball
            )
            bloom.CanCollide = false
        end
    end

    local heartColor = if species == "Sunflower" then Color3.fromRGB(92, 61, 39) else if species == "Bluebell" then Color3.fromRGB(207, 232, 255) else Color3.fromRGB(255, 220, 90)
    local heartSize = if species == "Sunflower" then 1.15 else 0.7
    local heart = part(model, "FlowerHeart", Vector3.new(heartSize, heartSize, heartSize) * scale, CFrame.new(center), heartColor, Enum.Material.Neon, Enum.PartType.Ball)
    heart.CanCollide = false
    model.PrimaryPart = heart
    return model
end

local function tree(parent, position, scale, canopyColor)
    local trunk = part(
        parent,
        "TreeTrunk",
        Vector3.new(10, 2.4, 2.4) * scale,
        CFrame.new(position + Vector3.new(0, 4.8 * scale, 0)) * CFrame.Angles(0, 0, math.rad(90)),
        Color3.fromRGB(112, 78, 52),
        Enum.Material.Wood,
        Enum.PartType.Cylinder
    )
    trunk.CanCollide = true

    for index = 1, 4 do
        local angle = math.pi * 2 * index / 4
        local root = part(
            parent,
            "TreeRoot",
            Vector3.new(4.5, 1.5, 2) * scale,
            CFrame.new(position + Vector3.new(math.cos(angle) * 2.1 * scale, 0.65 * scale, math.sin(angle) * 2.1 * scale)) * CFrame.Angles(0, -angle, math.rad(-8)),
            Color3.fromRGB(112, 78, 52),
            Enum.Material.Wood
        )
        root.CanCollide = false
    end

    local canopyOffsets = {
        Vector3.new(0, 11, 0),
        Vector3.new(-4.2, 10, 0.8),
        Vector3.new(4.1, 10.5, -0.7),
        Vector3.new(0.4, 13.2, 3.2),
        Vector3.new(-1.5, 13, -3.1),
    }
    for index, offset in canopyOffsets do
        local size = index == 1 and 10.5 or (index == 4 and 7.5 or 8.5)
        local foliage = part(
            parent,
            "TreeCanopy",
            Vector3.new(size, size * 0.9, size) * scale,
            CFrame.new(position + offset * scale),
            canopyColor:Lerp(Color3.fromRGB(255, 255, 255), (index % 3) * 0.025),
            Enum.Material.Grass,
            Enum.PartType.Ball
        )
        foliage.CanCollide = false
    end
end

local function bush(parent, position, scale, color)
    local clusters = {
        { Vector3.new(0, 1.4, 0), Vector3.new(5.5, 3.8, 5.2) },
        { Vector3.new(-2.4, 1.2, 0.8), Vector3.new(4.2, 3.2, 4.3) },
        { Vector3.new(2.2, 1.3, -0.9), Vector3.new(4.4, 3.4, 4.1) },
    }
    for _, cluster in clusters do
        local foliage = part(parent, "Bush", cluster[2] * scale, CFrame.new(position + cluster[1] * scale), color, Enum.Material.Grass, Enum.PartType.Ball)
        foliage.CanCollide = false
    end
end

local function rock(parent, position, size, color)
    local item = part(parent, "GardenRock", size, CFrame.new(position) * CFrame.Angles(math.rad(8), math.rad(23), math.rad(12)), color, Enum.Material.Slate, Enum.PartType.Ball)
    item.CanCollide = true
    return item
end

local function pavingStone(parent, position, size, direction)
    local flatDirection = direction and Vector3.new(direction.X, 0, direction.Z) or Vector3.new(0, 0, -1)
    if flatDirection.Magnitude < 0.001 then
        flatDirection = Vector3.new(0, 0, -1)
    end
    local stone = part(parent, "PathStone", size, CFrame.lookAt(position, position + flatDirection.Unit), Color3.fromRGB(177, 169, 146), Enum.Material.Slate)
    stone.CanCollide = true
    return stone
end

local function buildPath(parent, points, width)
    for segment = 1, #points - 1 do
        local startPoint = points[segment]
        local endPoint = points[segment + 1]
        local delta = endPoint - startPoint
        local distance = delta.Magnitude
        local direction = delta.Unit
        local count = math.max(1, math.ceil(distance / 5.2))
        for step = 0, count do
            local position = startPoint:Lerp(endPoint, step / count)
            pavingStone(parent, position, Vector3.new(width or 7, 0.35, 5.8), direction)
        end
    end
end

local function buildIsland(name, center, radius, topY, grassColor)
    local island = Instance.new("Model")
    island.Name = name
    island.Parent = world
    local diameter = radius * 2
    local terrain = Workspace.Terrain

    -- Use Terrain for textured rock strata while keeping the grass collision
    -- plane as a Part so bridge and path elevations remain exact.
    terrain:FillBlock(CFrame.new(center.X, topY - 30, center.Z), Vector3.new(diameter + 14, diameter + 100, diameter + 14), Enum.Material.Air)
    terrain:FillCylinder(CFrame.new(center.X, topY - 15, center.Z), 24, radius * 0.94, Enum.Material.Rock)

    local underside = part(
        island,
        "TaperedRockUnderside",
        Vector3.new(radius * 1.22, 30, radius * 1.22),
        CFrame.new(center.X, topY - 31, center.Z),
        Color3.fromRGB(76, 73, 70),
        Enum.Material.Slate,
        Enum.PartType.Ball
    )
    underside.CanCollide = true

    local grass = part(
        island,
        "GrassSurface",
        Vector3.new(5, diameter, diameter),
        CFrame.new(center.X, topY - 2.5, center.Z) * CFrame.Angles(0, 0, math.rad(90)),
        grassColor,
        Enum.Material.Grass,
        Enum.PartType.Cylinder
    )
    grass.CanCollide = true

    local islandRotation = math.atan2(center.Z, center.X) * 0.12
    for index = 1, 7 do
        local angle = math.pi * 2 * index / 7 + islandRotation + (index % 2) * 0.08
        local shelfRadius = radius * (0.78 + (index % 3) * 0.025)
        local shelf = part(
            island,
            "GrassEdgeShelf",
            Vector3.new(radius * 0.38, 4, radius * 0.31),
            CFrame.new(center.X + math.cos(angle) * shelfRadius, topY - 3.5, center.Z + math.sin(angle) * shelfRadius) * CFrame.Angles(0, -angle, 0),
            grassColor:Lerp(Color3.fromRGB(255, 255, 255), (index % 3) * 0.025),
            Enum.Material.Grass,
            Enum.PartType.Ball
        )
        shelf.CanCollide = true
    end

    local bridgeApproachAngles = if center.Magnitude < 1 then { math.rad(45), math.rad(135), math.rad(225), math.rad(315) } else { math.atan2(-center.Z, -center.X) }
    local approachClearance = if center.Magnitude < 1 then math.rad(18) else math.rad(24)

    for index = 1, 14 do
        local angle = math.pi * 2 * index / 14 + islandRotation + (index % 3 - 1) * 0.075
        local clearsBridgeApproach = true
        for _, approachAngle in bridgeApproachAngles do
            local difference = math.atan2(math.sin(angle - approachAngle), math.cos(angle - approachAngle))
            if math.abs(difference) < approachClearance then
                clearsBridgeApproach = false
                break
            end
        end
        if clearsBridgeApproach then
            local radial = radius * (0.92 + (index % 4) * 0.025)
            local rockSize = 10 + (index % 5) * 3
            local outcrop = rock(
                island,
                Vector3.new(center.X + math.cos(angle) * radial, topY - 1.5, center.Z + math.sin(angle) * radial),
                Vector3.new(rockSize * 1.1, rockSize * 0.85, rockSize * 0.95),
                Color3.fromRGB(91, 86, 81):Lerp(Color3.fromRGB(139, 132, 119), (index % 5) * 0.035)
            )
            outcrop.CanCollide = false
        end
    end

    for index = 1, 7 do
        local angle = math.pi * 2 * (index + 0.5) / 7 + islandRotation + (index % 2) * 0.11
        local clearsBridgeApproach = true
        for _, approachAngle in bridgeApproachAngles do
            local difference = math.atan2(math.sin(angle - approachAngle), math.cos(angle - approachAngle))
            if math.abs(difference) < approachClearance then
                clearsBridgeApproach = false
                break
            end
        end
        if clearsBridgeApproach then
            local radial = radius * (0.91 + (index % 3) * 0.035)
            local ledge = rock(
                island,
                Vector3.new(center.X + math.cos(angle) * radial, topY - 24, center.Z + math.sin(angle) * radial),
                Vector3.new(15 + (index % 3) * 4, 9 + (index % 2) * 3, 13),
                Color3.fromRGB(82 + (index % 4) * 4, 79 + (index % 3) * 3, 74 + (index % 3) * 3)
            )
            ledge.CanCollide = false
        end
    end

    for index = 1, 5 do
        local angle = math.pi * 2 * index / 5 + islandRotation
        local length = 10 + (index % 3) * 4
        local width = 4 + (index % 2) * 1.5
        local shard = part(
            island,
            "HangingRockSpire",
            Vector3.new(width, length, width),
            CFrame.new(center.X + math.cos(angle) * radius * 0.3, topY - 43.5 - length / 2, center.Z + math.sin(angle) * radius * 0.3) * CFrame.Angles(math.rad(8), angle, math.rad(12)),
            Color3.fromRGB(79 + index * 2, 75 + index * 2, 70 + index),
            Enum.Material.Slate,
            Enum.PartType.Ball
        )
        shard.CanCollide = false
    end
    return island
end

local function buildBridge(name, startPoint, endPoint)
    local bridge = Instance.new("Model")
    bridge.Name = name
    bridge.Parent = world
    local midpoint = (startPoint + endPoint) / 2
    local length = (endPoint - startPoint).Magnitude
    local frame = CFrame.lookAt(midpoint, endPoint)

    local support = part(bridge, "BridgeSupport", Vector3.new(9, 0.8, length), frame, Color3.fromRGB(103, 76, 54), Enum.Material.Wood)
    support.CanCollide = true

    local plankCount = math.max(2, math.floor(length / 4.2))
    for index = 0, plankCount do
        local z = -length / 2 + (length * index / plankCount)
        local plank = part(
            bridge,
            "DeckPlank",
            Vector3.new(8.8, 0.35, 4.05),
            frame * CFrame.new(0, 0.56, z),
            index % 2 == 0 and Color3.fromRGB(151, 111, 75) or Color3.fromRGB(139, 101, 68),
            Enum.Material.WoodPlanks
        )
        plank.CanCollide = true
    end

    for _, side in { -1, 1 } do
        local rail = part(bridge, "Handrail", Vector3.new(0.65, 1.7, length), frame * CFrame.new(side * 4.35, 1.65, 0), Color3.fromRGB(104, 75, 52), Enum.Material.Wood)
        rail.CanCollide = true
        for distance = -length / 2 + 3, length / 2 - 3, 12 do
            local post = part(bridge, "RailPost", Vector3.new(0.9, 2.6, 0.9), frame * CFrame.new(side * 4.35, 1.05, distance), Color3.fromRGB(111, 80, 55), Enum.Material.Wood)
            post.CanCollide = true
        end
    end
    return bridge
end

local function buildHut(parent, center, topY)
    local hut = Instance.new("Model")
    hut.Name = "GardenHut"
    hut.Parent = parent
    local base = Vector3.new(center.X, topY, center.Z)
    part(hut, "HutFloor", Vector3.new(28, 2, 24), CFrame.new(base + Vector3.new(0, 1, 0)), Color3.fromRGB(145, 112, 78), Enum.Material.WoodPlanks)
    part(hut, "BackWall", Vector3.new(28, 13, 1.5), CFrame.new(base + Vector3.new(0, 8.5, -11)), Color3.fromRGB(205, 185, 145), Enum.Material.WoodPlanks)
    part(hut, "LeftWall", Vector3.new(1.5, 13, 22), CFrame.new(base + Vector3.new(-13, 8.5, 0)), Color3.fromRGB(205, 185, 145), Enum.Material.WoodPlanks)
    part(hut, "RightWall", Vector3.new(1.5, 13, 22), CFrame.new(base + Vector3.new(13, 8.5, 0)), Color3.fromRGB(205, 185, 145), Enum.Material.WoodPlanks)
    part(hut, "FrontLeft", Vector3.new(9, 13, 1.5), CFrame.new(base + Vector3.new(-9.5, 8.5, 11)), Color3.fromRGB(205, 185, 145), Enum.Material.WoodPlanks)
    part(hut, "FrontRight", Vector3.new(9, 13, 1.5), CFrame.new(base + Vector3.new(9.5, 8.5, 11)), Color3.fromRGB(205, 185, 145), Enum.Material.WoodPlanks)
    part(hut, "DoorHeader", Vector3.new(10, 2, 1.5), CFrame.new(base + Vector3.new(0, 14, 11)), Color3.fromRGB(120, 82, 54), Enum.Material.Wood)
    local door = part(hut, "Door", Vector3.new(7, 10, 0.6), CFrame.new(base + Vector3.new(0, 6, 11.9)), Color3.fromRGB(116, 78, 51), Enum.Material.Wood)
    door.CanCollide = false
    part(hut, "RoofLeft", Vector3.new(30, 2, 14), CFrame.new(base + Vector3.new(0, 16, -5)) * CFrame.Angles(math.rad(-30), 0, 0), Color3.fromRGB(112, 79, 57), Enum.Material.WoodPlanks)
    part(hut, "RoofRight", Vector3.new(30, 2, 14), CFrame.new(base + Vector3.new(0, 16, 5)) * CFrame.Angles(math.rad(30), 0, 0), Color3.fromRGB(112, 79, 57), Enum.Material.WoodPlanks)
    for _, x in { -8, 8 } do
        part(hut, "Window", Vector3.new(4, 4, 0.5), CFrame.new(base + Vector3.new(x, 9, 11.9)), Color3.fromRGB(137, 205, 218), Enum.Material.Glass)
    end
    part(hut, "Porch", Vector3.new(34, 1, 9), CFrame.new(base + Vector3.new(0, 1.5, 17)), Color3.fromRGB(145, 112, 78), Enum.Material.WoodPlanks)
    for index = 1, 3 do
        local step = part(
            hut,
            "PorchStep" .. index,
            Vector3.new(12, 0.65, 4),
            CFrame.new(base + Vector3.new(0, 0.325 + (index - 1) * 0.65, 21 + (3 - index) * 3)),
            Color3.fromRGB(139, 101, 68),
            Enum.Material.WoodPlanks
        )
        step.CanCollide = true
    end
    part(hut, "WelcomeBench", Vector3.new(9, 2, 2), CFrame.new(base + Vector3.new(-18, 2, 3)), Color3.fromRGB(124, 88, 57), Enum.Material.Wood)
    part(hut, "WelcomeSign", Vector3.new(12, 5, 1), CFrame.new(base + Vector3.new(0, 5, 31)), Color3.fromRGB(116, 81, 52), Enum.Material.Wood)
end

local function setAtmosphere()
    Lighting.ClockTime = 7
    Lighting.Brightness = 2.1
    Lighting.Ambient = Color3.fromRGB(130, 150, 157)
    Lighting.OutdoorAmbient = Color3.fromRGB(150, 170, 176)
    Lighting.FogColor = Color3.fromRGB(190, 222, 232)
    Lighting.FogStart = 500
    Lighting.FogEnd = 1800
    local atmosphere = Lighting:FindFirstChildOfClass("Atmosphere") or Instance.new("Atmosphere")
    atmosphere.Density = 0.22
    atmosphere.Offset = 0.12
    atmosphere.Color = Color3.fromRGB(190, 225, 238)
    atmosphere.Decay = Color3.fromRGB(105, 154, 176)
    atmosphere.Glare = 0.12
    atmosphere.Haze = 1.1
    atmosphere.Parent = Lighting
    local clouds = Workspace.Terrain:FindFirstChildOfClass("Clouds") or Instance.new("Clouds")
    clouds.Cover = 0.28
    clouds.Density = 0.38
    clouds.Color = Color3.fromRGB(238, 246, 247)
    clouds.Parent = Workspace.Terrain
    local sky = Lighting:FindFirstChildOfClass("Sky") or Instance.new("Sky")
    sky.CelestialBodiesShown = true
    sky.StarCount = 1200
    sky.SunAngularSize = 12
    sky.MoonAngularSize = 10
    sky.Parent = Lighting

    local skyCycle = {
        { hour = 0, brightness = 1.05, ambient = Color3.fromRGB(49, 65, 94), outdoor = Color3.fromRGB(67, 82, 117), fog = Color3.fromRGB(76, 101, 143), sky = Color3.fromRGB(105, 132, 181), decay = Color3.fromRGB(43, 57, 91), density = 0.3 },
        { hour = 5, brightness = 1.15, ambient = Color3.fromRGB(94, 91, 112), outdoor = Color3.fromRGB(128, 111, 126), fog = Color3.fromRGB(190, 139, 139), sky = Color3.fromRGB(235, 177, 151), decay = Color3.fromRGB(111, 91, 123), density = 0.27 },
        { hour = 7, brightness = 1.8, ambient = Color3.fromRGB(137, 128, 123), outdoor = Color3.fromRGB(185, 165, 145), fog = Color3.fromRGB(232, 190, 159), sky = Color3.fromRGB(244, 213, 183), decay = Color3.fromRGB(143, 133, 145), density = 0.23 },
        { hour = 10, brightness = 2.3, ambient = Color3.fromRGB(130, 150, 157), outdoor = Color3.fromRGB(164, 184, 181), fog = Color3.fromRGB(190, 222, 232), sky = Color3.fromRGB(190, 225, 238), decay = Color3.fromRGB(105, 154, 176), density = 0.2 },
        { hour = 17, brightness = 2.1, ambient = Color3.fromRGB(151, 140, 135), outdoor = Color3.fromRGB(190, 164, 151), fog = Color3.fromRGB(230, 170, 151), sky = Color3.fromRGB(246, 192, 161), decay = Color3.fromRGB(147, 112, 132), density = 0.23 },
        { hour = 19, brightness = 1.5, ambient = Color3.fromRGB(100, 91, 112), outdoor = Color3.fromRGB(132, 113, 142), fog = Color3.fromRGB(137, 121, 168), sky = Color3.fromRGB(172, 145, 190), decay = Color3.fromRGB(83, 80, 128), density = 0.27 },
        { hour = 21, brightness = 1.1, ambient = Color3.fromRGB(58, 72, 104), outdoor = Color3.fromRGB(75, 91, 128), fog = Color3.fromRGB(85, 107, 153), sky = Color3.fromRGB(115, 144, 190), decay = Color3.fromRGB(49, 66, 106), density = 0.3 },
    }

    local function updateSky()
        local hour = Lighting.ClockTime
        local previous = skyCycle[#skyCycle]
        local following = skyCycle[1]
        local previousHour = previous.hour
        local followingHour = following.hour + 24
        local adjustedHour = if hour < skyCycle[1].hour then hour + 24 else hour

        if hour >= skyCycle[1].hour and hour < skyCycle[#skyCycle].hour then
            for index = 1, #skyCycle - 1 do
                if hour >= skyCycle[index].hour and hour < skyCycle[index + 1].hour then
                    previous = skyCycle[index]
                    following = skyCycle[index + 1]
                    previousHour = previous.hour
                    followingHour = following.hour
                    break
                end
            end
        end

        local alpha = math.clamp((adjustedHour - previousHour) / (followingHour - previousHour), 0, 1)
        Lighting.Brightness = previous.brightness + (following.brightness - previous.brightness) * alpha
        Lighting.Ambient = previous.ambient:Lerp(following.ambient, alpha)
        Lighting.OutdoorAmbient = previous.outdoor:Lerp(following.outdoor, alpha)
        Lighting.FogColor = previous.fog:Lerp(following.fog, alpha)
        atmosphere.Color = previous.sky:Lerp(following.sky, alpha)
        atmosphere.Decay = previous.decay:Lerp(following.decay, alpha)
        atmosphere.Density = previous.density + (following.density - previous.density) * alpha
    end

    updateSky()
    task.spawn(function()
        while world.Parent do
            task.wait(5)
            Lighting.ClockTime = (Lighting.ClockTime + 0.1) % 24
            updateSky()
        end
    end)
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

local function addContextPrompt(parent, actionText, objectText, message)
    local interaction = prompt(parent, actionText, objectText)
    interaction.Triggered:Connect(function(player)
        publish(player, message)
    end)
    return interaction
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
        for index = 1, 16 do
            local angle = math.pi * 2 * index / 16
            local keepsRouteClear = index ~= 2 and index ~= 4 and index ~= 6 and index ~= 10 and index ~= 14
            if keepsRouteClear then
                flower(border, Vector3.new(math.cos(angle) * 49, 5.5, math.sin(angle) * 49), Color3.fromRGB(255, 168, 111), 0.8)
            end
        end

        local skyheart = Instance.new("Folder")
        skyheart.Name = "SkyheartTree"
        skyheart.Parent = folder
        local treeBase = Vector3.new(0, 5.5, -65)
        local trunk = part(
            skyheart,
            "SkyheartTrunk",
            Vector3.new(15, 2.8, 2.8),
            CFrame.new(treeBase + Vector3.new(0, 7.5, 0)) * CFrame.Angles(0, 0, math.rad(90)),
            Color3.fromRGB(116, 82, 55),
            Enum.Material.Wood,
            Enum.PartType.Cylinder
        )
        trunk.CanCollide = true
        for index = 1, 4 do
            local angle = math.pi * 2 * index / 4
            local root = part(
                skyheart,
                "SkyheartRoot",
                Vector3.new(5.5, 1.3, 1.5),
                CFrame.new(treeBase + Vector3.new(math.cos(angle) * 2.4, 0.7, math.sin(angle) * 2.4))
                    * CFrame.Angles(0, -angle, math.rad(-9)),
                Color3.fromRGB(116, 82, 55),
                Enum.Material.Wood
            )
            root.CanCollide = false
        end
        for index = 1, 3 do
            local angle = math.rad(-52 + index * 52)
            local branch = part(
                skyheart,
                "SkyheartBranch",
                Vector3.new(7, 1.15, 1.15),
                CFrame.new(treeBase + Vector3.new(math.sin(angle) * 4, 12 + index * 0.9, -math.cos(angle) * 1.5))
                    * CFrame.Angles(0, 0, math.rad(90) + angle),
                Color3.fromRGB(116, 82, 55),
                Enum.Material.Wood,
                Enum.PartType.Cylinder
            )
            branch.CanCollide = false
        end
        for index = 1, 5 do
            local angle = math.pi * 2 * index / 5
            local bud = part(
                skyheart,
                "AwakeningBud",
                Vector3.new(2.2, 1.5, 2.2),
                CFrame.new(treeBase + Vector3.new(math.cos(angle) * 4.2, 15 + index % 2, math.sin(angle) * 3)),
                Color3.fromRGB(133, 181, 113),
                Enum.Material.Grass,
                Enum.PartType.Ball
            )
            bud.CanCollide = false
        end
    end

    local skyheart = folder:FindFirstChild("SkyheartTree")
    if stage >= 2 and skyheart and not skyheart:FindFirstChild("GrowingCanopy") then
        local canopy = Instance.new("Folder")
        canopy.Name = "GrowingCanopy"
        canopy.Parent = skyheart
        local canopyPositions = {
            { Vector3.new(0, 22, -65), 8.5 },
            { Vector3.new(-6, 20, -65), 6.5 },
            { Vector3.new(6, 21, -66), 6.8 },
            { Vector3.new(0, 25, -60), 6.2 },
            { Vector3.new(-2, 25, -70), 5.8 },
        }
        for index, entry in canopyPositions do
            local leaf = part(
                canopy,
                "SkyheartCanopy",
                Vector3.new(entry[2], entry[2] * 0.82, entry[2]) * 1,
                CFrame.new(entry[1]),
                Color3.fromRGB(84 + index * 3, 153 + index * 4, 91 + index * 2),
                Enum.Material.Grass,
                Enum.PartType.Ball
            )
            leaf.CanCollide = false
        end
        local heart = part(
            skyheart,
            "SkyheartCore",
            Vector3.new(3.2, 3.2, 3.2),
            CFrame.new(0, 23.5, -65),
            Color3.fromRGB(255, 221, 139),
            Enum.Material.Neon,
            Enum.PartType.Ball
        )
        heart.CanCollide = false
        local light = Instance.new("PointLight")
        light.Name = "SkyheartGlow"
        light.Color = Color3.fromRGB(255, 218, 143)
        light.Brightness = 1.1
        light.Range = 18
        light.Parent = heart
    end

    if stage >= 3 and skyheart and not skyheart:FindFirstChild("MatureCanopy") then
        local mature = Instance.new("Folder")
        mature.Name = "MatureCanopy"
        mature.Parent = skyheart
        local maturePositions = {
            { Vector3.new(-10, 24, -65), 7.5 },
            { Vector3.new(10, 24, -65), 7.5 },
            { Vector3.new(-5, 29, -69), 6.5 },
            { Vector3.new(5, 29, -61), 6.5 },
            { Vector3.new(0, 31, -65), 6.2 },
        }
        for index, entry in maturePositions do
            local leaf = part(
                mature,
                "MatureSkyheartCanopy",
                Vector3.new(entry[2], entry[2] * 0.82, entry[2]),
                CFrame.new(entry[1]),
                Color3.fromRGB(94 + index * 3, 166 + index * 3, 103 + index * 2),
                Enum.Material.Grass,
                Enum.PartType.Ball
            )
            leaf.CanCollide = false
        end
        for index = 1, 8 do
            local angle = math.pi * 2 * index / 8
            local blossom = part(
                mature,
                "SkyheartBlossom",
                Vector3.new(1.2, 1.2, 1.2),
                CFrame.new(Vector3.new(math.cos(angle) * 10, 26 + index % 3 * 2, -65 + math.sin(angle) * 7)),
                Color3.fromRGB(255, 220, 158),
                Enum.Material.Neon,
                Enum.PartType.Ball
            )
            blossom.CanCollide = false
        end
        local heart = skyheart:FindFirstChild("SkyheartCore")
        if heart then
            heart:SetAttribute("Awakened", true)
            heart.Size = Vector3.new(5, 5, 5)
            local light = heart:FindFirstChildOfClass("PointLight")
            if light then
                light.Brightness = 2
                light.Range = 30
            end
            addParticleEmitter(
                heart,
                "SkyheartMotes",
                "rbxasset://textures/particles/sparkles_main.dds",
                3,
                NumberRange.new(1.2, 2.4),
                NumberRange.new(0.4, 1.1),
                NumberSequence.new(0.25, 0)
            )
        end
        for index = 1, 4 do
            local angle = math.pi * 2 * index / 4
            local lightOrb = part(
                mature,
                "FloatingGardenLight",
                Vector3.new(0.9, 0.9, 0.9),
                CFrame.new(Vector3.new(math.cos(angle) * 13, 22 + index % 2 * 3, -65 + math.sin(angle) * 10)),
                Color3.fromRGB(255, 226, 164),
                Enum.Material.Neon,
                Enum.PartType.Ball
            )
            lightOrb.CanCollide = false
            local glow = Instance.new("PointLight")
            glow.Brightness = 0.35
            glow.Range = 8
            glow.Color = Color3.fromRGB(255, 218, 154)
            glow.Parent = lightOrb
        end
    end

    if stage >= 3 and not folder:FindFirstChild("GardenPond") then
        local pond = part(folder, "GardenPond", Vector3.new(30, 1, 20), CFrame.new(0, 5.8, -78), Color3.fromRGB(91, 190, 220), Enum.Material.Glass)
        pond.Transparency = 0.25
        pond.CanCollide = false
        animatePoolRipples(folder, Vector3.new(0, 6.4, -78))
        for index = 1, 5 do
            rock(folder, Vector3.new(-18 + index * 7, 6, -90), Vector3.new(4, 2, 3), Color3.fromRGB(122, 125, 116))
        end
    end
end

local function buildWorld()
    setAtmosphere()

    local main = buildIsland("MainGardenIsland", Vector3.new(0, 0, 0), 112, 5.5, Color3.fromRGB(105, 177, 104))
    local discovery = buildIsland("DiscoveryIsle", Vector3.new(-195, 0, -145), 58, 13, Color3.fromRGB(112, 181, 111))
    local waterfall = buildIsland("WaterfallIsle", Vector3.new(195, 0, -145), 58, 17, Color3.fromRGB(106, 173, 116))
    local cottage = buildIsland("CottageIsle", Vector3.new(-195, 0, 145), 58, 10, Color3.fromRGB(123, 183, 113))
    local gathering = buildIsland("GatheringIsle", Vector3.new(195, 0, 145), 62, 14, Color3.fromRGB(111, 177, 110))

    local bridgeDefinitions = {
        { "BridgeToDiscovery", Vector3.new(-1, 5.5, -1), Vector3.new(-195, 13, -145), 106, 53 },
        { "BridgeToWaterfall", Vector3.new(1, 5.5, -1), Vector3.new(195, 17, -145), 106, 53 },
        { "BridgeToCottage", Vector3.new(-1, 5.5, 1), Vector3.new(-195, 10, 145), 106, 53 },
        { "BridgeToGathering", Vector3.new(1, 5.5, 1), Vector3.new(195, 14, 145), 106, 56 },
    }
    local mainLandings = {}
    local satelliteLandings = {}
    for _, definition in bridgeDefinitions do
        local name, mainCenter, islandCenter, mainRadius, islandRadius = table.unpack(definition)
        local direction = Vector3.new(islandCenter.X, 0, islandCenter.Z).Unit
        local startPoint = Vector3.new(mainCenter.X, mainCenter.Y - 0.735, mainCenter.Z) + direction * mainRadius
        local endPoint = Vector3.new(islandCenter.X, islandCenter.Y - 0.735, islandCenter.Z) - direction * islandRadius
        buildBridge(name, startPoint, endPoint)
        mainLandings[name] = startPoint
        satelliteLandings[name] = endPoint
    end

    local spawn = Instance.new("SpawnLocation")
    spawn.Name = "GardenSpawn"
    spawn.Size = Vector3.new(12, 1, 12)
    spawn.Position = Vector3.new(0, 6.5, 78)
    spawn.Anchored = true
    spawn.Neutral = true
    spawn.Duration = 0
    spawn.Material = Enum.Material.WoodPlanks
    spawn.Color = Color3.fromRGB(145, 112, 78)
    spawn.Parent = main

    local sign = part(main, "GardenSign", Vector3.new(26, 10, 1.5), CFrame.new(0, 12, 94), Color3.fromRGB(113, 76, 49), Enum.Material.Wood)
    local surface = Instance.new("SurfaceGui")
    surface.Face = Enum.NormalId.Front
    surface.Parent = sign
    local label = Instance.new("TextLabel")
    label.Size = UDim2.fromScale(1, 1)
    label.BackgroundTransparency = 1
    label.Text = "THE HEART OF THE SKYGARDEN"
    label.TextColor3 = Color3.fromRGB(255, 247, 218)
    label.TextScaled = true
    label.Font = Enum.Font.GothamBold
    label.Parent = surface

    makeSign(main, "WelcomeGuide", Vector3.new(34, 14, 74), Vector3.new(1.5, 9, 22), "PLANT A FLOWER\nWATER THE GARDEN\nEXPLORE FOR HIDDEN SEEDS", Enum.NormalId.Left)
    addContextPrompt(
        main:FindFirstChild("WelcomeGuide"),
        "Read Garden Guide",
        "Welcome to Little Worlds",
        "Welcome to the Heart of the Skygarden! Plant a flower, water it, or discover a hidden seed. "
            .. "Every accepted action adds to shared Skyheart progress. Flowers stay in the garden; "
            .. "community milestones awaken the tree, grow its canopy, and bring the Skygarden into bloom. "
            .. "Visit the Gathering Pavilion to see how the project grows."
    )

    local plots = Instance.new("Folder")
    plots.Name = "GardenPlots"
    plots.Parent = main
    local positions = {
        Vector3.new(-35, 6, -5),
        Vector3.new(-30, 6, 10),
        Vector3.new(0, 6, -25),
        Vector3.new(30, 6, 10),
        Vector3.new(35, 6, -5),
        Vector3.new(0, 6, -40),
    }
    local species = { "Daisy", "Sunflower", "Bluebell", "Lavender", "Starflower", "Daisy" }
    local colors = {
        Color3.fromRGB(255, 245, 230),
        Color3.fromRGB(255, 190, 65),
        Color3.fromRGB(126, 153, 255),
        Color3.fromRGB(173, 125, 215),
        Color3.fromRGB(245, 228, 255),
        Color3.fromRGB(255, 185, 215),
    }
    for index, position in positions do
        local plotIndex = index
        local plotPosition = position
        local plotColor = colors[index]
        local plotSpecies = species[index]
        local plot = part(
            plots,
            "FlowerPlot" .. index,
            Vector3.new(1, 10, 10),
            CFrame.new(position) * CFrame.Angles(0, 0, math.rad(90)),
            Color3.fromRGB(113, 83, 61),
            Enum.Material.Ground,
            Enum.PartType.Cylinder
        )
        local plantPrompt = prompt(plot, "Plant " .. plotSpecies, plotSpecies .. " Plot")
        local waterPrompt = prompt(plot, "Water Flower", "Garden Flower")
        waterPrompt.Enabled = false
        local waterCycle = 1
        local growthState = PlantGrowth.newState()
        local plantModel = nil
        local growthLabel = nil

        actions["plant-plot-" .. plotIndex] = {
            category = "create",
            prompt = plantPrompt,
            onAccepted = function()
                plantModel = flower(main, plotPosition + Vector3.new(0, 0.5, 0), plotColor, 1, plotSpecies)
                scalePlantToGround(plantModel, PlantGrowth.getStage(1).scale, plotPosition + Vector3.new(0, 0.5, 0))
                growthLabel = addGrowthLabel(plantModel.PrimaryPart)
                plantModel:SetAttribute("GrowthStage", 1)
                plantPrompt.Enabled = false
                waterPrompt.Enabled = true
            end,
        }
        actions["water-plot-" .. plotIndex] = {
            category = "help",
            prompt = waterPrompt,
            contributionId = function()
                return "water-plot-" .. plotIndex .. "-cycle-" .. waterCycle
            end,
            onAccepted = function()
                waterCycle += 1
                waterPrompt.Enabled = false
                local growthResult = PlantGrowth.recordWatering(growthState)
                if growthResult.stageChanged and plantModel and plantModel.Parent then
                    local stage = PlantGrowth.getStage(growthResult.stage)
                    scalePlantToGround(plantModel, stage.scale, plotPosition + Vector3.new(0, 0.5, 0))
                    plantModel:SetAttribute("GrowthStage", growthResult.stage)
                    if growthLabel and growthLabel.Parent then
                        growthLabel.Text = stage.name
                    end
                end

                local sparkle = part(
                    main,
                    "WaterSparkle",
                    Vector3.new(1.2, 1.2, 1.2),
                    CFrame.new(plotPosition + Vector3.new(0, 4, 0)),
                    Color3.fromRGB(112, 213, 255),
                    Enum.Material.Neon,
                    Enum.PartType.Ball
                )
                sparkle.CanCollide = false
                local waterParticles = addParticleEmitter(
                    sparkle,
                    "WateringSparkles",
                    "rbxasset://textures/particles/sparkles_main.dds",
                    0,
                    NumberRange.new(0.45, 0.8),
                    NumberRange.new(2, 5),
                    NumberSequence.new(0.35, 0)
                )
                waterParticles:Emit(14)
                task.delay(2, function()
                    if sparkle.Parent then
                        sparkle:Destroy()
                    end
                end)
                task.delay(12, function()
                    if waterPrompt.Parent and plantPrompt.Parent then
                        waterPrompt.Enabled = true
                    end
                end)
            end,
        }
    end

    for index = 1, 12 do
        local angle = math.pi * 2 * index / 12
        if index ~= 3 then
            local position = Vector3.new(math.cos(angle) * 72, 5.5, math.sin(angle) * 72)
            tree(main, position, 0.9 + (index % 3) * 0.12, Color3.fromRGB(83 + index % 3 * 8, 151 + index % 3 * 7, 91))
            bush(main, position + Vector3.new(4, 0, 3), 0.8, Color3.fromRGB(75, 143, 82))
        end
    end

    buildPath(main, {
        Vector3.new(0, 5.35, 72),
        Vector3.new(0, 5.35, 54),
        Vector3.new(-7, 5.35, 38),
        Vector3.new(-5, 5.35, 22),
        Vector3.new(0, 5.35, 8),
        Vector3.new(0, 5.35, -5),
    }, 8)
    buildPath(main, {
        Vector3.new(0, 5.35, 8),
        Vector3.new(-18, 5.35, -10),
        Vector3.new(-38, 5.35, -30),
        Vector3.new(-58, 5.35, -50),
        Vector3.new(mainLandings.BridgeToDiscovery.X, 5.35, mainLandings.BridgeToDiscovery.Z),
    }, 7)
    buildPath(main, {
        Vector3.new(0, 5.35, 8),
        Vector3.new(18, 5.35, -10),
        Vector3.new(38, 5.35, -30),
        Vector3.new(58, 5.35, -50),
        Vector3.new(mainLandings.BridgeToWaterfall.X, 5.35, mainLandings.BridgeToWaterfall.Z),
    }, 7)
    buildPath(main, {
        Vector3.new(0, 5.35, 8),
        Vector3.new(-18, 5.35, 26),
        Vector3.new(-38, 5.35, 44),
        Vector3.new(-58, 5.35, 62),
        Vector3.new(mainLandings.BridgeToCottage.X, 5.35, mainLandings.BridgeToCottage.Z),
    }, 7)
    buildPath(main, {
        Vector3.new(0, 5.35, 8),
        Vector3.new(18, 5.35, 26),
        Vector3.new(38, 5.35, 44),
        Vector3.new(58, 5.35, 62),
        Vector3.new(mainLandings.BridgeToGathering.X, 5.35, mainLandings.BridgeToGathering.Z),
    }, 7)
    for index = 1, 10 do
        local angle = math.pi * 2 * index / 10
        local position = Vector3.new(math.cos(angle) * 42, 5.5, math.sin(angle) * 42)
        local keepsBridgeApproachClear = index ~= 1 and index ~= 4 and index ~= 6 and index ~= 9
        if keepsBridgeApproachClear then
            flower(main, position, Color3.fromRGB(255, 184, 132), 0.55)
        end
    end

    local discoveryTrees = {
        Vector3.new(-220, 13, -145),
        Vector3.new(-180, 13, -165),
        Vector3.new(-165, 13, -125),
        Vector3.new(-215, 13, -115),
    }
    for index, position in discoveryTrees do
        tree(discovery, position, 1.05, Color3.fromRGB(80, 145 + index * 5, 88))
        bush(discovery, position + Vector3.new(8, 0, 5), 0.7, Color3.fromRGB(71, 132, 78))
    end
    rock(discovery, Vector3.new(-210, 15, -155), Vector3.new(12, 9, 10), Color3.fromRGB(120, 117, 104))
    buildPath(discovery, {
        Vector3.new(satelliteLandings.BridgeToDiscovery.X, 12.85, satelliteLandings.BridgeToDiscovery.Z),
        Vector3.new(-174, 13.05, -128),
        Vector3.new(-192, 13.05, -145),
    }, 7)
    for index = 1, 8 do
        local angle = math.pi * 2 * index / 8
        bush(discovery, Vector3.new(-195 + math.cos(angle) * 39, 13, -145 + math.sin(angle) * 39), 0.85, Color3.fromRGB(76, 137 + index % 3 * 5, 81))
    end
    makeEntranceGate(discovery, "DiscoveryEntrance", Vector3.new(-174, 13, -128), "DISCOVERY GROVE")
    makeSign(discovery, "DiscoverySign", Vector3.new(-195, 25, -190), Vector3.new(20, 7, 1), "DISCOVERY GROVE", Enum.NormalId.Back)
    addContextPrompt(
        discovery:FindFirstChild("DiscoverySign"),
        "Explore the Grove",
        "Discovery Grove",
        "Discovery Grove: follow the woodland path and look for a small golden seed tucked among the trees and rocks."
    )
    createSoundAnchor(discovery, "WoodlandBirds", Vector3.new(-195, 18, -145), 9116970949, 0.22, 95)

    local waterfallCliff = rock(waterfall, Vector3.new(220, 25, -145), Vector3.new(38, 34, 32), Color3.fromRGB(104, 104, 99))
    waterfallCliff.Name = "WaterfallCliff"
    addContextPrompt(
        waterfallCliff,
        "Observe Waterfall",
        "Waterfall Lookout",
        "Crystal Springs: follow the water from its upper spring, down the cascade, into the pool, and along the outflow at the island edge."
    )

    local waterSource = part(
        waterfall,
        "WaterfallSource",
        Vector3.new(18, 0.45, 14),
        CFrame.new(220, 42.25, -134),
        Color3.fromRGB(121, 211, 235),
        Enum.Material.Glass
    )
    waterSource.Transparency = 0.2
    waterSource.CanCollide = false

    local waterSheet = part(
        waterfall,
        "WaterfallFlowBackdrop",
        Vector3.new(16, 25, 0.25),
        CFrame.new(220, 29.5, -128),
        Color3.fromRGB(104, 197, 224),
        Enum.Material.Glass
    )
    waterSheet.Transparency = 0.78
    waterSheet.CanCollide = false
    waterSheet.CastShadow = false

    local cascadeStreams = {
        { x = 213.2, width = 1.05, z = -127.45, tilt = -3, duration = 1.05 },
        { x = 215.1, width = 1.8, z = -127.8, tilt = 2, duration = 1.2 },
        { x = 217.4, width = 0.95, z = -127.35, tilt = -1, duration = 1.12 },
        { x = 219.8, width = 2.1, z = -127.95, tilt = 3, duration = 1.3 },
        { x = 222.5, width = 1.15, z = -127.4, tilt = -2, duration = 1.08 },
        { x = 225.1, width = 1.75, z = -127.75, tilt = 2, duration = 1.24 },
        { x = 227.0, width = 0.9, z = -127.35, tilt = -3, duration = 1.16 },
    }
    for _, stream in cascadeStreams do
        local ribbon = part(
            waterfall,
            "FallingWaterRibbon",
            Vector3.new(stream.width, 23 + stream.width * 0.7, 0.14),
            CFrame.new(stream.x, 29.5, stream.z) * CFrame.Angles(0, 0, math.rad(stream.tilt)),
            Color3.fromRGB(194, 239, 250),
            Enum.Material.Neon
        )
        ribbon.Transparency = 0.2
        ribbon.CanCollide = false
        ribbon.CastShadow = false
        animateWaterRibbon(ribbon, 20, stream.duration)
    end

    local pool = part(waterfall, "WaterfallPool", Vector3.new(42, 1, 27), CFrame.new(220, 16.5, -120), Color3.fromRGB(91, 190, 220), Enum.Material.Glass)
    pool.Transparency = 0.2
    pool.CanCollide = false

    local outflow = part(
        waterfall,
        "WaterfallOutflow",
        Vector3.new(10, 0.45, 17),
        CFrame.new(220, 16.8, -99),
        Color3.fromRGB(103, 197, 224),
        Enum.Material.Glass
    )
    outflow.Transparency = 0.24
    outflow.CanCollide = false

    local lowerCascade = {
        { x = 215.8, width = 1.25, tilt = -2, duration = 1.18 },
        { x = 218.6, width = 1.8, tilt = 2, duration = 1.34 },
        { x = 221.5, width = 1.05, tilt = -1, duration = 1.24 },
        { x = 224.2, width = 1.45, tilt = 3, duration = 1.42 },
    }
    for _, stream in lowerCascade do
        local ribbon = part(
            waterfall,
            "CloudfallRibbon",
            Vector3.new(stream.width, 29, 0.14),
            CFrame.new(stream.x, 1.2, -88.5) * CFrame.Angles(0, 0, math.rad(stream.tilt)),
            Color3.fromRGB(194, 239, 250),
            Enum.Material.Neon
        )
        ribbon.Transparency = 0.24
        ribbon.CanCollide = false
        ribbon.CastShadow = false
        animateWaterRibbon(ribbon, 22, stream.duration)
    end

    local lowerPool = part(
        waterfall,
        "CloudfallPool",
        Vector3.new(28, 0.7, 17),
        CFrame.new(220, -14.5, -79),
        Color3.fromRGB(91, 190, 220),
        Enum.Material.Glass
    )
    lowerPool.Transparency = 0.28
    lowerPool.CanCollide = false
    local lowerOutflow = part(
        waterfall,
        "CloudfallOutflow",
        Vector3.new(9, 0.35, 13),
        CFrame.new(220, -14.2, -64),
        Color3.fromRGB(103, 197, 224),
        Enum.Material.Glass
    )
    lowerOutflow.Transparency = 0.32
    lowerOutflow.CanCollide = false

    animatePoolRipples(waterfall, Vector3.new(220, 42.5, -134))
    animatePoolRipples(waterfall, Vector3.new(220, 17.15, -120))
    animatePoolRipples(waterfall, Vector3.new(220, -14.05, -79))
    local splashAnchor = part(waterfall, "WaterfallSplashAnchor", Vector3.new(1, 1, 1), CFrame.new(220, 17.4, -127), Color3.new(1, 1, 1), Enum.Material.SmoothPlastic)
    splashAnchor.Transparency = 1
    splashAnchor.CanCollide = false
    addParticleEmitter(
        splashAnchor,
        "WaterfallSplash",
        "rbxasset://textures/particles/sparkles_main.dds",
        18,
        NumberRange.new(0.35, 0.8),
        NumberRange.new(3, 7),
        NumberSequence.new(0.42, 0)
    )
    local mistAnchor = part(waterfall, "WaterfallMistAnchor", Vector3.new(1, 1, 1), CFrame.new(220, 20, -128), Color3.new(1, 1, 1), Enum.Material.SmoothPlastic)
    mistAnchor.Transparency = 1
    mistAnchor.CanCollide = false
    local mist = addParticleEmitter(
        mistAnchor,
        "WaterfallMist",
        "rbxasset://textures/particles/smoke_main.dds",
        5,
        NumberRange.new(1.2, 2.2),
        NumberRange.new(0.4, 1.2),
        NumberSequence.new(2.2, 0)
    )
    mist.Acceleration = Vector3.new(0, 0.6, 0)
    addSpatialSound(waterfallCliff, "WaterfallAmbience", 9120552550, 0.38, 110)
    buildPath(waterfall, {
        Vector3.new(satelliteLandings.BridgeToWaterfall.X, 16.85, satelliteLandings.BridgeToWaterfall.Z),
        Vector3.new(185, 17.05, -128),
        Vector3.new(196, 16.85, -120),
    }, 7)
    local waterfallBushes = {
        Vector3.new(170, 17, -145),
        Vector3.new(195, 17, -100),
        Vector3.new(160, 17, -145),
        Vector3.new(195, 17, -185),
        Vector3.new(170, 17, -175),
    }
    for _, position in waterfallBushes do
        bush(waterfall, position, 0.72, Color3.fromRGB(75, 139, 88))
    end
    makeEntranceGate(waterfall, "CrystalSpringsEntrance", Vector3.new(174, 17, -128), "CRYSTAL SPRINGS")
    makeSign(waterfall, "WaterfallSign", Vector3.new(195, 27, -190), Vector3.new(22, 7, 1), "CRYSTAL SPRINGS", Enum.NormalId.Back)
    for index = 1, 6 do
        local angle = math.pi * 2 * index / 6
        if index ~= 1 and index ~= 6 then
            tree(waterfall, Vector3.new(195 + math.cos(angle) * 46, 17, -145 + math.sin(angle) * 46), 0.78, Color3.fromRGB(83, 154, 99))
        end
    end

    buildPath(cottage, {
        Vector3.new(satelliteLandings.BridgeToCottage.X, 9.85, satelliteLandings.BridgeToCottage.Z),
        Vector3.new(-162, 10.05, 132),
        Vector3.new(-166, 10.05, 151),
        Vector3.new(-174, 10.05, 163),
        Vector3.new(-185, 10.05, 171),
        Vector3.new(-195, 9.85, 177),
    }, 7)
    buildHut(cottage, Vector3.new(-195, 0, 145), 10)
    makeEntranceGate(cottage, "CottageEntrance", Vector3.new(-174, 10, 132), "GARDENER'S COTTAGE")
    makeSign(cottage, "CottageSign", Vector3.new(-195, 22, 190), Vector3.new(20, 7, 1), "GARDENER'S COTTAGE")
    local cottageBench = cottage:FindFirstChild("GardenHut") and cottage.GardenHut:FindFirstChild("WelcomeBench")
    if cottageBench then
        addContextPrompt(
            cottageBench,
            "Read the Journal",
            "Garden Nature Journal",
            "Garden Nature Journal: Daisy has a bright open bloom; Sunflower grows tall with a broad golden crown; Bluebell has a nodding woodland flower; Lavender grows purple flower clusters; and Starflower has pointed pale petals. "
                .. "Planting, discovering and watering all add to shared Skyheart progress. Flowers remain as part of the living garden; they are not harvested. "
                .. "At 4 contributions the Skyheart awakens, at 10 its canopy grows, and at 15 it reaches a mature flowering stage. "
                .. "The three hidden seeds can be discovered across Discovery Grove, Crystal Springs and Gardener's Cottage."
        )
    end
    createSoundAnchor(cottage, "CottageWindChimes", Vector3.new(-195, 19, 145), 9120750810, 0.14, 55)
    for index = 1, 6 do
        local angle = math.pi * 2 * index / 6
        bush(cottage, Vector3.new(-195 + math.cos(angle) * 43, 10, 145 + math.sin(angle) * 43), 0.8, Color3.fromRGB(80, 147, 85))
    end
    tree(cottage, Vector3.new(-225, 10, 145), 0.82, Color3.fromRGB(84, 151, 91))
    tree(cottage, Vector3.new(-165, 10, 145), 0.82, Color3.fromRGB(91, 157, 96))
    for index = 1, 5 do
        flower(cottage, Vector3.new(-215 + index * 9, 10, 176), Color3.fromRGB(255, 166 + index * 8, 135), 0.6)
    end

    buildPath(gathering, {
        Vector3.new(satelliteLandings.BridgeToGathering.X, 14.025, satelliteLandings.BridgeToGathering.Z),
        Vector3.new(176, 14.025, 126),
        Vector3.new(195, 14.025, 115),
    }, 7)
    local plaza = part(
        gathering,
        "GatheringPlaza",
        Vector3.new(0.4, 58, 58),
        CFrame.new(195, 14, 145) * CFrame.Angles(0, 0, math.rad(90)),
        Color3.fromRGB(171, 163, 139),
        Enum.Material.Cobblestone,
        Enum.PartType.Cylinder
    )
    plaza.CanCollide = true
    part(gathering, "CommunityTable", Vector3.new(18, 2, 8), CFrame.new(195, 15.2, 145), Color3.fromRGB(143, 103, 69), Enum.Material.WoodPlanks)
    for _, x in { -8, 8 } do
        part(gathering, "CommunityBench", Vector3.new(12, 2, 3), CFrame.new(195 + x, 14.4, 159), Color3.fromRGB(124, 88, 57), Enum.Material.Wood)
    end
    local gatheringSign = part(gathering, "GatheringSign", Vector3.new(20, 7, 1), CFrame.new(195, 20, 185), Color3.fromRGB(113, 76, 49), Enum.Material.Wood)
    local gatheringGui = Instance.new("SurfaceGui")
    gatheringGui.Face = Enum.NormalId.Front
    gatheringGui.Parent = gatheringSign
    local gatheringLabel = Instance.new("TextLabel")
    gatheringLabel.Size = UDim2.fromScale(1, 1)
    gatheringLabel.BackgroundTransparency = 1
    gatheringLabel.Text = "GATHERING PAVILION"
    gatheringLabel.TextColor3 = Color3.fromRGB(255, 247, 218)
    gatheringLabel.TextScaled = true
    gatheringLabel.Font = Enum.Font.GothamBold
    gatheringLabel.Parent = gatheringGui
    makeEntranceGate(gathering, "GatheringEntrance", Vector3.new(174, 14, 130), "GATHERING PAVILION")
    addContextPrompt(
        gathering:FindFirstChild("CommunityTable"),
        "View Community Board",
        "Community Garden Projects",
        "Community Board: every accepted planting, watering and seed discovery adds to the shared Skyheart project. "
            .. "Planted flowers remain in the garden and make the habitat more varied; they are not harvested. "
            .. "At 4 contributions the tree awakens, at 10 it grows a broad canopy, and at 15 it reaches full bloom. "
            .. "Explore Discovery Grove, Crystal Springs and Gardener's Cottage, then return to the Heart of the Skygarden."
    )
    for index = 1, 8 do
        local angle = math.pi * 2 * index / 8
        tree(gathering, Vector3.new(195 + math.cos(angle) * 46, 14, 145 + math.sin(angle) * 46), 0.72, Color3.fromRGB(85, 153, 93))
    end

    createBirdFlock(world)

    createSoundAnchor(main, "GardenBreeze", Vector3.new(0, 15, 30), 8202539690, 0.08, 125)

    local seeds = Instance.new("Folder")
    seeds.Name = "HiddenSeeds"
    seeds.Parent = world
    local seedPositions = {
        { Vector3.new(-205, 13.675, -170), discovery },
        { Vector3.new(242, 17.675, -135), waterfall },
        { Vector3.new(-170, 10.675, 163), cottage },
    }
    for index, entry in seedPositions do
        local position = entry[1]
        local seed = part(seeds, "HiddenSeed" .. index, Vector3.new(1.35, 1.35, 1.35), CFrame.new(position), Color3.fromRGB(226, 181, 74), Enum.Material.SmoothPlastic, Enum.PartType.Ball)
        seed.CanCollide = false
        seed.Transparency = 0.08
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

    print("Little Worlds environment ready: 5 islands, 4 bridges, garden, cottage, waterfall, gathering plaza.")
end

local function handleAction(player, actionId, action)
    local character = player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local target = action.prompt.Parent
    if not action.prompt.Enabled or not root or not humanoid or humanoid.Health <= 0 or not target then return end
    if (root.Position - target.Position).Magnitude > 16 then return end
    local now = os.clock()
    local previousContribution = cooldowns[player.UserId]
    if previousContribution and now - previousContribution < 5 then return end
    cooldowns[player.UserId] = now

    local contributionId = if action.contributionId then action.contributionId() else actionId
    local result = ProjectProgress.recordContribution(progress, player.UserId, contributionId, action.category)
    if not result.accepted then
        publish(player, "That garden task has already been completed.")
        return
    end
    action.onAccepted()
    applyMilestone(result.stage)
    local messages = {
        create = "A new flower joins the Skygarden. Your planting adds to the shared Skyheart project.",
        discover = "A hidden seed has been found! Every discovery helps restore the Skygarden.",
        help = "Your care helps a garden flower grow and adds to the shared Skyheart project.",
    }
    local message = messages[action.category] or "Your contribution helps the Skygarden grow."
    if result.milestoneReached then
        message = ({
            "The Skyheart awakens! Roots, branches and the first blossoms appear.",
            "The Skyheart is growing! Its broad canopy now reaches into the sky.",
            "The Skygarden is in bloom! The mature Skyheart glows above the islands.",
        })[result.stage] or "A new Skygarden milestone has been reached."
    end
    broadcast(message)
end

buildWorld()
for actionId, action in actions do
    local boundActionId = actionId
    local boundAction = action
    boundAction.prompt.Triggered:Connect(function(player)
        handleAction(player, boundActionId, boundAction)
    end)
end
Players.PlayerAdded:Connect(function(player)
    task.delay(2, function()
        if player.Parent == Players then
            publish(player, "Welcome to the Skygarden! Plant, water or discover; every contribution helps the Skyheart grow.")
        end
    end)
end)
Players.PlayerRemoving:Connect(function(player)
    cooldowns[player.UserId] = nil
end)
for _, player in Players:GetPlayers() do
    publish(player, "Welcome to the Skygarden! Plant, water or discover; every contribution helps the Skyheart grow.")
end
