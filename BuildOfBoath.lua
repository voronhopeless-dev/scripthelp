local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

local Player = Players.LocalPlayer

local Theme = {
    BG      = Color3.fromRGB(250, 250, 252),
    Panel   = Color3.fromRGB(255, 255, 255),
    Panel2  = Color3.fromRGB(245, 245, 248),
    Panel3  = Color3.fromRGB(235, 235, 240),
    Text    = Color3.fromRGB(20, 20, 25),
    Muted   = Color3.fromRGB(110, 110, 120),
    On      = Color3.fromRGB(40, 40, 50),
    OnText  = Color3.fromRGB(255, 255, 255),
    Off     = Color3.fromRGB(210, 210, 218),
    OffText = Color3.fromRGB(80, 80, 90),
    Stroke  = Color3.fromRGB(220, 220, 228),
    Red     = Color3.fromRGB(220, 80, 80),
}

local function New(class, props, parent)
    local o = Instance.new(class)
    for k, v in pairs(props) do o[k] = v end
    o.Parent = parent
    return o
end

local old = Player:WaitForChild("PlayerGui"):FindFirstChild("WhiteMenu")
if old then old:Destroy() end

local Gui = New("ScreenGui", {
    Name = "WhiteMenu",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, Player:WaitForChild("PlayerGui"))

local Main = New("Frame", {
    Size = UDim2.fromOffset(400, 400),
    Position = UDim2.new(0.5, -200, 0.5, -200),
    BackgroundColor3 = Theme.BG,
    BorderSizePixel = 0,
    ClipsDescendants = true,
    Active = true,
    Draggable = true,
}, Gui)
New("UICorner", { CornerRadius = UDim.new(0, 12) }, Main)
New("UIStroke", { Color = Theme.Stroke, Thickness = 1 }, Main)

local Header = New("Frame", {
    Size = UDim2.new(1, 0, 0, 50),
    BackgroundColor3 = Theme.Panel,
    BorderSizePixel = 0,
}, Main)
New("UICorner", { CornerRadius = UDim.new(0, 12) }, Header)

New("TextLabel", {
    Size = UDim2.new(1, -80, 0, 22),
    Position = UDim2.fromOffset(14, 7),
    BackgroundTransparency = 1,
    Text = "Speechless.cc",
    TextColor3 = Theme.Text,
    Font = Enum.Font.GothamBold,
    TextSize = 15,
    TextXAlignment = Enum.TextXAlignment.Left,
}, Header)

New("TextLabel", {
    Size = UDim2.new(1, -80, 0, 14),
    Position = UDim2.fromOffset(15, 28),
    BackgroundTransparency = 1,
    Text = "WHITE EDITION",
    TextColor3 = Theme.Muted,
    Font = Enum.Font.Gotham,
    TextSize = 9,
    TextXAlignment = Enum.TextXAlignment.Left,
}, Header)

local MinimizeBtn = New("TextButton", {
    Size = UDim2.fromOffset(26, 26),
    Position = UDim2.new(1, -66, 0, 12),
    BackgroundColor3 = Theme.Panel2,
    Text = "−",
    TextColor3 = Theme.Text,
    Font = Enum.Font.GothamBold,
    TextSize = 16,
    AutoButtonColor = false,
}, Header)
New("UICorner", { CornerRadius = UDim.new(0, 6) }, MinimizeBtn)

local CloseBtn = New("TextButton", {
    Size = UDim2.fromOffset(26, 26),
    Position = UDim2.new(1, -36, 0, 12),
    BackgroundColor3 = Theme.Panel2,
    Text = "×",
    TextColor3 = Theme.Red,
    Font = Enum.Font.GothamBold,
    TextSize = 16,
    AutoButtonColor = false,
}, Header)
New("UICorner", { CornerRadius = UDim.new(0, 6) }, CloseBtn)

local TabBar = New("Frame", {
    Size = UDim2.new(1, -16, 0, 34),
    Position = UDim2.fromOffset(8, 56),
    BackgroundColor3 = Theme.Panel,
    BorderSizePixel = 0,
}, Main)
New("UICorner", { CornerRadius = UDim.new(0, 8) }, TabBar)
New("UIListLayout", {
    FillDirection = Enum.FillDirection.Horizontal,
    Padding = UDim.new(0, 4),
    VerticalAlignment = Enum.VerticalAlignment.Center,
}, TabBar)
New("UIPadding", { PaddingLeft = UDim.new(0, 4) }, TabBar)

local Content = New("ScrollingFrame", {
    Size = UDim2.new(1, -16, 1, -108),
    Position = UDim2.fromOffset(8, 98),
    BackgroundColor3 = Theme.Panel,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = Theme.Muted,
    CanvasSize = UDim2.new(0, 0, 0, 0),
    AutomaticCanvasSize = Enum.AutomaticSize.Y,
}, Main)
New("UICorner", { CornerRadius = UDim.new(0, 10) }, Content)
New("UIPadding", {
    PaddingTop = UDim.new(0, 10),
    PaddingBottom = UDim.new(0, 12),
    PaddingLeft = UDim.new(0, 10),
    PaddingRight = UDim.new(0, 10),
}, Content)
New("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, Content)

local function ClearContent()
    for _, c in ipairs(Content:GetChildren()) do
        if c:IsA("GuiObject") then c:Destroy() end
    end
end

local function Section(text)
    New("TextLabel", {
        Size = UDim2.new(1, -2, 0, 20),
        BackgroundTransparency = 1,
        Text = string.upper(text),
        TextColor3 = Theme.Muted,
        Font = Enum.Font.GothamBold,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, Content)
end

local function Button(text, callback)
    local b = New("TextButton", {
        Size = UDim2.new(1, -2, 0, 34),
        BackgroundColor3 = Theme.Panel2,
        Text = text,
        TextColor3 = Theme.Text,
        Font = Enum.Font.GothamMedium,
        TextSize = 12,
        AutoButtonColor = false,
    }, Content)
    New("UICorner", { CornerRadius = UDim.new(0, 6) }, b)
    New("UIStroke", { Color = Theme.Stroke, Thickness = 1 }, b)
    b.MouseButton1Click:Connect(function()
        b.BackgroundColor3 = Theme.Panel3
        task.delay(0.12, function()
            if b.Parent then
                b.BackgroundColor3 = Theme.Panel2
            end
        end)
        if callback then callback() end
    end)
    return b
end

local function Toggle(text, initial, callback)
    local en = initial
    local row = New("Frame", {
        Size = UDim2.new(1, -2, 0, 36),
        BackgroundColor3 = Theme.Panel2,
        BorderSizePixel = 0,
    }, Content)
    New("UICorner", { CornerRadius = UDim.new(0, 6) }, row)
    New("UIStroke", { Color = Theme.Stroke, Thickness = 1 }, row)

    New("TextLabel", {
        Size = UDim2.new(1, -70, 1, 0),
        Position = UDim2.fromOffset(12, 0),
        BackgroundTransparency = 1,
        Text = text,
        TextColor3 = Theme.Text,
        Font = Enum.Font.Gotham,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, row)

    local sw = New("TextButton", {
        Size = UDim2.fromOffset(44, 22),
        Position = UDim2.new(1, -54, 0.5, -11),
        BackgroundColor3 = en and Theme.On or Theme.Off,
        Text = en and "ON" or "OFF",
        TextColor3 = en and Theme.OnText or Theme.OffText,
        Font = Enum.Font.GothamBold,
        TextSize = 9,
        AutoButtonColor = false,
    }, row)
    New("UICorner", { CornerRadius = UDim.new(0, 5) }, sw)

    sw.MouseButton1Click:Connect(function()
        en = not en
        sw.Text = en and "ON" or "OFF"
        sw.BackgroundColor3 = en and Theme.On or Theme.Off
        sw.TextColor3 = en and Theme.OnText or Theme.OffText
        if callback then callback(en) end
    end)
end

local function Slider(title, min, max, init, callback)
    local value = math.clamp(init, min, max)
    local holder = New("Frame", {
        Size = UDim2.new(1, -2, 0, 54),
        BackgroundColor3 = Theme.Panel2,
        BorderSizePixel = 0,
    }, Content)
    New("UICorner", { CornerRadius = UDim.new(0, 6) }, holder)
    New("UIStroke", { Color = Theme.Stroke, Thickness = 1 }, holder)

    local valueLbl = New("TextLabel", {
        Size = UDim2.fromOffset(50, 20),
        Position = UDim2.new(1, -58, 0, 6),
        BackgroundTransparency = 1,
        Text = tostring(value),
        TextColor3 = Theme.Muted,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Right,
    }, holder)

    New("TextLabel", {
        Size = UDim2.new(1, -70, 0, 20),
        Position = UDim2.fromOffset(10, 6),
        BackgroundTransparency = 1,
        Text = title,
        TextColor3 = Theme.Text,
        Font = Enum.Font.Gotham,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, holder)

    local bar = New("Frame", {
        Size = UDim2.new(1, -20, 0, 6),
        Position = UDim2.fromOffset(10, 38),
        BackgroundColor3 = Theme.Off,
        BorderSizePixel = 0,
    }, holder)
    New("UICorner", { CornerRadius = UDim.new(0, 3) }, bar)

    local fill = New("Frame", {
        Size = UDim2.new((value - min) / (max - min), 0, 1, 0),
        BackgroundColor3 = Theme.On,
        BorderSizePixel = 0,
    }, bar)
    New("UICorner", { CornerRadius = UDim.new(0, 3) }, fill)

    local knob = New("Frame", {
        Size = UDim2.fromOffset(14, 14),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new((value - min) / (max - min), 0, 0.5, 0),
        BackgroundColor3 = Theme.On,
        BorderSizePixel = 0,
    }, bar)
    New("UICorner", { CornerRadius = UDim.new(0, 7) }, knob)

    local dragging = false
    local function set(x)
        local w = math.max(bar.AbsoluteSize.X, 1)
        local a = math.clamp((x - bar.AbsolutePosition.X) / w, 0, 1)
        value = math.floor(min + (max - min) * a + 0.5)
        local p = (value - min) / (max - min)
        fill.Size = UDim2.new(p, 0, 1, 0)
        knob.Position = UDim2.new(p, 0, 0.5, 0)
        valueLbl.Text = tostring(value)
        if callback then callback(value) end
    end
    bar.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            set(i.Position.X)
        end
    end)
    UIS.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            set(i.Position.X)
        end
    end)
    UIS.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

local function GetHumanoid()
    local c = Player.Character
    return c and c:FindFirstChildOfClass("Humanoid")
end

local FARM_KEYWORDS = {
    "gold", "coin", "money", "cash", "gem", "orb",
    "token", "crystal", "diamond", "pickup", "collectible",
}

local function IsFarmable(obj)
    if not obj:IsA("BasePart") then return false end
    local n = obj.Name:lower()
    for _, kw in ipairs(FARM_KEYWORDS) do
        if n:find(kw, 1, true) then return true end
    end
    return false
end

local flyEnabled = false
local flySpeed = 50
local flyConn = nil

local function StopFly()
    flyEnabled = false
    if flyConn then
        flyConn:Disconnect()
        flyConn = nil
    end
    local char = Player.Character
    if char then
        local root = char:FindFirstChild("HumanoidRootPart")
        if root then
            for _, v in ipairs(root:GetChildren()) do
                if v.Name == "FlyVelocity" or v.Name == "FlyGyro" then
                    v:Destroy()
                end
            end
        end
    end
    local h = GetHumanoid()
    if h then h.PlatformStand = false end
end

local function StartFly()
    if flyEnabled then return end
    local char = Player.Character
    if not char then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    local hum = GetHumanoid()
    if not root or not hum then return end

    flyEnabled = true
    hum.PlatformStand = true

    local bv = Instance.new("BodyVelocity")
    bv.Name = "FlyVelocity"
    bv.MaxForce = Vector3.new(1e5, 1e5, 1e5)
    bv.Velocity = Vector3.zero
    bv.Parent = root

    local bg = Instance.new("BodyGyro")
    bg.Name = "FlyGyro"
    bg.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
    bg.P = 1e4
    bg.D = 100
    bg.CFrame = root.CFrame
    bg.Parent = root

    flyConn = RunService.RenderStepped:Connect(function()
        if not flyEnabled then return end
        local cam = Workspace.CurrentCamera
        if not cam then return end
        local dir = Vector3.zero
        if UIS:IsKeyDown(Enum.KeyCode.W) then dir = dir + cam.CFrame.LookVector end
        if UIS:IsKeyDown(Enum.KeyCode.S) then dir = dir - cam.CFrame.LookVector end
        if UIS:IsKeyDown(Enum.KeyCode.A) then dir = dir - cam.CFrame.RightVector end
        if UIS:IsKeyDown(Enum.KeyCode.D) then dir = dir + cam.CFrame.RightVector end
        if UIS:IsKeyDown(Enum.KeyCode.Space) then dir = dir + Vector3.new(0, 1, 0) end
        if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then dir = dir - Vector3.new(0, 1, 0) end
        if dir.Magnitude > 0 then
            dir = dir.Unit * flySpeed
        end
        bv.Velocity = dir
        bg.CFrame = cam.CFrame
    end)
end

local currentWalkSpeed = 16
local currentJumpPower = 50
local movementEnabled = false
local movementConn = nil

local function StartMovementLoop()
    if movementConn then return end
    movementConn = RunService.Heartbeat:Connect(function()
        local h = GetHumanoid()
        if not h then return end
        if movementEnabled then
            h.WalkSpeed = currentWalkSpeed
            h.UseJumpPower = true
            h.JumpPower = currentJumpPower
        end
    end)
end

local noclipEnabled = false
local noclipConn = nil

local function StartNoclipLoop()
    if noclipConn then return end
    noclipConn = RunService.Stepped:Connect(function()
        if not noclipEnabled then return end
        if Player.Character then
            for _, p in ipairs(Player.Character:GetDescendants()) do
                if p:IsA("BasePart") then p.CanCollide = false end
            end
        end
    end)
end

local tpToolEnabled = false

local function GiveTPTool()
    local bp = Player:FindFirstChildOfClass("Backpack")
    if not bp then return end
    local oldTool = bp:FindFirstChild("TPTool")
    if oldTool then oldTool:Destroy() end
    local tool = New("Tool", {
        Name = "TPTool",
        RequiresHandle = false,
        CanBeDropped = false,
        ToolTip = "Click ground to teleport",
    }, bp)
    tool.Activated:Connect(function()
        local mouse = Player:GetMouse()
        if mouse.Hit then
            local root = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
            if root then
                root.CFrame = CFrame.new(mouse.Hit.Position + Vector3.new(0, 3, 0))
            end
        end
    end)
end

local function RemoveTPTool()
    local bp = Player:FindFirstChildOfClass("Backpack")
    if bp then
        local t = bp:FindFirstChild("TPTool")
        if t then t:Destroy() end
    end
    local char = Player.Character
    if char then
        local t = char:FindFirstChild("TPTool")
        if t then t:Destroy() end
    end
end

local farmRunning = false
local farmConn = nil

local function StartFarm()
    if farmRunning then return end
    farmRunning = true
    farmConn = RunService.Heartbeat:Connect(function()
        if not farmRunning then return end
        local char = Player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if not root then return end
        for _, obj in ipairs(workspace:GetDescendants()) do
            if IsFarmable(obj) then
                local dist = (root.Position - obj.Position).Magnitude
                if dist < 1000 then
                    root.CFrame = CFrame.new(obj.Position + Vector3.new(0, 3, 0))
                    pcall(function() obj:Destroy() end)
                    break
                end
            end
        end
    end)
end

local function StopFarm()
    farmRunning = false
    if farmConn then
        farmConn:Disconnect()
        farmConn = nil
    end
end

StartMovementLoop()
StartNoclipLoop()

Player.CharacterAdded:Connect(function()
    task.wait(0.5)
    if tpToolEnabled then GiveTPTool() end
    if flyEnabled then StopFly() end
end)

local Tabs = {}

Tabs.Farm = function()
    Section("Auto farm (infinite)")
    Toggle("Auto Farm Gold", false, function(v)
        if v then StartFarm() else StopFarm() end
    end)
    New("TextLabel", {
        Size = UDim2.new(1, -2, 0, 24),
        BackgroundTransparency = 1,
        Text = "Farms: gold, coin, money, cash, gem, orb, token, crystal...",
        TextColor3 = Theme.Muted,
        Font = Enum.Font.Gotham,
        TextSize = 10,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, Content)
    Button("Clear Gold (visual)", function()
        for _, obj in ipairs(workspace:GetDescendants()) do
            if IsFarmable(obj) then pcall(function() obj:Destroy() end) end
        end
    end)
end

Tabs.TP = function()
    Section("TP Tool")
    Toggle("Auto-Give TP Tool", tpToolEnabled, function(v)
        tpToolEnabled = v
        if v then GiveTPTool() else RemoveTPTool() end
    end)
    Button("Give TP Tool (now)", GiveTPTool)
    Button("Remove TP Tool", RemoveTPTool)
    Section("Quick TP")
    Button("TP to Spawn", function()
        local sp = workspace:FindFirstChild("SpawnLocation")
        local root = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
        if sp and root then
            root.CFrame = sp.CFrame + Vector3.new(0, 3, 0)
        end
    end)
    Button("TP Up (+50)", function()
        local root = Player.Character and Player.Character:FindFirstChild("HumanoidRootPart")
        if root then root.CFrame = root.CFrame + Vector3.new(0, 50, 0) end
    end)
end

Tabs.Player = function()
    Section("Speedhack")
    Slider("WalkSpeed", 8, 300, 16, function(v)
        currentWalkSpeed = v
        movementEnabled = true
        local h = GetHumanoid()
        if h then h.WalkSpeed = v end
    end)
    Section("Jump")
    Slider("JumpPower", 20, 500, 50, function(v)
        currentJumpPower = v
        movementEnabled = true
        local h = GetHumanoid()
        if h then
            h.UseJumpPower = true
            h.JumpPower = v
        end
    end)
    Section("Fly")
    Toggle("Fly", false, function(v)
        if v then StartFly() else StopFly() end
    end)
    Slider("Fly Speed", 10, 300, flySpeed, function(v)
        flySpeed = v
    end)
    New("TextLabel", {
        Size = UDim2.new(1, -2, 0, 20),
        BackgroundTransparency = 1,
        Text = "WASD = move, Space = up, Shift = down",
        TextColor3 = Theme.Muted,
        Font = Enum.Font.Gotham,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, Content)
    Button("Reset Movement", function()
        currentWalkSpeed = 16
        currentJumpPower = 50
        movementEnabled = false
        local h = GetHumanoid()
        if h then
            h.WalkSpeed = 16
            h.UseJumpPower = true
            h.JumpPower = 50
        end
    end)
    Section("Noclip")
    Toggle("Noclip", false, function(v)
        noclipEnabled = v
        if not v and Player.Character then
            for _, p in ipairs(Player.Character:GetDescendants()) do
                if p:IsA("BasePart") then p.CanCollide = true end
            end
        end
    end)
    Section("Actions")
    Button("Reset Character", function()
        local h = GetHumanoid()
        if h then h.Health = 0 end
    end)
end

local TabButtons = {}
local activeTab = "Farm"

local function CreateTabButton(name, order)
    local b = New("TextButton", {
        Size = UDim2.new(0, 100, 1, 0),
        BackgroundColor3 = (name == activeTab) and Theme.On or Theme.Panel2,
        Text = name,
        TextColor3 = (name == activeTab) and Theme.OnText or Theme.Text,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        LayoutOrder = order,
        AutoButtonColor = false,
    }, TabBar)
    New("UICorner", { CornerRadius = UDim.new(0, 6) }, b)
    TabButtons[name] = b
    b.MouseButton1Click:Connect(function()
        activeTab = name
        for n, btn in pairs(TabButtons) do
            btn.BackgroundColor3 = (n == name) and Theme.On or Theme.Panel2
            btn.TextColor3 = (n == name) and Theme.OnText or Theme.Text
        end
        ClearContent()
        Tabs[name]()
        Content.CanvasPosition = Vector2.new(0, 0)
    end)
    return b
end

CreateTabButton("Farm", 1)
CreateTabButton("TP", 2)
CreateTabButton("Player", 3)

local minimized = false
MinimizeBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    Content.Visible = not minimized
    TabBar.Visible = not minimized
    Main:TweenSize(
        minimized and UDim2.fromOffset(400, 50) or UDim2.fromOffset(400, 400),
        Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true
    )
    MinimizeBtn.Text = minimized and "+" or "−"
end)

local FloatButton = New("TextButton", {
    Size = UDim2.fromOffset(50, 50),
    Position = UDim2.new(0, 20, 0.5, -25),
    BackgroundColor3 = Theme.Panel,
    Text = "☰",
    TextColor3 = Theme.Text,
    Font = Enum.Font.GothamBold,
    TextSize = 22,
    AutoButtonColor = false,
    Visible = false,
    ZIndex = 100,
}, Gui)
New("UICorner", { CornerRadius = UDim.new(0, 25) }, FloatButton)
New("UIStroke", { Color = Theme.Stroke, Thickness = 1 }, FloatButton)

FloatButton.MouseButton1Click:Connect(function()
    Main.Visible = true
    FloatButton.Visible = false
end)

CloseBtn.MouseButton1Click:Connect(function()
    Main.Visible = false
    FloatButton.Visible = true
end)

ClearContent()
Tabs.Farm()
