-- Bom2 Ultra Compact v1.0
local P = game.Players.LocalPlayer
local UIS = game:GetService("UserInputService")

-- GUI
local G = Instance.new("ScreenGui", P:WaitForChild("PlayerGui"))
G.ResetOnSpawn = false

local M = Instance.new("Frame", G)
M.Size = UDim2.new(0, 250, 0, 350)
M.Position = UDim2.new(0.5, -125, 0.5, -175)
M.BackgroundColor3 = Color3.fromRGB(25, 25, 35)

local H = Instance.new("Frame", M)
H.Size = UDim2.new(1, 0, 0, 30)
H.BackgroundColor3 = Color3.fromRGB(20, 20, 25)

local T = Instance.new("TextLabel", H)
T.Text = "BOM2 ULTRA"
T.TextColor3 = Color3.fromRGB(0, 200, 255)
T.Size = UDim2.new(0.7, 0, 1, 0)
T.Position = UDim2.new(0, 10, 0, 0)
T.BackgroundTransparency = 1

-- Features
local features = {
    {"Fly", function() 
        local bv = Instance.new("BodyVelocity", P.Character.HumanoidRootPart)
        bv.MaxForce = Vector3.new(10000, 10000, 10000)
        print("Fly ON")
    end},
    {"Noclip", function()
        for _, part in pairs(P.Character:GetDescendants()) do
            if part:IsA("BasePart") then part.CanCollide = false end
        end
        print("Noclip ON")
    end},
    {"ESP", function()
        for _, p in pairs(game.Players:GetPlayers()) do
            if p ~= P and p.Character then
                local b = Instance.new("BoxHandleAdornment")
                b.Adornee = p.Character.HumanoidRootPart
                b.Color3 = Color3.fromRGB(255, 0, 0)
                b.Transparency = 0.5
                b.Parent = p.Character.HumanoidRootPart
            end
        end
        print("ESP ON")
    end},
    {"Speed x2", function()
        P.Character.Humanoid.WalkSpeed = 32
        print("Speed x2")
    end},
    {"God Mode", function()
        P.Character.Humanoid.MaxHealth = math.huge
        P.Character.Humanoid.Health = math.huge
        print("God ON")
    end},
    {"Kill All", function()
        for _, p in pairs(game.Players:GetPlayers()) do
            if p ~= P and p.Character then
                p.Character:BreakJoints()
            end
        end
        print("Killed All")
    end}
}

local y = 40
for i, f in ipairs(features) do
    local btn = Instance.new("TextButton", M)
    btn.Text = f[1]
    btn.TextColor3 = Color3.white
    btn.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    btn.Size = UDim2.new(0.9, 0, 0, 40)
    btn.Position = UDim2.new(0.05, 0, 0, y)
    btn.MouseButton1Click:Connect(f[2])
    y = y + 45
end

-- Controls
UIS.InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.RightShift then
        G.Enabled = not G.Enabled
    end
end)

print("✅ BOM2 ULTRA LOADED! RightShift to open")
