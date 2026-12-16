-- МЕЙ МАЙ ПВП 17.1 | PHONE / PC QUICK SPAWN + ANIMATED UI
-- Lean edition: no sunsets, no shaders, no trigger bot.
-- Keep: FOV / Quick Spawn / SPAWN LOCK / chosen-player X-Ray Highlight
-- Third-person distance 14-190 / local Korblox right leg / Hide Rotate.
-- Roblox Luau LocalScript; local appearance only, never grants avatar ownership.

-- No Image Asset ID needed. Photo embedded inside this script.
-- On supported clients it uses the photo directly; otherwise a pixel-art
-- version of the same uploaded picture is rendered with Roblox UI elements.

local EMBEDDED_WAVE_PNG = [[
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
]]

local WAVE_PALETTE = {
    "000000", "111111", "222222", "333333", "444444", "555555", "666666", "777777", "888888", "999999", "AAAAAA", "BBBBBB", "CCCCCC", "DDDDDD", "EEEEEE", "FFFFFF"
}

local WAVE_PIXELS = [[
0000000000050B0E0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0E0B050000000000
000000030B0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0C03000000
0000040E0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0E040000
00030E0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0E0300
000B0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0B00
050F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F05
0A0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0B
0E0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0E
0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F
0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0D0C0C0E0F0F0F0F0F0F0F0F0F0F0F
0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0A0401000001060E0F0F0F0F0F0F0F0F0F
0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0E0400000002060705060F0F0F0F0F0F0F0F0F
0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0E03000001090F0F0F0F0F0F0F0F0F0F0F0F0F0F
0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0E030000030D0F09040202070E0F0F0F0F0F0F0F0F
0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F060000020E0D030000000000020E0F0F0F0F0F0F0F
0F0F0F0F0F0F0F0F08040A0F0F0F0A0000000D0D010000040A0E0E0A0D0F0F0F0F0F0F0F
0F0F0F0F0F0F0F0B0000000B0F0D010000090E020000080F0F0C0D0F0F0F0F0F0F0F0F0F
0F0F0F0F0F0F0F0A0001000105010000060F040000090F08020000040E0F0F0F0F0F0F0F
0F0F0F0F0F0F0F0E02000000000000040F080000060F0600000003030B0F0F0F0F0F0F0F
0F0F0F0F0F0F0F0F0C0200000000060F0B0000030F080000010B0F0F0F0F0F0F0F0F0F0F
0F0F0F0F0F0F0F0F0F0F0A07080D0F0B0100000D0C0000000B0F0F0F0F0F0F0F0F0F0F0F
0F0F0F0F0F0F0F0F0C060D0F0F0D060000000A0F020000070F0F0F0F0F0F0F0F0F0F0F0F
0F0F0F0F0F0F0F0F0F0300020200000000090F040000030F0F0F0F0F0F0F0F0F0F0F0F0F
0F0F0F0F0F0F0F0F0F0E0500000000040C0F050000010C0F0F0F0F0F0F0F0F0F0F0F0F0F
0F0F0F0F0F0F0F0F0F0F0F0D0B0C0E0F0B030000000A0F0F0F0F0F0F0F0F0F0F0F0F0F0F
0F0F0F0F0F0F0F0F0F0F0F0F09070703000000010A0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F
0F0F0F0F0F0F0F0F0F0F0F0F0C0400000102070D0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F
0F0F0F0F0F0F0F0F0F0F0F0F0F0F0E0D0D0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F
0E0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0E
0A0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0A
050F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F05
000B0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0B00
00020E0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0E0200
0000040E0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0E040000
000000030B0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0B03000000
0000000000050A0E0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0F0E0B050000000000
]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RS = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local ContextActionService = game:GetService("ContextActionService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Remove previous instance and render binding
local oldGUI = playerGui:FindFirstChild("MeiMaiPvPGUI")
if oldGUI then oldGUI:Destroy() end
pcall(function()
    RunService:UnbindFromRenderStep("MeiMaiPvPCamera")
    RunService:UnbindFromRenderStep("MeiMaiPvPThirdCamera")
    RunService:UnbindFromRenderStep("MeiMaiPvPRightLegLocal")
end)

local currentFOV = 90
local quickEnabled = false
local deviceMode = nil  -- selected by the opening dialog: "PHONE" / "PC"
local spawnHotkey = Enum.KeyCode.V  -- can be changed through the UI
local captureHotkey = false
local spawnLocked = false -- ON = SPAWN position is fixed; taps still spawn
local highlightEnabled = false
local selectedTarget = nil
local activeHighlight = nil
local activeTargetTag = nil
local activeTargetText = nil
local highlightedCharacter = nil
local targetRespawnConnection = nil
local selectedToy = "Pallet"
local lastSpawn = 0
local connections = {}
local originalFOV = workspace.CurrentCamera
    and workspace.CurrentCamera.FieldOfView or 70

local function connect(signal, callback)
    local connection = signal:Connect(callback)
    table.insert(connections, connection)
    return connection
end

local function corner(object, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = object
end

local function newButton(parent, text, y, height)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -24, 0, height)
    b.Position = UDim2.fromOffset(12, y)
    b.BackgroundColor3 = Color3.fromRGB(57, 57, 57)
    b.BorderSizePixel = 0
    b.TextColor3 = Color3.fromRGB(242, 242, 242)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 14
    b.TextTruncate = Enum.TextTruncate.AtEnd
    b.Text = text
    b.AutoButtonColor = true
    b.Parent = parent
    corner(b, 12)
    local outline = Instance.new("UIStroke")
    outline.Color = Color3.fromRGB(107, 107, 107)
    outline.Transparency = 0.60
    outline.Thickness = 1
    outline.Parent = b
    return b
end

-- Natural game lighting is deliberately untouched.
-- All user-added sunset and post-processing overrides were removed.

-- Screen GUI
local gui = Instance.new("ScreenGui")
gui.Name = "MeiMaiPvPGUI"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 100
gui.Parent = playerGui

-- Drag a button to reposition it; tap to activate it.
local function makeDraggable(object, onTap, moveTarget, canMove)
    moveTarget = moveTarget or object
    local activeInput, startTouch, startCenter
    local moved = false

    connect(object.InputBegan, function(input)
        if activeInput then return end
        local kind = input.UserInputType
        if kind ~= Enum.UserInputType.Touch
            and kind ~= Enum.UserInputType.MouseButton1 then
            return
        end
        activeInput = input
        startTouch = Vector2.new(input.Position.X, input.Position.Y)
        startCenter = moveTarget.AbsolutePosition + moveTarget.AbsoluteSize / 2
        moved = false
    end)

    connect(UIS.InputChanged, function(input)
        if not activeInput then return end
        local matches = input == activeInput or (
            activeInput.UserInputType == Enum.UserInputType.MouseButton1
            and input.UserInputType == Enum.UserInputType.MouseMovement
        )
        if not matches then return end
        local delta = Vector2.new(input.Position.X, input.Position.Y) - startTouch
        if delta.Magnitude > 9 then moved = true end
        if not moved then return end
        -- A locked button still accepts taps, but never changes position.
        if canMove and not canMove() then return end
        local camera = workspace.CurrentCamera
        if not camera then return end
        local viewport = camera.ViewportSize
        local half = moveTarget.AbsoluteSize / 2
        local center = startCenter + delta
        moveTarget.Position = UDim2.fromOffset(
            math.clamp(center.X, half.X + 4, math.max(half.X + 4, viewport.X - half.X - 4)),
            math.clamp(center.Y, half.Y + 4, math.max(half.Y + 4, viewport.Y - half.Y - 4))
        )
    end)

    connect(UIS.InputEnded, function(input)
        if not activeInput then return end
        if activeInput.UserInputType == Enum.UserInputType.Touch then
            if input ~= activeInput then return end
        elseif input.UserInputType ~= Enum.UserInputType.MouseButton1 then
            return
        end
        activeInput = nil
        if not moved and onTap then onTap() end
        moved = false
    end)
end

-- MAIN ICON: embedded monochrome wave icon (no asset ID required)
local function decodeBase64(data)
    local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
    local result, accumulator, bits = {}, 0, 0
    for i = 1, #data do
        local char = data:sub(i, i)
        if char == "=" then break end
        local digit = alphabet:find(char, 1, true)
        if digit then
            accumulator = accumulator * 64 + digit - 1
            bits = bits + 6
            if bits >= 8 then
                bits = bits - 8
                result[#result + 1] = string.char(math.floor(accumulator / 2^bits) % 256)
                accumulator = accumulator % 2^bits
            end
        end
    end
    return table.concat(result)
end

local function tryEmbeddedPhoto()
    -- Some clients offer a local-image loader. Standard Roblox does not.
    local makeAsset = getcustomasset or getsynasset
    if type(writefile) ~= "function" or type(makeAsset) ~= "function" then
        return nil
    end
    local ok, asset = pcall(function()
        local path = "monochrome_wave_menu.png"
        writefile(path, decodeBase64(EMBEDDED_WAVE_PNG))
        return makeAsset(path)
    end)
    if ok and type(asset) == "string" and asset ~= "" then
        return asset
    end
    return nil
end

local icon = Instance.new("Frame")
icon.Name = "MainIcon"
icon.Size = UDim2.fromOffset(44, 44)
icon.AnchorPoint = Vector2.new(0.5, 0.5)
icon.Position = UDim2.new(1, -42, 0.4, 0)
icon.BackgroundColor3 = Color3.fromRGB(32, 32, 32)
icon.BorderSizePixel = 0
icon.Parent = gui
corner(icon, 10)

local function drawPixelFallback()
    -- Portable fallback: draw a recognizable 36x36 version of the user's
    -- exact photo using GUI pixels. Works without uploads or image APIs.
    local colors = {}
    for i, hex in ipairs(WAVE_PALETTE) do
        colors[i] = Color3.fromRGB(
            tonumber(hex:sub(1, 2), 16),
            tonumber(hex:sub(3, 4), 16),
            tonumber(hex:sub(5, 6), 16)
        )
    end
    local y = 0
    for row in WAVE_PIXELS:gmatch("[^\r\n]+") do
        y = y + 1
        for x = 1, 36 do
            local dx, dy = x - 18.5, y - 18.5
            if math.max(math.abs(dx), math.abs(dy)) <= 17.5 and (math.max(math.abs(dx)-9.5, 0)^2 + math.max(math.abs(dy)-9.5, 0)^2 <= 8^2) then
                local idx = tonumber(row:sub(x * 2 - 1, x * 2), 16)
                if idx then
                    local pixel = Instance.new("Frame")
                    pixel.Name = "P"
                    pixel.BorderSizePixel = 0
                    pixel.Active = false
                    pixel.ZIndex = 2
                    pixel.BackgroundColor3 = colors[idx + 1]
                    pixel.Size = UDim2.new(1 / 36, 1, 1 / 36, 1)
                    pixel.Position = UDim2.fromScale((x - 1) / 36, (y - 1) / 36)
                    pixel.Parent = icon
                end
            end
        end
    end
end

local photoAsset = tryEmbeddedPhoto()
if photoAsset then
    local photoLabel = Instance.new("ImageLabel")
    photoLabel.Name = "MonochromeWaveIcon"
    photoLabel.Size = UDim2.fromScale(1, 1)
    photoLabel.BackgroundTransparency = 1
    photoLabel.Image = photoAsset
    photoLabel.ScaleType = Enum.ScaleType.Crop
    photoLabel.ZIndex = 2
    photoLabel.Parent = icon
    corner(photoLabel, 14)
    -- Some clients return a local asset URI but cannot display it.
    -- If the photo has not loaded, show the built-in pixel version instead.
    task.delay(4, function()
        if icon.Parent and photoLabel.Parent and not photoLabel.IsLoaded then
            photoLabel:Destroy()
            drawPixelFallback()
        end
    end)
else
    drawPixelFallback()
end

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(205, 205, 205)
stroke.Thickness = 2
stroke.Parent = icon

-- Transparent touch target above the picture, so it can be tapped or dragged.
local iconTouch = Instance.new("TextButton")
iconTouch.Name = "TouchTarget"
iconTouch.Size = UDim2.fromScale(1, 1)
iconTouch.BackgroundTransparency = 1
iconTouch.Text = ""
iconTouch.Active = true
iconTouch.ZIndex = 3
iconTouch.Parent = icon
corner(iconTouch, 14)

-- Menu
local menu = Instance.new("Frame")
menu.Size = UDim2.fromOffset(720, 520)
menu.BackgroundColor3 = Color3.fromRGB(26, 26, 26)
menu.BorderSizePixel = 0
menu.Visible = false
menu.Parent = gui
corner(menu, 18)
local menuStroke = Instance.new("UIStroke")
menuStroke.Color = Color3.fromRGB(142, 142, 142)
menuStroke.Thickness = 1.6
menuStroke.Transparency = 0.25
menuStroke.Parent = menu
local menuScale = Instance.new("UIScale")
menuScale.Scale = 1
menuScale.Parent = menu

-- Scrollable settings so extra controls fit phone landscape screens.
local mainScroll = Instance.new("ScrollingFrame")
mainScroll.Name = "MainOptions"
mainScroll.Size = UDim2.new(1, -4, 1, 0)
mainScroll.BackgroundTransparency = 1
mainScroll.BorderSizePixel = 0
mainScroll.CanvasSize = UDim2.fromOffset(0, 622)
mainScroll.ScrollBarThickness = 3
mainScroll.ScrollingDirection = Enum.ScrollingDirection.Y
mainScroll.Parent = menu

local function updateMenuPosition()
    local camera = workspace.CurrentCamera
    if not camera then return end
    local viewport = camera.ViewportSize
    local center = icon.AbsolutePosition + icon.AbsoluteSize / 2
    -- Limit menu dimensions to the visible screen (mobile landscape supported).
    local width = math.min(720, math.max(220, viewport.X - 28))
    local height = math.min(520, math.max(200, viewport.Y - 24))
    if menu.Size.X.Offset ~= width or menu.Size.Y.Offset ~= height then
        menu.Size = UDim2.fromOffset(width, height)
    end
    local x = center.X - width - 28
    if x < 8 then x = center.X + 28 end
    x = math.clamp(x, 8, math.max(8, viewport.X - width - 8))
    local y = math.clamp(center.Y - height / 2, 8,
        math.max(8, viewport.Y - height - 8))
    menu.Position = UDim2.fromOffset(x, y)
end

makeDraggable(iconTouch, function()
    if menu.Visible then
        menu.Visible = false
    else
        menuScale.Scale = 0.91
        menu.Visible = true
        updateMenuPosition()
        TweenService:Create(menuScale, TweenInfo.new(0.23, Enum.EasingStyle.Back,
            Enum.EasingDirection.Out), {Scale = 1}):Play()
    end
end, icon)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -30, 0, 40)
title.Position = UDim2.fromOffset(15, 8)
title.BackgroundTransparency = 1
title.Text = "MEI MAI  /  PVP 18.0"
title.TextColor3 = Color3.fromRGB(247, 247, 247)
title.Font = Enum.Font.GothamBold
title.TextSize = 20
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = mainScroll

local subtitle = Instance.new("TextLabel")
subtitle.Size = UDim2.new(1, -30, 0, 20)
subtitle.Position = UDim2.fromOffset(15, 43)
subtitle.BackgroundTransparency = 1
subtitle.Text = "KORBLOX  •  X-RAY  •  QUICK SPAWN"
subtitle.TextXAlignment = Enum.TextXAlignment.Left
subtitle.TextColor3 = Color3.fromRGB(169, 169, 169)
subtitle.TextSize = 11
subtitle.Font = Enum.Font.GothamMedium
subtitle.Parent = mainScroll

local fovLabel = Instance.new("TextLabel")
fovLabel.Size = UDim2.new(1, 0, 0, 25)
fovLabel.Position = UDim2.fromOffset(0, 72)
fovLabel.BackgroundTransparency = 1
fovLabel.TextColor3 = Color3.new(1, 1, 1)
fovLabel.Font = Enum.Font.Gotham
fovLabel.TextSize = 15
fovLabel.Parent = mainScroll

local slider = Instance.new("Frame")
slider.Size = UDim2.new(1, -32, 0, 8)
slider.Position = UDim2.fromOffset(16, 106)
slider.BackgroundColor3 = Color3.fromRGB(71, 71, 71)
slider.Active = true
slider.Parent = mainScroll
corner(slider, 5)

local fill = Instance.new("Frame")
fill.BackgroundColor3 = Color3.fromRGB(182, 182, 182)
fill.Size = UDim2.fromScale(0, 1)
fill.Parent = slider
corner(fill, 5)

local knob = Instance.new("TextButton")
knob.Size = UDim2.fromOffset(20, 20)
knob.AnchorPoint = Vector2.new(0.5, 0.5)
knob.Position = UDim2.fromScale(0, 0.5)
knob.BackgroundColor3 = Color3.new(1, 1, 1)
knob.Text = ""
knob.Parent = slider
corner(knob, 10)

local function setFOV(value)
    currentFOV = math.clamp(math.round(value), 90, 120)
    local percent = (currentFOV - 90) / 30
    fill.Size = UDim2.fromScale(percent, 1)
    knob.Position = UDim2.fromScale(percent, 0.5)
    fovLabel.Text = "FOV: " .. currentFOV
end

local sliderInput
local function updateSlider(x)
    local percent = math.clamp((x - slider.AbsolutePosition.X)
        / math.max(1, slider.AbsoluteSize.X), 0, 1)
    setFOV(90 + percent * 30)
end

local function beginSlider(input)
    if sliderInput then return end
    if input.UserInputType ~= Enum.UserInputType.Touch
        and input.UserInputType ~= Enum.UserInputType.MouseButton1 then
        return
    end
    sliderInput = input
    updateSlider(input.Position.X)
end

connect(slider.InputBegan, beginSlider)
connect(knob.InputBegan, beginSlider)
connect(UIS.InputChanged, function(input)
    if not sliderInput then return end
    if input == sliderInput or (
        sliderInput.UserInputType == Enum.UserInputType.MouseButton1
        and input.UserInputType == Enum.UserInputType.MouseMovement
    ) then updateSlider(input.Position.X) end
end)
connect(UIS.InputEnded, function(input)
    if not sliderInput then return end
    if input == sliderInput or (
        sliderInput.UserInputType == Enum.UserInputType.MouseButton1
        and input.UserInputType == Enum.UserInputType.MouseButton1
    ) then sliderInput = nil end
end)

-- Quick Spawn controls
local relayoutControls = function() end
local quickBtn = newButton(mainScroll, "QUICK SPAWN: OFF", 151, 35)
local changeBtn = newButton(mainScroll, "CHOOSE TOY", 194, 34)
changeBtn.Visible = false

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -20, 0, 44)
status.Position = UDim2.fromOffset(10, 548)
status.BackgroundTransparency = 1
status.TextColor3 = Color3.fromRGB(191, 191, 191)
status.Font = Enum.Font.Gotham
status.TextSize = 11
status.Text = "Ready"
status.TextWrapped = true
status.TextTruncate = Enum.TextTruncate.AtEnd
status.Parent = mainScroll

-- SPAWN LOCK: lock only the screen position of the SPAWN button.
-- Tapping the button to spawn a toy keeps working while locked.
local lockBtn = newButton(mainScroll, "SPAWN LOCK: OFF", 237, 35)
connect(lockBtn.Activated, function()
    spawnLocked = not spawnLocked
    lockBtn.Text = spawnLocked and "SPAWN LOCK: ON" or "SPAWN LOCK: OFF"
    lockBtn.BackgroundColor3 = spawnLocked
        and Color3.fromRGB(120, 120, 120)
        or Color3.fromRGB(61, 61, 61)
    status.Text = spawnLocked and "SPAWN position locked" or "SPAWN position unlocked"
end)

-- Large, smooth rounded-square SPAWN (100 x 100)
local spawnIcon = Instance.new("TextButton")
spawnIcon.Name = "QuickSpawnIcon"
spawnIcon.Size = UDim2.fromOffset(100, 100)
spawnIcon.AnchorPoint = Vector2.new(0.5, 0.5)
spawnIcon.Position = UDim2.new(1, -115, 0.68, 0)
spawnIcon.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
spawnIcon.Text = ""
spawnIcon.TextColor3 = Color3.new(1, 1, 1)
spawnIcon.Font = Enum.Font.GothamBold
spawnIcon.TextSize = 16
spawnIcon.Active = true
spawnIcon.Visible = false
spawnIcon.Parent = gui
corner(spawnIcon, 22)

local spawnStroke = Instance.new("UIStroke")
spawnStroke.Color = Color3.fromRGB(207, 207, 207)
spawnStroke.Thickness = 2
spawnStroke.Parent = spawnIcon

local function updateSpawnVisibility()
    -- PC uses its configured keyboard shortcut, not an on-screen SPAWN button.
    spawnIcon.Visible = quickEnabled and deviceMode == "PHONE"
end

-- Toy chooser
local picker = Instance.new("Frame")
picker.Size = UDim2.fromScale(1, 1)
picker.BackgroundColor3 = Color3.fromRGB(32, 32, 32)
picker.Visible = false
picker.ZIndex = 10
picker.Parent = menu
corner(picker, 13)

local pickTitle = Instance.new("TextLabel")
pickTitle.Size = UDim2.new(1, -24, 0, 32)
pickTitle.Position = UDim2.fromOffset(12, 8)
pickTitle.BackgroundTransparency = 1
pickTitle.Text = "SELECT YOUR TOY"
pickTitle.Font = Enum.Font.GothamBold
pickTitle.TextSize = 15
pickTitle.TextColor3 = Color3.new(1, 1, 1)
pickTitle.ZIndex = 11
pickTitle.Parent = picker

local scroll = Instance.new("ScrollingFrame")
scroll.Size = UDim2.new(1, -24, 1, -115)
scroll.Position = UDim2.fromOffset(12, 44)
scroll.BackgroundColor3 = Color3.fromRGB(38, 38, 38)
scroll.BorderSizePixel = 0
scroll.ScrollBarThickness = 4
scroll.CanvasSize = UDim2.fromOffset(0, 0)
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
scroll.ZIndex = 11
scroll.Parent = picker
corner(scroll, 8)

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 5)
layout.SortOrder = Enum.SortOrder.Name
layout.Parent = scroll

