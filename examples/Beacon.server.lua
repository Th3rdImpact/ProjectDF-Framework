local Raid = require(script.Parent.Raid)
local Players = game:GetService("Players")
local beacon = Instance.new("Part")
beacon.Name = "Rift Beacon"
beacon.Anchored = true
beacon.Material = Enum.Material.Neon
beacon.Size = Vector3.new(4, 6, 4)
beacon.Position = Vector3.new(0, 3, -12)
beacon.Parent = workspace
local prompt = Instance.new("ProximityPrompt")
prompt.ActionText = "Strike"
prompt.MaxActivationDistance = 12
prompt.RequiresLineOfSight = false
prompt.Parent = beacon

local raid
local profiles = {}
Players.PlayerRemoving:Connect(function(player)
    profiles[player] = nil
end)

local function display()
    local enraged = raid.hp <= raid.maxHP / 2
    beacon.Color = enraged and Color3.fromRGB(244, 55, 62) or Color3.fromRGB(54, 133, 255)
    prompt.ObjectText = string.format("Beacon • %d HP • %ds", raid.hp,
        math.max(0, math.ceil(raid.deadline - time())))
end

prompt.Triggered:Connect(function(player)
    if not raid or raid.state ~= "active" then return end
    local character = player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    local human = character and character:FindFirstChildOfClass("Humanoid")
    if not root or not human or human.Health <= 0 then return end
    if (root.Position - beacon.Position).Magnitude > 12 then return end
    local damage, combo = raid:hit(player.UserId, time())
    if not damage then return end
    print(player.Name, combo and "link strike" or "strike", damage)
    display()
end)

while true do
    raid = Raid.new(150, 45, time())
    prompt.Enabled = true
    while raid:tick(time()) == "active" do
        display()
        task.wait(0.2)
    end
    prompt.Enabled = false
    print("Beacon raid", raid.state)
    for _, player in ipairs(Players:GetPlayers()) do
        local profile = profiles[player] or {}
        if raid:claim(player.UserId, profile) then
            profiles[player] = profile
            player:SetAttribute("BeaconXP", profile.xp)
            player:SetAttribute("BeaconLevel", profile.level)
            player:SetAttribute("BeaconShards", profile.shards)
        end
    end
    beacon.Color = Color3.fromRGB(48, 48, 55)
    task.wait(5)
end
