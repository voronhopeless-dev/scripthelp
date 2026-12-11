local UniversalUI = {}
UniversalUI.__index = UniversalUI

function UniversalUI.new()
    local self = setmetatable({}, UniversalUI)
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "UniversalMenu"
    screenGui.ResetOnSpawn = false
    screenGui.IgnoreGuiInset = true
    screenGui.DisplayOrder = 999
    screenGui.Parent = game:GetService("CoreGui")
    
    local mainFrame = Instance.new("Frame")
    mainFrame.Name = "MainFrame"
    mainFrame.Size = UDim2.new(0, 400, 0, 300)
    mainFrame.Position = UDim2.new(0, 20, 0, 100)
    mainFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    mainFrame.BorderSizePixel = 0
    mainFrame.Active = true
    mainFrame.Draggable = true
    mainFrame.ClipsDescendants = true
    mainFrame.Parent = screenGui
    Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 8)
    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(40, 40, 40)
    stroke.Thickness = 1.5
    stroke.Parent = mainFrame
    
    local topBar = Instance.new("Frame")
    topBar.Size = UDim2.new(1, 0, 0, 35)
    topBar.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
    topBar.BorderSizePixel = 0
    topBar.Parent = mainFrame
    Instance.new("UICorner", topBar).CornerRadius = UDim.new(0, 8)
    
    local tabScroller = Instance.new("ScrollingFrame")
    tabScroller.Size = UDim2.new(1, -40, 1, 0)
    tabScroller.BackgroundTransparency = 1
    tabScroller.BorderSizePixel = 0
    tabScroller.ScrollBarThickness = 0
    tabScroller.ScrollingDirection = Enum.ScrollingDirection.X
    tabScroller.Parent = topBar
    
    local tabLayout = Instance.new("UIListLayout")
    tabLayout.FillDirection = Enum.FillDirection.Horizontal
    tabLayout.SortOrder = Enum.SortOrder.LayoutOrder
    tabLayout.Padding = UDim.new(0, 5)
    tabLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    tabLayout.Parent = tabScroller
    
    local contentFrame = Instance.new("Frame")
    contentFrame.Size = UDim2.new(1, -16, 1, -45)
    contentFrame.Position = UDim2.new(0, 8, 0, 40)
    contentFrame.BackgroundTransparency = 1
    contentFrame.Parent = mainFrame
    
    self.ScreenGui = screenGui
    self.MainFrame = mainFrame
    self.ContentFrame = contentFrame
    self.Tabs = {}
    self.ActiveTab = nil
    
    local toggleBtn = Instance.new("TextButton")
    toggleBtn.Size = UDim2.new(0, 25, 0, 25)
    toggleBtn.Position = UDim2.new(1, -30, 0, 5)
    toggleBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    toggleBtn.Text = "-"
    toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    toggleBtn.Font = Enum.Font.GothamBold
    toggleBtn.TextSize = 14
    toggleBtn.Parent = topBar
    Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(0, 4)
    
    toggleBtn.MouseButton1Click:Connect(function()
        if mainFrame.Size.Y.Offset > 100 then
            game:GetService("TweenService"):Create(mainFrame, TweenInfo.new(0.3), {Size = UDim2.new(0, 400, 0, 35)}):Play()
            contentFrame.Visible = false
            toggleBtn.Text = "+"
        else
            game:GetService("TweenService"):Create(mainFrame, TweenInfo.new(0.3), {Size = UDim2.new(0, 400, 0, 300)}):Play()
            contentFrame.Visible = true
            toggleBtn.Text = "-"
        end
    end)
    return self
end