local padding = Instance.new("UIPadding")
padding.PaddingTop = UDim.new(0, 5)
padding.PaddingBottom = UDim.new(0, 5)
padding.PaddingLeft = UDim.new(0, 5)
padding.PaddingRight = UDim.new(0, 5)
padding.Parent = scroll

local refreshBtn = newButton(picker, "REFRESH", 0, 42)
refreshBtn.Size = UDim2.new(0.47, -12, 0, 42)
refreshBtn.Position = UDim2.new(0, 12, 1, -55)
refreshBtn.ZIndex = 11

local backBtn = newButton(picker, "BACK", 0, 42)
backBtn.Size = UDim2.new(0.47, -12, 0, 42)
backBtn.Position = UDim2.new(0.53, 0, 1, -55)
backBtn.ZIndex = 11

local function getToyContents()
    local gameMenu = playerGui:FindFirstChild("MenuGui")
    if not gameMenu then return nil end
    local root = gameMenu:FindFirstChild("Menu")
    local tabs = root and root:FindFirstChild("TabContents")
    local toys = tabs and tabs:FindFirstChild("Toys")
    return toys and toys:FindFirstChild("Contents")
end

local function refreshInventory()
    for _, child in ipairs(scroll:GetChildren()) do
        if child:IsA("TextButton") then child:Destroy() end
    end
    local contents = getToyContents()
    if not contents then
        pickTitle.Text = "OPEN YOUR TOYS FIRST"
        status.Text = "Inventory not loaded"
        return
    end
    pickTitle.Text = "SELECT YOUR TOY"
    local toyNames = {}
    for _, child in ipairs(contents:GetChildren()) do
        if child:IsA("GuiObject") and child.Name ~= "Template" then
            table.insert(toyNames, child.Name)
        end
    end
    table.sort(toyNames)
    if #toyNames == 0 then
        pickTitle.Text = "NO TOYS FOUND"
        status.Text = "Open Your Toys and refresh"
        return
    end
    for _, toyName in ipairs(toyNames) do
        local toyBtn = Instance.new("TextButton")
        toyBtn.Name = toyName
        toyBtn.Size = UDim2.new(1, -4, 0, 34)
        toyBtn.BackgroundColor3 = Color3.fromRGB(53, 53, 53)
        toyBtn.TextColor3 = Color3.new(1, 1, 1)
        toyBtn.Font = Enum.Font.Gotham
        toyBtn.TextSize = 12
        toyBtn.Text = toyName
        toyBtn.ZIndex = 12
        toyBtn.Parent = scroll
        corner(toyBtn, 7)
        connect(toyBtn.Activated, function()
            selectedToy = toyName
            _G.SelectedToy = toyName
            picker.Visible = false
            changeBtn.Text = "TOY: " .. toyName
            status.Text = "Selected: " .. toyName
            updateSpawnVisibility()
        end)
    end
