local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")

local Player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "SimplePanel"
gui.ResetOnSpawn = false
gui.Parent = Player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 320, 0, 440)
main.Position = UDim2.new(0.5, -160, 0.5, -220)
main.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
main.BorderColor3 = Color3.fromRGB(255, 255, 255)
main.Active = true
main.Parent = gui

local top = Instance.new("Frame")
top.Size = UDim2.new(1, 0, 0, 40)
top.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
top.BorderSizePixel = 0
top.Active = true
top.Parent = main

local function createButton(text, parent, size, pos)
    local b = Instance.new("TextButton")
    b.Size = size
    b.Position = pos
    b.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    b.BorderColor3 = Color3.fromRGB(255, 255, 255)
    b.TextColor3 = Color3.fromRGB(255, 255, 255)
    b.Text = text
    b.Font = Enum.Font.Code
    b.TextSize = 18
    b.Parent = parent
    return b
end

local minimize = createButton("-", top, UDim2.new(0, 40, 0, 40), UDim2.new(1, -80, 0, 0))
local close = createButton("X", top, UDim2.new(0, 40, 0, 40), UDim2.new(1, -40, 0, 0))

local side = Instance.new("Frame")
side.Position = UDim2.new(0, 0, 0, 40)
side.Size = UDim2.new(0, 90, 1, -40)
side.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
side.BorderSizePixel = 0
side.Parent = main

local mainTab = createButton("Main", side, UDim2.new(1, 0, 0, 45), UDim2.new(0, 0, 0, 0))
local visualTab = createButton("Visuals", side, UDim2.new(1, 0, 0, 45), UDim2.new(0, 0, 0, 45))

local content = Instance.new("Frame")
content.Position = UDim2.new(0, 90, 0, 40)
content.Size = UDim2.new(1, -90, 1, -40)
content.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
content.BorderSizePixel = 0
content.Parent = main

local pageMain = Instance.new("ScrollingFrame")
pageMain.Size = UDim2.new(1, 0, 1, 0)
pageMain.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
pageMain.BorderSizePixel = 0
pageMain.ScrollBarThickness = 3
pageMain.ScrollBarImageColor3 = Color3.fromRGB(255, 255, 255)
pageMain.CanvasSize = UDim2.new(0, 0, 0, 0)
pageMain.AutomaticCanvasSize = Enum.AutomaticSize.Y
pageMain.Parent = content

local pageVisuals = Instance.new("ScrollingFrame")
pageVisuals.Size = UDim2.new(1, 0, 1, 0)
pageVisuals.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
pageVisuals.BorderSizePixel = 0
pageVisuals.ScrollBarThickness = 3
pageVisuals.ScrollBarImageColor3 = Color3.fromRGB(255, 255, 255)
pageVisuals.CanvasSize = UDim2.new(0, 0, 0, 0)
pageVisuals.AutomaticCanvasSize = Enum.AutomaticSize.Y
pageVisuals.Visible = false
pageVisuals.Parent = content

mainTab.MouseButton1Click:Connect(function()
    pageMain.Visible = true
    pageVisuals.Visible = false
end)

visualTab.MouseButton1Click:Connect(function()
    pageMain.Visible = false
    pageVisuals.Visible = true
end)

local fullSize = main.Size
local minimized = false

minimize.MouseButton1Click:Connect(function()
    minimized = not minimized
    main.Size = minimized and UDim2.new(0, 320, 0, 40) or fullSize
    side.Visible = not minimized
    content.Visible = not minimized
end)

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

local dragging = false
local dragStart
local startPosition

top.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

-- FLY
local flyEnabled = false
local flySpeed = 50
local flyConn = nil
local flyBV, flyBG = nil, nil
local flyBtn

