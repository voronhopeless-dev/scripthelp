local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Stats = game:GetService("Stats")

local Player = Players.LocalPlayer

local Theme = {
    BG      = Color3.fromRGB(8, 8, 10),
    Panel   = Color3.fromRGB(15, 15, 18),
    Panel2  = Color3.fromRGB(23, 23, 27),
    Panel3  = Color3.fromRGB(31, 31, 36),
    Text    = Color3.fromRGB(245, 245, 247),
    Muted   = Color3.fromRGB(145, 145, 153),
    Accent  = Color3.fromRGB(225, 225, 230),
    On      = Color3.fromRGB(235, 235, 240),
    OnText  = Color3.fromRGB(20, 20, 25),
    Off     = Color3.fromRGB(48, 48, 54),
    OffText = Color3.fromRGB(200, 200, 210),
    Stroke  = Color3.fromRGB(55, 55, 62),
    Red     = Color3.fromRGB(220, 80, 80),
    Green   = Color3.fromRGB(70, 190, 110),
}

local function New(class, props, parent)
    local o = Instance.new(class)
    for k, v in pairs(props) do o[k] = v end
    o.Parent = parent
    return o
end

local old = Player:WaitForChild("PlayerGui"):FindFirstChild("FlingHelpMenu")
if old then old:Destroy() end

