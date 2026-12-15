-- МЕЙ МАЙ ПВП 17.1 | PHONE / PC QUICK SPAWN + ANIMATED UI
-- Lean edition: no sunsets, no shaders, no trigger bot.
-- Keep: FOV / Quick Spawn / SPAWN LOCK / chosen-player X-Ray Highlight
-- Third-person distance 14-190 / local Korblox right leg / Hide Rotate.
-- Roblox Luau LocalScript; local appearance only, never grants avatar ownership.

-- No Image Asset ID needed. Photo embedded inside this script.
-- On supported clients it uses the photo directly; otherwise a pixel-art
-- version of the same uploaded picture is rendered with Roblox UI elements.

local EMBEDDED_LEOPARD_PNG = [[
iVBORw0KGgoAAAANSUhEUgAAAIAAAACACAMAAAD04JH5AAABgFBMVEXQycPGv7zFurC6ubzCs6e6s66xsrmqsr+6raGyrKm0p5uv
pqCqq7Kjq7irpaKhpbCqoZmpnZKgn6Wfm5qimI6dl5Ock4qcj4SVmaSTlJyXkIqOkJiVjYiVi4CPjI6IjJaSh36Ohn+JhoqKhH6L
gXmHgHuHfHOBhpJ/gYl/f4KCfHd7fIOAeXWBeG97eHlyeId+dm59c2t7c212dHZ3cmt5b2h0b2p2bGRza2RwcXhpcH9wa2Zna3dv
aGVwaF9laHBtZmBsY1xmZGdnYltnX1hjXltjXFZiWVJeY3JZYXBZXWxeXFpVXGtdWFZeV09XWF9RWGdbVU9bUktXUk1QU15UUExU
TUdPTEtPSURORT9IT15ESldFR1A/RlVHQ0I9Q1JGQDlCPz9COzU6QFE8QEw8Ozs4P1A3P0w3PEs0PkoyPEkzO0kwO0c0OkoxOkcz
OUgvOUU7NTEzNT42MSwzLScvNkMsNEArLzUuKCMnJSQlIBwgHRocFxMVEA0PCgcIAwHOwLggAAAuKklEQVR42nW7B0MaXRctjBoI
KEG6UqUrCEgbiggOXSWAgAxgQUCxRg0lEbDkr991Bs2T9/vuPcYSC3udXdZe+8wMZzK4vLx5+v38sSaTyfPzz9tLrOvbX79//366
PDs6/L6/t729tbW1sb6+tram0WhWVSqVRoOv1ze2dvYPj88vLs6Ojw/393Z2yO9tbW3v7H0/Prm6/fF49/j4RF7uEv/5gf/gv/c3
11fXD/ePv2CWc3l+fnXzMPhAMHkmAH4/3tzc3N79JN/8/euGvPThwcdrr7MYCAhAAID1GYCri/MTFsD2/wB4ePg5eLo8Ojg5vfx1
c317e/cDAH78eHh4uLv78eMnCwBgbp4Gf11A1u+fT0+PP3/Ovvf719MlXvyYuOEvhpkn1lgA2zB1dsECONjfIQi2sXb2vx+dXNwO
BqelfCZpd9tLg8HlNaw+Pv58fHp4+IH1Ey7g3N7c3j79grP/RTDA+vut379/PVydn+H1vx/s7c1cvLGx/rkA4ODo+OyM/QUWIzG/
s7d/eHh8OejUGg3aqDY7rG5/6egSUXi8+4kosAAegYDz8/GOhfIXwQCBGAx6g+fZt36T9euJRXB8dMhC+HAzYGwgBwDg8PjkhAAg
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
]]