local function StopFly()
    flyEnabled = false
    if flyConn then flyConn:Disconnect() flyConn = nil end
    if flyBV and flyBV.Parent then flyBV:Destroy() end
    if flyBG and flyBG.Parent then flyBG:Destroy() end
    flyBV, flyBG = nil, nil
    local char = Player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then hum.PlatformStand = false end
    if flyBtn then
        flyBtn.Text = "Fly: OFF"
        flyBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    end
end

local function StartFly()
    if flyEnabled then return end
    local char = Player.Character
    if not char then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not root or not hum then return end
    flyEnabled = true
    hum.PlatformStand = true
    flyBV = Instance.new("BodyVelocity")
    flyBV.MaxForce = Vector3.new(1e5, 1e5, 1e5)
    flyBV.Velocity = Vector3.zero
    flyBV.Parent = root
    flyBG = Instance.new("BodyGyro")
    flyBG.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
    flyBG.P = 1e4
    flyBG.D = 100
    flyBG.CFrame = root.CFrame
    flyBG.Parent = root
    flyConn = RunService.RenderStepped:Connect(function()
        if not flyEnabled then return end
        local cam = workspace.CurrentCamera
        if not cam then return end
        local dir = Vector3.zero
        if UIS:IsKeyDown(Enum.KeyCode.W) then dir = dir + cam.CFrame.LookVector end
        if UIS:IsKeyDown(Enum.KeyCode.S) then dir = dir - cam.CFrame.LookVector end
        if UIS:IsKeyDown(Enum.KeyCode.A) then dir = dir - cam.CFrame.RightVector end
        if UIS:IsKeyDown(Enum.KeyCode.D) then dir = dir + cam.CFrame.RightVector end
        if UIS:IsKeyDown(Enum.KeyCode.Space) then dir = dir + Vector3.new(0, 1, 0) end
        if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then dir = dir - Vector3.new(0, 1, 0) end
        if dir.Magnitude > 0 then dir = dir.Unit * flySpeed end
        flyBV.Velocity = dir
        flyBG.CFrame = cam.CFrame
    end)
    if flyBtn then
        flyBtn.Text = "Fly: ON"
        flyBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    end
end

Player.CharacterAdded:Connect(function()
    if flyEnabled then StopFly() end
end)

flyBtn = createButton("Fly: OFF", pageMain, UDim2.new(1, -10, 0, 40), UDim2.new(0, 5, 0, 10))
flyBtn.MouseButton1Click:Connect(function()
    if flyEnabled then StopFly() else StartFly() end
end)

local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(1, -10, 0, 20)
speedLabel.Position = UDim2.new(0, 5, 0, 60)
speedLabel.BackgroundTransparency = 1
speedLabel.Text = "Fly Speed: 50"
speedLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
speedLabel.Font = Enum.Font.Code
speedLabel.TextSize = 14
speedLabel.TextXAlignment = Enum.TextXAlignment.Left
speedLabel.Parent = pageMain

local speedBar = Instance.new("Frame")
speedBar.Size = UDim2.new(1, -10, 0, 8)
speedBar.Position = UDim2.new(0, 5, 0, 85)
speedBar.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
speedBar.BorderColor3 = Color3.fromRGB(255, 255, 255)
speedBar.Parent = pageMain

local speedFill = Instance.new("Frame")
speedFill.Size = UDim2.new(0.15, 0, 1, 0)
speedFill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
speedFill.BorderSizePixel = 0
speedFill.Parent = speedBar

local speedKnob = Instance.new("Frame")
speedKnob.Size = UDim2.new(0, 10, 0, 14)
speedKnob.Position = UDim2.new(0.15, -5, 0.5, -7)
speedKnob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
speedKnob.Parent = speedBar

local draggingSpeed = false
local function setSpeedFromX(x)
    local relX = math.clamp((x - speedBar.AbsolutePosition.X) / speedBar.AbsoluteSize.X, 0, 1)
    local val = math.floor(10 + 290 * relX)
    speedFill.Size = UDim2.new(relX, 0, 1, 0)
    speedKnob.Position = UDim2.new(relX, -5, 0.5, -7)
    speedLabel.Text = "Fly Speed: " .. val
    flySpeed = val