function UniversalUI:AddTab(name)
    local tabBtn = Instance.new("TextButton")
    tabBtn.Size = UDim2.new(0, 70, 0, 25)
    tabBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    tabBtn.Text = name
    tabBtn.TextColor3 = Color3.fromRGB(150, 150, 150)
    tabBtn.Font = Enum.Font.GothamBold
    tabBtn.TextSize = 12
    tabBtn.Parent = self.MainFrame:FindFirstChild("Frame"):FindFirstChildOfClass("ScrollingFrame")
    
    local tabContent = Instance.new("ScrollingFrame")
    tabContent.Size = UDim2.new(1, 0, 1, 0)
    tabContent.BackgroundTransparency = 1
    tabContent.BorderSizePixel = 0
    tabContent.ScrollBarThickness = 2
    tabContent.CanvasSize = UDim2.new(0, 0, 0, 0)
    tabContent.AutomaticCanvasSize = Enum.AutomaticSize.Y
    tabContent.Visible = false
    tabContent.Parent = self.ContentFrame
    
    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 5)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = tabContent
    
    local tabData = {Button = tabBtn, Content = tabContent, Order = 0}
    table.insert(self.Tabs, tabData)
    
    tabBtn.MouseButton1Click:Connect(function()
        for _, tab in pairs(self.Tabs) do
            tab.Content.Visible = false
            tab.Button.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
            tab.Button.TextColor3 = Color3.fromRGB(150, 150, 150)
        end
        tabContent.Visible = true
        tabBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        tabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        self.ActiveTab = tabData
    end)
    if not self.ActiveTab then
        self.ActiveTab = tabData
        tabBtn.MouseButton1Click:Fire()
    end
    return tabData
end

function UniversalUI:AddToggle(tab, text, defaultState, callback)
    tab.Order = tab.Order + 1
    local state = defaultState or false
    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, 0, 0, 32)
    container.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    container.LayoutOrder = tab.Order
    container.Parent = tab.Content
    Instance.new("UICorner", container).CornerRadius = UDim.new(0, 5)
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -50, 1, 0)
    label.Position = UDim2.new(0, 8, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.Font = Enum.Font.GothamSemibold
    label.TextSize = 12
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = container
    
    local toggleBtn = Instance.new("TextButton")
    toggleBtn.Size = UDim2.new(0, 30, 0, 16)
    toggleBtn.Position = UDim2.new(1, -38, 0.5, -8)
    toggleBtn.BackgroundColor3 = state and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(40, 40, 40)
    toggleBtn.Text = ""
    toggleBtn.Parent = container
    Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(1, 0)
    
    local circle = Instance.new("Frame")
    circle.Size = UDim2.new(0, 12, 0, 12)
    circle.Position = state and UDim2.new(1, -14, 0.5, -6) or UDim2.new(0, 2, 0.5, -6)
    circle.BackgroundColor3 = state and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(255, 255, 255)
    circle.Parent = toggleBtn
    Instance.new("UICorner", circle).CornerRadius = UDim.new(1, 0)
    
    toggleBtn.MouseButton1Click:Connect(function()
        state = not state
        game:GetService("TweenService"):Create(toggleBtn, TweenInfo.new(0.2), {BackgroundColor3 = state and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(40, 40, 40)}):Play()
        game:GetService("TweenService"):Create(circle, TweenInfo.new(0.2), {
            Position = state and UDim2.new(1, -14, 0.5, -6) or UDim2.new(0, 2, 0.5, -6),
            BackgroundColor3 = state and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(255, 255, 255)
        }):Play()
        if callback then callback(state) end
    end)
end

function UniversalUI:AddButton(tab, text, callback)
    tab.Order = tab.Order + 1
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 32)
    btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(0, 0, 0)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 12
    btn.LayoutOrder = tab.Order
    btn.Parent = tab.Content
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)
    btn.MouseButton1Click:Connect(callback)
end

local Menu = UniversalUI.new()
local player = game.Players.LocalPlayer
local lighting = game:GetService("Lighting")
local runService = game:GetService("RunService")
local uis = game:GetService("UserInputService")

local VisualTab = Menu:AddTab("Visual")