local LEOPARD_PALETTE = {
    "CDC7C4", "C5BCB5", "C2B6AC", "B3B5BB", "BEB1A4", "B5AEAA", "AAAFBA", "B6AA9E",
    "AFA9A6", "AFA49A", "A5A8B2", "A1A4AD", "A1A0A4", "A79D95", "A4998E", "9C999B",
    "9E9389", "989494", "988E84", "9195A0", "909198", "908D8E", "918880", "878890",
    "8D857F", "8B8279", "868487", "858082", "887E74", "847D76", "847970", "7D7F89",
    "7A7C84", "7E7977", "747986", "7D756F", "76767B", "7C736A", "79716A", "767271",
    "776E67", "756D66", "736D68", "6E7078", "686E7E", "6D6B6D", "6F6964", "666872",
    "6D655E", "6C635B", "676362", "696059", "66615C", "655E57", "5F6470", "625F5E",
    "5A606F", "625C5A", "615A54", "575B67", "5E5852", "5A5656", "59524B", "535866",
    "4F5665", "515156", "554D47", "504D4E", "514A46", "4F4841", "464C57", "434753",
    "4B4541", "49433C", "44444A", "3D4454", "3A4151", "423E3A", "3A3F4D", "373E4E",
    "353C4C", "333B49", "333A48", "303A46", "3C3733", "37332D", "313847", "31343F",
    "2C3642", "2C3441", "2A323C", "312D27", "282A2D", "27221D", "1C1814", "0C0705",
}