end

speedBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        draggingSpeed = true
        setSpeedFromX(input.Position.X)
    end
end)
speedKnob.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        draggingSpeed = true
    end
end)
UIS.InputChanged:Connect(function(input)
    if draggingSpeed and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        setSpeedFromX(input.Position.X)
    end
end)
UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        draggingSpeed = false
    end
end)

local hint = Instance.new("TextLabel")
hint.Size = UDim2.new(1, -10, 0, 40)
hint.Position = UDim2.new(0, 5, 0, 100)
hint.BackgroundTransparency = 1
hint.Text = "WASD - move | Space - up | Shift - down"
hint.TextColor3 = Color3.fromRGB(150, 150, 150)
hint.Font = Enum.Font.Code
hint.TextSize = 11
hint.TextWrapped = true
hint.TextXAlignment = Enum.TextXAlignment.Left
hint.Parent = pageMain

-- TP TOOL
local function GiveTPTool()
    local backpack = Player:FindFirstChildOfClass("Backpack")
    if not backpack then return end
    local oldTool = backpack:FindFirstChild("TPTool")
    if oldTool then oldTool:Destroy() end
    local tool = Instance.new("Tool")
    tool.Name = "TPTool"
    tool.RequiresHandle = false
    tool.CanBeDropped = false
    tool.ToolTip = "Click ground to teleport"
    tool.Activated:Connect(function()
        local mouse = Player:GetMouse()
        if not mouse.Hit then return end
        local char = Player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if root then
            root.CFrame = CFrame.new(mouse.Hit.Position + Vector3.new(0, 3, 0))
        end
    end)
    tool.Parent = backpack
end

local function RemoveTPTool()
    local backpack = Player:FindFirstChildOfClass("Backpack")
    if backpack then
        local t = backpack:FindFirstChild("TPTool")
        if t then t:Destroy() end
    end
    local char = Player.Character
    if char then
        local t = char:FindFirstChild("TPTool")
        if t then t:Destroy() end
    end
end

local tpBtn = createButton("Give TP Tool", pageMain, UDim2.new(1, -10, 0, 40), UDim2.new(0, 5, 0, 150))
tpBtn.MouseButton1Click:Connect(function()
    GiveTPTool()
    tpBtn.Text = "TP Tool Given!"
    task.delay(1.5, function()
        if tpBtn and tpBtn.Parent then tpBtn.Text = "Give TP Tool" end
    end)
end)

local removeBtn = createButton("Remove TP Tool", pageMain, UDim2.new(1, -10, 0, 34), UDim2.new(0, 5, 0, 195))
removeBtn.MouseButton1Click:Connect(function()
    RemoveTPTool()
    removeBtn.Text = "Removed!"
    task.delay(1, function()
        if removeBtn and removeBtn.Parent then removeBtn.Text = "Remove TP Tool" end
    end)
end)

local tpHint = Instance.new("TextLabel")
tpHint.Size = UDim2.new(1, -10, 0, 40)
tpHint.Position = UDim2.new(0, 5, 0, 235)
tpHint.BackgroundTransparency = 1
tpHint.Text = "Equip TPTool > click ground to teleport"
tpHint.TextColor3 = Color3.fromRGB(150, 150, 150)
tpHint.Font = Enum.Font.Code
tpHint.TextSize = 11
tpHint.TextWrapped = true
tpHint.TextXAlignment = Enum.TextXAlignment.Left
tpHint.Parent = pageMain

-- NOCLIP
local noclipEnabled = false
local noclipConn = nil

local function ToggleNoclip(on)
    noclipEnabled = on
    if on then
        if noclipConn then noclipConn:Disconnect() end
        noclipConn = RunService.Stepped:Connect(function()
            if not noclipEnabled then return end
            local char = Player.Character
            if not char then return end
            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") then part.CanCollide = false end
            end
        end)
    else
        if noclipConn then noclipConn:Disconnect() noclipConn = nil end
        local char = Player.Character
        if char then
            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") then part.CanCollide = true end
            end
        end
    end