end

local playerPicker -- assigned after the toy picker controls
local function openPicker()
    if playerPicker then playerPicker.Visible = false end
    picker.Visible = true
    refreshInventory()
end

connect(quickBtn.Activated, function()
    quickEnabled = not quickEnabled
    quickBtn.Text = quickEnabled and "QUICK SPAWN: ON" or "QUICK SPAWN: OFF"
    quickBtn.BackgroundColor3 = quickEnabled
        and Color3.fromRGB(104, 104, 104)
        or Color3.fromRGB(61, 61, 61)
    changeBtn.Visible = false
    updateSpawnVisibility()
    relayoutControls()
    if quickEnabled then
        status.Text = "Quick Spawn: Pallet"
    else
        picker.Visible = false
        status.Text = "Quick Spawn disabled"
    end
end)
-- Fixed Pallet selection
connect(refreshBtn.Activated, refreshInventory)
connect(backBtn.Activated, function() picker.Visible = false end)

-- CHOSEN-PLAYER X-RAY HIGHLIGHT (local, through walls where streamed)
local highlightBtn = newButton(mainScroll, "X-RAY HIGHLIGHT: OFF", 280, 35)
local choosePlayerBtn = newButton(mainScroll, "CHOOSE PLAYER", 323, 34)
choosePlayerBtn.Visible = false

playerPicker = Instance.new("Frame")
playerPicker.Name = "PlayerPicker"
playerPicker.Size = UDim2.fromScale(1, 1)
playerPicker.BackgroundColor3 = Color3.fromRGB(32, 32, 32)
playerPicker.BorderSizePixel = 0
playerPicker.ZIndex = 10
playerPicker.Visible = false
playerPicker.Parent = menu
corner(playerPicker, 13)

local playerTitle = Instance.new("TextLabel")
playerTitle.Size = UDim2.new(1, -24, 0, 32)
playerTitle.Position = UDim2.fromOffset(12, 8)
playerTitle.BackgroundTransparency = 1
playerTitle.TextColor3 = Color3.new(1, 1, 1)
playerTitle.Font = Enum.Font.GothamBold
playerTitle.TextSize = 15
playerTitle.Text = "SELECT PLAYER"
playerTitle.ZIndex = 11
playerTitle.Parent = playerPicker

local playerScroll = Instance.new("ScrollingFrame")
playerScroll.Size = UDim2.new(1, -24, 1, -115)
playerScroll.Position = UDim2.fromOffset(12, 44)
playerScroll.BackgroundColor3 = Color3.fromRGB(38, 38, 38)
playerScroll.BorderSizePixel = 0
playerScroll.ScrollBarThickness = 4
playerScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
playerScroll.CanvasSize = UDim2.fromOffset(0, 0)
playerScroll.ZIndex = 11
playerScroll.Parent = playerPicker
corner(playerScroll, 8)

local playerLayout = Instance.new("UIListLayout")
playerLayout.Padding = UDim.new(0, 5)
playerLayout.SortOrder = Enum.SortOrder.Name
playerLayout.Parent = playerScroll

local playerPadding = Instance.new("UIPadding")
playerPadding.PaddingTop = UDim.new(0, 5)
playerPadding.PaddingBottom = UDim.new(0, 5)
playerPadding.PaddingLeft = UDim.new(0, 5)
playerPadding.PaddingRight = UDim.new(0, 5)
playerPadding.Parent = playerScroll

local playerRefreshBtn = newButton(playerPicker, "REFRESH", 0, 42)
playerRefreshBtn.Size = UDim2.new(0.47, -12, 0, 42)
playerRefreshBtn.Position = UDim2.new(0, 12, 1, -55)
playerRefreshBtn.ZIndex = 11

local playerBackBtn = newButton(playerPicker, "BACK", 0, 42)
playerBackBtn.Size = UDim2.new(0.47, -12, 0, 42)
playerBackBtn.Position = UDim2.new(0.53, 0, 1, -55)
playerBackBtn.ZIndex = 11

local function removeHighlight()
    if activeHighlight then
        activeHighlight:Destroy()
        activeHighlight = nil
    end
    if activeTargetTag then
        activeTargetTag:Destroy()
        activeTargetTag = nil
    end
    activeTargetText = nil
    highlightedCharacter = nil
end

local function updateHighlight()
    removeHighlight()
    if not highlightEnabled or not selectedTarget or not selectedTarget.Parent then return end
    local character = selectedTarget.Character
    if not character or not character.Parent then return end

    local h = Instance.new("Highlight")
    h.Name = "MeiMaiPVP_XRay_Target"
    h.Adornee = character
    h.Enabled = true
    h.FillColor = Color3.fromRGB(255, 25, 32)
    h.FillTransparency = 0.35
    h.OutlineColor = Color3.fromRGB(255, 65, 65)
    h.OutlineTransparency = 0
    -- X-RAY: renders through walls for character geometry that is loaded.
    h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    h.Parent = workspace
    activeHighlight = h
    highlightedCharacter = character

    -- A compact distant marker supplements the outline when the avatar
    -- becomes very small on screen. Visible through walls, client-side only.
    local anchor = character:FindFirstChild("Head")
        or character:FindFirstChild("HumanoidRootPart")
    if anchor and anchor:IsA("BasePart") then
        local tag = Instance.new("BillboardGui")
        tag.Name = "MeiMaiPVP_FarTarget"
        tag.Adornee = anchor
        tag.Size = UDim2.fromOffset(185, 29)
        tag.StudsOffsetWorldSpace = Vector3.new(0, 3.2, 0)
        tag.AlwaysOnTop = true
        tag.MaxDistance = 5000
        tag.ResetOnSpawn = false
        tag.Parent = gui

        local textLabel = Instance.new("TextLabel")
        textLabel.Size = UDim2.fromScale(1, 1)
        textLabel.BackgroundTransparency = 1
        textLabel.TextColor3 = Color3.fromRGB(255, 62, 62)
        textLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        textLabel.TextStrokeTransparency = 0.1
        textLabel.Font = Enum.Font.GothamBold
        textLabel.TextSize = 13
        textLabel.TextTruncate = Enum.TextTruncate.AtEnd
        textLabel.Text = "TARGET: " .. selectedTarget.Name
        textLabel.Parent = tag

        activeTargetTag = tag
        activeTargetText = textLabel
    end
end