Menu:AddToggle(VisualTab, "Fullbright", false, function(state)
    if state then
        lighting.Ambient = Color3.fromRGB(255, 255, 255)
        lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
        lighting.Brightness = 2
        lighting.ClockTime = 12
    else
        lighting.Ambient = Color3.fromRGB(0, 0, 0)
        lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
        lighting.Brightness = 1
    end
end)

local espEnabled = false
local espHighlights = {}

local function createESP(plr)
    if plr == player or not plr.Character then return end
    if espHighlights[plr] then espHighlights[plr]:Destroy() end
    local highlight = Instance.new("Highlight")
    highlight.Name = "ESP_Highlight"
    highlight.Adornee = plr.Character
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.FillColor = Color3.fromRGB(255, 0, 0)
    highlight.FillTransparency = 0.5
    highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
    highlight.OutlineTransparency = 0
    highlight.Parent = plr.Character
    espHighlights[plr] = highlight
end

Menu:AddToggle(VisualTab, "ESP (Players)", false, function(state)
    espEnabled = state
    if state then
        for _, plr in pairs(game.Players:GetPlayers()) do createESP(plr) end
        game.Players.PlayerAdded:Connect(function(plr)
            plr.CharacterAdded:Connect(function()
                if espEnabled then task.wait(0.5) createESP(plr) end
            end)
        end)
        game.Players.PlayerRemoving:Connect(function(plr)
            if espHighlights[plr] then espHighlights[plr]:Destroy() espHighlights[plr] = nil end
        end)
    else
        for plr, hl in pairs(espHighlights) do if hl then hl:Destroy() end end
        espHighlights = {}
    end
end)

local TeleportTab = Menu:AddTab("Teleport")

Menu:AddButton(TeleportTab, "Give TP Tool", function()
    local backpack = player:FindFirstChild("Backpack")
    if not backpack then return end
    if backpack:FindFirstChild("TP_Tool") then backpack.TP_Tool:Destroy() end
    local tool = Instance.new("Tool")
    tool.Name = "TP_Tool"
    tool.RequiresHandle = false
    tool.CanBeDropped = false
    tool.Activated:Connect(function()
        local char = player.Character
        if not char or not char:FindFirstChild("HumanoidRootPart") then return end
        local hrp = char.HumanoidRootPart
        local cam = workspace.CurrentCamera
        local ray = cam:ScreenPointToRay(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2)
        local raycastParams = RaycastParams.new()
        raycastParams.FilterDescendantsInstances = {char}
        raycastParams.FilterType = Enum.RaycastFilterType.Exclude
        local result = workspace:Raycast(ray.Origin, ray.Direction * 1000, raycastParams)
        if result then hrp.CFrame = CFrame.new(result.Position + Vector3.new(0, 3, 0))
        else hrp.CFrame = hrp.CFrame + (ray.Direction * 500) end
    end)
    tool.Parent = backpack
end)

local playerListFrame = Instance.new("Frame")
playerListFrame.Size = UDim2.new(1, 0, 0, 150)
playerListFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
playerListFrame.Parent = TeleportTab.Content
Instance.new("UICorner", playerListFrame).CornerRadius = UDim.new(0, 5)

local playerScroll = Instance.new("ScrollingFrame")
playerScroll.Size = UDim2.new(1, -10, 1, -10)
playerScroll.Position = UDim2.new(0, 5, 0, 5)
playerScroll.BackgroundTransparency = 1
playerScroll.BorderSizePixel = 0
playerScroll.ScrollBarThickness = 2
playerScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
playerScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
playerScroll.Parent = playerListFrame
Instance.new("UIListLayout", playerScroll).Parent = playerScroll

