local Players = game:GetService("Players")
local SoundService = game:GetService("SoundService")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local musicEnabled = true
local ambienceEnabled = true
local musicVolume = 0.16

local music = Instance.new("Sound")
music.Name = "LittleWorldsBackgroundMusic"
music.SoundId = "rbxassetid://9038197447"
music.Looped = true
music.Volume = musicVolume
music:SetAttribute("AudioCategory", "Music")
music.Parent = SoundService
music:Play()

local function applyAmbience(sound)
    if not sound:IsA("Sound") or sound:GetAttribute("AudioCategory") ~= "Ambience" then
        return
    end

    local baseVolume = sound:GetAttribute("BaseVolume")
    if typeof(baseVolume) ~= "number" then
        baseVolume = sound.Volume
        sound:SetAttribute("BaseVolume", baseVolume)
    end
    sound.Volume = if ambienceEnabled then baseVolume else 0
end

for _, descendant in Workspace:GetDescendants() do
    applyAmbience(descendant)
end
Workspace.DescendantAdded:Connect(applyAmbience)

local screen = Instance.new("ScreenGui")
screen.Name = "LittleWorldsAudioControls"
screen.ResetOnSpawn = false
screen.DisplayOrder = 5
screen.Parent = playerGui

local holder = Instance.new("Frame")
holder.Name = "AudioControls"
holder.AnchorPoint = Vector2.new(1, 0.5)
holder.Position = UDim2.new(1, -12, 0.5, 0)
holder.Size = UDim2.fromOffset(132, 68)
holder.BackgroundTransparency = 1
holder.Parent = screen

local function makeToggle(name, y, initialText)
    local button = Instance.new("TextButton")
    button.Name = name
    button.Position = UDim2.fromOffset(0, y)
    button.Size = UDim2.fromOffset(132, 30)
    button.BackgroundColor3 = Color3.fromRGB(39, 66, 53)
    button.BackgroundTransparency = 0.08
    button.BorderSizePixel = 0
    button.Font = Enum.Font.GothamSemibold
    button.Text = initialText
    button.TextColor3 = Color3.fromRGB(255, 247, 218)
    button.TextSize = 12
    button.AutoButtonColor = true
    button.Parent = holder

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 9)
    corner.Parent = button
    return button
end

local musicButton = makeToggle("MusicToggle", 0, "Music: On")
local ambienceButton = makeToggle("NatureToggle", 36, "Nature: On")

musicButton.Activated:Connect(function()
    musicEnabled = not musicEnabled
    music.Volume = if musicEnabled then musicVolume else 0
    musicButton.Text = if musicEnabled then "Music: On" else "Music: Off"
end)

ambienceButton.Activated:Connect(function()
    ambienceEnabled = not ambienceEnabled
    for _, descendant in Workspace:GetDescendants() do
        applyAmbience(descendant)
    end
    ambienceButton.Text = if ambienceEnabled then "Nature: On" else "Nature: Off"
end)