-- Restore highlight after target respawns or a local visual gets removed.
-- Check twice per second, not every rendered frame.
local highlightWatchClock = 0
connect(RunService.Heartbeat, function(dt)
    if not highlightEnabled or not selectedTarget or not gui.Parent then return end
    highlightWatchClock = highlightWatchClock + dt
    if highlightWatchClock < 0.50 then return end
    highlightWatchClock = 0

    local character = selectedTarget.Character
    if not character or not character.Parent then
        if activeHighlight then removeHighlight() end
        return
    end
    if highlightedCharacter ~= character
        or not activeHighlight or not activeHighlight.Parent
        or activeHighlight.Adornee ~= character
        or not activeTargetTag or not activeTargetTag.Parent then
        updateHighlight()
    end
    if activeTargetText then
        local myChar = player.Character
        local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
        local theirRoot = character:FindFirstChild("HumanoidRootPart")
        if myRoot and theirRoot then
            local dist = math.floor((myRoot.Position - theirRoot.Position).Magnitude + 0.5)
            activeTargetText.Text = selectedTarget.Name .. "  |  " .. dist .. " studs"
        end
    end
end)

local function selectTarget(target)
    if targetRespawnConnection then
        targetRespawnConnection:Disconnect()
        targetRespawnConnection = nil
    end
    selectedTarget = target
    targetRespawnConnection = target.CharacterAdded:Connect(function()
        task.defer(function()
            if gui.Parent and selectedTarget == target then
                updateHighlight()
            end
        end)
    end)

    choosePlayerBtn.Text = "TARGET: " .. target.Name
    status.Text = "X-RAY target: " .. target.Name
    playerPicker.Visible = false
    updateHighlight()
end

local function refreshPlayers()
    for _, child in ipairs(playerScroll:GetChildren()) do
        if child:IsA("TextButton") then
            child:Destroy()
        end
    end

    local others = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= player then
            table.insert(others, p)
        end
    end
    table.sort(others, function(a, b)
        return a.Name:lower() < b.Name:lower()
    end)

    playerTitle.Text = #others > 0 and "SELECT PLAYER" or "NO OTHER PLAYERS"
    for i, p in ipairs(others) do
        local entry = Instance.new("TextButton")
        entry.Name = string.format("Player_%03d", i)
        entry.Size = UDim2.new(1, -4, 0, 36)
        entry.BackgroundColor3 = Color3.fromRGB(53, 53, 53)
        entry.TextColor3 = Color3.new(1, 1, 1)
        entry.Font = Enum.Font.Gotham
        entry.TextSize = 12
        entry.TextTruncate = Enum.TextTruncate.AtEnd
        entry.Text = p.DisplayName == p.Name
            and p.Name
            or (p.DisplayName .. " (@" .. p.Name .. ")")
        entry.ZIndex = 12
        entry.Parent = playerScroll
        corner(entry, 7)
        connect(entry.Activated, function()
            if p.Parent == Players then
                selectTarget(p)
            else
                refreshPlayers()
            end
        end)
    end
end

local function openPlayerPicker()
    picker.Visible = false
    playerPicker.Visible = true
    refreshPlayers()
end

connect(highlightBtn.Activated, function()
    highlightEnabled = not highlightEnabled
    highlightBtn.Text = highlightEnabled
        and "X-RAY HIGHLIGHT: ON" or "X-RAY HIGHLIGHT: OFF"
    highlightBtn.BackgroundColor3 = highlightEnabled
        and Color3.fromRGB(76, 76, 76)
        or Color3.fromRGB(61, 61, 61)
    choosePlayerBtn.Visible = highlightEnabled
    relayoutControls()

    if highlightEnabled then
        if selectedTarget then
            updateHighlight()
        else
            openPlayerPicker()
        end
    else
        removeHighlight()
        playerPicker.Visible = false
    end
end)
connect(choosePlayerBtn.Activated, openPlayerPicker)
connect(playerRefreshBtn.Activated, refreshPlayers)
connect(playerBackBtn.Activated, function()
    playerPicker.Visible = false
end)
connect(Players.PlayerAdded, function()
    if playerPicker.Visible then refreshPlayers() end
end)
connect(Players.PlayerRemoving, function(p)
    if p == selectedTarget then
        removeHighlight()
        if targetRespawnConnection then
            targetRespawnConnection:Disconnect()
            targetRespawnConnection = nil
        end
        selectedTarget = nil
        choosePlayerBtn.Text = "CHOOSE PLAYER"
        status.Text = "Target left the game"
    end
    if playerPicker.Visible then
        task.defer(refreshPlayers)
    end
end)


-- HIDE ROTATE: only the mobile Rotate control is hidden.
-- Grab, throw, near and far buttons are left untouched.
local hideRotateEnabled = false
local rotateControls = {}
local rotateScanTime = 0

local rotateNames = {
    rotate = true,
    rotation = true,
    rotatebutton = true,
    rotatebtn = true,
    rotatetouchbutton = true,
    rotatetouch = true,
    rotationbutton = true,
    rotationtouchbutton = true,
    rotatecontrol = true,
    rotateui = true,
}

local function normalizeRotateName(text)
    return (tostring(text or ""):lower():gsub("[%s_%-]", ""))
end

local function isRotateControl(object)
    if not object:IsA("GuiObject") then return false end
    if object:IsDescendantOf(gui) then return false end

    -- The game can create a Frame or a button named Rotate.
    local name = normalizeRotateName(object.Name)
    if rotateNames[name] and not object:IsA("TextLabel") then
        return true
    end

    if object:IsA("GuiButton") then
        -- Some mobile layouts put ROTATE in the button's text.
        if object:IsA("TextButton") then
            local label = normalizeRotateName(object.Text)
            if label == "rotate" or label == "rotation" then
                return true
            end
        end

        -- Other layouts have a generic ImageButton inside RotateButton.
        local ancestor = object.Parent
        for _ = 1, 3 do
            if ancestor == nil or ancestor == playerGui then break end
            if rotateNames[normalizeRotateName(ancestor.Name)] then
                return true
            end
            ancestor = ancestor.Parent
        end

        -- ContextActionService often adds a TextLabel inside its button.
        for _, child in ipairs(object:GetChildren()) do
            if child:IsA("TextLabel") then
                local label = normalizeRotateName(child.Text)
                if label == "rotate" or label == "rotation" then
                    return true
                end
            end
        end
    end

    return false
end

local function hideRotateObject(object)
    if not hideRotateEnabled or not object.Parent then return end
    if rotateControls[object] then return end

    local record = {previousVisible = object.Visible}
    rotateControls[object] = record

    -- If the game shows the same button after grabbing a new object,
    -- hide it again immediately.
    record.connection = object:GetPropertyChangedSignal("Visible"):Connect(function()
        if hideRotateEnabled and object.Visible then
            record.previousVisible = true
            object.Visible = false
        end
    end)

    object.Visible = false
end

local function hideRotateButtons()
    if not hideRotateEnabled then return end
    -- Skip our own menu and its many image pixels for mobile performance.
    for _, screen in ipairs(playerGui:GetChildren()) do
        if screen ~= gui then
            if isRotateControl(screen) then
                hideRotateObject(screen)
            end
            for _, object in ipairs(screen:GetDescendants()) do
                if isRotateControl(object) then
                    hideRotateObject(object)
                end
            end
        end
    end

    -- Some games use ContextActionService with a generic button name.
    local success, actions = pcall(function()
        return ContextActionService:GetAllBoundActionInfo()
    end)
    if success and actions then
        for actionName in pairs(actions) do
            local action = tostring(actionName):lower()
            if action:find("rotate", 1, true)
                or action:find("rotation", 1, true) then
                local ok, touchButton = pcall(function()
                    return ContextActionService:GetButton(actionName)
                end)
                if ok and touchButton and touchButton:IsA("GuiObject") then
                    hideRotateObject(touchButton)
                end
            end
        end
    end
end

local function showRotateButtons()
    for object, record in pairs(rotateControls) do
        if record.connection then
            record.connection:Disconnect()
        end
        if object.Parent then
            object.Visible = record.previousVisible
        end
        rotateControls[object] = nil
    end
end

local rotateBtn = newButton(mainScroll, "HIDE ROTATE: OFF", 366, 35)
connect(rotateBtn.Activated, function()
    hideRotateEnabled = not hideRotateEnabled
    rotateBtn.Text = hideRotateEnabled
        and "HIDE ROTATE: ON" or "HIDE ROTATE: OFF"
    rotateBtn.BackgroundColor3 = hideRotateEnabled
        and Color3.fromRGB(101, 101, 101)
        or Color3.fromRGB(61, 61, 61)

    if hideRotateEnabled then
        hideRotateButtons()
        status.Text = "Rotate button hidden"
    else
        showRotateButtons()
        status.Text = "Rotate button restored"
    end
end)

-- React immediately to new controls and late name/text changes.
local rotateWatch = setmetatable({}, {__mode = "k"})
local function checkRotate(object)
    if not hideRotateEnabled or not object.Parent then return end
    if isRotateControl(object) then hideRotateObject(object) end
    local parent = object.Parent
    if parent and isRotateControl(parent) then hideRotateObject(parent) end
end
local function watchRotate(object)
    if not object:IsA("GuiObject") or object:IsDescendantOf(gui) then return end
    if rotateWatch[object] then return end
    rotateWatch[object] = true
    connect(object:GetPropertyChangedSignal("Name"), function() checkRotate(object) end)
    if object:IsA("TextButton") or object:IsA("TextLabel") then
        connect(object:GetPropertyChangedSignal("Text"), function() checkRotate(object) end)
    end
    checkRotate(object)
end
connect(playerGui.DescendantAdded, watchRotate)
for _, screen in ipairs(playerGui:GetChildren()) do
    if screen ~= gui then
        for _, object in ipairs(screen:GetDescendants()) do watchRotate(object) end
    end
end
-- Fallback for context action buttons with late binding.
connect(RunService.Heartbeat, function(deltaTime)
    if not hideRotateEnabled then return end
    rotateScanTime = rotateScanTime + deltaTime
    if rotateScanTime >= 0.1 then
        rotateScanTime = 0
        hideRotateButtons()
    end
end)

-- THIRD PERSON + variable camera distance, independent of FOV/SPAWN.
-- KORBLOX LOOK is LOCAL ONLY; official leg asset 139607718 when available.
-- All limb visuals follow the animated right leg without changing its physics.
local thirdPersonBtn = newButton(mainScroll, "3RD PERSON: OFF", 409, 35)
local cameraDistanceBtn = newButton(mainScroll, "CAM DISTANCE: 14", 452, 35)
local korbloxBtn = newButton(mainScroll, "KORBLOX LEG: OFF", 495, 35)
local deviceBtn = newButton(mainScroll, "DEVICE: NOT CHOSEN", 0, 40)
local hotkeyBtn = newButton(mainScroll, "PC SPAWN KEY: V", 0, 40)
hotkeyBtn.Visible = false