end

local noclipBtn = createButton("Noclip: OFF", pageMain, UDim2.new(1, -10, 0, 40), UDim2.new(0, 5, 0, 285))
noclipBtn.MouseButton1Click:Connect(function()
    ToggleNoclip(not noclipEnabled)
    noclipBtn.Text = "Noclip: " .. (noclipEnabled and "ON" or "OFF")
    noclipBtn.BackgroundColor3 = noclipEnabled and Color3.fromRGB(30, 30, 30) or Color3.fromRGB(0, 0, 0)
end)

local noclipHint = Instance.new("TextLabel")
noclipHint.Size = UDim2.new(1, -10, 0, 30)
noclipHint.Position = UDim2.new(0, 5, 0, 330)
noclipHint.BackgroundTransparency = 1
noclipHint.Text = "Walk through walls"
noclipHint.TextColor3 = Color3.fromRGB(150, 150, 150)
noclipHint.Font = Enum.Font.Code
noclipHint.TextSize = 11
noclipHint.TextXAlignment = Enum.TextXAlignment.Left
noclipHint.Parent = pageMain

-- FULLBRIGHT
local fullbrightEnabled = false
local originalLighting = {
    Brightness = Lighting.Brightness,
    Ambient = Lighting.Ambient,
    OutdoorAmbient = Lighting.OutdoorAmbient,
    FogEnd = Lighting.FogEnd,
    FogStart = Lighting.FogStart,
    GlobalShadows = Lighting.GlobalShadows,
    ClockTime = Lighting.ClockTime,
}

local function ToggleFullbright(on)
    fullbrightEnabled = on
    if on then
        Lighting.Brightness = 3
        Lighting.Ambient = Color3.fromRGB(200, 200, 200)
        Lighting.OutdoorAmbient = Color3.fromRGB(200, 200, 200)
        Lighting.FogEnd = 100000
        Lighting.FogStart = 0
        Lighting.GlobalShadows = false
        Lighting.ClockTime = 12
    else
        Lighting.Brightness = originalLighting.Brightness
        Lighting.Ambient = originalLighting.Ambient
        Lighting.OutdoorAmbient = originalLighting.OutdoorAmbient
        Lighting.FogEnd = originalLighting.FogEnd
        Lighting.FogStart = originalLighting.FogStart
        Lighting.GlobalShadows = originalLighting.GlobalShadows
        Lighting.ClockTime = originalLighting.ClockTime
    end
end

local fbBtn = createButton("Fullbright: OFF", pageVisuals, UDim2.new(1, -10, 0, 40), UDim2.new(0, 5, 0, 10))
fbBtn.MouseButton1Click:Connect(function()
    ToggleFullbright(not fullbrightEnabled)
    fbBtn.Text = "Fullbright: " .. (fullbrightEnabled and "ON" or "OFF")
    fbBtn.BackgroundColor3 = fullbrightEnabled and Color3.fromRGB(30, 30, 30) or Color3.fromRGB(0, 0, 0)
end)

local fbHint = Instance.new("TextLabel")
fbHint.Size = UDim2.new(1, -10, 0, 40)
fbHint.Position = UDim2.new(0, 5, 0, 60)
fbHint.BackgroundTransparency = 1
fbHint.Text = "Removes darkness and fog"
fbHint.TextColor3 = Color3.fromRGB(150, 150, 150)
fbHint.Font = Enum.Font.Code
fbHint.TextSize = 11
fbHint.TextWrapped = true
fbHint.TextXAlignment = Enum.TextXAlignment.Left
fbHint.Parent = pageVisuals

-- PLAYER ESP
local espEnabled = false
local espObjects = {}

