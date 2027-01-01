local Players = game:GetService("Players")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local musicEnabled = true
local musicPaused = false
local ambienceEnabled = true
local musicVolume = 0.16

local tracks = {
    { name = "Peaceful Meadow", assetId = 9038197447 },
    { name = "Aurora", assetId = 9038195819 },
    { name = "Beginnings", assetId = 9042293789 },
    { name = "Spirit Warmth", assetId = 9042295159 },
}

local musicA = Instance.new("Sound")
musicA.Name = "LittleWorldsBackgroundMusicA"
musicA.Volume = 0
musicA.Looped = false
musicA:SetAttribute("AudioCategory", "Music")
musicA.Parent = SoundService

local musicB = Instance.new("Sound")
musicB.Name = "LittleWorldsBackgroundMusicB"
musicB.Volume = 0
musicB.Looped = false
musicB:SetAttribute("AudioCategory", "Music")
musicB.Parent = SoundService

local activeMusic = musicA
local standbyMusic = musicB
local currentTrack = 1
local transitionId = 0

local function applyMusicVolume()
    activeMusic.Volume = if musicEnabled and not musicPaused then musicVolume else 0
end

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
holder.Size = UDim2.fromOffset(166, 144)
holder.BackgroundTransparency = 1
holder.Parent = screen

local function makeButton(name, x, y, width, height, initialText)
    local button = Instance.new("TextButton")
    button.Name = name
    button.Position = UDim2.fromOffset(x, y)
    button.Size = UDim2.fromOffset(width, height)
    button.BackgroundColor3 = Color3.fromRGB(39, 66, 53)
    button.BackgroundTransparency = 0.08
    button.BorderSizePixel = 0
    button.Font = Enum.Font.GothamMedium
    button.Text = initialText
    button.TextColor3 = Color3.fromRGB(255, 247, 218)
    button.TextSize = 11
    button.TextTruncate = Enum.TextTruncate.AtEnd
    button.AutoButtonColor = true
    button.Parent = holder

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = button
    return button
end

local musicButton = makeButton("MusicToggle", 0, 0, 166, 25, "Music: On")
local trackLabel = Instance.new("TextLabel")
trackLabel.Name = "CurrentTrack"
trackLabel.Position = UDim2.fromOffset(2, 28)
trackLabel.Size = UDim2.fromOffset(162, 18)
trackLabel.BackgroundTransparency = 1
trackLabel.Font = Enum.Font.Gotham
trackLabel.Text = "Now playing: " .. tracks[currentTrack].name
trackLabel.TextColor3 = Color3.fromRGB(255, 247, 218)
trackLabel.TextSize = 10
trackLabel.TextTruncate = Enum.TextTruncate.AtEnd
trackLabel.Parent = holder

local previousButton = makeButton("PreviousTrack", 0, 50, 51, 26, "Prev")
local nextButton = makeButton("NextTrack", 56, 50, 51, 26, "Next")
local shuffleButton = makeButton("ShuffleTrack", 112, 50, 54, 26, "Shuffle")
local pauseButton = makeButton("PauseMusic", 0, 82, 166, 25, "Pause")
local ambienceButton = makeButton("NatureToggle", 0, 114, 166, 25, "Nature: On")

local function updateTrackLabel()
    trackLabel.Text = "Now playing: " .. tracks[currentTrack].name
end

local function playTrack(index, crossfade)
    currentTrack = ((index - 1) % #tracks) + 1
    transitionId += 1
    local thisTransition = transitionId
    local outgoing = activeMusic
    local incoming = standbyMusic

    incoming:Stop()
    incoming.SoundId = "rbxassetid://" .. tostring(tracks[currentTrack].assetId)
    incoming.TimePosition = 0
    incoming.Volume = 0
    incoming:Play()
    activeMusic = incoming
    standbyMusic = outgoing
    updateTrackLabel()

    if musicEnabled and not musicPaused then
        TweenService:Create(
            incoming,
            TweenInfo.new(if crossfade then 2 else 0.35, Enum.EasingStyle.Sine, Enum.EasingDirection.Out),
            { Volume = musicVolume }
        ):Play()
        if crossfade and outgoing.IsPlaying then
            TweenService:Create(
                outgoing,
                TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out),
                { Volume = 0 }
            ):Play()
            task.delay(2.1, function()
                if thisTransition == transitionId then
                    outgoing:Stop()
                end
            end)
        else
            outgoing:Stop()
        end
    else
        incoming.Volume = 0
        outgoing:Stop()
    end
end

local function nextTrack()
    playTrack(currentTrack + 1, true)
end

for _, sound in { musicA, musicB } do
    sound.Ended:Connect(function()
        if sound == activeMusic and not musicPaused then
            nextTrack()
        end
    end)
end

musicButton.Activated:Connect(function()
    musicEnabled = not musicEnabled
    musicButton.Text = if musicEnabled then "Music: On" else "Music: Off"
    applyMusicVolume()
end)

previousButton.Activated:Connect(function()
    playTrack(currentTrack - 1, true)
end)

nextButton.Activated:Connect(nextTrack)

shuffleButton.Activated:Connect(function()
    if #tracks < 2 then
        return
    end
    local nextIndex = currentTrack
    while nextIndex == currentTrack do
        nextIndex = math.random(1, #tracks)
    end
    playTrack(nextIndex, true)
end)

pauseButton.Activated:Connect(function()
    musicPaused = not musicPaused
    if musicPaused then
        activeMusic:Pause()
        pauseButton.Text = "Resume"
    else
        if musicEnabled then
            activeMusic:Resume()
            applyMusicVolume()
        end
        pauseButton.Text = "Pause"
    end
end)

ambienceButton.Activated:Connect(function()
    ambienceEnabled = not ambienceEnabled
    for _, descendant in Workspace:GetDescendants() do
        applyAmbience(descendant)
    end
    ambienceButton.Text = if ambienceEnabled then "Nature: On" else "Nature: Off"
end)

playTrack(currentTrack, false)