-- Larger touch targets and a spacious, scrolling menu. Hidden buttons still
-- reserve their layout slots, so the entire interface stays stable.
local pvpControls = {
    deviceBtn, quickBtn, changeBtn, hotkeyBtn, lockBtn,
    highlightBtn, choosePlayerBtn, rotateBtn, thirdPersonBtn,
    cameraDistanceBtn, korbloxBtn,
}
local nav = Instance.new("Frame")
nav.Size = UDim2.new(0, 76, 1, -20)
nav.Position = UDim2.fromOffset(8, 10)
nav.BackgroundColor3 = Color3.fromRGB(17,17,17)
nav.BorderSizePixel = 0
nav.Parent = menu
corner(nav, 9)
mainScroll.Position = UDim2.fromOffset(92, 0)
mainScroll.Size = UDim2.new(1, -100, 1, 0)
local tab = "ALL"
local groups = { [deviceBtn]="SETUP", [hotkeyBtn]="SETUP", [quickBtn]="SPAWN", [changeBtn]="SPAWN", [lockBtn]="SPAWN", [highlightBtn]="VIEW", [choosePlayerBtn]="VIEW", [rotateBtn]="VIEW", [thirdPersonBtn]="VIEW", [cameraDistanceBtn]="VIEW", [korbloxBtn]="VIEW" }
local tabs = {}
for i, name in ipairs({"ALL", "VIEW", "SPAWN", "SETUP"}) do
    local button = newButton(nav, name, 12+(i-1)*49, 40)
    button.TextSize = 10
    tabs[name] = button
    connect(button.Activated, function()
        tab = name
        mainScroll.CanvasPosition = Vector2.zero
        relayoutControls()
    end)
end
-- Keep feature visibility intact; filtering moves controls outside the clipped viewport.
mainScroll.ClipsDescendants = true
relayoutControls = function()
    local wide = mainScroll.AbsoluteSize.X >= 440
    local columns = wide and 2 or 1
    local count = 0
    local showFov = tab == "ALL" or tab == "VIEW"
    fovLabel.Visible = showFov
    slider.Visible = showFov
    local startY = showFov and 135 or 76
    for name, button in pairs(tabs) do
        button.BackgroundColor3 = name == tab and Color3.fromRGB(90,90,90) or Color3.fromRGB(35,35,35)
    end
    for _, button in ipairs(pvpControls) do
        if button.Visible and (tab == "ALL" or groups[button] == tab) then
            local col = count % columns
            local row = math.floor(count / columns)
            button.Size = UDim2.new(1/columns, -20, 0, 43)
            button.Position = UDim2.new(col/columns, 10, 0, startY + row*53)
            count = count + 1
        else
            button.Position = UDim2.fromOffset(-10000, 0)
        end
    end
    local y = startY + math.ceil(count/columns)*53
    status.Position = UDim2.fromOffset(10, y+5)
    mainScroll.CanvasSize = UDim2.fromOffset(0, y+65)
end
connect(mainScroll:GetPropertyChangedSignal("AbsoluteSize"), relayoutControls)

relayoutControls()
local thirdPersonEnabled = false
-- 14-stud steps: 14, 28, ..., 182. Last step is +8 to end at exactly 190.
local distanceOptions = {14, 28, 42, 56, 70, 84, 98, 112, 126, 140, 154, 168, 182, 190}
local distanceIndex = 1
local thirdPersonDistance = distanceOptions[distanceIndex]
local thirdCameraBinding = "MeiMaiPvPThirdCamera"
local thirdSavedMode, thirdSavedMin, thirdSavedMax
local thirdSavedCamera, thirdSavedType, thirdSavedSubject
local thirdVisuals = setmetatable({}, {__mode = "k"})
local cameraFrames = 0
local korbloxEnabled = false
local korbloxSaved = setmetatable({}, {__mode = "k"})
local korbloxVisuals = setmetatable({}, {__mode = "k"})
local rightLegNames = {
    ["Right Leg"] = true, -- R6
    RightUpperLeg = true, RightLowerLeg = true, RightFoot = true -- R15
}
local function isRightLegPart(part)
    return part:IsA("BasePart") and rightLegNames[part.Name] == true
end

local thirdCameraRay = RaycastParams.new()
thirdCameraRay.FilterType = Enum.RaycastFilterType.Exclude
thirdCameraRay.IgnoreWater = true
thirdCameraRay.RespectCanCollide = true

local function restoreThirdVisuals()
    for part, previous in pairs(thirdVisuals) do
        if part.Parent and not (korbloxEnabled and isRightLegPart(part)) then
            pcall(function() part.LocalTransparencyModifier = previous end)
        end
        thirdVisuals[part] = nil
    end
end

local function enforceThirdCamera()
    if not thirdPersonEnabled or not gui.Parent then return end
    local camera = workspace.CurrentCamera
    if not camera then return end
    pcall(function()
        player.CameraMode = Enum.CameraMode.Classic
        -- Important: set maximum BEFORE minimum to avoid clamping at 0.5 studs.
        player.CameraMinZoomDistance = 0.5
        player.CameraMaxZoomDistance = math.max(200, thirdPersonDistance + 10)
        player.CameraMinZoomDistance = thirdPersonDistance
        camera.CameraType = Enum.CameraType.Custom
        local char = player.Character
        local humanoid = char and char:FindFirstChildOfClass("Humanoid")
        if humanoid and camera.CameraSubject ~= humanoid then
            camera.CameraSubject = humanoid
        end
    end)
end

local function followThirdCamera()
    if not thirdPersonEnabled or not gui.Parent then return end
    local char = player.Character
    local camera = workspace.CurrentCamera
    local rootPart = char and char:FindFirstChild("HumanoidRootPart")
    local humanoid = char and char:FindFirstChildOfClass("Humanoid")
    if not rootPart or not camera or not humanoid or humanoid.Health <= 0 then return end
    -- Preserve the default Roblox camera's touch/mouse rotation.
    local look = camera.CFrame.LookVector
    local head = char:FindFirstChild("Head")
    local center = (head and head.Position or rootPart.Position + Vector3.new(0, 1.7, 0))
        + Vector3.new(0, 0.45, 0)
    local offset = -look * thirdPersonDistance
    thirdCameraRay.FilterDescendantsInstances = {char}
    local wall = workspace:Raycast(center, offset, thirdCameraRay)
    local position = wall
        and (center + offset.Unit * math.max(0.6, wall.Distance - 0.45))
        or (center + offset)
    camera.CFrame = CFrame.new(position, position + look)
    camera.Focus = CFrame.new(center)
    cameraFrames = cameraFrames + 1
    -- Some games always treat their camera as first person, causing client limbs
    -- to disappear even after we have moved the camera behind the character.
    if cameraFrames % 3 == 0 then
        for _, part in ipairs(char:GetDescendants()) do
            if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart"
                and not (korbloxEnabled and isRightLegPart(part)) then
                if thirdVisuals[part] == nil then
                    thirdVisuals[part] = part.LocalTransparencyModifier
                end
                part.LocalTransparencyModifier = 0
            end
        end
    end
end

local function setThirdCamera(enabled)
    if thirdPersonEnabled == enabled then return end
    thirdPersonEnabled = enabled
    thirdPersonBtn.Text = enabled and "3RD PERSON: ON" or "3RD PERSON: OFF"
    thirdPersonBtn.BackgroundColor3 = enabled
        and Color3.fromRGB(117, 117, 117)
        or Color3.fromRGB(61, 61, 61)
    if enabled then
        thirdSavedMode = player.CameraMode
        thirdSavedMin = player.CameraMinZoomDistance
        thirdSavedMax = player.CameraMaxZoomDistance
        thirdSavedCamera = workspace.CurrentCamera
        thirdSavedType = thirdSavedCamera and thirdSavedCamera.CameraType or nil
        thirdSavedSubject = thirdSavedCamera and thirdSavedCamera.CameraSubject or nil
        enforceThirdCamera()
        pcall(function() RunService:UnbindFromRenderStep(thirdCameraBinding) end)
        RunService:BindToRenderStep(
            thirdCameraBinding, Enum.RenderPriority.Camera.Value + 11, followThirdCamera)
        status.Text = "3rd person ON: " .. thirdPersonDistance .. " studs"
    else
        pcall(function() RunService:UnbindFromRenderStep(thirdCameraBinding) end)
        restoreThirdVisuals()
        pcall(function()
            player.CameraMinZoomDistance = 0.5
            player.CameraMaxZoomDistance = math.max(0.5, thirdSavedMax or 12)
            player.CameraMinZoomDistance = thirdSavedMin or 0.5
            player.CameraMode = thirdSavedMode or Enum.CameraMode.Classic
            if thirdSavedCamera and thirdSavedCamera.Parent then
                if thirdSavedType then thirdSavedCamera.CameraType = thirdSavedType end
                if thirdSavedSubject and thirdSavedSubject.Parent then
                    thirdSavedCamera.CameraSubject = thirdSavedSubject
                end
            end
        end)
        status.Text = "3rd person OFF"
    end
end
connect(thirdPersonBtn.Activated, function()
    setThirdCamera(not thirdPersonEnabled)
end)
connect(cameraDistanceBtn.Activated, function()
    distanceIndex = distanceIndex % #distanceOptions + 1
    thirdPersonDistance = distanceOptions[distanceIndex]
    cameraDistanceBtn.Text = "CAM DISTANCE: " .. thirdPersonDistance
    if thirdPersonEnabled then enforceThirdCamera() end
    status.Text = "Camera distance: " .. thirdPersonDistance .. " studs"
end)
connect(RunService.Heartbeat, function()
    if thirdPersonEnabled then enforceThirdCamera() end
end)
connect(player.CharacterAdded, function()
    restoreThirdVisuals()
    -- An old locally-rendered limb must not be left in the world on respawn.
    for char, record in pairs(korbloxVisuals) do
        if record and record.folder then record.folder:Destroy() end
        korbloxVisuals[char] = nil
    end
    -- The next render frame builds the cosmetic on the new right thigh.
end)

