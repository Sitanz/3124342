local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local lp = Players.LocalPlayer

-- 1. BURST CONTROL UI
local screenGui = Instance.new("ScreenGui", lp.PlayerGui)
screenGui.Name = "BurstCatchV55"

local main = Instance.new("Frame", screenGui)
main.Size = UDim2.new(0, 300, 0, 180)
main.Position = UDim2.new(0.4, 0, 0.4, 0)
main.BackgroundColor3 = Color3.fromRGB(30, 0, 0)
main.Draggable = true
main.Active = true

local status = Instance.new("TextLabel", main)
status.Size = UDim2.new(1, 0, 0, 60)
status.Text = "STATUS: STANDBY\n[FINISH MINIGAME TO BURST]"
status.TextColor3 = Color3.new(1, 1, 1)
status.BackgroundTransparency = 1
status.Font = Enum.Font.Code

local btnBurst = Instance.new("TextButton", main)
btnBurst.Size = UDim2.new(0, 260, 0, 60)
btnBurst.Position = UDim2.new(0, 20, 0, 80)
btnBurst.Text = "ACTIVATE BURST (500x)"
btnBurst.BackgroundColor3 = Color3.fromRGB(100, 0, 0)
btnBurst.TextColor3 = Color3.new(1, 1, 1)

-- 2. THE BURST ENGINE
local burstActive = false
btnBurst.MouseButton1Click:Connect(function()
    burstActive = not burstActive
    btnBurst.Text = burstActive and "BURST: READY" or "ACTIVATE BURST (500x)"
    btnBurst.BackgroundColor3 = burstActive and Color3.fromRGB(0, 150, 0) or Color3.fromRGB(100, 0, 0)
end)

-- Memantau kemunculan UI Hadiah atau Hilangnya Bar Minigame
lp.PlayerGui.DescendantRemoving:Connect(function(desc)
    if burstActive and (desc.Name:lower():match("bar") or desc.Name:lower():match("minigame")) then
        status.Text = "BURSTING 500 PACKETS..."
        
        -- Mencari Remote untuk memberikan ikan
        local remote = ReplicatedStorage:FindFirstChild("CatchFish", true) or 
                       ReplicatedStorage:FindFirstChild("ClaimFish", true) or
                       ReplicatedStorage:FindFirstChild("CompleteMinigame", true)

        if remote then
            for i = 1, 500 do
                task.spawn(function()
                    -- Kita tembak secara masif dengan asumsi server menerima ID ikan terakhir
                    remote:FireServer() 
                    -- Jika game butuh argumen (seperti ID ikan), kita coba tebak ikan rare
                    remote:FireServer(1) 
                    remote:FireServer("Legendary")
                end)
            end
            status.Text = "BURST SENT! CHECK INVENTORY."
        end
    end
end)