local function ClearESP()
    for _, obj in pairs(espObjects) do
        if obj.highlight and obj.highlight.Parent then obj.highlight:Destroy() end
        if obj.billboard and obj.billboard.Parent then obj.billboard:Destroy() end
    end
    espObjects = {}
end

local function CreateESPForPlayer(p)
    if p == Player then return end
    if espObjects[p] then return end
    local char = p.Character
    if not char then return end
    local highlight = Instance.new("Highlight")
    highlight.Adornee = char
    highlight.FillColor = Color3.fromRGB(255, 80, 80)
    highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
    highlight.FillTransparency = 0.5
    highlight.OutlineTransparency = 0
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.Parent = gui
    local head = char:FindFirstChild("Head")
    local billboard
    if head then
        billboard = Instance.new("BillboardGui")
        billboard.Adornee = head
        billboard.Size = UDim2.new(0, 200, 0, 50)
        billboard.StudsOffset = Vector3.new(0, 2.5, 0)
        billboard.AlwaysOnTop = true
        billboard.Parent = gui
        local label = Instance.new("TextLabel")
        label.Size = UDim2.new(1, 0, 1, 0)
        label.BackgroundTransparency = 1
        label.TextColor3 = Color3.fromRGB(255, 255, 255)
        label.TextStrokeTransparency = 0
        label.Font = Enum.Font.Code
        label.TextSize = 14
        label.Text = p.Name
        label.Parent = billboard
    end
    espObjects[p] = {highlight = highlight, billboard = billboard}
end

local function RemoveESPForPlayer(p)
    local obj = espObjects[p]
    if obj then
        if obj.highlight and obj.highlight.Parent then obj.highlight:Destroy() end
        if obj.billboard and obj.billboard.Parent then obj.billboard:Destroy() end
        espObjects[p] = nil
    end
end

local function RefreshESP()
    if not espEnabled then return end
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= Player then CreateESPForPlayer(p) end
    end
end

local function ToggleESP(on)
    espEnabled = on
    if on then RefreshESP() else ClearESP() end
end

Players.PlayerAdded:Connect(function(p)
    p.CharacterAdded:Connect(function()
        if espEnabled then
            task.wait(0.5)
            CreateESPForPlayer(p)
        end
    end)
end)

Players.PlayerRemoving:Connect(function(p)
    RemoveESPForPlayer(p)
end)

for _, p in ipairs(Players:GetPlayers()) do
    if p ~= Player then
        p.CharacterAdded:Connect(function()
            if espEnabled then
                task.wait(0.5)
                CreateESPForPlayer(p)
            end
        end)
    end
end

task.spawn(function()
    while true do
        task.wait(0.5)
        if not espEnabled then continue end
        local myChar = Player.Character
        local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
        for p, obj in pairs(espObjects) do
            if p.Character and obj.billboard then
                local root = p.Character:FindFirstChild("HumanoidRootPart")
                local label = obj.billboard:FindFirstChildOfClass("TextLabel")
                if root and myRoot and label then
                    local dist = math.floor((root.Position - myRoot.Position).Magnitude)
                    label.Text = p.Name .. " [" .. dist .. "m]"
                end
            end
        end
    end
end)

local espBtn = createButton("ESP: OFF", pageVisuals, UDim2.new(1, -10, 0, 40), UDim2.new(0, 5, 0, 110))
espBtn.MouseButton1Click:Connect(function()
    ToggleESP(not espEnabled)
    espBtn.Text = "ESP: " .. (espEnabled and "ON" or "OFF")
    espBtn.BackgroundColor3 = espEnabled and Color3.fromRGB(30, 30, 30) or Color3.fromRGB(0, 0, 0)
end)

