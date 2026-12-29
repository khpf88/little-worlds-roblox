local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local remote = ReplicatedStorage:WaitForChild("ProjectUpdate")

local screen = Instance.new("ScreenGui")
screen.Name = "GardenProgress"
screen.ResetOnSpawn = false
screen.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")

local panel = Instance.new("Frame")
panel.Name = "ProgressPanel"
panel.AnchorPoint = Vector2.new(0.5, 0)
panel.Position = UDim2.new(0.5, 0, 0, 14)
panel.Size = UDim2.new(0.86, 0, 0, 160)
panel.BackgroundColor3 = Color3.fromRGB(39, 66, 53)
panel.BackgroundTransparency = 0.08
panel.BorderSizePixel = 0
panel.Parent = screen
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 14)
corner.Parent = panel

local function makeLabel(name, position, size, text, textSize, bold)
    local label = Instance.new("TextLabel")
    label.Name = name
    label.Position = position
    label.Size = size
    label.BackgroundTransparency = 1
    label.Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham
    label.Text = text
    label.TextColor3 = Color3.fromRGB(255, 247, 218)
    label.TextSize = textSize
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = panel
    return label
end

makeLabel("Title", UDim2.fromOffset(14, 8), UDim2.new(1, -28, 0, 24), "THE FLOATING ISLAND GARDEN", 16, true)
local progressLabel = makeLabel("Progress", UDim2.fromOffset(14, 35), UDim2.new(1, -28, 0, 22), "Community contributions: 0", 14, false)
local barBack = Instance.new("Frame")
barBack.Position = UDim2.fromOffset(14, 62)
barBack.Size = UDim2.new(1, -28, 0, 10)
barBack.BackgroundColor3 = Color3.fromRGB(24, 42, 34)
barBack.BorderSizePixel = 0
barBack.Parent = panel
local bar = Instance.new("Frame")
bar.Name = "Fill"
bar.Size = UDim2.fromScale(0, 1)
bar.BackgroundColor3 = Color3.fromRGB(142, 220, 133)
bar.BorderSizePixel = 0
bar.Parent = barBack
local barCorner = Instance.new("UICorner")
barCorner.CornerRadius = UDim.new(1, 0)
barCorner.Parent = bar
local message = makeLabel("Message", UDim2.fromOffset(14, 78), UDim2.new(1, -28, 0, 27), "Plant a flower, water it when ready, or explore for hidden seeds.", 12, false)
message.TextWrapped = true
local recognition = makeLabel("Recognition", UDim2.fromOffset(14, 108), UDim2.new(1, -28, 0, 20), "Make a contribution to earn the Garden Helper title.", 11, false)
recognition.TextColor3 = Color3.fromRGB(174, 220, 160)
local guidance = makeLabel("Guidance", UDim2.fromOffset(14, 132), UDim2.new(1, -28, 0, 22), "Plant • Water again when ready • Find hidden seeds", 11, false)
guidance.TextWrapped = true
guidance.TextColor3 = Color3.fromRGB(218, 231, 203)

remote.OnClientEvent:Connect(function(state)
    if type(state) ~= "table" then return end
    local total = math.max(0, tonumber(state.total) or 0)
    local stage = math.clamp(math.floor(tonumber(state.stage) or 0), 0, 3)
    local nextThreshold = math.max(total, tonumber(state.nextThreshold) or total)
    local previousThreshold = ({ 0, 4, 10 })[stage + 1] or 0
    local fraction = if stage >= 3 then 1 else math.clamp((total - previousThreshold) / math.max(1, nextThreshold - previousThreshold), 0, 1)
    progressLabel.Text = string.format("Contributions: %d  |  Garden stage: %d / 3", total, stage)
    bar.Size = UDim2.fromScale(fraction, 1)
    message.Text = tostring(state.message or "Every little contribution helps.")
    local personalContributions = math.max(0, tonumber(state.personalContributions) or 0)
    if personalContributions > 0 then
        recognition.Text = string.format("Garden Helper  |  Your contributions: %d", personalContributions)
    else
        recognition.Text = "Make a contribution to earn the Garden Helper title."
    end
end)