local function updatePlayerList()
    for _, v in pairs(playerScroll:GetChildren()) do if v:IsA("TextButton") then v:Destroy() end end
    for _, p in pairs(game.Players:GetPlayers()) do
        if p ~= player then
            local btn = Instance.new("TextButton")
            btn.Size = UDim2.new(1, 0, 0, 25)
            btn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
            btn.Text = p.Name
            btn.TextColor3 = Color3.fromRGB(255, 255, 255)
            btn.Font = Enum.Font.GothamSemibold
            btn.TextSize = 12
            btn.Parent = playerScroll
            Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)
            btn.MouseButton1Click:Connect(function()
                local char = player.Character
                local targetChar = p.Character
                if char and char:FindFirstChild("HumanoidRootPart") and targetChar and targetChar:FindFirstChild("HumanoidRootPart") then
                    char.HumanoidRootPart.CFrame = targetChar.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)
                end
            end)
        end
    end
end
updatePlayerList()
game.Players.PlayerAdded:Connect(updatePlayerList)
game.Players.PlayerRemoving:Connect(updatePlayerList)
task.spawn(function() while task.wait(5) do updatePlayerList() end end)

local TrollTab = Menu:AddTab("Troll/Anti-Troll")

Menu:AddButton(TrollTab, "Freeze Self", function()
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        player.Character.HumanoidRootPart.Anchored = true
    end
end)

Menu:AddButton(TrollTab, "Unfreeze Self", function()
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        player.Character.HumanoidRootPart.Anchored = false
    end
end)

local antiFlingEnabled = false
local antiFlingConnection = nil

Menu:AddToggle(TrollTab, "Anti-Fling", false, function(state)
    antiFlingEnabled = state
    if state then
        antiFlingConnection = runService.Heartbeat:Connect(function()
            local char = player.Character
            if char and char:FindFirstChild("HumanoidRootPart") then
                local hrp = char.HumanoidRootPart
                if hrp.AssemblyAngularVelocity.Magnitude > 50 or hrp.AssemblyLinearVelocity.Magnitude > 100 then
                    hrp.AssemblyAngularVelocity = Vector3.zero
                    hrp.AssemblyLinearVelocity = Vector3.zero
                end
            end
        end)
    else
        if antiFlingConnection then antiFlingConnection:Disconnect() antiFlingConnection = nil end
    end
end)

local antiBangEnabled = false
local animConnection = nil
local weldConnection = nil

Menu:AddToggle(TrollTab, "Anti-Bang (No ERP)", false, function(state)
    antiBangEnabled = state
    if state then
        animConnection = player.Character:WaitForChild("Humanoid"):WaitForChild("Animator").AnimationPlayed:Connect(function(animTrack)
            if not antiBangEnabled then return end
            local animName = animTrack.Animation.Name:lower()
            local badWords = {"bang", "sex", "rape", "fuck", "kiss", "ride", "suck"}
            for _, word in pairs(badWords) do
                if animName:find(word) then animTrack:Stop() break end
            end
        end)
        weldConnection = runService.Heartbeat:Connect(function()
            if not antiBangEnabled then return end
            local char = player.Character
            if char then
                for _, v in pairs(char:GetDescendants()) do
                    if (v:IsA("WeldConstraint") or v:IsA("Weld")) and v.Part1 and v.Part1.Parent ~= char and v.Part0 and v.Part0.Parent ~= char then
                        v:Destroy()
                    end
                end
            end
        end)
    else
        if animConnection then animConnection:Disconnect() animConnection = nil end
        if weldConnection then weldConnection:Disconnect() weldConnection = nil end
    end
end)

Menu:AddButton(TrollTab, "Play Animation (Replace ID)", function()
    local char = player.Character
    if not char then return end
    local humanoid = char:FindFirstChild("Humanoid")
    if not humanoid then return end
    local animator = humanoid:FindFirstChild("Animator")
    if not animator then return end
    local animId = "rbxassetid://0000000000"
    local anim = Instance.new("Animation")
    anim.AnimationId = animId
    local track = animator:LoadAnimation(anim)
    track:Play()
    task.delay(5, function() if track then track:Stop() end end)
end)