local espHint = Instance.new("TextLabel")
espHint.Size = UDim2.new(1, -10, 0, 40)
espHint.Position = UDim2.new(0, 5, 0, 160)
espHint.BackgroundTransparency = 1
espHint.Text = "See players through walls"
espHint.TextColor3 = Color3.fromRGB(150, 150, 150)
espHint.Font = Enum.Font.Code
espHint.TextSize = 11
espHint.TextWrapped = true
espHint.TextXAlignment = Enum.TextXAlignment.Left
espHint.Parent = pageVisuals

-- NPC ESP
local npcEspEnabled = false
local npcEspObjects = {}

local function ClearNpcESP()
    for _, obj in pairs(npcEspObjects) do
        if obj.highlight and obj.highlight.Parent then obj.highlight:Destroy() end
        if obj.billboard and obj.billboard.Parent then obj.billboard:Destroy() end
    end
    npcEspObjects = {}
end

local function CreateNpcESP(model)
    if not model:IsA("Model") then return end
    if npcEspObjects[model] then return end
    local hum = model:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    if Players:GetPlayerFromCharacter(model) then return end
    local highlight = Instance.new("Highlight")
    highlight.Adornee = model
    highlight.FillColor = Color3.fromRGB(255, 140, 0)
    highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
    highlight.FillTransparency = 0.5
    highlight.OutlineTransparency = 0
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.Parent = gui
    local head = model:FindFirstChild("Head") or model.PrimaryPart
    local billboard
    if head then
        billboard = Instance.new("BillboardGui")
        billboard.Adornee = head
        billboard.Size = UDim2.new(0, 200, 0, 50)
        billboard.StudsOffset = Vector3.new(0, 2.5, 0)
        billboard.AlwaysOnTop = true
        billboard.Parent = gui
        local label = Instance.new("TextLabel")
        label.Size = UDim2.new(1, 0, 1, 0)
        label.BackgroundTransparency = 1
        label.TextColor3 = Color3.fromRGB(255, 180, 80)
        label.TextStrokeTransparency = 0
        label.Font = Enum.Font.Code
        label.TextSize = 14
        label.Text = "[NPC] " .. model.Name
        label.Parent = billboard
    end
    npcEspObjects[model] = {highlight = highlight, billboard = billboard}
end

local function RemoveNpcESP(model)
    local obj = npcEspObjects[model]
    if obj then
        if obj.highlight and obj.highlight.Parent then obj.highlight:Destroy() end
        if obj.billboard and obj.billboard.Parent then obj.billboard:Destroy() end
        npcEspObjects[model] = nil
    end
end

local function ScanNpcs()
    if not npcEspEnabled then return end
    for _, obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("Model") and obj:FindFirstChildOfClass("Humanoid") then
            CreateNpcESP(obj)
        end
    end
end

local function ToggleNpcESP(on)
    npcEspEnabled = on
    if on then ScanNpcs() else ClearNpcESP() end
end

workspace.DescendantAdded:Connect(function(obj)
    if not npcEspEnabled then return end
    if obj:IsA("Model") then
        task.wait(0.3)
        if obj.Parent and obj:FindFirstChildOfClass("Humanoid") then
            CreateNpcESP(obj)
        end
    end
end)

workspace.DescendantRemoving:Connect(function(obj)
    if npcEspObjects[obj] then RemoveNpcESP(obj) end
end)

task.spawn(function()
    while true do
        task.wait(0.5)
        if not npcEspEnabled then continue end
        local myChar = Player.Character
        local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
        for model, obj in pairs(npcEspObjects) do
            if model.Parent and obj.billboard then
                local root = model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart
                local label = obj.billboard:FindFirstChildOfClass("TextLabel")
                if root and myRoot and label then
                    local dist = math.floor((root.Position - myRoot.Position).Magnitude)
                    label.Text = "[NPC] " .. model.Name .. " [" .. dist .. "m]"
                end
            end
        end
    end
end)