local Gui = New("ScreenGui", {
    Name = "FlingHelpMenu",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, Player:WaitForChild("PlayerGui"))

local Main = New("Frame", {
    Size = UDim2.fromOffset(420, 440),
    Position = UDim2.new(0.5, -210, 0.5, -220),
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
    Text = "Fling Help",
    TextColor3 = Theme.Text,
    Font = Enum.Font.GothamBold,
    TextSize = 16,
    TextXAlignment = Enum.TextXAlignment.Left,
}, Header)

New("TextLabel", {
    Size = UDim2.new(1, -80, 0, 14),
    Position = UDim2.fromOffset(15, 28),
    BackgroundTransparency = 1,
    Text = "UNIVERSAL FLING SCRIPT",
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
            if b.Parent then b.BackgroundColor3 = Theme.Panel2 end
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
            dragging = true; set(i.Position.X)
        end
    end)
    bar.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            set(i.Position.X)
        end
    end)
    bar.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

local flingSpeed = 500
local selectedTarget = nil

local function FlingPlayer(target)
    if not target or not target.Character then return end
    local root = target.Character:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local bv = Instance.new("BodyAngularVelocity")
    bv.AngularVelocity = Vector3.new(flingSpeed, flingSpeed, flingSpeed)
    bv.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
    bv.Parent = root
    local bv2 = Instance.new("BodyVelocity")
    bv2.Velocity = Vector3.new(0, 100, 0)
    bv2.MaxForce = Vector3.new(1e5, 1e5, 1e5)
    bv2.Parent = root
    task.delay(0.8, function()
        if bv and bv.Parent then bv:Destroy() end
        if bv2 and bv2.Parent then bv2:Destroy() end
    end)
end

local function FlingAll()
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= Player then
            FlingPlayer(p)
        end
    end
end

local function AntiFling(target)
    if not target or not target.Character then return end
    local root = target.Character:FindFirstChild("HumanoidRootPart")
    if not root then return end
    for _, v in ipairs(root:GetChildren()) do
        if v:IsA("BodyAngularVelocity") or v:IsA("BodyVelocity") or v:IsA("BodyForce") then
            v:Destroy()
        end
    end
    root.CustomPhysicalProperties = PhysicalProperties.new(0.7, 0.3, 0.5, 1, 1)
    root.Massless = true
end

local function AntiBang(target)
    if not target or not target.Character then return end
    for _, p in ipairs(target.Character:GetDescendants()) do
        if p:IsA("BasePart") then
            p.CustomPhysicalProperties = nil
            p.CanCollide = true
        end
    end
end

local flingAuraEnabled = false
local flingAuraConn = nil

local function StartFlingAura()
    if flingAuraEnabled then return end
    flingAuraEnabled = true
    
    local function hookCharacter(char)
        local root = char:FindFirstChild("HumanoidRootPart")
        if not root then return end
        if flingAuraConn then flingAuraConn:Disconnect() end
        flingAuraConn = root.Touched:Connect(function(hit)
            if not flingAuraEnabled then return end
            local otherChar = hit:FindFirstAncestorOfClass("Model")
            if not otherChar or otherChar == Player.Character then return end
            local otherPlayer = Players:GetPlayerFromCharacter(otherChar)
            if not otherPlayer or otherPlayer == Player then return end
            FlingPlayer(otherPlayer)
        end)
    end
    
    if Player.Character then hookCharacter(Player.Character) end
    Player.CharacterAdded:Connect(function(char)
        task.wait(0.5)
        if flingAuraEnabled then hookCharacter(char) end
    end)
end

local function StopFlingAura()
    flingAuraEnabled = false
    if flingAuraConn then
        flingAuraConn:Disconnect()
        flingAuraConn = nil
    end
end

local Tabs = {}
local TabButtons = {}
local activeTab = "Fling"

local function CreateTabButton(name, order)
    local b = New("TextButton", {
        Size = UDim2.new(0.33, -4, 1, 0),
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

Tabs.Fling = function()
    Section("Fling yourself")
    Button("Fling Self", function()
        FlingPlayer(Player)
    end)
    Slider("Fling Speed", 100, 2000, flingSpeed, function(v)
        flingSpeed = v
    end)
    Section("Fling all in server")
    Button("Fling All", FlingAll)
    Section("Fling Aura (Touch)")
    Toggle("Fling Aura", false, function(v)
        if v then StartFlingAura() else StopFlingAura() end
    end)
    New("TextLabel", {
        Size = UDim2.new(1, -2, 0, 20),
        BackgroundTransparency = 1,
        Text = "Just walk near players - they get flung",
        TextColor3 = Theme.Muted,
        Font = Enum.Font.Gotham,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, Content)
end

Tabs.Stats = function()
    Section("Server stats")
    local fpsLabel = New("TextLabel", {
        Size = UDim2.new(1, -2, 0, 24),
        BackgroundTransparency = 1,
        Text = "FPS: ...",
        TextColor3 = Theme.Text,
        Font = Enum.Font.Gotham,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, Content)

    local pingLabel = New("TextLabel", {
        Size = UDim2.new(1, -2, 0, 24),
        BackgroundTransparency = 1,
        Text = "PING: ...",
        TextColor3 = Theme.Text,
        Font = Enum.Font.Gotham,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, Content)

    local playerCountLabel = New("TextLabel", {
        Size = UDim2.new(1, -2, 0, 24),
        BackgroundTransparency = 1,
        Text = "PLAYERS: " .. #Players:GetPlayers(),
        TextColor3 = Theme.Text,
        Font = Enum.Font.Gotham,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, Content)

    local placeLabel = New("TextLabel", {
        Size = UDim2.new(1, -2, 0, 24),
        BackgroundTransparency = 1,
        Text = "PLACE ID: " .. tostring(game.PlaceId),
        TextColor3 = Theme.Text,
        Font = Enum.Font.Gotham,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, Content)

    Button("Refresh Stats", function()
        local ok, ping = pcall(function()
            return Stats.Network.ServerStatsItem["Data Ping"]:GetValueString()
        end)
        pingLabel.Text = "PING: " .. (ok and tostring(ping) or "N/A")
        playerCountLabel.Text = "PLAYERS: " .. #Players:GetPlayers()
    end)

    local updateConn
    updateConn = RunService.Heartbeat:Connect(function()
        if not fpsLabel.Parent then updateConn:Disconnect() return end
        playerCountLabel.Text = "PLAYERS: " .. #Players:GetPlayers()
    end)
end

Tabs.Players = function()
    Section("All players on server")
    local playerList = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= Player then
            local row = New("TextButton", {
                Size = UDim2.new(1, -2, 0, 34),
                BackgroundColor3 = (p == selectedTarget) and Theme.Accent or Theme.Panel2,
                Text = p.DisplayName .. " @" .. p.Name,
                TextColor3 = (p == selectedTarget) and Theme.BG or Theme.Text,
                Font = Enum.Font.GothamMedium,
                TextSize = 12,
                TextXAlignment = Enum.TextXAlignment.Left,
                AutoButtonColor = false,
            }, Content)
            New("UICorner", { CornerRadius = UDim.new(0, 6) }, row)
            New("UIStroke", { Color = Theme.Stroke, Thickness = 1 }, row)
            New("UIPadding", { PaddingLeft = UDim.new(0, 10) }, row)
            table.insert(playerList, row)

            row.MouseButton1Click:Connect(function()
                selectedTarget = p
                ClearContent()
                Tabs.Players()
                Content.CanvasPosition = Vector2.new(0, 0)
            end)
        end
    end

    if #playerList == 0 then
        New("TextLabel", {
            Size = UDim2.new(1, -2, 0, 30),
            BackgroundTransparency = 1,
            Text = "No other players in server",
            TextColor3 = Theme.Muted,
            Font = Enum.Font.Gotham,
            TextSize = 12,
            TextXAlignment = Enum.TextXAlignment.Left,
        }, Content)
    end

    if selectedTarget and selectedTarget.Parent then
        Section("Target: " .. selectedTarget.Name)

        Button("Target Fling", function()
            FlingPlayer(selectedTarget)
        end)

        Button("Fling All", function()
            FlingAll()
        end)

        Button("Help", function()
            FlingPlayer(selectedTarget)
            task.wait(0.3)
            AntiFling(selectedTarget)
        end)

        Button("Anti Fling", function()
            AntiFling(selectedTarget)
        end)

        Button("Anti Bang", function()
            AntiBang(selectedTarget)
        end)
    end
end

CreateTabButton("Fling", 1)
CreateTabButton("Stats", 2)
CreateTabButton("Players", 3)

local minimized = false
MinimizeBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    Content.Visible = not minimized
    TabBar.Visible = not minimized
    Main:TweenSize(
        minimized and UDim2.fromOffset(420, 50) or UDim2.fromOffset(420, 440),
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
Tabs.Fling()
