local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local gui = Instance.new("ScreenGui")
gui.Name = "SimplePanel"
gui.ResetOnSpawn = false
gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 300, 0, 300)
main.Position = UDim2.new(0.5, -150, 0.5, -150)
main.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
main.BorderColor3 = Color3.fromRGB(255, 255, 255)
main.Parent = gui

local top = Instance.new("Frame")
top.Size = UDim2.new(1, 0, 0, 40)
top.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
top.BorderSizePixel = 0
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

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -80, 1, 0)
title.Position = UDim2.new(0, 10, 0, 0)
title.BackgroundTransparency = 1
title.Text = "Menu"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Font = Enum.Font.Code
title.TextSize = 20
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = top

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

local pageMain = Instance.new("Frame")
pageMain.Size = UDim2.new(1, 0, 1, 0)
pageMain.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
pageMain.BorderSizePixel = 0
pageMain.Parent = content

local pageVisuals = Instance.new("Frame")
pageVisuals.Size = UDim2.new(1, 0, 1, 0)
pageVisuals.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
pageVisuals.BorderSizePixel = 0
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
    main.Size = minimized and UDim2.new(0, 300, 0, 40) or fullSize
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
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)