local LEOPARD_PIXELS = [[
4E525A5C5C5C56535A56463B2C221714131422464C402C222C3F514E323B4E535250535A
5353595A5A48434D5A5A524B463F2F2C2C222C3F47403836363F432E2E232D5853565353
59565A5A3D352E294441403638382F363F3F36383F3B383B383923264955323F58585851
5956594A3E4D452323352F38171F221F1F2C2C2C462420362E3A183A555D343658585958
53565A32485D543519251C2A15272B1A1A0B1A242F27160D070E123E5D5B394159525856
4F535A2D315B5D541902020D1227271A24322424412B211E0500093D5D5B3C4759515252
4C534E2D26495B310702193432324D14175C2D24573D3B43370D1D495D5B394E56505152
5053402B26495B3102193023110A0C24173232240C17110A27391808375B5458504F5151
534E3B40444D55120E3328160C27001A32243D24002B3200052D2705052D2D50564F4F50
4C40383B32330E011E1D2911112A051D394137270F1B3D1A2D1B2115000C1F4E56504C4F
40382C2C2112001628545D4D340D0D2534433730391D2E4D5B5B3927110C375352504C4C
3B38383841160D28425D445E5F3C01163544454229265E5F5F5F5E341B154D5356524E4C
3B38382C413010164548425D5E5F09012A3E2A260D545F5D5E5D5D271103175256594F4C
382C22221B1610053E5D5E5E5E5F2A000E151510185E5F5E5E5F5D1A170F0A475959524C
362C2C2C1A0D121219555F5F5F5E3C0009081118215E5F5F5F5E392D411A034059565650
40383B360510293A1D1D3030182E490D11111B2E3E54303439161B574A2D062F59515656
3B362F22021C2E3E30342816052E542A21273742545B21111D2D43323D430F2F58515151
2C221F13021E3E291D484229293E44423E3D484D55553C303243371420370C1F5652504F
2C221F13021E553E2A30422628162548484848555B423E3C3E432D27392D0A0B47505251
1717130B02194923232E1E302E090E5454494D5D5B253A4448484327324A140B384F4F51
060606060210330D181919291E0801455F545D5F4809233A423C343732412D1740525051
0A0606060510161818100D0909020110455E5E4D160E161C1E28353C423D2414404C5051
0B0A06060309122516090204040101091D5D541E1D1612161C1E333C4232140C3B4B4B4C
0B06060306070E1C120D0409090D1023345D5435332E231D232E3335272013173F464646
0A0A0A030B0E0E101C19121012233E48455B5545493E2E2A2A2628211517131F40464646
060606060A090E07101616121628332A2A3E3C31333A3C353A34231B1424172C464B474B
0B06030614070404040712261D2525181826282826263A3E3E35231B1A14223F4B4B4B4C
13130B1321190E0E09071930333A31232A2E2E261D1B343E3E45341A110B2C4B4C4B4B4C
1314130C18250D0D1C161225334245423E3C3C3426213249545B48270F0A40564F4C4747
172222173E2604041E45311C26292E33313335302E39444D483421150F1336564F4C4747
2C3B2F1A12070201042545291C3E35231D25292326303E3A39444332200C06364B4B474B
3F46362E331E0E0102020E1C16293E353028282526303A425B5E4D240F0603174C4F4C4E
4B4B3B231E1E16040404091E281916101828252525314554423319111524130B40504F4F
51533B0D07070707070912495D3C10080810231D0E122E3C291D1B2E575D1A0B46504C4C
535A240933444D2504040D3E490C000F08010C01080A0F29313021435E571B0B1F4B4F4E
5A592D1045493A250D070712050008413D0F08031A1700113C4D3232321A0C030B465650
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
local selectedToy = nil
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
    b.BackgroundColor3 = Color3.fromRGB(48, 57, 78)
    b.BorderSizePixel = 0
    b.TextColor3 = Color3.fromRGB(236, 243, 255)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 14
    b.TextTruncate = Enum.TextTruncate.AtEnd
    b.Text = text
    b.AutoButtonColor = true
    b.Parent = parent
    corner(b, 12)
    local outline = Instance.new("UIStroke")
    outline.Color = Color3.fromRGB(91, 109, 141)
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

-- MAIN ICON: embedded snow-leopard photo (no asset ID required)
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
        local path = "snow_leopard_menu_embedded.png"
        writefile(path, decodeBase64(EMBEDDED_LEOPARD_PNG))
        return makeAsset(path)
    end)
    if ok and type(asset) == "string" and asset ~= "" then
        return asset
    end
    return nil
end

local icon = Instance.new("Frame")
icon.Name = "MainIcon"
icon.Size = UDim2.fromOffset(60, 60)
icon.AnchorPoint = Vector2.new(0.5, 0.5)
icon.Position = UDim2.new(1, -42, 0.4, 0)
icon.BackgroundColor3 = Color3.fromRGB(31, 31, 43)
icon.BorderSizePixel = 0
icon.Parent = gui
corner(icon, 30)

local function drawPixelFallback()
    -- Portable fallback: draw a recognizable 36x36 version of the user's
    -- exact photo using GUI pixels. Works without uploads or image APIs.
    local colors = {}
    for i, hex in ipairs(LEOPARD_PALETTE) do
        colors[i] = Color3.fromRGB(
            tonumber(hex:sub(1, 2), 16),
            tonumber(hex:sub(3, 4), 16),
            tonumber(hex:sub(5, 6), 16)
        )
    end
    local y = 0
    for row in LEOPARD_PIXELS:gmatch("[^\r\n]+") do
        y = y + 1
        for x = 1, 36 do
            local dx, dy = x - 18.5, y - 18.5
            if dx * dx + dy * dy <= 17.4 * 17.4 then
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
    photoLabel.Name = "SnowLeopardPhoto"
    photoLabel.Size = UDim2.fromScale(1, 1)
    photoLabel.BackgroundTransparency = 1
    photoLabel.Image = photoAsset
    photoLabel.ScaleType = Enum.ScaleType.Crop
    photoLabel.ZIndex = 2
    photoLabel.Parent = icon
    corner(photoLabel, 30)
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
stroke.Color = Color3.fromRGB(170, 210, 255)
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
corner(iconTouch, 30)

-- Menu
local menu = Instance.new("Frame")
menu.Size = UDim2.fromOffset(414, 490)
menu.BackgroundColor3 = Color3.fromRGB(20, 26, 43)
menu.BorderSizePixel = 0
menu.Visible = false
menu.Parent = gui
corner(menu, 18)
local menuStroke = Instance.new("UIStroke")
menuStroke.Color = Color3.fromRGB(108, 147, 195)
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
    local width = math.min(414, math.max(220, viewport.X - 28))
    local height = math.min(490, math.max(200, viewport.Y - 24))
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
title.Text = "МЕЙ МАЙ  ·  ПВП 17.2"
title.TextColor3 = Color3.fromRGB(242, 248, 255)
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
subtitle.TextColor3 = Color3.fromRGB(132, 175, 219)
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
slider.BackgroundColor3 = Color3.fromRGB(70, 70, 85)
slider.Active = true
slider.Parent = mainScroll
corner(slider, 5)

local fill = Instance.new("Frame")
fill.BackgroundColor3 = Color3.fromRGB(255, 166, 122)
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
status.TextColor3 = Color3.fromRGB(190, 190, 205)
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
        and Color3.fromRGB(150, 105, 185)
        or Color3.fromRGB(60, 60, 75)
    status.Text = spawnLocked and "SPAWN position locked" or "SPAWN position unlocked"
end)