local npcBtn = createButton("NPC ESP: OFF", pageVisuals, UDim2.new(1, -10, 0, 40), UDim2.new(0, 5, 0, 210))
npcBtn.MouseButton1Click:Connect(function()
    ToggleNpcESP(not npcEspEnabled)
    npcBtn.Text = "NPC ESP: " .. (npcEspEnabled and "ON" or "OFF")
    npcBtn.BackgroundColor3 = npcEspEnabled and Color3.fromRGB(30, 30, 30) or Color3.fromRGB(0, 0, 0)
end)

local npcHint = Instance.new("TextLabel")
npcHint.Size = UDim2.new(1, -10, 0, 40)
npcHint.Position = UDim2.new(0, 5, 0, 260)
npcHint.BackgroundTransparency = 1
npcHint.Text = "Highlights all NPCs / monsters"
npcHint.TextColor3 = Color3.fromRGB(150, 150, 150)
npcHint.Font = Enum.Font.Code
npcHint.TextSize = 11
npcHint.TextWrapped = true
npcHint.TextXAlignment = Enum.TextXAlignment.Left
npcHint.Parent = pageVisuals

-- FOV
local defaultFOV = workspace.CurrentCamera and workspace.CurrentCamera.FieldOfView or 70
local fovValue = defaultFOV

local fovLabel = Instance.new("TextLabel")
fovLabel.Size = UDim2.new(1, -10, 0, 20)
fovLabel.Position = UDim2.new(0, 5, 0, 310)
fovLabel.BackgroundTransparency = 1
fovLabel.Text = "FOV: " .. fovValue
fovLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
fovLabel.Font = Enum.Font.Code
fovLabel.TextSize = 14
fovLabel.TextXAlignment = Enum.TextXAlignment.Left
fovLabel.Parent = pageVisuals

local fovBar = Instance.new("Frame")
fovBar.Size = UDim2.new(1, -10, 0, 8)
fovBar.Position = UDim2.new(0, 5, 0, 335)
fovBar.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
fovBar.BorderColor3 = Color3.fromRGB(255, 255, 255)
fovBar.Parent = pageVisuals

local fovFill = Instance.new("Frame")
fovFill.Size = UDim2.new((fovValue - 30) / 90, 0, 1, 0)
fovFill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
fovFill.BorderSizePixel = 0
fovFill.Parent = fovBar

local fovKnob = Instance.new("Frame")
fovKnob.Size = UDim2.new(0, 10, 0, 14)
fovKnob.Position = UDim2.new((fovValue - 30) / 90, -5, 0.5, -7)
fovKnob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
fovKnob.Parent = fovBar

local draggingFov = false
local function setFovFromX(x)
    local relX = math.clamp((x - fovBar.AbsolutePosition.X) / fovBar.AbsoluteSize.X, 0, 1)
    local val = math.floor(30 + 90 * relX)
    fovFill.Size = UDim2.new(relX, 0, 1, 0)
    fovKnob.Position = UDim2.new(relX, -5, 0.5, -7)
    fovLabel.Text = "FOV: " .. val
    fovValue = val
    if workspace.CurrentCamera then
        workspace.CurrentCamera.FieldOfView = val
    end
end

fovBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        draggingFov = true
        setFovFromX(input.Position.X)
    end
end)
fovKnob.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        draggingFov = true
    end
end)
UIS.InputChanged:Connect(function(input)
    if draggingFov and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        setFovFromX(input.Position.X)
    end
end)
UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        draggingFov = false
    end
end)

local resetFovBtn = createButton("Reset FOV", pageVisuals, UDim2.new(1, -10, 0, 30), UDim2.new(0, 5, 0, 360))
resetFovBtn.MouseButton1Click:Connect(function()
    fovValue = defaultFOV
    if workspace.CurrentCamera then
        workspace.CurrentCamera.FieldOfView = defaultFOV
    end
    local relX = (defaultFOV - 30) / 90
    fovFill.Size = UDim2.new(relX, 0, 1, 0)
    fovKnob.Position = UDim2.new(relX, -5, 0.5, -7)
    fovLabel.Text = "FOV: " .. defaultFOV
end)
