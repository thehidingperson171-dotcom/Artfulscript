-- [[ ARTFUL ABILITY SYSTEM - FE & MOBILE SUPPORT ]]
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ContextActionService = game:GetService("ContextActionService")
local Players = game:GetService("Players")

-- 1. Setup Remote Event for FE (FilteringEnabled)
local AbilityEvent = ReplicatedStorage:FindFirstChild("AbilityEvent") or Instance.new("RemoteEvent", ReplicatedStorage)
AbilityEvent.Name = "AbilityEvent"

-- 2. SERVER LOGIC (What everyone else sees)
if game:GetService("RunService"):IsServer() then
    AbilityEvent.OnServerEvent:Connect(function(player, ability)
        local char = player.Character
        if not char then return end
        local hrp = char:WaitForChild("HumanoidRootPart")

        if ability == "Wall" then
            -- Artful's Implement
            local wall = Instance.new("Part", workspace)
            wall.Size = Vector3.new(12, 8, 1)
            wall.CFrame = hrp.CFrame * CFrame.new(0, 0, -6)
            wall.Anchored = true
            wall.Material = Enum.Material.Concrete
            wall.BrickColor = BrickColor.new("Dark stone grey")
            game.Debris:AddItem(wall, 10)
        elseif ability == "MusicBox" then
            -- Artful's Copywrite
            local box = Instance.new("Part", workspace)
            box.Size = Vector3.new(2, 2, 2)
            box.Position = hrp.Position
            box.Anchored = true
            box.BrickColor = BrickColor.new("Really black")
            
            local s = Instance.new("SelectionSphere", box)
            s.Adornee = box
            s.Color3 = Color3.new(0, 0, 0)
            game.Debris:AddItem(box, 25)
        end
    end)
end

-- 3. CLIENT LOGIC (Mobile Buttons & PC Keybinds)
if game:GetService("RunService"):IsClient() then
    local function handleAction(name, state)
        if state == Enum.UserInputState.Begin then
            AbilityEvent:FireServer(name == "WallAction" and "Wall" or "MusicBox")
        end
    end

    -- Create Mobile Buttons for Artful
    ContextActionService:BindAction("WallAction", handleAction, true, Enum.KeyCode.Q)
    ContextActionService:BindAction("MusicBoxAction", handleAction, true, Enum.KeyCode.E)
    
    -- Style the Mobile Buttons
    local qBtn = ContextActionService:GetButton("WallAction")
    if qBtn then 
        qBtn.BackgroundColor3 = Color3.fromRGB(80, 80, 80) 
        local t = Instance.new("TextLabel", qBtn)
        t.Size = UDim2.new(1,0,1,0); t.Text = "IMP"; t.TextColor3 = Color3.new(1,1,1); t.BackgroundTransparency = 1
    end
    
    local eBtn = ContextActionService:GetButton("MusicBoxAction")
    if eBtn then 
        eBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40) 
        local t = Instance.new("TextLabel", eBtn)
        t.Size = UDim2.new(1,0,1,0); t.Text = "CPY"; t.TextColor3 = Color3.new(1,1,1); t.BackgroundTransparency = 1
    end
end