-- Large, smooth rounded-square SPAWN (100 x 100)
local spawnIcon = Instance.new("TextButton")
spawnIcon.Name = "QuickSpawnIcon"
spawnIcon.Size = UDim2.fromOffset(100, 100)
spawnIcon.AnchorPoint = Vector2.new(0.5, 0.5)
spawnIcon.Position = UDim2.new(1, -115, 0.68, 0)
spawnIcon.BackgroundColor3 = Color3.fromRGB(55, 120, 92)
spawnIcon.Text = "SPAWN"
spawnIcon.TextColor3 = Color3.new(1, 1, 1)
spawnIcon.Font = Enum.Font.GothamBold
spawnIcon.TextSize = 16
spawnIcon.Active = true
spawnIcon.Visible = false
spawnIcon.Parent = gui
corner(spawnIcon, 22)

local spawnStroke = Instance.new("UIStroke")
spawnStroke.Color = Color3.fromRGB(125, 235, 165)
spawnStroke.Thickness = 2
spawnStroke.Parent = spawnIcon

local function updateSpawnVisibility()
    -- PC uses its configured keyboard shortcut, not an on-screen SPAWN button.
    spawnIcon.Visible = quickEnabled and deviceMode == "PHONE"
end

-- Toy chooser
local picker = Instance.new("Frame")
picker.Size = UDim2.fromScale(1, 1)
picker.BackgroundColor3 = Color3.fromRGB(25, 32, 52)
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
scroll.BackgroundColor3 = Color3.fromRGB(37, 37, 50)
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
        toyBtn.BackgroundColor3 = Color3.fromRGB(52, 52, 68)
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
        and Color3.fromRGB(55, 120, 92)
        or Color3.fromRGB(60, 60, 75)
    changeBtn.Visible = quickEnabled
    updateSpawnVisibility()
    relayoutControls()
    if quickEnabled then
        if not selectedToy then openPicker() end
    else
        picker.Visible = false
        status.Text = "Quick Spawn disabled"
    end
end)
connect(changeBtn.Activated, openPicker)
connect(refreshBtn.Activated, refreshInventory)
connect(backBtn.Activated, function() picker.Visible = false end)

-- CHOSEN-PLAYER X-RAY HIGHLIGHT (local, through walls where streamed)
local highlightBtn = newButton(mainScroll, "X-RAY HIGHLIGHT: OFF", 280, 35)
local choosePlayerBtn = newButton(mainScroll, "CHOOSE PLAYER", 323, 34)
choosePlayerBtn.Visible = false

playerPicker = Instance.new("Frame")
playerPicker.Name = "PlayerPicker"
playerPicker.Size = UDim2.fromScale(1, 1)
playerPicker.BackgroundColor3 = Color3.fromRGB(25, 32, 52)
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
playerScroll.BackgroundColor3 = Color3.fromRGB(37, 37, 50)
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
        entry.BackgroundColor3 = Color3.fromRGB(52, 52, 68)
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
        and Color3.fromRGB(170, 50, 50)
        or Color3.fromRGB(60, 60, 75)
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
        and Color3.fromRGB(64, 105, 170)
        or Color3.fromRGB(60, 60, 75)

    if hideRotateEnabled then
        hideRotateButtons()
        status.Text = "Rotate button hidden"
    else
        showRotateButtons()
        status.Text = "Rotate button restored"
    end
end)

connect(playerGui.DescendantAdded, function(object)
    if not hideRotateEnabled then return end
    task.defer(function()
        if hideRotateEnabled and object.Parent then
            if isRotateControl(object) then hideRotateObject(object) end
            local parent = object.Parent
            if parent and isRotateControl(parent) then
                hideRotateObject(parent)
            end
        end
    end)
end)