-- KORBLOX LEG 16: prefer the official Roblox right-leg geometry.
-- The visual parts follow the real R15 leg's animated joints (upper/lower/foot).
-- The actual limbs/joints/physics are preserved for normal walking, collisions
-- and grabbing. The change is CLIENT-ONLY and does not grant the catalog item.
local rightLegRenderBinding = "MeiMaiPvPRightLegLocal"
local officialKorbloxId = 139607718
local r15LegNames = {"RightUpperLeg", "RightLowerLeg", "RightFoot"}
local nextKorbloxBuild = 0

local function getRightThigh(character)
    local thigh = character:FindFirstChild("RightUpperLeg")
        or character:FindFirstChild("Right Leg")
    if thigh and thigh:IsA("BasePart") then return thigh end
    return nil
end

local function destroyKorbloxVisual(record)
    if record and record.folder then
        record.folder:Destroy()
    end
end

local function placeKorbloxVisual(record)
    if not record or not record.character or not record.character.Parent
        or not record.folder or not record.folder.Parent then return false end
    if record.kind == "official" then
        for _, limb in ipairs(record.parts) do
            local original = record.character:FindFirstChild(limb.name)
            if original and original:IsA("BasePart") and limb.visual.Parent then
                local attachment = original:FindFirstChild(limb.attachmentName)
                limb.visual.CFrame = attachment and limb.sourceAttachment and (original.CFrame * attachment.CFrame * limb.sourceAttachment:Inverse()) or original.CFrame
                limb.visual.LocalTransparencyModifier = 0
            end
        end
    else
        -- R6 or load failure: legacy file mesh fixed
        -- to the thigh, never a loose physical object.
        local thigh = getRightThigh(record.character)
        local display = record.fallback
        if not thigh or not display or not display.Parent then return false end
        display.CFrame = thigh.CFrame * CFrame.new(0, thigh.Size.Y * 0.30, 0)
        display.LocalTransparencyModifier = 0
    end
    return true
end

local function installFallbackKorblox(record)
    local thigh = getRightThigh(record.character)
    if not thigh or not record.folder then return end
    record.kind = "fallback"
    record.parts = {}
    local display = Instance.new("Part")
    display.Name = "Korblox_Style_RightLeg"
    display.Size = Vector3.new(
        math.max(0.35, thigh.Size.X * 0.72),
        math.max(0.5, thigh.Size.Y * 0.78),
        math.max(0.35, thigh.Size.Z * 0.72)
    )
    display.Material = Enum.Material.SmoothPlastic
    display.Color = Color3.fromRGB(49, 39, 114)
    display.Transparency = 0
    display.Anchored = true
    display.CanCollide = false
    display.CanTouch = false
    display.CanQuery = false
    display.CastShadow = false

    local mesh = Instance.new("SpecialMesh")
    mesh.Name = "KorbloxMesh"
    mesh.MeshType = Enum.MeshType.FileMesh
    mesh.MeshId = "rbxassetid://9598310133"
    mesh.TextureId = "rbxassetid://902843398"
    -- Mesh follows the thigh, with a relatively narrow profile like Korblox.
    mesh.Scale = Vector3.new(0.82, 0.84, 0.82)
    mesh.Parent = display

    display.Parent = record.folder
    record.fallback = display
    placeKorbloxVisual(record)
end

local function createKorbloxVisual(character)
    local thigh = getRightThigh(character)
    if not thigh then return end
    local previous = korbloxVisuals[character]
    if previous then destroyKorbloxVisual(previous) end
    nextKorbloxBuild = nextKorbloxBuild + 1
    local build = nextKorbloxBuild

    local folder = Instance.new("Folder")
    folder.Name = "MeiMaiKorbloxLocalLeg"
    folder.Parent = workspace
    local record = {
        character = character,
        folder = folder,
        parts = {},
        kind = "fallback",
        build = build,
    }
    korbloxVisuals[character] = record
    installFallbackKorblox(record)

    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if not humanoid or humanoid.RigType ~= Enum.HumanoidRigType.R15 then
        status.Text = "Korblox attached mesh (R6)"
        return
    end

    -- Generate a temporary R15 rig with the original Korblox Deathspeaker
    -- right-leg asset, then clone only its visual limb parts. We DO NOT
    -- ApplyDescription to the live character: no rig or physics disruption.
    task.spawn(function()
        local desc = Instance.new("HumanoidDescription")
        desc.RightLeg = officialKorbloxId
        local success, rig = pcall(function()
            return Players:CreateHumanoidModelFromDescriptionAsync(desc, Enum.HumanoidRigType.R15)
        end)
        if not success or not rig then
            success, rig = pcall(function()
                return Players:CreateHumanoidModelFromDescription(desc, Enum.HumanoidRigType.R15)
            end)
        end
        desc:Destroy()

        if not success or not rig then
            if korbloxEnabled and korbloxVisuals[character] == record
                and gui.Parent then
                status.Text = "Official mesh unavailable; fallback active"
            end
            return
        end

        if not gui.Parent or not korbloxEnabled or player.Character ~= character
            or korbloxVisuals[character] ~= record or record.build ~= build then
            rig:Destroy()
            return
        end
        local clones = {}
        for _, name in ipairs(r15LegNames) do
            local source = rig:FindFirstChild(name)
            local target = character:FindFirstChild(name)
            if source and source:IsA("BasePart") and target and target:IsA("BasePart") then
                local part = source:Clone()
                part.Name = "Korblox_" .. name
                part.Anchored = true
                part.CanCollide = false
                part.CanTouch = false
                part.CanQuery = false
                part.CastShadow = false
                part.Massless = true
                local attachmentName = ({RightUpperLeg = "RightHipRigAttachment", RightLowerLeg = "RightKneeRigAttachment", RightFoot = "RightAnkleRigAttachment"})[name]
                local sourceAttachment = source:FindFirstChild(attachmentName)
                part.CFrame = target.CFrame
                part.LocalTransparencyModifier = 0
                for _, child in ipairs(part:GetDescendants()) do
                    if child:IsA("JointInstance") or child:IsA("Constraint")
                        or child:IsA("Script") or child:IsA("LocalScript") then
                        child:Destroy()
                    end
                end
                table.insert(clones, {name = name, visual = part, attachmentName = attachmentName, sourceAttachment = sourceAttachment and sourceAttachment.CFrame or nil})
            end
        end
        rig:Destroy()
        if #clones ~= 3 then
            for _, entry in ipairs(clones) do entry.visual:Destroy() end
            if gui.Parent and korbloxVisuals[character] == record then
                status.Text = "Korblox mesh incomplete; fallback active"
            end
            return
        end
        -- Only replace the fallback once the full official visual is ready.
        if record.fallback then
            record.fallback:Destroy()
            record.fallback = nil
        end
        record.parts = clones
        record.kind = "official"
        for _, entry in ipairs(clones) do
            entry.visual.Parent = folder
        end
        placeKorbloxVisual(record)
        if gui.Parent and korbloxVisuals[character] == record then
            status.Text = "Korblox official right-leg shape ON (local R15)"
        end
    end)
end

local function applyKorbloxVisibility()
    if not korbloxEnabled or not gui.Parent then return end
    local character = player.Character
    if not character then return end
    local thigh = getRightThigh(character)
    if not thigh then return end
    local record = korbloxVisuals[character]
    if not record or not record.folder or not record.folder.Parent then
        createKorbloxVisual(character)
        record = korbloxVisuals[character]
    end
    if not record or (record.kind ~= "official" and record.kind ~= "fallback") then return end
    if not placeKorbloxVisual(record) then return end
    -- Keep native parts and animation joints intact; hide them on this device.
    for name in pairs(rightLegNames) do
        local part = character:FindFirstChild(name)
        if part and part:IsA("BasePart") then
            if korbloxSaved[part] == nil then
                korbloxSaved[part] = thirdVisuals[part] or part.LocalTransparencyModifier
            end
            part.LocalTransparencyModifier = 1
        end
    end
end

local function setKorbloxEnabled(enabled)
    if korbloxEnabled == enabled then return end
    korbloxEnabled = enabled
    korbloxBtn.Text = enabled and "KORBLOX LEG: ON" or "KORBLOX LEG: OFF"
    korbloxBtn.BackgroundColor3 = enabled
        and Color3.fromRGB(92, 92, 92)
        or Color3.fromRGB(61, 61, 61)
    if enabled then
        applyKorbloxVisibility()
        status.Text = "Korblox ON; attached mesh / official R15"
    else
        nextKorbloxBuild = nextKorbloxBuild + 1
        for char, record in pairs(korbloxVisuals) do
            destroyKorbloxVisual(record)
            korbloxVisuals[char] = nil
        end
        for part, previous in pairs(korbloxSaved) do
            if part.Parent then
                pcall(function()
                    if thirdPersonEnabled then
                        thirdVisuals[part] = previous
                        part.LocalTransparencyModifier = 0
                    else
                        part.LocalTransparencyModifier = previous
                    end
                end)
            end
            korbloxSaved[part] = nil
        end
        status.Text = "Original right leg restored"
    end
end
connect(korbloxBtn.Activated, function()
    setKorbloxEnabled(not korbloxEnabled)
end)

-- Animate exactly after the Roblox camera + avatar updates.
-- Visuals are anchored/no-collision to prevent falling, and never grab physics.
RunService:BindToRenderStep(
    rightLegRenderBinding, Enum.RenderPriority.Camera.Value + 25,
    applyKorbloxVisibility
)

-- Galaxy texture: load once, watch only the player's toy container.
local galaxyAsset
local galaxyLoaded = false
local paintedParts = setmetatable({}, {__mode = "k"})
local function loadGalaxy()
    if galaxyLoaded then return galaxyAsset end
    galaxyLoaded = true
    local loader = getcustomasset or getsynasset
    if type(loader) == "function" and type(writefile) == "function" then
        local ok, asset = pcall(function()
            writefile("mei_galaxy_pallet.jpg", decodeBase64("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"))
            return loader("mei_galaxy_pallet.jpg")
        end)
        if ok and type(asset) == "string" and asset ~= "" then galaxyAsset = asset end
    end
    return galaxyAsset
