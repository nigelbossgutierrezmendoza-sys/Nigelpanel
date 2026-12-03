
-- NIGEL PANEL 🎄
-- Interfaz flotante para Delta Executor

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "NIGEL_PANEL"
gui.ResetOnSpawn = false
gui.Parent = game:GetService("CoreGui")

local red = Color3.fromRGB(175, 35, 45)
local green = Color3.fromRGB(25, 115, 65)
local gold = Color3.fromRGB(235, 190, 75)
local dark = Color3.fromRGB(17, 19, 20)

local panel = Instance.new("Frame", gui)
panel.Size = UDim2.fromOffset(285, 390)
panel.Position = UDim2.new(0.5, -142, 0.5, -195)
panel.BackgroundColor3 = dark
panel.BorderSizePixel = 0

Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 13)

local stroke = Instance.new("UIStroke", panel)
stroke.Color = green
stroke.Thickness = 2

local title = Instance.new("TextLabel", panel)
title.Size = UDim2.new(1, -75, 0, 42)
title.Position = UDim2.fromOffset(10, 3)
title.BackgroundTransparency = 1
title.Text = "🎄 NIGEL PANEL"
title.TextColor3 = gold
title.Font = Enum.Font.GothamBold
title.TextSize = 19

local function makeButton(name, y, callback)
    local b = Instance.new("TextButton", panel)
    b.Size = UDim2.new(1, -24, 0, 36)
    b.Position = UDim2.fromOffset(12, y)
    b.BackgroundColor3 = green
    b.TextColor3 = Color3.new(1,1,1)
    b.Text = name .. "  [OFF]"
    b.Font = Enum.Font.GothamBold
    b.TextSize = 13
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)

    local active = false
    b.MouseButton1Click:Connect(function()
        active = not active
        b.Text = name .. (active and "  [ON]" or "  [OFF]")
        callback(active)
    end)
    return b
end

local states = {}

local function addToggle(name, y)
    states[name] = false
    return makeButton(name, y, function(value)
        states[name] = value
    end)
end

addToggle("Air Jump", 53)
addToggle("Super Jump", 95)
addToggle("Lentitud de caída", 137)
addToggle("Flip", 179)
addToggle("No Clip", 221)

local emoteTitle = Instance.new("TextLabel", panel)
emoteTitle.Size = UDim2.new(1, -20, 0, 25)
emoteTitle.Position = UDim2.fromOffset(10, 263)
emoteTitle.BackgroundTransparency = 1
emoteTitle.Text = "🎭 EMOTES"
emoteTitle.TextColor3 = gold
emoteTitle.Font = Enum.Font.GothamBold
emoteTitle.TextSize = 15

makeButton("Emote 1", 290, function() end)
makeButton("Emote 2", 330, function() end)

local mini = Instance.new("TextButton", gui)
mini.Size = UDim2.fromOffset(42, 42)
mini.Position = UDim2.new(0, 20, 0.5, 0)
mini.BackgroundColor3 = red
mini.Text = "N"
mini.TextColor3 = gold
mini.TextSize = 22
mini.Font = Enum.Font.GothamBlack
mini.Visible = false
Instance.new("UICorner", mini).CornerRadius = UDim.new(1, 0)

local function draggable(obj)
    local dragging, start, origin
    obj.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            start = input.Position
            origin = obj.Position
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch) then
            local d = input.Position - start
            obj.Position = UDim2.new(origin.X.Scale, origin.X.Offset+d.X,
                origin.Y.Scale, origin.Y.Offset+d.Y)
        end
    end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

draggable(panel)
draggable(mini)

local minimize = Instance.new("TextButton", panel)
minimize.Size = UDim2.fromOffset(30, 30)
minimize.Position = UDim2.new(1, -68, 0, 7)
minimize.Text = "−"
minimize.TextSize = 22
minimize.BackgroundColor3 = green
minimize.TextColor3 = gold
Instance.new("UICorner", minimize).CornerRadius = UDim.new(0, 7)

minimize.MouseButton1Click:Connect(function()
    panel.Visible = false
    mini.Visible = true
end)

mini.MouseButton1Click:Connect(function()
    mini.Visible = false
    panel.Visible = true
end)

local close = Instance.new("TextButton", panel)
close.Size = UDim2.fromOffset(30, 30)
close.Position = UDim2.new(1, -34, 0, 7)
close.Text = "X"
close.TextSize = 15
close.BackgroundColor3 = red
close.TextColor3 = Color3.new(1,1,1)
Instance.new("UICorner", close).CornerRadius = UDim.new(0, 7)

close.MouseButton1Click:Connect(function()
    local confirm = Instance.new("Frame", gui)
    confirm.Size = UDim2.fromOffset(260, 120)
    confirm.Position = UDim2.new(0.5, -130, 0.5, -60)
    confirm.BackgroundColor3 = dark
    Instance.new("UICorner", confirm).CornerRadius = UDim.new(0, 12)

    local msg = Instance.new("TextLabel", confirm)
    msg.Size = UDim2.new(1, -10, 0, 55)
    msg.Position = UDim2.fromOffset(5, 5)
    msg.BackgroundTransparency = 1
    msg.Text = "¿Desactivar NIGEL PANEL definitivamente?"
    msg.TextColor3 = gold
    msg.TextWrapped = true
    msg.Font = Enum.Font.GothamBold
    msg.TextSize = 14

    local yes = Instance.new("TextButton", confirm)
    yes.Size = UDim2.new(0.45, 0, 0, 35)
    yes.Position = UDim2.new(0.03, 0, 1, -42)
    yes.Text = "Sí, desactivar"
    yes.BackgroundColor3 = red
    yes.TextColor3 = Color3.new(1,1,1)
    Instance.new("UICorner", yes)

    local no = Instance.new("TextButton", confirm)
    no.Size = UDim2.new(0.45, 0, 0, 35)
    no.Position = UDim2.new(0.52, 0, 1, -42)
    no.Text = "Cancelar"
    no.BackgroundColor3 = green
    no.TextColor3 = Color3.new(1,1,1)
    Instance.new("UICorner", no)

    yes.MouseButton1Click:Connect(function()
        gui:Destroy()
    end)
    no.MouseButton1Click:Connect(function()
        confirm:Destroy()
    end)
end)

makeButton("STOP ALL", 370, function()
    for name in pairs(states) do
        states[name] = false
    end
end)
