local Players = game:GetService("Players")
local ServerStorage = game:GetService("ServerStorage")

local player = Players.LocalPlayer
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "DevExecutor"
screenGui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 260, 0, 300)
frame.Position = UDim2.new(0.5, -130, 0.5, -150)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
frame.Parent = screenGui

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.Padding = UDim.new(0, 8)
UIListLayout.Parent = frame

-- Utility function to create buttons
local function createButton(name, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -16, 0, 40)
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    btn.Parent = frame
    btn.MouseButton1Click:Connect(callback)
end

-- Example button actions (safe)
createButton("Duplicate Plant", function()
    local template = ServerStorage:FindFirstChild("PlantTemplate")
    if template then
        local clone = template:Clone()
        clone.Parent = workspace
        clone:SetPrimaryPartCFrame(CFrame.new(5, 0, 0))
    end
end)

createButton("Duplicate Pet", function()
    local template = ServerStorage:FindFirstChild("PetTemplate")
    if template then
        local clone = template:Clone()
        clone.Parent = workspace
        clone:SetPrimaryPartCFrame(CFrame.new(7, 0, 0))
    end
end)

createButton("Anti-Lag", function()
    for _, part in pairs(workspace:GetDescendants()) do
        if part:IsA("BasePart") then
            part.LocalTransparencyModifier = 0.5
        end
    end
end)

createButton("FPS Boost", function()
    -- Local FPS Boost example
    print("FPS Boost requested (apply manually in Studio settings)")
end)

createButton("Damage Tester", function()
    -- Example safe damage: finds NPCs in workspace
    local target = workspace:FindFirstChild("TestNPC")
    if target and target:FindFirstChildWhichIsA("Humanoid") then
        target:FindFirstChildWhichIsA("Humanoid"):TakeDamage(100)
    end
end)