end
local function paintPalletPart(part, owned)
    if not quickEnabled or not part:IsA("BasePart") or paintedParts[part] then return end
    if not part:IsDescendantOf(owned) then return end
    local model = part
    while model.Parent and model.Parent ~= owned do model = model.Parent end
    if not model.Name:lower():find("pallet", 1, true) then return end
    paintedParts[part] = true
    local asset = loadGalaxy()
    -- Preserve invisible collision parts and the original mesh geometry.
    if part.Transparency >= 0.95 then return end
    local mesh = part:FindFirstChildOfClass("SpecialMesh")
    part.Material = Enum.Material.SmoothPlastic
    part.Reflectance = 0
    part.Color = Color3.fromRGB(90, 45, 130)
    if not asset then return end
    if part:IsA("MeshPart") or mesh then
        -- Preserve the original mesh and its openings; never add box decals.
        for _, child in ipairs(part:GetChildren()) do
            if child:IsA("SurfaceAppearance") or child:IsA("Texture") or child:IsA("Decal") then
                child:Destroy()
            end
        end
        local ok = pcall(function()
            if part:IsA("MeshPart") then part.TextureID = asset
            else mesh.TextureId = asset end
        end)
        if ok then part.Color = Color3.new(1,1,1) end
    elseif part:IsA("Part") and part.Shape == Enum.PartType.Block then
        -- Only decorate visible narrow individual planks, not broad proxy boxes.
        local dims = {part.Size.X, part.Size.Y, part.Size.Z}
        table.sort(dims)
        if dims[2] > dims[3] * 0.45 then return end
        for _, child in ipairs(part:GetChildren()) do
            if child:IsA("Texture") or child:IsA("Decal") then child:Destroy() end
        end
        part.Color = Color3.new(1,1,1)
        for _, face in ipairs(Enum.NormalId:GetEnumItems()) do
            local decal = Instance.new("Decal")
            decal.Name = "MeiGalaxy"
            decal.Face = face
            decal.Texture = asset
            decal.Parent = part
        end
    end
end
local ownedConnection
local function watchOwnedToys(folder)
    if ownedConnection then ownedConnection:Disconnect() end
    ownedConnection = connect(folder.DescendantAdded, function(obj)
        if quickEnabled and obj:IsA("BasePart") then
            task.defer(function() if obj.Parent then pcall(paintPalletPart, obj, folder) end end)
        end
    end)
end
local ownedFolder = workspace:FindFirstChild(player.Name .. "SpawnedInToys")
if ownedFolder then watchOwnedToys(ownedFolder) end
connect(workspace.ChildAdded, function(folder)
    if folder.Name == player.Name .. "SpawnedInToys" then watchOwnedToys(folder) end
end)
task.defer(loadGalaxy)

-- Spawn via the game's existing server endpoint (subject to game permissions)
local function spawnSelectedToy()
    if not quickEnabled then return end
    local toyName
    local contents = getToyContents()
    if contents then
        for _, item in ipairs(contents:GetChildren()) do
            if item:IsA("GuiObject") and item.Name:lower():find("pallet", 1, true) then
                toyName = item.Name
                break
            end
        end
    end
    if not toyName then
        status.Text = "Pallet not found: open TOYS MENU first"
        warn("Quick Spawn: Pallet not found in inventory")
        return
    end
    if typeof(toyName) ~= "string" or toyName == "" then
        status.Text = "Choose a toy first"
        return
    end
    local now = os.clock()
    if now - lastSpawn < 0.2 then return end
    lastSpawn = now
    local character = player.Character
    local camPart = character and character:FindFirstChild("CamPart")
    if not camPart then
        status.Text = "CamPart not found"
        return
    end
    local folder = RS:FindFirstChild("MenuToys")
    local remote = folder and folder:FindFirstChild("SpawnToyRemoteFunction")
    if not remote or not remote:IsA("RemoteFunction") then
        status.Text = "Spawn service unavailable"
        return
    end
    local spawnCFrame = camPart.CFrame
    local rotation = Vector3.new(0, camPart.Orientation.Y, 0)
    _G.SelectedToy = toyName
    status.Text = "Spawning: " .. toyName
    task.spawn(function()
        local success, result = pcall(function()
            return remote:InvokeServer(toyName, spawnCFrame, rotation)
        end)
        if not gui.Parent then return end
        if not success then
            status.Text = "Error: " .. tostring(result):sub(1, 65)
        elseif result == false then
            status.Text = "Spawn rejected by game"
        else
            status.Text = "Request sent: " .. toyName
        end
    end)
end

-- Drag freely when unlocked; ignore drags when locked, but allow taps.
makeDraggable(spawnIcon, spawnSelectedToy, nil, function()
    return not spawnLocked
end)

-- DEVICE WELCOME: nearly full-screen, animated, responsive on phone and PC.
-- It is a setup dialog only; the toy-spawn mechanism remains identical in both modes.
local intro = Instance.new("Frame")
intro.Name = "DeviceWelcome"
intro.Size = UDim2.fromScale(1, 1)
intro.BackgroundColor3 = Color3.fromRGB(9, 9, 9)
intro.BackgroundTransparency = 1
intro.BorderSizePixel = 0
intro.Active = true
intro.Visible = false
intro.ZIndex = 50
intro.Parent = gui

local introPanel = Instance.new("Frame")
introPanel.Name = "WelcomePanel"
introPanel.AnchorPoint = Vector2.new(0.5, 0.5)
introPanel.Position = UDim2.fromScale(0.5, 0.57)
introPanel.Size = UDim2.fromOffset(710, 480)
introPanel.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
introPanel.BorderSizePixel = 0
introPanel.ZIndex = 51
introPanel.Parent = intro
corner(introPanel, 24)
local introStroke = Instance.new("UIStroke")
introStroke.Color = Color3.fromRGB(150, 150, 150)
introStroke.Transparency = 0.17
introStroke.Thickness = 2
introStroke.Parent = introPanel
local introGradient = Instance.new("UIGradient")
introGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(43, 43, 43)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 20, 20)),
})
introGradient.Rotation = 115
introGradient.Parent = introPanel
local introScale = Instance.new("UIScale")
introScale.Scale = 0.92
introScale.Parent = introPanel

local function introText(name, content, position, size, font, textSize, color)
    local label = Instance.new("TextLabel")
    label.Name = name
    label.Position = position
    label.Size = size
    label.BackgroundTransparency = 1
    label.Text = content
    label.Font = font
    label.TextSize = textSize
    label.TextColor3 = color
    label.TextWrapped = true
    label.ZIndex = 55
    label.Parent = introPanel
    return label
end

local eyebrow = introText("Eyebrow", "MEI MAI  /  PVP 17.0", UDim2.fromScale(0.08, 0.055),
    UDim2.fromScale(0.84, 0.075), Enum.Font.GothamBold, 13, Color3.fromRGB(189, 189, 189))
local introTitle = introText("Heading", "НА ЧЁМ ИГРАЕМ?", UDim2.fromScale(0.08, 0.14),
    UDim2.fromScale(0.84, 0.105), Enum.Font.GothamBold, 30, Color3.fromRGB(251, 251, 251))
local introSub = introText("Subheading", "Выбери устройство — Quick Spawn настроится под него",
    UDim2.fromScale(0.08, 0.255), UDim2.fromScale(0.84, 0.075),
    Enum.Font.Gotham, 14, Color3.fromRGB(196, 196, 196))

local function deviceCard(name, emblem, heading, detail, x, primary)
    local card = Instance.new("TextButton")
    card.Name = name
    card.Size = UDim2.fromScale(0.40, 0.45)
    card.Position = UDim2.fromScale(x, 0.39)
    card.Text = ""
    card.AutoButtonColor = false
    card.BackgroundColor3 = primary
    card.BorderSizePixel = 0
    card.ZIndex = 54
    card.Parent = introPanel
    corner(card, 18)
    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(213, 213, 213)
    stroke.Transparency = 0.48
    stroke.Thickness = 1.5
    stroke.Parent = card
    local glyph = Instance.new("TextLabel")
    glyph.BackgroundTransparency = 1
    glyph.Size = UDim2.fromScale(1, 0.44)
    glyph.Position = UDim2.fromScale(0, 0.035)
    glyph.Text = emblem
    glyph.TextSize = 43
    glyph.Font = Enum.Font.GothamBold
    glyph.TextColor3 = Color3.fromRGB(255, 255, 255)
    glyph.ZIndex = 55
    glyph.Parent = card
    local nameLabel = Instance.new("TextLabel")
    nameLabel.BackgroundTransparency = 1
    nameLabel.Size = UDim2.fromScale(0.93, 0.20)
    nameLabel.Position = UDim2.fromScale(0.035, 0.49)
    nameLabel.Text = heading
    nameLabel.TextSize = 21
    nameLabel.Font = Enum.Font.GothamBold
    nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    nameLabel.ZIndex = 55
    nameLabel.Parent = card
    local detailLabel = Instance.new("TextLabel")
    detailLabel.BackgroundTransparency = 1
    detailLabel.Size = UDim2.fromScale(0.92, 0.27)
    detailLabel.Position = UDim2.fromScale(0.04, 0.70)
    detailLabel.Text = detail
    detailLabel.TextWrapped = true
    detailLabel.TextSize = 12
    detailLabel.Font = Enum.Font.GothamMedium
    detailLabel.TextColor3 = Color3.fromRGB(236, 236, 236)
    detailLabel.ZIndex = 55
    detailLabel.Parent = card
    connect(card.MouseEnter, function()
        TweenService:Create(card, TweenInfo.new(0.16),
            {BackgroundColor3 = primary:Lerp(Color3.new(1, 1, 1), 0.16)}):Play()
    end)
    connect(card.MouseLeave, function()
        TweenService:Create(card, TweenInfo.new(0.16),
            {BackgroundColor3 = primary}):Play()
    end)
    return card, glyph, nameLabel, detailLabel
end

local phoneCard, phoneGlyph, phoneName, phoneDetail = deviceCard("PhoneCard", "📱", "ТЕЛЕФОН",
    "Кнопка SPAWN будет на экране", 0.08, Color3.fromRGB(94, 94, 94))
local pcCard, pcGlyph, pcName, pcDetail = deviceCard("PcCard", "⌨", "КОМПЬЮТЕР",
    "Назначишь клавишу для быстрого SPAWN", 0.52, Color3.fromRGB(83, 83, 83))
local introFoot = introText("Foot", "Любой режим можно изменить позже в меню ПВП",
    UDim2.fromScale(0.07, 0.88), UDim2.fromScale(0.86, 0.08),
    Enum.Font.Gotham, 12, Color3.fromRGB(185, 185, 185))

local keyCard = Instance.new("TextButton")
keyCard.Name = "AssignKey"
keyCard.Size = UDim2.fromScale(0.78, 0.22)
keyCard.Position = UDim2.fromScale(0.11, 0.39)
keyCard.BackgroundColor3 = Color3.fromRGB(79, 79, 79)
keyCard.TextColor3 = Color3.fromRGB(250, 250, 250)
keyCard.TextSize = 21
keyCard.Font = Enum.Font.GothamBold
keyCard.ZIndex = 55
keyCard.Visible = false
keyCard.Parent = introPanel
corner(keyCard, 17)