-- Some game controls are reused, or receive their name/text later.
-- A short check catches them without running a search every frame.
connect(RunService.Heartbeat, function(deltaTime)
    if not hideRotateEnabled then return end
    rotateScanTime = rotateScanTime + deltaTime
    if rotateScanTime >= 0.25 then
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
relayoutControls = function()
    local y = 135
    for _, button in ipairs(pvpControls) do
        button.Size = UDim2.new(1, -28, 0, 40)
        if button.Visible then
            button.Position = UDim2.fromOffset(14, y)
            y = y + 49
        end
    end
    status.Position = UDim2.fromOffset(13, y + 3)
    mainScroll.CanvasSize = UDim2.fromOffset(0, y + 80)
end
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
        and Color3.fromRGB(63, 127, 182)
        or Color3.fromRGB(60, 60, 75)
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
        and Color3.fromRGB(102, 79, 185)
        or Color3.fromRGB(60, 60, 75)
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

-- Spawn via the game's existing server endpoint (subject to game permissions)
local function spawnSelectedToy()
    if not quickEnabled then return end
    local toyName = selectedToy or _G.SelectedToy
    if typeof(toyName) ~= "string" or toyName == "" then
        status.Text = "Choose a toy first"
        return
    end
    local now = os.clock()
    if now - lastSpawn < 0.5 then return end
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
intro.BackgroundColor3 = Color3.fromRGB(5, 9, 18)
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
introPanel.BackgroundColor3 = Color3.fromRGB(20, 31, 52)
introPanel.BorderSizePixel = 0
introPanel.ZIndex = 51
introPanel.Parent = intro
corner(introPanel, 24)
local introStroke = Instance.new("UIStroke")
introStroke.Color = Color3.fromRGB(94, 159, 220)
introStroke.Transparency = 0.17
introStroke.Thickness = 2
introStroke.Parent = introPanel
local introGradient = Instance.new("UIGradient")
introGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(27, 44, 75)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(14, 20, 36)),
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
    UDim2.fromScale(0.84, 0.075), Enum.Font.GothamBold, 13, Color3.fromRGB(113, 207, 240))
local introTitle = introText("Heading", "НА ЧЁМ ИГРАЕМ?", UDim2.fromScale(0.08, 0.14),
    UDim2.fromScale(0.84, 0.105), Enum.Font.GothamBold, 30, Color3.fromRGB(247, 252, 255))
local introSub = introText("Subheading", "Выбери устройство — Quick Spawn настроится под него",
    UDim2.fromScale(0.08, 0.255), UDim2.fromScale(0.84, 0.075),
    Enum.Font.Gotham, 14, Color3.fromRGB(181, 198, 219))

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
    stroke.Color = Color3.fromRGB(168, 222, 255)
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
    detailLabel.TextColor3 = Color3.fromRGB(226, 238, 249)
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
    "Зелёная кнопка SPAWN будет на экране", 0.08, Color3.fromRGB(34, 111, 106))
local pcCard, pcGlyph, pcName, pcDetail = deviceCard("PcCard", "⌨", "КОМПЬЮТЕР",
    "Назначишь клавишу для быстрого SPAWN", 0.52, Color3.fromRGB(73, 78, 157))
local introFoot = introText("Foot", "Любой режим можно изменить позже в меню ПВП",
    UDim2.fromScale(0.07, 0.88), UDim2.fromScale(0.86, 0.08),
    Enum.Font.Gotham, 12, Color3.fromRGB(167, 188, 214))

local keyCard = Instance.new("TextButton")
keyCard.Name = "AssignKey"
keyCard.Size = UDim2.fromScale(0.78, 0.22)
keyCard.Position = UDim2.fromScale(0.11, 0.39)
keyCard.BackgroundColor3 = Color3.fromRGB(51, 82, 132)
keyCard.TextColor3 = Color3.fromRGB(246, 251, 255)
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
proceedBtn.BackgroundColor3 = Color3.fromRGB(48, 149, 115)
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
introBackBtn.BackgroundColor3 = Color3.fromRGB(42, 52, 72)
introBackBtn.TextColor3 = Color3.fromRGB(201, 216, 234)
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
    quickBtn.BackgroundColor3 = Color3.fromRGB(55, 120, 92)
    changeBtn.Visible = true
    updateSpawnVisibility()
    relayoutControls()
    closeDeviceWelcome()
    if mode == "PC" then
        status.Text = "PC ready: spawn with " .. spawnHotkey.Name .. " (choose toy first)"
    else
        status.Text = "Phone ready: green SPAWN button enabled"
    end
    menu.Visible = true
    updateMenuPosition()
    if not selectedToy then
        openPicker()
    end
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