local proceedBtn = Instance.new("TextButton")
proceedBtn.Name = "Continue"
proceedBtn.Size = UDim2.fromScale(0.55, 0.13)
proceedBtn.Position = UDim2.fromScale(0.225, 0.67)
proceedBtn.BackgroundColor3 = Color3.fromRGB(125, 125, 125)
proceedBtn.TextColor3 = Color3.new(1, 1, 1)
proceedBtn.Font = Enum.Font.GothamBold
proceedBtn.TextSize = 18
proceedBtn.Text = "ГОТОВО  →"
proceedBtn.ZIndex = 55
proceedBtn.Visible = false
proceedBtn.Parent = introPanel
corner(proceedBtn, 14)

local introBackBtn = Instance.new("TextButton")
introBackBtn.Name = "GoBack"
introBackBtn.Size = UDim2.fromScale(0.25, 0.09)
introBackBtn.Position = UDim2.fromScale(0.375, 0.83)
introBackBtn.BackgroundColor3 = Color3.fromRGB(51, 51, 51)
introBackBtn.TextColor3 = Color3.fromRGB(214, 214, 214)
introBackBtn.Font = Enum.Font.Gotham
introBackBtn.TextSize = 14
introBackBtn.Text = "← НАЗАД"
introBackBtn.ZIndex = 55
introBackBtn.Visible = false
introBackBtn.Parent = introPanel
corner(introBackBtn, 10)

local introPage = "CHOICE"
local function resizeIntro()
    local cam = workspace.CurrentCamera
    local viewport = cam and cam.ViewportSize or Vector2.new(800, 600)
    local width = math.min(880, math.max(260, viewport.X - 26))
    local height = math.min(590, math.max(250, viewport.Y - 20))
    introPanel.Size = UDim2.fromOffset(width, height)
    local compact = height < 410 or width < 500
    introTitle.TextSize = compact and 22 or 30
    introSub.TextSize = compact and 11 or 14
    introFoot.TextSize = compact and 10 or 12
    phoneGlyph.TextSize, pcGlyph.TextSize = compact and 32 or 43, compact and 32 or 43
    phoneName.TextSize, pcName.TextSize = compact and 15 or 21, compact and 15 or 21
    phoneDetail.TextSize, pcDetail.TextSize = compact and 10 or 12, compact and 10 or 12
    keyCard.TextSize = compact and 16 or 21
    proceedBtn.TextSize = compact and 15 or 18
end

local function updateHotkeyButton()
    hotkeyBtn.Text = captureHotkey and "PRESS A KEY  (ESC = CANCEL)"
        or ("PC SPAWN KEY: " .. spawnHotkey.Name)
end

local function introShowPage(page)
    introPage = page
    local pickingDevice = page == "CHOICE"
    phoneCard.Visible = pickingDevice
    pcCard.Visible = pickingDevice
    keyCard.Visible = not pickingDevice
    proceedBtn.Visible = not pickingDevice
    introBackBtn.Visible = not pickingDevice
    introTitle.Text = pickingDevice and "НА ЧЁМ ИГРАЕМ?" or "НАСТРОЙКА ПК"
    introSub.Text = pickingDevice
        and "Выбери устройство — Quick Spawn настроится под него"
        or "Нажми клавишу для быстрого спавна игрушки"
    introFoot.Text = pickingDevice
        and "Любой режим можно изменить позже в меню ПВП"
        or "Эта клавиша будет работать, когда Quick Spawn включён"
    if not pickingDevice then
        keyCard.Text = captureHotkey and "⌨  НАЖМИ КЛАВИШУ..."
            or ("⌨  КЛАВИША: " .. spawnHotkey.Name .. "  ·  ИЗМЕНИТЬ")
    end
end

local function showDeviceWelcome()
    captureHotkey = false
    updateHotkeyButton()
    introShowPage("CHOICE")
    resizeIntro()
    intro.Visible = true
    intro.BackgroundTransparency = 1
    introPanel.Position = UDim2.fromScale(0.5, 0.56)
    introScale.Scale = 0.90
    TweenService:Create(intro, TweenInfo.new(0.28), {BackgroundTransparency = 0.20}):Play()
    TweenService:Create(introScale, TweenInfo.new(0.44, Enum.EasingStyle.Back,
        Enum.EasingDirection.Out), {Scale = 1}):Play()
    TweenService:Create(introPanel, TweenInfo.new(0.35, Enum.EasingStyle.Quad,
        Enum.EasingDirection.Out), {Position = UDim2.fromScale(0.5, 0.50)}):Play()
    -- Small staggered animation for the two device choices.
    phoneCard.Position = UDim2.fromScale(0.08, 0.45)
    pcCard.Position = UDim2.fromScale(0.52, 0.45)
    TweenService:Create(phoneCard, TweenInfo.new(0.43, Enum.EasingStyle.Back,
        Enum.EasingDirection.Out), {Position = UDim2.fromScale(0.08, 0.39)}):Play()
    task.delay(0.10, function()
        if intro.Parent and intro.Visible and introPage == "CHOICE" then
            TweenService:Create(pcCard, TweenInfo.new(0.43, Enum.EasingStyle.Back,
                Enum.EasingDirection.Out), {Position = UDim2.fromScale(0.52, 0.39)}):Play()
        end
    end)
end

local function closeDeviceWelcome()
    captureHotkey = false
    updateHotkeyButton()
    TweenService:Create(intro, TweenInfo.new(0.18), {BackgroundTransparency = 1}):Play()
    TweenService:Create(introScale, TweenInfo.new(0.20), {Scale = 0.96}):Play()
    task.delay(0.21, function()
        if intro.Parent and not captureHotkey then intro.Visible = false end
    end)
end

local function finishDevice(mode)
    deviceMode = mode
    deviceBtn.Text = mode == "PC" and "DEVICE: PC  ·  CHANGE" or "DEVICE: PHONE  ·  CHANGE"
    hotkeyBtn.Visible = mode == "PC"
    quickEnabled = true
    quickBtn.Text = "QUICK SPAWN: ON"
    quickBtn.BackgroundColor3 = Color3.fromRGB(104, 104, 104)
    changeBtn.Visible = false
    updateSpawnVisibility()
    relayoutControls()
    closeDeviceWelcome()
    if mode == "PC" then
        status.Text = "PC ready: spawn with " .. spawnHotkey.Name .. " (Pallet)"
    else
        status.Text = "Phone ready: black SPAWN button enabled"
    end
    menu.Visible = true
    updateMenuPosition()
    picker.Visible = false
end

connect(phoneCard.Activated, function()
    finishDevice("PHONE")
end)
connect(pcCard.Activated, function()
    captureHotkey = true
    updateHotkeyButton()
    introShowPage("KEY")
end)
connect(keyCard.Activated, function()
    captureHotkey = true
    updateHotkeyButton()
    introShowPage("KEY")
end)
connect(proceedBtn.Activated, function()
    finishDevice("PC")
end)
connect(introBackBtn.Activated, function()
    captureHotkey = false
    updateHotkeyButton()
    introShowPage("CHOICE")
end)
connect(deviceBtn.Activated, showDeviceWelcome)
connect(hotkeyBtn.Activated, function()
    if deviceMode ~= "PC" then return end
    captureHotkey = true
    updateHotkeyButton()
    status.Text = "Press a keyboard key for Quick Spawn (ESC cancels)"
end)

-- A single hotkey handler: cannot fire while typing in chat, configuring
-- a shortcut, interacting with another UI, or in PHONE mode.
connect(UIS.InputBegan, function(input, gameProcessed)
    if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
    if captureHotkey then
        if input.KeyCode == Enum.KeyCode.Escape then
            captureHotkey = false
            updateHotkeyButton()
            if intro.Visible and introPage == "KEY" then introShowPage("KEY") end
            status.Text = "Key assignment cancelled"
            return
        end
        if input.KeyCode == Enum.KeyCode.Unknown
            or input.KeyCode == Enum.KeyCode.Return
            or input.KeyCode == Enum.KeyCode.Tab
            or input.KeyCode == Enum.KeyCode.Backspace then
            status.Text = "Choose another key"
            return
        end
        if UIS:GetFocusedTextBox() then return end
        spawnHotkey = input.KeyCode
        captureHotkey = false
        updateHotkeyButton()
        if intro.Visible and introPage == "KEY" then introShowPage("KEY") end
        status.Text = "Quick Spawn hotkey: " .. spawnHotkey.Name
        return
    end
    if gameProcessed or UIS:GetFocusedTextBox() or intro.Visible then return end
    if deviceMode ~= "PC" or not quickEnabled or picker.Visible or playerPicker.Visible then return end
    if input.KeyCode == spawnHotkey then
        spawnSelectedToy()
    end
end)

-- Keep welcome and enlarged panel usable if screen orientation changes.
local lastWelcomeX, lastWelcomeY = 0, 0
connect(RunService.Heartbeat, function(dt)
    if not gui.Parent then return end
    if not intro.Visible then return end
    local cam = workspace.CurrentCamera
    if cam then
        local size = cam.ViewportSize
        if size.X ~= lastWelcomeX or size.Y ~= lastWelcomeY then
            lastWelcomeX, lastWelcomeY = size.X, size.Y
            resizeIntro()
        end
    end
end)

-- Show setup only after the rest of the script has finished initializing.
task.defer(function()
    if gui.Parent then showDeviceWelcome() end
end)

RunService:BindToRenderStep(
    "MeiMaiPvPCamera", Enum.RenderPriority.Camera.Value + 1,
    function()
        local camera = workspace.CurrentCamera
        if camera then camera.FieldOfView = currentFOV end
        if menu.Visible then updateMenuPosition() end
    end
)

gui.Destroying:Connect(function()
    -- Restore local camera and body visibility without touching the server.
    pcall(function() RunService:UnbindFromRenderStep(rightLegRenderBinding) end)
    setKorbloxEnabled(false)
    setThirdCamera(false)
    RunService:UnbindFromRenderStep("MeiMaiPvPCamera")
    for _, connection in ipairs(connections) do
        connection:Disconnect()
    end
    if targetRespawnConnection then
        targetRespawnConnection:Disconnect()
        targetRespawnConnection = nil
    end
    removeHighlight()
    hideRotateEnabled = false
    showRotateButtons()
    if workspace.CurrentCamera then
        workspace.CurrentCamera.FieldOfView = originalFOV
    end
end)

setFOV(90)
