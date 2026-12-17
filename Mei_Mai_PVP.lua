-- MEI MAI / PVP 19.1   •   PHONE + PC
-- STYLE: independent local sky & pallet skins. Matte black, white neon and 50/50 are board-only.
-- The sky starts unchanged. Own pallet boards start with the original galaxy image.
-- Original quick spawn, controls, icon and camera settings are retained.
-- Artwork is embedded at the end of this file.

local EMBEDDED_WAVE_PNG = [[
iVBORw0KGgoAAAANSUhEUgAAAHgAAAB4CAAAAAAcD2kOAAAK60lEQVR4nMWbe5TVVRXHv+dxLwzvh0iI8pJSBhAVkwCF5NkCba2gFi41E5a4tJZmma18QqWmLlPLDI3SzMrAKFaaiIwoiKKALh4xJCKjgKKB8hgec8/r2x/3/n4zzMx9zePO/mdm7tzf7/M7e5+zz9777J9APRHKAcnzvnJe+Smd29X/Z5GSqv5k2/q17xwHtGd9Tr2/lQcunDHlDAUA9b9crAgACO+9vOTVAOVzfVMKJOesJ0lrnQ/NFu+sDSQ3XlsGyOxcBVyxhfTGNZ9ZK844snKOgMqmGIlzXyFti1IzbEu+9mXI+oZNqxn4capVsBm0+Umj6lbotIjBtg42hBCs55KuteqOBq/8yUtHG92oLlpI6BPrvvFxNLszJBlOXXGmSbQiFgBcYufknRmyyHBPWj3E6lbmAi7x7ugDMgAZawtRtrgUXGh7xtL2QsRg5R+9yJSAC2g77rdeRWDl5sxudfvG5NlXOwVAAJKnbenEHA6tRYU8PvxDESABwYe7+FJxIdjpQQpAQPmJFS6bG20N8fpry5UXkHxtbInBay9AkDpMHutLyYVyo6cGLQO+j1BKLgD8EEFgcKVma7roRoQcvk1iZsKVmAuvvgkppjWIu1pdJC4WYtDmjqHUZMpj58jzO/qSj1j4DmPl6GYHsU0Q4nw5vPQmBgTOlAPaBjxQntQ24J6CbWBiAEK2DRdsqYCHJAEBIQq0XIuA6UXtfVyWTKWeiObvTB4asLt37asO3Xqf2k8BrgB0s8FeSuypWP72rhQAoGzAqOlTuiB/ZNFMcIBCxe+XHQYghQAZAPSfc0O3/OTmJWLk8gkAlIqUK6RWwKDFzJd1NgfsLatmAVLFFpVKa62T7YHbaHNXFJoBdoFP9oSMdSrrrBCJeXnG3HQbe22u/x20i1EBGDz0S307mAM7N1amsGpcbjs3dbyWn4xHnE9LCQyZ99ZxZmT7b4ZdRZPr+qaCLauGIs63FDD2HzUkrTHGGOtJszf3DZqoaq+rJu2M1CykH/jzywErJEhCACIk8gQYTQMHtXfcjogrA+be2yMEiYBogtND5E7HmgQO4tj4dyKu8p0euxxW0ycAfLD7f8eTvfoNUAh5EtAm2Ndbfj3eXRQGbaDxwZI1y64b3gEAkBx23SoyZwmpKWDDm+N5pXHWHqaC8zz44BAAkEopCQATVudcyU0AGy6uM96R+2iCIRcOBKTOeE4htYSYxxz10OLBjju7Shlxz/yUNhi+OxnQJ9pUSdyQY8y5wd42KDF668ZG9TmJ3u/TBstnu9dihdJKCqG0bofF2e2cC+wtSfoT0YY/ixQtVPI1Gm/5C8SlwroOG3qU99mUnWM5UeJwZarfwBN2da/Xj2FI+wbtFl5tdNA/+qViyNjWo/3I0Wf16WT37Vy/dne3jzpkTcyyj5c1t/cF2k96vY6+vK0ZFpVgNebSeMMbY5etgMH3vBf5a1Y//0LIOruygr0/chEgJKCeriUb/iDSqsK5NdYb3hEtLaHwhYerSW+MtdYaSzLrsLKDLa9FUgBCC7k2Ihu+EHGF6lhJa/h4NF4JzNpDGhdCSFvW2xwuJBvY8T2VcbwKwzKT2/DDk0Ws6CdpHF+JviWRWEAaH5yxgQy2iRGI4YI6XuJmGuNsiofOjQas8R0aGz7qnbG4Qs8KWhesIxmOVJPMHfxkB99SG+wr3EWSrBpda+Dyo85ZPzHzgUTvTUwF78hN911S3rfviFmPfUzmIGcHz6+THUiMf2Ldq7f3jA0sO26mNZyXeTiJXptpgiUrpsRrr9f8mhzk7OBn6h7XyBN+CI1FtJarZHpiCdlhLU0w3HsZAK2kFFJp4ML9PqvPzD65dpfVzb+UEiKOsBKYT+PcgYGZOrvGEqaC4aoBdYJOiCQmFw8Olpdmy+gSuJrGG16W+YLGL5gKhouTtVGY1Frr9vhXVmedHRy2JFSj7i6Bb9F5wycyXIWZNN5wkRCxx44uvDVrqJndV3v90/kJ2+Bjodysv0AE/Z/RxwMByDDo7S7wiZVT4pspj7PGDunw6bZD9wzLWgnPNuLgrZ+OBgcGUuA6eu/c0eHpySeUXE3ruL1H5FqEwIUvuoy/znr7HNui90enQp3wwEJDP0DnveGs2MDzabw7NiJeasDdgcEaYxru5gWBg6O5Foh8IoRSwNlraH1I8c7YwGO89YZz401aJJfQ5T8qzBmBuMB/DkNmikoApz1YQxNCio9mOEJ22RGc5TO1wYF6jqkCjp7zhD6GNU9P7Zq+Z7eJCz5nsMEbPh5F7hpP0brwYQ8Z7x0LmcqPzZfCMEADH297/yB7nD6kD2CVcAnce4tKByHaXfWkVUFPejlzYqjd9b8u8Agr52ORwdhogtIZH5xl9WzEG2b5EecN748ULTHS5NkOC1G15fw7SGesNcYY67w3jnxpaBxkyk5b6SzXRZ5GqA6VufOHwsCGs/DVV0m6OPnkhktRG4NgKY131UNqo7CHcifFBYMflsD0Z/dHut79p2kyzgKFxiM03vCK2k36glCgonNPrqB2lDME9DqnvH/H8FlV5ZZqxP0cQvq7brPaJn91YyZvFDK5obzwo7NcT2U5GwlV51axM4EUuI8mGC4T0Wca9xas6HwOxH/aBwpCaa211nU2K43kH2iD4dtdRBxUj3EFKzqfA3FcVdbIrqwkTl9DEwy39o6jElW2tdAZnR8cDCt61N8olASu2U8TUtzUJ46PNB4tQtH501TL7ZMBoZUUQgihtAIwYSVpveHKnnW4M2mK6Q7Kmx9bctGYuiPuPmtFGssFybiTReGLB7LHV41J/uJLEBLrlr++fX8Nk137nzNufB+EAKE+v+mPkJmrJTuvGV7cIXQhVR8vJZA6cDS079YZgCOUxKJbd2Z2CkBCPj+12HaOgvRijfMkSXv8eMqRfGlSbS4OKcSioiZWYaqOVFP7654XnnojXTQFAGjX7q8zim5fKfD7lI+1G3pSma458MHm1W8dhpBRJ5xQ7pRnxhXfNlPgBV5W3S8SZcIcAwDFEHls5dyEJ/o3pV2nMIt4xyvT2lZ1PKfQQJf7QzEOK5ZC61zeh1sEZG1yIaRSQOLK7fXLQgVKwZOLkKvvfgnp0xYgBAC9Z14zAk3siiqieusSeOvvFduPpf9q13/UtIm94PJUh1sCjCAksGvHRwes6nbagH4JNB0LFHeMG0Kdrr4CDxGzcMXhzsUd5Ib0k4qCj00b5x7R+zoX1/fSIv1XFAdkVdt0RVTJLW0D3ibfbJvmhDfk2mpV8iFTHXtd7tpQ+naugE1VEv8uvZGJF4PAgHcTbdJIpj5YJnK2t7e8ePnyNimBh1rGKRQuAg9ACsiwYlKJ2yPfHIsgIXBn819MKE5uCwISXq19WpfQyk4vWak8BCDRfevJoVR2DuLQiD3ppt8gPvteC3TeFAqW390tQ3qX83rJA43UaVtFXOKRv2mPTIIgZHhueila2WGTFVNFYASGQNnqkSVoKneJrRccSi+h9JyiOHbJxqTLeVELiE1UTjso0ks3M5mD3DuuIuFadTnTJd8YtytOqRGRqy9emJCtOGgvEn+e8plquHwkMPdzutZ7Cef4TVlCRaEweCmZ6wi0GViuODt7HK6A6WvIYFri7a5aqvFk5bdzpsRSAjNWBJKupV4tcyS5fk5Z/Racxl6mO3vG1OFlQAu9TOe2VyxZjQYv0zXUumIAho0eVd6/e/tmglMH9/x3/dqNtrHXB/8PBpWfgmqSHsAAAAAASUVORK5CYII=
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
if oldGUI then
    local shutdown=oldGUI:FindFirstChild("MeiMaiShutdown")
    if shutdown and shutdown:IsA("BindableFunction") then pcall(function() shutdown:Invoke() end) end
    oldGUI:Destroy()
end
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
    b.BackgroundColor3 = Color3.fromRGB(42, 42, 42)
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
    outline.Name = "FrameLine"
    outline.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    outline.Color = Color3.fromRGB(107, 107, 107)
    outline.Transparency = 0.60
    outline.Thickness = 1
    outline.Parent = b
    return b
end

-- Screen GUI
local gui = Instance.new("ScreenGui")
gui.Name = "MeiMaiPvPGUI"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 100
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = playerGui

-- Only this ScreenGui receives the glow. New list rows and status labels
-- inherit it once on insertion. No duplicate labels or per-frame updates.
do
    local shadowSupport
    local function glow(label)
        if not (label:IsA("TextLabel") or label:IsA("TextButton") or label:IsA("TextBox")) then return end
        if label:IsA("TextButton") and label.Text=="" then return end
        if label:FindFirstChild("MeiTextLight") then return end
        local color = label.TextColor3
        local halo
        if shadowSupport ~= false then
            local ok = pcall(function()
                halo = Instance.new("UIShadow")
                halo.Name = "MeiTextLight"
                halo.Mode = Enum.ApplyShadowMode.Text
                halo.Color = color
                halo.Offset = UDim2.fromOffset(0,0)
                halo.BlurRadius = UDim.new(0, label.TextSize >= 18 and 7 or 4)
                halo.Transparency = label.TextSize >= 18 and 0.39 or 0.52
                halo.Parent = label
            end)
            shadowSupport = ok
            if ok then return end
            if halo then halo:Destroy() end
        end
        local soft = Instance.new("UIStroke")
        soft.Name = "MeiTextLight"
        soft.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
        soft.Color = color
        soft.Thickness = label.TextSize >= 18 and 2.45 or 1.65
        soft.Transparency = label.TextSize >= 18 and .82 or .87
        soft.Parent = label
    end
    connect(gui.DescendantAdded, glow)
end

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
    local cleaned=data:gsub("%s","")
    local ok,raw=pcall(function()
        local encoded=buffer.fromstring(cleaned)
        return buffer.tostring(game:GetService("EncodingService"):Base64Decode(encoded))
    end)
    if ok and raw then return raw end
    local alphabet="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
    local map={}
    for i=1,64 do map[alphabet:byte(i)]=i-1 end
    local result={}
    for i=1,#cleaned,4 do
        local a,b,c,d=string.byte(cleaned,i,i+3)
        local x=map[a]*262144+map[b]*4096+(map[c] or 0)*64+(map[d] or 0)
        local bytes=string.char(math.floor(x/65536),math.floor(x/256)%256,x%256)
        if c==61 then bytes=bytes:sub(1,1) elseif d==61 then bytes=bytes:sub(1,2) end
        result[#result+1]=bytes
        if i%16384==1 and i>1 then task.wait() end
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
menu.ZIndex = 5
menu.Size = UDim2.fromOffset(720, 520)
menu.BackgroundColor3 = Color3.fromRGB(19, 19, 19)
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
    local width = math.min(720, math.max(220, viewport.X - 20))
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
title.Text = "MEI MAI  /  PVP 19.1"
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
spawnStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
spawnStroke.Color = Color3.fromRGB(207, 207, 207)
spawnStroke.Thickness = 2
spawnStroke.Parent = spawnIcon

local function updateSpawnVisibility()
    -- PC uses its configured keyboard shortcut, not an on-screen SPAWN button.
    spawnIcon.Visible = quickEnabled and deviceMode == "PHONE"
end

local function getToyContents()
    local gameMenu = playerGui:FindFirstChild("MenuGui")
    if not gameMenu then return nil end
    local root = gameMenu:FindFirstChild("Menu")
    local tabs = root and root:FindFirstChild("TabContents")
    local toys = tabs and tabs:FindFirstChild("Toys")
    return toys and toys:FindFirstChild("Contents")
end

connect(quickBtn.Activated, function()
    quickEnabled = not quickEnabled
    quickBtn.Text = quickEnabled and "QUICK SPAWN: ON" or "QUICK SPAWN: OFF"
    quickBtn.BackgroundColor3 = quickEnabled
        and Color3.fromRGB(104, 104, 104)
        or Color3.fromRGB(61, 61, 61)
    updateSpawnVisibility()
    relayoutControls()
    if quickEnabled then
        status.Text = "Quick Spawn: Pallet"
    else
        status.Text = "Quick Spawn disabled"
    end
end)

-- CHOSEN-PLAYER X-RAY HIGHLIGHT (local, through walls where streamed)
local highlightBtn = newButton(mainScroll, "X-RAY HIGHLIGHT: OFF", 280, 35)
local choosePlayerBtn = newButton(mainScroll, "CHOOSE PLAYER", 323, 34)
choosePlayerBtn.Visible = false

local playerPicker = Instance.new("Frame")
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
        entry.Activated:Connect(function()
            if p.Parent == Players then
                selectTarget(p)
            else
                refreshPlayers()
            end
        end)
    end
end

local function openPlayerPicker()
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

-- Compact navigation with a dedicated visual picker, shared by phone and PC.
local style = {shortcuts={}}
local pvpControls = {
    quickBtn, lockBtn, thirdPersonBtn, cameraDistanceBtn, highlightBtn, choosePlayerBtn,
    rotateBtn, korbloxBtn, deviceBtn, hotkeyBtn,
}
local nav = Instance.new("Frame")
nav.Name = "Navigation"
nav.Size = UDim2.new(0, 76, 1, -20)
nav.Position = UDim2.fromOffset(8, 10)
nav.BackgroundColor3 = Color3.fromRGB(13,13,13)
nav.BorderSizePixel = 0
nav.Parent = menu
corner(nav, 12)
mainScroll.Position = UDim2.fromOffset(92, 0)
mainScroll.Size = UDim2.new(1, -100, 1, 0)
mainScroll.ClipsDescendants = true
local tab = "ALL"
local groups = { [deviceBtn]="SETUP", [hotkeyBtn]="SETUP", [quickBtn]="SPAWN", [lockBtn]="SPAWN",
    [highlightBtn]="VIEW", [choosePlayerBtn]="VIEW", [rotateBtn]="VIEW", [thirdPersonBtn]="VIEW",
    [cameraDistanceBtn]="VIEW", [korbloxBtn]="VIEW" }
local tabs = {}
local function openTab(name)
    tab = name
    mainScroll.CanvasPosition = Vector2.zero
    relayoutControls()
end
for i, name in ipairs({"ALL","VIEW","SPAWN","STYLE","SETUP"}) do
    local b = newButton(nav, name, 0, 42)
    b.Name = "Tab_"..name
    b.TextSize = 11
    tabs[name] = {node=b,i=i}
    connect(b.Activated,function() openTab(name) end)
end
for i, kind in ipairs({"board","sky"}) do
    local b = newButton(mainScroll, "STYLE", 0, 43)
    b.Name = "Select_"..kind
    b.Text = kind=="board" and "ДОСКА" or "НЕБО"
    b.TextSize = 13
    style.shortcuts[kind] = b
    table.insert(pvpControls,i,b)
    groups[b] = kind=="board" and "SPAWN" or "VIEW"
    connect(b.Activated,function()
        openTab("STYLE")
        if kind=="sky" and style.skyOffset then
            mainScroll.CanvasPosition=Vector2.new(0,math.min(style.skyOffset,
                math.max(0, mainScroll.CanvasSize.Y.Offset-mainScroll.AbsoluteSize.Y)))
        end
    end)
end
do
    local close = newButton(menu,"×",0,34)
    close.Name="CloseMenu"
    close.Position=UDim2.new(1,-47,0,9)
    close.Size=UDim2.fromOffset(34,34)
    close.TextSize=21
    close.ZIndex=7
    close.BackgroundColor3=Color3.fromRGB(37,37,37)
    connect(close.Activated,function() menu.Visible=false end)
    -- Keep close reachable without overlapping a control in the scrolled content.
    title.Parent=menu
    subtitle.Parent=menu
    title.Position=UDim2.fromOffset(104,4)
    subtitle.Position=UDim2.fromOffset(105,37)
    title.Size=UDim2.new(1,-154,0,36)
    subtitle.Size=UDim2.new(1,-154,0,20)
    title.TextTruncate=Enum.TextTruncate.AtEnd
    subtitle.TextTruncate=Enum.TextTruncate.AtEnd
    mainScroll.Position=UDim2.fromOffset(92,63)
    mainScroll.Size=UDim2.new(1,-100,1,-69)
    fovLabel.Position=UDim2.fromOffset(0,4)
    slider.Position=UDim2.fromOffset(16,39)
end
relayoutControls = function()
    local width = mainScroll.AbsoluteSize.X
    local columns = width >= 440 and 2 or 1
    local count = 0
    local showFov = tab == "ALL" or tab == "VIEW"
    local isStyle = tab == "STYLE"
    title.Text = width<260 and "MEI MAI  /  19.1" or "MEI MAI  /  PVP 19.1"
    title.TextSize = width<285 and 15 or 20
    subtitle.Text = isStyle and "СТИЛЬ  /  ДОСКА И НЕБО" or "KORBLOX  •  X-RAY  •  QUICK SPAWN"
    subtitle.TextSize = width<285 and 9 or 11
    fovLabel.Visible = showFov
    slider.Visible = showFov
    local startY = showFov and 65 or 6
    local step = math.max(30, math.min(51,math.floor((menu.Size.Y.Offset-32)/5)))
    for name,item in pairs(tabs) do
        local b=item.node
        b.Position=UDim2.fromOffset(6,8+(item.i-1)*step)
        b.Size=UDim2.new(1,-12,0,step-6)
        b.BackgroundColor3 = name==tab and Color3.fromRGB(78,78,78) or Color3.fromRGB(26,26,26)
        b.FrameLine.Transparency = name==tab and .28 or .8
        b.FrameLine.Color=name==tab and Color3.new(1,1,1) or Color3.fromRGB(110,110,110)
    end
    for _,button in ipairs(pvpControls) do
        local available = (button~=hotkeyBtn or deviceMode=="PC") and
            (button~=choosePlayerBtn or highlightEnabled)
        button.Visible=available and (tab=="ALL" or groups[button]==tab)
        if button.Visible then
            local col,row=count%columns,math.floor(count/columns)
            button.Size=UDim2.new(1/columns,-18,0,43)
            button.Position=UDim2.new(col/columns,9,0,startY+row*52)
            button.TextSize=width<225 and 11 or 13
            count=count+1
        end
    end
    local y=startY+math.ceil(count/columns)*52
    if style.layout then
        local bottom=style.layout(width,isStyle)
        if isStyle then y=bottom end
    end
    status.Visible=not isStyle
    status.Position=UDim2.fromOffset(10,y)
    mainScroll.CanvasSize=UDim2.fromOffset(0,y+(isStyle and 8 or 48))
end
connect(mainScroll:GetPropertyChangedSignal("AbsoluteSize"),relayoutControls)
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

local eyebrow = introText("Eyebrow", "MEI MAI  /  PVP 19.1", UDim2.fromScale(0.08, 0.055),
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
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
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
keyCard.Text = "КЛАВИША"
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
    if deviceMode ~= "PC" or not quickEnabled or playerPicker.Visible then return end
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

local cleanedUp=false
local function shutdown()
    if cleanedUp then return end
    cleanedUp=true
    if style.close then style.close() end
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
end
gui.Destroying:Connect(shutdown)
do
    local stop=Instance.new("BindableFunction")
    stop.Name="MeiMaiShutdown"
    stop.OnInvoke=shutdown
    stop.Parent=gui
end
setFOV(90)

-- LOCAL STYLE CONTROLLER
local function buildStyles(packed)
    -- The packed art below is 8-bit, baseline, 4:2:0 JPEG. This reduced-size
    -- decoder is used only for the built-in images when a URI isn't available.
    -- Decode 4x4 samples per block, yielding on a short budget on slower devices.
    local function unpackHalf(data, stopped)
        local band, shr, shl = bit32.band, bit32.rshift, bit32.lshift
        local function byte(i) return string.byte(data, i) end
        local function word(i) return byte(i)*256 + byte(i+1) end
        local w, h, start
        local quant, codes = {}, {}
        local i = 3
        assert(word(1) == 65496)
        while i < #data do
            assert(byte(i) == 255)
            local marker, p = byte(i+1), i+4
            i = i+2+word(i+2)
            if marker == 219 then
                while p < i do
                    local id = byte(p)
                    assert(id < 2)
                    quant[id] = {string.byte(data,p+1,p+64)}
                    p = p+65
                end
            elseif marker == 192 then
                h, w = word(p+1), word(p+3)
                assert(byte(p)==8 and byte(p+5)==3 and byte(p+7)==34
                    and byte(p+10)==17 and byte(p+13)==17)
            elseif marker == 196 then
                while p < i do
                    local id, t, code, s = byte(p), {}, 0, p+17
                    for n=1,16 do
                        for _=1,byte(p+n) do
                            t[2^n+code]=byte(s)
                            code, s = code+1, s+1
                        end
                        code = code*2
                    end
                    codes[id], p = t, s
                end
            elseif marker == 218 then
                start = i
                break
            end
        end
        assert(start and w and h and w<=512 and h<=512 and w%16==0 and h%16==0)
        local bits, available, pos = 0, 0, start
        local function read(n)
            while available < n do
                local v=byte(pos)
                pos=pos+1
                if v==255 then
                    assert(byte(pos)==0)
                    pos=pos+1
                end
                bits, available = shl(bits,8)+v, available+8
            end
            available=available-n
            return band(shr(bits,available),shl(1,n)-1)
        end
        local function number(n)
            if n==0 then return 0 end
            local v=read(n)
            if v<shl(1,n-1) then return v-shl(1,n)+1 end
            return v
        end
        local function symbol(t)
            local index=1
            for _=1,16 do
                index=index*2+read(1)
                local v=t[index]
                if v then return v end
            end
            error("JPEG table")
        end
        -- Positions of the first four frequencies per axis in zig-zag order.
        local zig={1,2,5,9,6,3,4,7,10,13,[12]=14,[13]=11,[14]=8,[18]=12,[19]=15,[25]=16}
        local m, tmp, coef, dc = {}, {}, {}, {0,0,0}
        for x=0,3 do
            for k=0,3 do
                m[x*4+k+1]=(k==0 and 1/math.sqrt(2) or 1)*math.cos((2*x+1)*k*math.pi/8)*.5
            end
        end
        local function block(channel, dest)
            local t=channel==1 and 0 or 1
            local q=quant[t]
            dc[channel]=dc[channel]+number(symbol(codes[t]))
            for j=2,16 do coef[j]=0 end
            coef[1]=dc[channel]*q[1]
            local z=2
            while z<=64 do
                local run=symbol(codes[16+t])
                if run==0 then break end
                z=z+shr(run,4)
                local val=number(band(run,15))
                local where=zig[z]
                if where then coef[where]=val*q[z] end
                z=z+1
            end
            for col=1,4 do
                for row=0,12,4 do
                    tmp[row+col]=coef[col]*m[row+1]+coef[col+4]*m[row+2]
                        +coef[col+8]*m[row+3]+coef[col+12]*m[row+4]
                end
            end
            for row=0,12,4 do
                for col=0,12,4 do
                    dest[row+col/4+1]=tmp[row+1]*m[col+1]+tmp[row+2]*m[col+2]
                        +tmp[row+3]*m[col+3]+tmp[row+4]*m[col+4]
                end
            end
        end
        local rgba=buffer.create(w*h)
        local blocks={{},{},{},{},{},{}}
        local deadline=os.clock()+.003
        local function lim(v) return math.clamp(math.floor(v+.5),0,255) end
        for by=0,h/2-1,8 do
            for bx=0,w/2-1,8 do
                for j=1,4 do block(1,blocks[j]) end
                block(2,blocks[5])
                block(3,blocks[6])
                for y=0,7 do
                    local off=((by+y)*w/2+bx)*4
                    for x=0,7 do
                        local Y=blocks[1+2*math.floor(y/4)+math.floor(x/4)][1+(y%4)*4+x%4]+128
                        local uv=1+math.floor(y/2)*4+math.floor(x/2)
                        local cb,cr=blocks[5][uv],blocks[6][uv]
                        buffer.writeu8(rgba,off,lim(Y+1.402*cr))
                        buffer.writeu8(rgba,off+1,lim(Y-.344136*cb-.714136*cr))
                        buffer.writeu8(rgba,off+2,lim(Y+1.772*cb))
                        buffer.writeu8(rgba,off+3,255)
                        off=off+4
                    end
                end
                if os.clock()>deadline then
                    task.wait()
                    if stopped() then return nil end
                    deadline=os.clock()+.003
                end
            end
        end
        return rgba,w/2,h/2
    end

    local closed = false
    local function stopped() return closed or not gui.Parent end
    local cache, loading = {}, {}
    local function release(asset)
        if asset and asset.image then pcall(function() asset.image:Destroy() end) end
    end

    -- Reuse the image loader used by the original panel when available.
    -- Only the fixed, embedded artwork can be written. No web downloads.
    local function localPicture(key, bytes)
        local loader = getcustomasset or getsynasset
        if type(loader)~="function" or type(writefile)~="function" then return end
        local path="mei19_"..key..".jpg"
        writefile(path,bytes)
        local uri=loader(path)
        if type(uri)~="string" or uri=="" then return end
        local probe=Instance.new("ImageLabel")
        probe.Name="AssetCheck"
        probe.BackgroundTransparency=1
        probe.ImageTransparency=.99
        probe.Size=UDim2.fromOffset(1,1)
        probe.Image=uri
        probe.Parent=gui
        local untilTime=os.clock()+1.25
        while not probe.IsLoaded and not stopped() and os.clock()<untilTime do task.wait() end
        local loaded=probe.IsLoaded
        probe:Destroy()
        if loaded then return {uri=uri} end
    end

    local function buildArt(key)
        local bytes = decodeBase64(packed[key])
        local ok,res = pcall(localPicture,key,bytes)
        if ok and res then return res end
        if stopped() then return end
        -- Standard Studio path, subject to the experience's image permissions.
        local service = game:GetService("AssetService")
        local w,h = key=="galaxy_board" and 256 or 192,192
        if key=="snow_board" or key=="aurora_board" then w,h=256,256 end
        local image = service:CreateEditableImage({Size=Vector2.new(w,h)})
        if not image then return end
        local success,object=pcall(function()
            local pixels,width,height=unpackHalf(bytes,stopped)
            assert(pixels and width==w and height==h)
            image:WritePixelsBuffer(Vector2.zero, Vector2.new(w,h),pixels)
            return Content.fromObject(image)
        end)
        if not success then image:Destroy() return end
        return {image=image,content=object}
    end

    local function getArt(key)
        while loading[key] and not stopped() do task.wait() end
        if stopped() then return end
        if cache[key]~=nil then return cache[key] or nil end
        loading[key]=true
        local ok,result=pcall(buildArt,key)
        loading[key]=nil
        if stopped() then
            if ok then release(result) end
            return
        end
        cache[key]=ok and result or false
        return cache[key] or nil
    end
    local function putImage(node,uriProp,contentProp,asset)
        if asset.uri then node[uriProp]=asset.uri else node[contentProp]=asset.content end
    end
    local mono={black=true,white=true,split=true}
    local labels={galaxy="Космос",snow="Снег",aurora="Сияние",original="Как в игре",
        black="Чёрная матовая",white="Белый неон",split="50 / 50"}
    local colors={
        black={Color3.fromRGB(9,9,10),Color3.fromRGB(22,22,23),Color3.fromRGB(6,6,6)},
        white={Color3.fromRGB(224,225,230),Color3.new(1,1,1),Color3.fromRGB(249,249,250)},
        galaxy={Color3.fromRGB(29,17,59),Color3.fromRGB(189,93,247),Color3.fromRGB(43,18,82)},
        snow={Color3.fromRGB(68,163,232),Color3.fromRGB(240,253,255),Color3.fromRGB(128,194,249)},
        aurora={Color3.fromRGB(30,40,91),Color3.fromRGB(89,239,222),Color3.fromRGB(87,58,161)},
        original={Color3.fromRGB(40,40,40),Color3.fromRGB(85,85,85),Color3.fromRGB(44,44,44)}
    }
    local chosen={board="galaxy",sky="original"}
    local active={board="original",sky="original"}
    local revision={board=0,sky=0}
    local errors={}
    local paintUI=function() end

    -- Build all six sky faces before making a single change to the scene.
    local lighting=game:GetService("Lighting")
    local terrain=workspace:FindFirstChildOfClass("Terrain")
    local faces={{"Ft","Front"},{"Lf","Left"},{"Bk","Back"},{"Rt","Right"},{"Up","Up"},{"Dn","Down"}}
    local activeSky
    local parked={}
    local function park(obj)
        local host=obj.Parent
        if not activeSky or obj==activeSky or parked[obj] then return end
        local backdrop=host==lighting and (obj:IsA("Sky") or obj:IsA("Atmosphere"))
        local cloud=terrain and host==terrain and obj:IsA("Clouds")
        if backdrop or cloud then
            if pcall(function() obj.Parent=nil end) then parked[obj]=host end
        end
    end
    connect(lighting.ChildAdded,park)
    if terrain then connect(terrain.ChildAdded,park) end
    local function restoreSky()
        local old=activeSky
        activeSky=nil
        if old then old:Destroy() end
        for obj,host in pairs(parked) do
            if not obj.Parent then pcall(function() obj.Parent=host end) end
            parked[obj]=nil
        end
        active.sky="original"
    end
    local function applySky(id,stamp)
        if id=="original" then restoreSky() return true end
        local sky=Instance.new("Sky")
        sky.Name="MeiMai_19_"..id
        local ok=pcall(function()
            sky.CelestialBodiesShown=false
            sky.StarCount=0
            for _,f in ipairs(faces) do
                if stopped() or stamp~=revision.sky then return end
                local file=getArt(id.."_"..f[1])
                assert(file)
                putImage(sky,"Skybox"..f[1],"Skybox"..f[2].."Content",file)
            end
        end)
        if stopped() or stamp~=revision.sky or not ok then
            sky:Destroy()
            return false
        end
        local old=activeSky
        activeSky=sky
        local installed=pcall(function()
            for _,child in ipairs(lighting:GetChildren()) do if child~=old then park(child) end end
            if terrain then
                for _,child in ipairs(terrain:GetChildren()) do park(child) end
            end
            sky.Parent=lighting
        end)
        if not installed then
            activeSky=old
            sky:Destroy()
            if not old then restoreSky() end
            return false
        end
        if old then old:Destroy() end
        active.sky=id
        return true
    end

    -- Only look at Pallet models in the local player's own toy folder.
    -- Leave transparent hitboxes, broad proxy parts, collisions and joints alone.
    local folderName=player.Name.."SpawnedInToys"
    local owned,boardArt
    local tracked,painted,custom={}, {}, setmetatable({},{__mode="k"})
    local folderEvents={}
    local stopFollowing
    local function isOurs(part)
        if not owned or owned.Parent~=workspace or owned.Name~=folderName or not part:IsDescendantOf(owned) then return end
        local model=part
        while model.Parent and model.Parent~=owned do model=model.Parent end
        if model.Parent==owned and model.Name:lower():find("pallet",1,true) then return model end
    end
    local function resetPart(part)
        local r=painted[part]
        if not r then return end
        painted[part]=nil
        stopFollowing(part)
        if r.masked then pcall(function() part.LocalTransparencyModifier=r.localAlpha end) end
        for _,obj in ipairs(r.added) do obj:Destroy() end
        for obj,v in pairs(r.hidden) do
            pcall(function()
                if v=="parked" then
                    if not obj.Parent then obj.Parent=part end
                elseif obj.Parent==part then
                    obj.Transparency=v
                end
            end)
        end
        if r.target then
            pcall(function() r.target[r.prop]=r.texture end)
            if r.tint then pcall(function() r.target.VertexColor=r.tint end) end
        end
        pcall(function()
            part.Color=r.color
            part.Material=r.material
            if r.variant then part.MaterialVariant=r.variant end
            part.Reflectance=r.reflectance
        end)
    end
    local function shape(part)
        if part.Transparency>=.95 or (part.LocalTransparencyModifier>=.95
            and not (painted[part] and painted[part].masked)) then return end
        if part:IsA("MeshPart") then return "mesh",part,"TextureID" end
        local mesh=part:FindFirstChildOfClass("SpecialMesh")
        if mesh and mesh.MeshType==Enum.MeshType.FileMesh then return "mesh",mesh,"TextureId" end
        if not mesh and part:IsA("Part") and part.Shape==Enum.PartType.Block then
            local size=part.Size
            local dims={size.X,size.Y,size.Z}
            table.sort(dims)
            if dims[2]<=dims[3]*.45 then return "slat" end
        end
    end
    -- Only the surfaces change. All original bodies, contacts and joints stay in place.
    local function finish(obj,white)
        obj.Reflectance=0
        obj.Material=white and Enum.Material.Neon or Enum.Material.SmoothPlastic
        obj.Color=white and Color3.new(1,1,1) or Color3.fromRGB(6,6,7)
        if obj.MaterialVariant~="" then obj.MaterialVariant="" end
    end
    local keys={"X","Y","Z"}
    local unit={X=Vector3.new(1,0,0),Y=Vector3.new(0,1,0),Z=Vector3.new(0,0,1)}
    local function dominant(v)
        local axis="X"
        for _,k in ipairs(keys) do if math.abs(v[k])>math.abs(v[axis]) then axis=k end end
        return axis
    end
    local function vector(v) return Vector3.new(v.X,v.Y,v.Z) end
    local function withAxis(v,k,x)
        local a={X=v.X,Y=v.Y,Z=v.Z}
        a[k]=x
        return vector(a)
    end
    local zero=Vector3.new(0,0,0)
    -- Use one plane for the entire model, including cross rails facing the other way.
    local function splitPlan(model)
        local list=model:IsA("BasePart") and {model} or {}
        for _,part in ipairs(model:GetDescendants()) do
            if part:IsA("BasePart") and tracked[part] then table.insert(list,part) end
        end
        local ref,span=nil,0
        local plan={}
        for _,part in ipairs(list) do
            if tracked[part] and shape(part) then
                local size=part.Size
                local len=math.max(size.X,size.Y,size.Z)
                plan[part]={size=size}
                if len>span then ref,span=part,len end
            end
        end
        if not ref then return plan end
        local axis=dominant(ref.Size)
        local normal=ref.CFrame:VectorToWorldSpace(unit[axis])
        local lo,hi=math.huge,-math.huge
        for part,item in pairs(plan) do
            local d=part.CFrame:VectorToObjectSpace(normal)
            local k=dominant(d)
            local p=ref.CFrame:PointToObjectSpace(part.CFrame.Position)[axis]
            local s=item.size
            local h=(math.abs(d.X)*s.X+math.abs(d.Y)*s.Y+math.abs(d.Z)*s.Z)/2
            item.axis,item.sign,item.center=k,d[k]<0 and -1 or 1,p
            lo,hi=math.min(lo,p-h),math.max(hi,p+h)
        end
        for _,item in pairs(plan) do
            item.cut=((lo+hi)*.5-item.center)*item.sign
        end
        return plan
    end

    -- Visual twins follow their source with a single shared render connection.
    local follows,container,followStep={}
    stopFollowing=function(part)
        follows[part]=nil
        if not next(follows) then
            if followStep then followStep:Disconnect() followStep=nil end
            if container then container:Destroy() container=nil end
        end
    end
    local function follow(part,r,pieces)
        if not container then
            container=Instance.new("Folder")
            container.Name="MeiMai_BoardFinish"
            container.Parent=workspace
        end
        for _,piece in ipairs(pieces) do
            local obj=piece.obj
            table.insert(r.added,obj)
            obj.Name=piece.white and "Neon" or "Matte"
            obj.Anchored=true
            obj.CanCollide=false
            obj.CanTouch=false
            obj.CanQuery=false
            obj.CastShadow=false
            obj.Massless=true
            obj.LocalTransparencyModifier=r.localAlpha
            obj.Transparency=part.Transparency
            if obj:IsA("MeshPart") then obj.TextureID="" end
            if obj:IsA("PartOperation") then obj.UsePartColor=true end
            finish(obj,piece.white)
            obj.CFrame=part.CFrame*piece.offset
            obj.Parent=container
        end
        pieces.pose=part.CFrame
        follows[part]=pieces
        r.masked=true
        part.LocalTransparencyModifier=1
        if not followStep then
            followStep=RunService.RenderStepped:Connect(function()
                for source,items in pairs(follows) do
                    local cf=source.CFrame
                    -- Resting pallets need no geometry or property writes.
                    if cf~=items.pose then
                        items.pose=cf
                        for _,p in ipairs(items) do p.obj.CFrame=cf*p.offset end
                    end
                end
            end)
        end
    end
    local function dispose(items)
        for _,p in ipairs(items) do p.obj:Destroy() end
    end
    -- Planks are split at the same local coordinate even when their lengths differ.
    -- On clients without mesh cutting, reconstruct an open pallet, never a solid slab.
    local function plankPieces(item,broad)
        local pieces={}
        local axis,cut,s=item.axis,item.cut,item.size
        local function strip(center,size)
            local left,right=center[axis]-size[axis]*.5,center[axis]+size[axis]*.5
            local function segment(a,b,side)
                if b-a<.001 then return end
                local obj=Instance.new("Part")
                obj.Size=withAxis(size,axis,b-a)
                local cf=CFrame.new(withAxis(center,axis,(a+b)*.5))
                table.insert(pieces,{obj=obj,offset=cf,white=side*item.sign>0})
            end
            segment(left,math.min(cut,right),-1)
            segment(math.max(cut,left),right,1)
        end
        if not broad then strip(zero,s) return pieces end
        local order={"X","Y","Z"}
        table.sort(order,function(a,b) return s[a]<s[b] end)
        local h,w,l=order[1],order[2],order[3]
        local function dims(x,y,z) return vector({[l]=s[l]*x,[w]=s[w]*y,[h]=s[h]*z}) end
        for i=0,5 do strip(dims(0,(i-2.5)*.177,.40),dims(1,.115,.20)) end
        for i=-1,1 do
            strip(dims(i*.425,0,0),dims(.08,1,.60))
            strip(dims(0,i*.43,-.40),dims(1,.14,.20))
        end
        return pieces
    end

    -- Build both halves on an unparented, childless copy. Reuse up to four geometries.
    local templates,building={},{}
    local function dropTemplates()
        for key,pieces in pairs(templates) do
            if pieces then dispose(pieces) end
            templates[key]=nil
        end
    end
    local function cutMesh(part,item,valid)
        local axis,cut,s=item.axis,item.cut,item.size
        local id=part.MeshId
        if not id or id=="" then return end
        local key=id.."|"..tostring(s).."|"..axis.."|"..tostring(math.floor(cut*1000+.5))
        while building[key] and valid() do task.wait() end
        if not valid() then return end
        if templates[key]==nil then
            building[key]=true
            local pieces,copy,box={}
            local ok=pcall(function()
                local geometry=game:GetService("GeometryService")
                copy=part:Clone()
                copy:ClearAllChildren()
                copy.Anchored=true
                copy.CFrame=CFrame.new()
                copy.LocalTransparencyModifier=0
                box=Instance.new("Part")
                box.Anchored=true
                for _,side in ipairs({-1,1}) do
                    if not valid() then error("cancelled") end
                    local extent=s[axis]/2+.2
                    local outer=side*extent
                    box.Size=withAxis(Vector3.new(s.X+.4,s.Y+.4,s.Z+.4),axis,math.abs(outer-cut))
                    box.CFrame=CFrame.new(withAxis(zero,axis,(outer+cut)*.5))
                    local halves=geometry:IntersectAsync(copy,{box},{SplitApart=false})
                    assert(#halves>0)
                    for _,obj in ipairs(halves) do
                        table.insert(pieces,{obj=obj,offset=obj.CFrame,side=side})
                    end
                end
            end)
            if copy then copy:Destroy() end
            if box then box:Destroy() end
            building[key]=nil
            if not valid() then dispose(pieces) return end
            local n=0
            for _ in pairs(templates) do n=n+1 end
            if n>=4 then dropTemplates() end
            if not ok then dispose(pieces) end
            templates[key]=ok and pieces or false
        end
        if not templates[key] then return end
        local result={}
        for _,p in ipairs(templates[key]) do
            table.insert(result,{obj=p.obj:Clone(),offset=p.offset,white=p.side*item.sign>0})
        end
        return result
    end
    local function applySplit(part,r,item)
        local half=item.size[item.axis]*.5
        if math.abs(item.cut)>=half-.001 then
            finish(part,item.cut*item.sign<0)
            return
        end
        local function valid()
            return painted[part]==r and not stopped() and active.board=="split" and isOurs(part)
        end
        local function install(pieces)
            if not valid() then dispose(pieces) return end
            local ok=pcall(follow,part,r,pieces)
            if not ok then
                dispose(pieces)
                resetPart(part)
                errors.board="Не удалось разделить доску"
                paintUI()
            end
        end
        if r.kind=="slat" then
            install(plankPieces(item,false))
        else
            local s=item.size
            local dims={s.X,s.Y,s.Z}
            table.sort(dims)
            local broad=dims[2]>.45*dims[3] and dims[1]<.65*dims[2]
            task.defer(function()
                if not valid() then return end
                local ok,pieces=pcall(function()
                    if part:IsA("MeshPart") then return cutMesh(part,item,valid) end
                end)
                if not valid() then
                    if ok and pieces then dispose(pieces) end
                    return
                end
                install((ok and pieces) or plankPieces(item,broad))
            end)
        end
    end

    local function paint(part,plans)
        if stopped() or not isOurs(part) or active.board=="original" then resetPart(part) return end
        local kind,target,uriProp=shape(part)
        if not kind then resetPart(part) return end
        local r=painted[part]
        local item
        if active.board=="split" then
            local model=isOurs(part)
            plans[model]=plans[model] or splitPlan(model)
            item=plans[model][part]
            if not item then resetPart(part) return end
        end
        if r and (r.kind~=kind or r.target~=target or r.art~=boardArt or r.id~=active.board
            or (item and (not r.item or r.item.axis~=item.axis or r.item.sign~=item.sign or r.item.size~=item.size
                or math.abs(r.item.cut-item.cut)>.001))) then
            resetPart(part)
            r=nil
        end
        if not r then
            r={kind=kind,target=target,art=boardArt,id=active.board,material=part.Material,color=part.Color,
                variant=part.MaterialVariant,localAlpha=part.LocalTransparencyModifier,item=item,
                reflectance=part.Reflectance,added={},hidden={}}
            if target then
                -- Prefer a nonempty URI. Keep Content for texture objects with no URI.
                local uri=target[uriProp]
                local ok,tex=pcall(function() return target.TextureContent end)
                if ok and tex~=nil and (not uri or uri=="") then r.prop,r.texture="TextureContent",tex
                else r.prop,r.texture=uriProp,uri end
            end
            painted[part]=r
            part.Material=Enum.Material.SmoothPlastic
            part.Reflectance=0
            if mono[r.id] then
                if target then
                    target[uriProp]=""
                    if target~=part then
                        r.tint=target.VertexColor
                        target.VertexColor=Vector3.new(1,1,1)
                    end
                end
                finish(part,r.id=="white")
                if item then applySplit(part,r,item) end
            elseif boardArt and target then
                putImage(target,uriProp,"TextureContent",boardArt)
            elseif boardArt then
                for _,face in ipairs(Enum.NormalId:GetEnumItems()) do
                    local decal=Instance.new("Decal")
                    decal.Name="MeiMai_19_Slat"
                    custom[decal]=true
                    table.insert(r.added,decal)
                    decal.Face=face
                    putImage(decal,"Texture","ColorMapContent",boardArt)
                    decal.Parent=part
                end
            end
            if not mono[r.id] then
                if boardArt then part.Color=Color3.new(1,1,1)
                elseif active.board=="snow" then part.Color=Color3.fromRGB(173,222,255)
                elseif active.board=="aurora" then part.Color=Color3.fromRGB(63,196,185)
                else part.Color=Color3.fromRGB(90,45,130) end
            end
        elseif r.masked then
            for _,obj in ipairs(r.added) do obj.Transparency=part.Transparency end
        end
        -- SurfaceAppearance can arrive after the mesh. Keep the actual instance.
        if boardArt or mono[r.id] then
            for _,child in ipairs(part:GetChildren()) do
                if not custom[child] and r.hidden[child]==nil then
                    if child:IsA("SurfaceAppearance") then
                        r.hidden[child]="parked"
                        child.Parent=nil
                    elseif child:IsA("Texture") or child:IsA("Decal") then
                        r.hidden[child]=child.Transparency
                        child.Transparency=1
                    end
                end
            end
        end
    end
    local queue
    local function refreshGroup(model)
        if not model or not owned or active.board~="split" then return end
        for obj,t in pairs(tracked) do
            if t.model==model then queue(obj) end
        end
    end
    local function untrack(part)
        local r=tracked[part]
        tracked[part]=nil
        if r then
            r.visibility:Disconnect()
            r.size:Disconnect()
            refreshGroup(r.model)
        end
        resetPart(part)
    end
    -- Batch bursts of DescendantAdded into a single bounded paint pass.
    local pending={}
    local scheduled=false
    local function drain()
        local plans={}
        while not stopped() do
            local part=next(pending)
            if not part then break end
            local deadline=os.clock()+.002
            repeat
                pending[part]=nil
                if tracked[part] then
                    if not isOurs(part) then untrack(part)
                    elseif not pcall(paint,part,plans) then
                        resetPart(part)
                        errors.board="Часть доски не поддерживает текстуру"
                        paintUI()
                    end
                end
                part=next(pending)
            until not part or os.clock()>deadline
            if part then task.wait() table.clear(plans) end
        end
        scheduled=false
    end
    queue=function(part)
        pending[part]=true
        if not scheduled then scheduled=true task.defer(drain) end
    end
    local function found(obj)
        if stopped() or custom[obj] then return end
        if obj:IsA("BasePart") then
            local model=isOurs(obj)
            if not model then return end
            if not tracked[obj] then
                local function changed()
                    if tracked[obj] then queue(obj) refreshGroup(tracked[obj].model) end
                end
                tracked[obj]={model=model,visibility=obj:GetPropertyChangedSignal("Transparency"):Connect(changed),
                    size=obj:GetPropertyChangedSignal("Size"):Connect(changed)}
            elseif tracked[obj].model~=model then
                local prev=tracked[obj].model
                tracked[obj].model=model
                refreshGroup(prev)
            end
            queue(obj)
            refreshGroup(model)
        elseif obj:IsA("SpecialMesh") or obj:IsA("Texture") or obj:IsA("Decal") or obj:IsA("SurfaceAppearance") then
            if tracked[obj.Parent] then
                queue(obj.Parent)
                if obj:IsA("SpecialMesh") then refreshGroup(tracked[obj.Parent].model) end
            end
        end
    end
    local function detach()
        for _,c in ipairs(folderEvents) do c:Disconnect() end
        table.clear(folderEvents)
        owned=nil
        for part in pairs(tracked) do untrack(part) end
        table.clear(pending)
    end
    local function attach(folder)
        if owned==folder then return end
        detach()
        if not folder or stopped() then return end
        owned=folder
        folderEvents[1]=folder.DescendantAdded:Connect(found)
        folderEvents[2]=folder.DescendantRemoving:Connect(function(obj)
            if tracked[obj] then
                task.defer(function()
                    if tracked[obj] and not isOurs(obj) then untrack(obj) end
                end)
            elseif obj:IsA("SpecialMesh") and tracked[obj.Parent] then
                queue(obj.Parent)
                refreshGroup(tracked[obj.Parent].model)
            end
        end)
        folderEvents[3]=folder:GetPropertyChangedSignal("Name"):Connect(function()
            if folder.Name~=folderName and owned==folder then detach() end
        end)
        for _,model in ipairs(folder:GetChildren()) do
            if model.Name:lower():find("pallet",1,true) then
                found(model)
                for _,obj in ipairs(model:GetDescendants()) do found(obj) end
            end
        end
    end
    connect(workspace.ChildAdded,function(folder)
        if folder.Name==folderName then attach(folder) end
    end)
    connect(workspace.ChildRemoved,function(folder)
        if folder==owned then attach(workspace:FindFirstChild(folderName)) end
    end)
    attach(workspace:FindFirstChild(folderName))
    local function applyBoard(id,stamp)
        local file
        if id~="original" and not mono[id] then file=getArt(id.."_board") end
        if stopped() or stamp~=revision.board then return end
        boardArt=file
        active.board=id
        if id~="original" and not file and not mono[id] then errors.board="Текстура недоступна. Применён матовый цвет." end
        for part in pairs(tracked) do queue(part) end
    end

    local page=Instance.new("Frame")
    page.Name="StyleGallery"
    page.BackgroundTransparency=1
    page.Visible=false
    page.Parent=mainScroll
    local rows={}
    local previews={}
    local function caption(parent,name,txt,size)
        local label=Instance.new("TextLabel")
        label.Name=name
        label.BackgroundTransparency=1
        label.TextSize=size
        label.Text=txt
        label.TextColor3=Color3.fromRGB(247,247,247)
        label.Font=Enum.Font.GothamBold
        label.Parent=parent
        return label
    end
    local function choose(kind,key)
        if kind=="sky" and mono[key] then return end
        revision[kind]=revision[kind]+1
        local stamp=revision[kind]
        chosen[kind]=key
        -- A temporary image failure can be retried by selecting this theme again.
        for name,file in pairs(cache) do
            if file==false and name:sub(1,#key+1)==key.."_" then cache[name]=nil end
        end
        errors[kind]=nil
        paintUI()
        local function run()
            if stopped() or stamp~=revision[kind] then return end
            if kind=="board" then
                applyBoard(key,stamp)
            elseif not applySky(key,stamp) and stamp==revision.sky and not stopped() then
                chosen.sky=active.sky
                errors.sky="Небо не загрузилось. Сохранён прежний вид."
            end
            if not stopped() then paintUI() end
        end
        if key=="original" or mono[key] then run() else task.defer(run) end
    end
    for _,kind in ipairs({"board","sky"}) do
        local row={items={}}
        rows[kind]=row
        row.label=caption(page,kind.."Title",kind=="board" and "МОИ ДОСКИ" or "НЕБО",13)
        row.label.TextXAlignment=Enum.TextXAlignment.Left
        row.label.Size=UDim2.new(1,-16,0,24)
        row.state=caption(page,kind.."State","",12)
        row.state.TextColor3=Color3.fromRGB(200,200,200)
        row.state.TextXAlignment=Enum.TextXAlignment.Right
        row.state.Size=UDim2.new(0.54,-8,0,24)
        local options=kind=="board" and {"galaxy","snow","aurora","original","black","white","split"}
            or {"galaxy","snow","aurora","original"}
        for i,key in ipairs(options) do
            local b=newButton(page,"",0,82)
            b.Name=kind.."_"..key
            b.AutoButtonColor=false
            local tile=Instance.new("Frame")
            tile.Name="Preview"
            tile.Size=UDim2.new(1,-12,1,-34)
            tile.Position=UDim2.fromOffset(6,6)
            tile.BackgroundColor3=Color3.new(1,1,1)
            tile.BorderSizePixel=0
            tile.Parent=b
            corner(tile,7)
            local gradient=Instance.new("UIGradient")
            if key=="split" then
                gradient.Color=ColorSequence.new({
                    ColorSequenceKeypoint.new(0,colors.black[2]),ColorSequenceKeypoint.new(.499,colors.black[1]),
                    ColorSequenceKeypoint.new(.501,colors.white[2]),ColorSequenceKeypoint.new(1,colors.white[3])})
            else
                local stops=colors[key]
                gradient.Color=ColorSequence.new({
                    ColorSequenceKeypoint.new(0,stops[1]),ColorSequenceKeypoint.new(.58,stops[2]),
                    ColorSequenceKeypoint.new(1,stops[3])})
                gradient.Rotation=kind=="board" and 36 or 90
            end
            gradient.Parent=tile
            if key~="original" and not mono[key] then
                local image=Instance.new("ImageLabel")
                image.Size=UDim2.fromScale(1,1)
                image.ScaleType=Enum.ScaleType.Crop
                image.BackgroundTransparency=1
                image.Parent=tile
                corner(image,7)
                previews[key..(kind=="board" and "_board" or "_Ft")]=image
            end
            if key~="original" then
                if kind=="board" then
                    for gap=1,3 do
                        local line=Instance.new("Frame")
                        line.Size=UDim2.new(0,3,1,0)
                        line.Position=UDim2.new(gap*.25,-1,0,0)
                        line.BackgroundColor3=Color3.fromRGB(20,20,20)
                        line.BorderSizePixel=0
                        line.ZIndex=2
                        line.Parent=tile
                    end
                end
            else
                local symbol=caption(tile,"Default","↺",23)
                symbol.Size=UDim2.fromScale(1,1)
            end
            local label=caption(b,"Caption",labels[key],13)
            label.Size=UDim2.new(1,-6,0,26)
            label.Position=UDim2.new(0,3,1,-27)
            row.items[i]={button=b,key=key,caption=label}
            connect(b.Activated,function() choose(kind,key) end)
        end
    end
    local matchBtn=newButton(page,"Небо как у доски",0,42)
    matchBtn.Name="MatchSky"
    local resetBtn=newButton(page,"Сбросить оба",0,42)
    resetBtn.Name="ResetStyles"
    local note=caption(page,"StyleStatus","Оформление видно только тебе",12)
    note.TextWrapped=true
    note.Font=Enum.Font.Gotham
    note.TextColor3=Color3.fromRGB(204,204,204)
    connect(matchBtn.Activated,function()
        if mono[chosen.board] then choose("board","original") else choose("sky",chosen.board) end
    end)
    connect(resetBtn.Activated,function() choose("board","original") choose("sky","original") end)
    paintUI=function()
        if stopped() then return end
        matchBtn.Text=mono[chosen.board] and "Сбросить доску" or "Небо как у доски"
        for kind,row in pairs(rows) do
            local id=chosen[kind]
            local pendingLoad=active[kind]~=id
            row.state.Text=labels[id]..(pendingLoad and " …" or "")
            style.shortcuts[kind].Text=(kind=="board" and "ДОСКА  /  " or "НЕБО  /  ")..labels[id]
            for _,item in ipairs(row.items) do
                local on=item.key==id
                local b=item.button
                b.BackgroundColor3=on and Color3.fromRGB(57,57,57) or Color3.fromRGB(32,32,32)
                b.FrameLine.Color=on and Color3.new(1,1,1) or Color3.fromRGB(95,95,95)
                b.FrameLine.Thickness=on and 1.65 or 1
                b.FrameLine.Transparency=on and .05 or .64
            end
        end
        note.Text=errors.sky or errors.board or
            ((active.sky~=chosen.sky or active.board~=chosen.board) and "Загружаю выбранный стиль…" or "Оформление видно только тебе")
        for key,label in pairs(previews) do
            local file=cache[key]
            if file then pcall(putImage,label,"Image","ImageContent",file) end
        end
    end
    local started=false
    local function warmPreviews()
        -- Load previews only on opening this tab, one at a time.
        for _,suffix in ipairs({"_board","_Ft"}) do
            for _,key in ipairs({"galaxy","snow","aurora"}) do
                if stopped() or not page.Visible or not menu.Visible then started=false return end
                local name=key..suffix
                local asset=getArt(name)
                if asset and not stopped() then pcall(putImage,previews[name],"Image","ImageContent",asset) end
                task.wait()
            end
        end
    end
    style.layout=function(width,visible)
        page.Visible=visible
        if not visible then return 0 end
        local cols=width>=440 and 4 or 2
        local h=cols==4 and 96 or 76
        local y=0
        for _,key in ipairs({"board","sky"}) do
            local row=rows[key]
            row.label.Position=UDim2.fromOffset(10,y)
            row.state.Position=UDim2.new(.46,-4,0,y)
            if key=="sky" then style.skyOffset=y end
            y=y+30
            local col=0
            for i,item in ipairs(row.items) do
                local perRow=mono[item.key] and (width>=385 and 3 or 2) or cols
                local span=(i==#row.items) and (perRow-col) or 1
                item.button.Size=UDim2.new(span/perRow,-12,0,h)
                item.button.Position=UDim2.new(col/perRow,6,0,y)
                local cellWidth=(width-10)*span/perRow-12
                item.caption.TextSize=cellWidth<99 and 11 or 13
                item.caption.Text=(item.key=="black" and cellWidth<124) and "Чёрная" or labels[item.key]
                col=col+span
                if col>=perRow then col=0 y=y+h+10 end
            end
            row.state.TextSize=width<260 and 10 or 12
            y=y+7
        end
        local split=width>=300
        for i,b in ipairs({matchBtn,resetBtn}) do
            b.Size=UDim2.new(split and .5 or 1,-12,0,42)
            b.Position=UDim2.new(split and (i-1)*.5 or 0,6,0,y+(split and 0 or (i-1)*50))
            b.TextSize=width<360 and 12 or 14
        end
        y=y+(split and 50 or 100)
        note.Size=UDim2.new(1,-16,0,40)
        note.Position=UDim2.fromOffset(8,y)
        y=y+42
        page.Size=UDim2.new(1,-10,0,y)
        page.Position=UDim2.fromOffset(4,0)
        if not started then started=true task.defer(warmPreviews) end
        return y
    end
    style.close=function()
        if closed then return end
        closed=true
        detach()
        dropTemplates()
        restoreSky()
        for _,file in pairs(cache) do release(file) end
        table.clear(cache)
    end
    choose("board","galaxy")
    relayoutControls()

end

-- Packed images. This is data for the local visuals, never executable code.
buildStyles({
    aurora_Bk = [[
/9j/4AAQSkZJRgABAQAAAQABAAD/2wBDAAcFBQYFBAcGBgYIBwcICxILCwoKCxYPEA0SGhYbGhkWGRgcICgiHB4mHhgZIzAkJiorLS4tGyIyNTEsNSgsLSz/2wBDAQcICAsJCxULCxUsHRkdLCwsLCwsLCwsLCwsLCwsLCwsLCwsLCwsLCwsLCwsLCwsLCws
LCwsLCwsLCwsLCwsLCz/wAARCAGAAYADASIAAhEBAxEB/8QAGwAAAgMBAQEAAAAAAAAAAAAAAQIAAwQFBgf/xAA4EAABBAEDAwQABQIGAQQDAAABAAIDEQQSITEFQVETImFxFDKBkaEjQgZSscHR8DMVYnLxJJLh/8QAGgEAAwEBAQEAAAAAAAAAAAAAAAEC
AwQFBv/EACURAQEAAgICAgMBAAMBAAAAAAABAhEDEiExBEETIlFhBTJxgf/aAAwDAQACEQMRAD8A+YFtO+0sUcRna2Z7o4yfc5rdRH6d1oljq/hVObta+p0iVd0zLjxpH+tjRZDHRuaWSE0CRyCO45CxSNGs1wnLaKUpaUQBLp3VuktNEEEcgokksa0klrbo
eLS0FOlKWKyt1KS0FI22RqirPTHpufraC0gab3N3uPqv5CkkkkukyPc/Q0MbZumjgD4CkigbJtO1qNGydosc1SuQyVR+0zE1bcAoAUUzGWMRyN0yNkBAJLb2sXW/ccFM0U5EstpTsrTZaHahQN8G+f8AvlGkro23S1S4BZF6tkj4GwVMI1NWhzXuiprjXNXs
nZ4YZXTO+P2uaCDtyF1umky4oNH7XPbE9jQXtI7i+4Wzo5LZ3wXsDsFm4+b/AK1uILOqhx4mYK27hWZ8Zmc6YhoLyXENFCz4HZXZ0FY0WQBRgeL+it2REJYHP238Cu2yivKy5dariYdRkgqzMjbccng0VTkOELz4Wd2cHwOaTuFC5jcr2jrY2Pu+Mlp1NEgo
g7H/AEPwlnxC+Fwrtaz9OzmjIicTz7D+v/8AQvRsga+H1NtJcRyL/b9USbc/JcsMnzbMgMGaDVb0tHp6owfIXT/xFg6SXtHCyYTGzQgF2kc3V0iR62PJ2wmSrGADjqjbJqaRTrAuiL28c/orHM1xg0OL2UY0teduDa1NYBqb4N/oVUFzV9OaBkviJDg9vI8p
sio5WP8A0Kra70MgOHLTabPeNT2jg7hOJm8sv/XShyjJjthcRpZenYd/nvws00o1X/mFFcyHMLSN08093R53Wk9NMeGys+WaJpZGE6gfK1uPqn7VQjpxH7Is+3bj4iwMsJ2NIdflPC3Uz6WhkLPTk1OIeKLAG2Hb72e2yaMsh9LU2/KrEbWiRrow8ubTSSRp
Ng2K+q38rbiN1t0/srX4liwFN8uS8mrpmxG6XNd+hXWOJYDwFjgg0ybjZ230V6DpoiLNEzS7SDYBon9ftKVx83LrzHnszCcKmaNwd1px4hLCHtC6krGAOY6q4K5cUn4TJdET7SdinsseW546JLjek8Pbxz+iuDGSwlv6hNJkMILTVHcfBXPmzgyQANYxtADS
K3Hc/KNrnbNtxJ206GTkLXHkOgcdDqfpLboGwdivNZGbT/VaaI5Vp6gTYJBc3ktNgfqE5Wn4LfMYpGam6gs+jlq6UcdgtKzTRFpvxytHqY5MTaZI1zmNeGkEtddO+DW6qc0EkgUtUkdG+xVJbSG8u1Bu990w3CjhRRaFMVFZ8IEkgAm6FBWPJoDsPhJSASkw
bYRpMwJSArR2TBvuryjVO+01KpDAaQxzS0lxqjfHnbuhVj6T6e6Nb15T0QsFhNDTXm2B4a4O0nhwvhSJOG6Zmu7HYoTaugILzQ0gmwBwPhdLEa0uLXcLmx+2YigO1BdOEbg+dk3NyVt663phzx/6W2ZuM6Nu0xBcH6Rq47XdLn439LPhfVahpP2FJmkTb8K2
SL+iXjlhDx/us9ObO7/+vSzxNfhPYeJGfysWFmCTADHH3BpafsKybKDukskB3AXlznmDIkAOxOoKMo8zj+Pc5Yt6rkDSSDxsvOuzC2Qi1rzsoPe8Dg7hcWQ24lYV63Bw6x1XXxeoEhsQLGO1E63GvqzxQr+V6/o3W2S6Q87OC+bB5B2W7CznwEEO4KMann+L
jyR7jrGRHOHgCh2vn9Vw+myBkj4z2P8ACy5HUzJTr5WfGzGxZWssDw5pbRJFEjY7eOVdrPj+PccLi9AYhrB7flKWR/p6Cf8A4FUQZgedJP5glzZg5h35F/qnIzx4721VWTLRDrG5rndZ58jW1pvcbLJPMXb+UjXk7FOe3fhxaWlxBtao7fH8hUtZqHF2r8Ea
pdB+lrGtNE2nq+WGqeB8rTNiNgqjZVzIS+CiDdWNuVWmGWemOBul/wAFbRDtfhUMiItvdu4+l1cWLXGHcqNuXl5NKMeEsmHjkLvswvUhBDRR3Gyyx4Z3Fbt3Hyu3gvaINB+wlHk83N9xw5cURuLTtfdUOzPRp9+4bOW3q07ADRXlM3O3JvnYqMmvFheWeXTy
Oqs9Rr3ElljUGmjXevlcvKzmzOOi9iSO5pcOfMdZF7KgZDvKmZPU4vizF2ndRLmc7rLJmGUGzusJkZ6bNOvXvruq+KUB7qp5dePDIudOSOUrMiSMOa15DXinAHkXe6rKlJtZjI9a+LRIHVsVMzEdG4tewtcNiCKIK1x6ZoiBzyE0cPqRFncLqjz5yacB0ftL
e4WZ7e66+RAWP1V8FYZotLiOxSdmGe2B7UgFLQ5qpc2iobSg9ttVY2NkWPC0MFhIWUSEHtVW26IFFXRufES5jqLmlp+jsQk0p6Ujm+20zACDZPG1eUWi20g0bkKjM0W36TBu1+EWD3V5VjW70jSbVXEpNAXvQVzmaojXPIUc0lgHZp2/VXwt1MS0yyqqrDJB
/cP5XUxfdH8rBHH/AE5Y+7DqH0t/TzvSHNy3wvyYdUbXgKyFurHs9tj9FbY4BJC+Otxws8D2QiVkgd7mENr/ADdr+EOLtuac4ZZZhy47juw0vNTyEyE2uhmzEZDiP7tiuVJuSssnpcXHJ5/pJXlzQNtjd1usjuVqIVLmrHKN9KaTxOc020kEdwm0bIgGxZva
vpTIDB3tIKLQQUWMcAXDj8p/X/6TBquQaXMnc2je4VsmSXs5WZQjegq0m4T2sLdTTX2j6TmuLXNIc00QexVmPekgfSLYy1xHlXpTTjAuYK5V0UfpzhxsA+PKXEaBLXYrpOx9UZob8haTHcYZ3VX+mZYmv57FX4bP6rWvdQG2+9D/AL/qm6Y0StMZ7rYzFLJN
xuNinf68/lz1uM2RiuieCB7b1cLd06ERy6HcO3C6rMJs+ASRbmf6Llvk9BhaTTozt9LK+K8y8tz/AFjozaYG3/l/kLl5XURA46XbHcJMzqrZcSwfc1eUy+oay5pk0gAkE2b+Fnarg+Nc/bb1LqvqEnVyvP5GW5zHMAGlxBJrfb5/VUy5Be42VVzan297h4Zh
NEcbVYdvSct3U0d1OnRo7Fc3wqW7q5gWmJwzWpi1M3cI88rTSnocPIMbtJPC7EL2B7XhwIcLIHb4XCLC0/IWiDILdiVtHn58fbzHczMON0bzpLtY9pBqjffzsuHNjkxnb3NXdwMpuTjmJx9w4VU+PbvUDTods49gVetsOPO4XrXlpIqN1ys8kfddvIwXmf0m
MLnOPtAFkrA6Kwo078M9xijFFPLF7dQ7JzGWuV7Wa2UlGnZg07qaVcY6JHhEMJ4FlONJVDRv9oOGl4KtLK/ROYy9lAWTwjQ2VosX4V4bdO8quJpBLHAhzTpIPYrXE24y3xuqnlFpNF7diNvhPiNJk0dzsrGx2w+Qo1pbO1zR+bcfaTG5fS2fFfiZMckrS0Oo
VXIKmO30MosPY0ul1LJm6rjNM0jpHMjDGFxugOB+ixuDpceDI349N3wQprnyy3HocSEf03BzTrFEC7G/f/vdcXrTvws8jQB7twSNx9LudKHq43zW32uD/i1wEjXgjjekfTh4Lvm08tlv1yuPndZHC1cTbigWHmio9vfxmppnLUuhaNG1qaLCnqelPp143F7F
Vli0ad0rmKbCI1tqwCwixlbXacM3/lOQK2tvZN6e1+Faxm6vbGP3VzEK8cN10GkX8rW+DYOAVLI6d9LqwxiWGvIV4zxpnldMsTOCO267mNH6sYoXfhcyOMhxBG663STpl9M+bCuOXmvjZseI4+YNqBNhenfiNfCycDZwo/ao6jiYjsGA4rZfWY25S+qLrP5a
7VXKmJ1FhwXROPI2+FO3jc+Vz84ngzW4zixxXleuZeiZ72OFN535BR6r1QxucWuFnY7Ly/UM85Hdc+VbfG+L+3ahL1FzZCA7YrFKS8kqkbmir2btpRjNvaw45j6UvBLyS0NJ3oCgP0QV/pPfreGucGjU480OLKqOxRrTUCLFpQOysApT06PwjQIG0bVzfhFs
ZcQ0CydgPKjRpNFVJoHbstEbnR6izT7mlhsA7Hn6+1S0K1nha4nHofT1Rh4VL4i07Lqtx2QTyRPJAduyhsfIKqlxi2xXC1jzsOSbYYMh2PKHArrjLbK0i9n7/quRLDsR+ySGV8Y2O7eFUa3CZ+XdfG3Jxw8fnZyuZNiljtuDwmxM4xyCz7XbFdAaJmEDkbhV
plq8d/xwJod+Nipjt3o/S6suLqadljEOh/2ps027bjPkY+lwdX2qRGWu2sdwQu3+G9aDhYHQEA2NxsUaVhyMDozZQY3lq3GEOr9lQ+ExyeaRY17KGM0SlvYrdAw36gaS1v5j4vZVyw2wPHZaYWh49t0R3SxZ3I7YtElHjhR8HscK3Yb/AEWtkXqQNd3b7Srx
Ds2StuHJ2OXLk1VeC31Iy3wjDi1Nk4ZH/kHqx/Y5V2FF6GWY3cA1+i29ShOP6WWz88DrPyO6WnNnn+2p9svTMv0Nidlxv8TSiSU1w7cLRnythyZAw+0+9v0Vxc3JGQ0aiTp8KG/x+H9/yOVSfU7SRZI43UeKN+UAdknrFpEI6dkA5wGizpu67X5SGyltKBtt
RcUW9xfKlNoMGmQHSDvwe6tIOkfBtSY+o97tDGajdMbpA+h2VkNPj+RyiJ2UNsccLQxls+RupGwbg9k8Q0vorSJ7J6fDvK6WC1rZfTDw8EAggEb1xv44WdkXLP1CuhBjeHeFcZZZbmm3Ix9DtYHKaEFj2yN/tN/oupHjjKxNuSLH2qcWBzJdI9rmmwbqkVwZ
cu5Y9FA1r8AScgheL6plHCzHtaaaTYXq8Ob0sSaCRxse5pPcLwH+IJxJO4A7grLKuX4fHvksvpz+oZTpiXXyuUTutBdYIKzP2Kwy/r3pjMZ4Gu6sa7uq2SNDHtMbXFwABJPt3uxX7b+fKVrqNKZdK21ObYVVb0U8Lv7Sr5YnxtLQWkODXHSQfkb9jvwrvnyL
VAbwNQO17dvhXxs1NpVtYasDhaom2LH6p4l2U+mWlAxWLC3mAPZarbGRY7HladT2oigkdE6T03FjSGl9bAm6BPk0f2KsYzsrGMayVjpGOfGHAua12kuH3Rr7oosGu6FfCeM0JXrHyDIgDh+dm4KuYW5EAePzDlZHxOxcktP5SpHIYJ//AGuTleJ7ngMjGq6G
3IXOli0P1VsV6CJzJQWHnkLPmYTSXaAdJ4vlXK14uay6rhOZR+1fi5T2SNABLrqh3TmEkFpG4Wd8XelcehLM55d7Eljmk0uNA8JM3EbHIdJBB4K4kM749r44XRbmerDRO/lX7jK8dx9OlgiN7GtAIcb1Enb4oKrOwTHNrr2vWWDLbHkHTYaTtfK7jZGZuK4b
WBf0lPTlz7YZb+nnXQEOLSFnfAb3+l334wkZqA9w2KomxHBhA4dz9jhLTXHl+q5ePHrYWHtsU2LEWSujPI3C1wQ6Z2mtnbG1pyMUxvZO0d6KnRZcmro2JARNoIpsooH57LfBjAh0bhV/6rRGxkuBpa0a205pQ6jIIhHkN2Dxf0e6bgzzuWWoxZMYjEcvdvsd
/sjm5jHYoJ3DhpcseV1BsrHi6Dx+xXGmzi+BzLS234+G562x505sNJss9t+QsOhxY6TbSCG/mF73257c/wDKeRxeTap5bfcLN7GE6wr22w+QqwboUBXcd/taKuj+hSSMYzSGh2oC3XVXZ4+Krnvamq2FbKt+9bDYVsFe33NSObfZFLanST9KNB/ZWNBNtAJ7
0PhFrLcOBq23WdRaJZqbabH9k1EbOV0UdOcwkGjVg2CmkiaGtDWFrmj3HVeo3z8bUP0RGXb6XenRB/ROYtJB5rlX47BNj6q+CrI4tQ93/wAStJWX5EjZqjDxy1aPSpwcOHIYrdL9LuOCt8WOSHRHkbtVSsMuTVdL/D5a5zoZCRtbaF79l0s3propWzMb7TuN
v3C42EDDMyRvLTuF9EZjx5nRtQ5c3U0+Cr34eR8vlvHnMp6rwHVSYoPUjslgvb/Kvn/Una8hzuxXtuv5BhMjGuLbsUDW3cLw0/ue4fssso9j4OGsdsDhRtI8am2Fa9vISsG5aVz3+PR2zVRVjtT42g1TBQoAd7/VWyQ6XGjY80gweVGvpOwi3+wuhC31GfIW
LQY36hx3W7G9jgex3V4VNoGEsd8FXQs0Ovsuh+GEsdjgpI8ctJa4brSTVZfkWMhMbgDRBAOxvlPJgk+5jSbWiANcGRmNrKbVi/cbO5vvvW3hdHGg5jcF0Y+UXl04TcUuaaaSB3rYKp+I+J2rSQvSjE/DPcCT6biNQBoGvKbqj4c7Ie6DEZisOzY2EkD9TuVX
Vpjyyx1eodObPiOeGkyNogg8edu65Aw3TwGh7mr1vS8mDNha4EaXj+fCzZ+A7puT6jG3G9c0r5jg+Tccvx5e3kbkjN/3NO66WPM2dgB7p8nC0yepVtfysrMWaKRwYxxaCBYGwJ4/da4vTxyx5IfKwtLvVaLHBpYpsQB3w7uutDMQXQzAg8EHsU4x2zRuZ/cO
FvjG3HyXDxXlJ4Cw3XCRltO3ddvKwzRJHGxXObi29zS4NrcWjT0MOSZRkc5zHWtWPnviI32Svh1MKoDDVEfSPTSzHL27UPU2iW/7Xcrt4npZkJZYvsvFmw2wVt6f1OTFlBJ2TcnL8bc3i7s+JocQRV/6rTC5k+GWOq6o/fZZp+oMyYNTas/6rmnPDJXaLDXD
gnuixyziyzn+uxi5QhZpP9h/hZusZIOG9jTY/M1ciTP95dfKyzZhkjLCb8KL6Xj8a9uzC/JfqIvZVNJe4gmr8pXiwfhW44xjiyukkkbO2vTaGgtd5s3ttxsf0WW9PSkk9KJAb1fulBABbpBsg6t7A8eP/padIc37VOjYju1KjsEbeWFCZn9MP7t2KtA2D/Gx
WktDwwFjQ0tLSQNybuz+/wCwSRc9OdG0sk0uBB5oitinewt47KPjex5Dr1N238LQI9cd+FG03PTDp0vtXCOwR+oTPh2VkLC5vyFKbl4LE3cO/dbpImmNrmWTW9+e1foqmR0+uzuPtdDFh1xlrgd+ERzZ568s2DUWUYiQWu4K6og9OQOHDtiVglxnMdqGzmG1
6DEjbmYQcO4/ZaYsOTPX7OcYNJDq42K6sUQewSx3bDRvmkY8X1Ge8b/kd9+V0OkxuilMEl6Cac3sfn+VWnHy8vjf8BuBRErQND67913un9QGP0ybGdVjdp8JPQZAyTEe5t1qYR2XmupdR9FxANditHLjL8j9XnP8TZPq5j3N4cd/grzT2DTqsXfHddbNd687
73srniMlxaeQssvL6XhnTCRkdFqGqkrotTWBsYDm3ZFku3/6Nl18fFY4HUef9Vnfj6HkBY2KuemMRepH8hUGItK6EcfpyV/aVfJhayCNIDiASeB8pa3C7uayPW2lZjN0P9N3HZWiExvI8Hnyr34+tmtvISkK5On0wi/TfweF0ZunFzdTRuFyMBxkHh7OV7To
zG5sQYfzhb4+fDzufkvH5efjxS4cU4Lq4UBmbp4e3j5XVyeiuhd6rG7d1ZBhBn9RrbNbb1RWmM05b8mZTxTRYf46EMkA1NaGt2A2C5mV0l8EhaWkeCvZYWI2aMTMHuH5gurN0iDOxRYp/lXlnjj7cc+d0y1XxbpnV39OnDHOpj6Io3RXvsLq+N1fpxhkI9Qd
74Xxdsjhta6nTurzYkocHH5XFjlp6fyfgTk/bH2+oY+KzIa/GfWocLBk9LcWOYR/Uj/kLkYf+IrkZKHe5vPyF7CHPgz4GZDCNYG48rqwu3nWcvBd308nLiu0awKI5SxZXoO1OaSTQButJv8Anbb9V6OfGj9YltaHrkZ3TTG5zSNitnocXPjnNVc+OLJiEreH
7H4K4+bgFlkD8q09PnfjyOgk/Kditr3Nd7X7kcqvbXHK8d/x5tsdO+HKieEscDvQ4+F3JsLRIWj8p3aUjsP1oTtuEnXjzRw/S+NnKh0RFhdUQHeM8jhVy49t1gbjlDfHlY2yPjsB2ocWP9UkrzepXOh3O3tcqxGXNcw8hL/FyxmdvtfPCrDrHyFcYzRHcKgj
S8O7FZWn2K5tOvsqyzS6lt9PU1JJFqjvu1Z1HcsDdVtRfFpcH1twUYRpIK3ugEkfw4JMcs9Vgjh/qFh4ctEERcx0Z/MOEWREx7/njNFaGs3ZMODsftOJyyY8uD2snrY+16TFbTixy7xx2St9IsAbKDvvuf8AvhckY74XnUPdGdLlNjPHk7TRZcbSeFXEwQzb
ix90u0yASQ6gASBRWSXFv4rv8I0jHk34qtuPqaQOeWrXjsFte0Gjzfnujis1R/Lf9Fugxj6umvbJu37RIxzz14p5cLXGJGi7VvQ2+hnfhXbsk3bYrfuP++F2OmxtOO+GTZrh3/72Kw58PoOEjDpfGbBHkK5HFOTtvjdqTp7YJmvd/wCOT2u/2KpmLMeQPNBz
Pa758FK/rkWZ0oWQHEUR8rzOf1ovZZdbm+13yPKtnw/H5OS6ydnrXVx6DJGu98e1+QvI9SzTlEuadzuaWXL6g+WMtslZMaSyQd1G/p6/x/jThxWgahq/dWTQtMTXtaQ4fmN8+NlGN0S/+1y3xQi9JuiN7Uts+TTAG6om00CibeLs8V37V/JTtx/VYbHubz8r
UMT0ZzG7Zp4JV8cBjdqrjn5ChhlyuccTU0it1fiRCRpjeNxsuo7D4e0W0pX4ZjcJowdufpHpj+eXw42XgPjkN2fB+EmO3S6iNjyvW/gW52JbR7gLC4kuA6KQ23g7hKzXoY/ImXisL8d+NKJo7ruPIXqOhy6HxzxG2lZMLGbPH6Lhv2VuC09JzfTl/wDBIf8A
9SnPFc/Ln3lx+306JsGZgCRoBse4LzeXK3p+QRdsKzs6y/prizV/TcuB1rrAlLqdsVrLp5nx/jZ3PX1XrOn9ehxcgO1AtPIXXl/xNC14fGQI3fwvjR6rI0kBxVjOuS6C0uNJXV82O/L/AIzt5eZqkzVNNtuxzwiAuePf20QyuZwV2ul9alxH1qOkrgtV8ZW2
NLLDHOar3DOuCSMHUu1hZsHUsb03keo0c+V83ilc3grVi9RmxZQ9jjst8ctOLP4Us/X29j1DpxZ/WaN27O+vKrfA6XGErPzM5ruEcLr8WQQRqoDcO3NVvwr8XJZjZpjcdUb9wfIWkrl3yYeMp5jHE/WwxP8AzN3aVsYxr3+oGta19AhooBDPxGwzXHx+Zh+P
CfFIFavyScfaYue8d4sfUOmmGQStbt3WZ2JuDXtf/BXrIY2ZuI6J1F7NvvwuS2ERSOx5BQPF/wAJVOHyLrX8eblwiHOjI3G4WSSItqQDjZy9fNgieD1Gj3s2K50vTSKe5v8ASlOknwf+lTXVh8nceeyIKAe0bHlZJceyQBs7cL0jMLeTHcLLTQJFWOxWN+E9
ofCQQ5u9LPJrOeORiixR5GyufBoff9p5TmEwztkr2u2K6rMdro92tfXAdwVntGfLry8+YHRylpC6nTo/Vb6Z57J5sTVj6h+ZmxPkdlXiyiGUO/dSjLk74+F8uH6Uwkr2O9rv9k0GHUr8d+wfwflbpMiGaFzSRThao9ZsmKHX/VhNH58FbSIxzys8tGFiGaJ0
JH9RhsfYR6vgtdBDmsj9rv6cxHY9ilg6i0Txzg0Xe1/35XRf1CA+tjyEehkiiP8AK5VqaZ5XPHLenJ6VFUjoH9tv0WrJ6W6Nx9qzwztikBJ98R0O+R2K7wz4cjGFka2bH5SkRyZZY5bjzkWMcfK49v8Asu1Hh1HsAS2nsvgrLlSxlh0ndvHyEIOusGIISBrY
bB7/AEp0WUzzm4syOoNZH6rKaTyB2PcLi5PWvUJGrdYupZp/Ev0G2P3r5XJJcXG+U3fwfFx1utoznsc4NPtd2WZ8hc5xcLsef5SgWKRAsX3Cb0JjIrew6bVLbZIHLSQf0Suj22UZC10ceMTw0NzyFvxIy9lH87P5C5vSpgyUMIB8WvRBlGOZjQAOVLy+e9bo
/wD6f+KxvaP6jN2/8JcfGMjPy+5q7uBAA5kjN2O3BV3UMFuHO3Kj2ikPuHgoseRl8jV6ubhYbS70XAhjx7SexV/4FsbjG8ALXKIvR1MIAduD/lK5Wb1gSQ6jtLH7Xj/dRWEufJfDVhRNws9se7opCNO3ddLrHQ4pMb8XEAQfzAf6rxs3XBLGWOduNwfldDpH
+MtETsXIdbTtulKvP4/PNcmPue1AAxZq4o7K/qD4svD1bawN1yOr5zDM4sdt2XMb1ZwBGpKV3YcGWes/trf1B8mM7HkdZjHtd8LizZJdsSbtJkza5C4Kgknfuq29fi45j5WBwBtzdQ32ukoKW0QU9ulUG7HdQBW7aa073zf8IxsLnBrRZJoBZ6Zl0gBtBwNb
3/srGKyTGmiaHSMIB7pAKV4/4qU4TApB33sJ2DUaHJWkqtropnRm2mlvb1B7otJO7d2lLB09hhJe5w7kg7IwYTBOddmN2zQeSo/PjJ4Y5Z4V04euGfEbE+g+Pg+UG9UGvdxDSbodiuJkRHHyHMHHI+lVqdfK3mW5tE4MfceyxevmB7Zmu3rS4eR3WrPzo8nT
kQmyfC8O2chunve5tXRZsjGFmq2nsqlY5fEm+0eywerMEgc8ine13/K6jIoMhzorFPFtK+cszXscd9iulhddfEWgu3abBS7OXl+HlPOL1WXjNZpmAp8VNkHkeVXnYLfSblxbj+5YMrrjZofUB3Ipw8qdH69G5rsSY207C/Ci2OP8fLJ2/jFk47HuczgSbt+C
skOVURjOz49v0WzOIbkuia663Hx4XKz2OjlbkDYO2d9rO/12cePaarTBmsc97ZHFrdJs6b/T963XJyptMzw09+yR8v4jJjihu3OAJ+FtyumagHQm3Dlp7rL8mNunXhhjjfLKzMcI2042ORXCsiynBxdexFEeVmbGWuohWMZR09l04uqY4nM7gXAHYouzHOh0
2bHdI6M0qi0gEjjurq9SrRmv1BxJPY/IVreoyNdbXbVR+lj0/sUm7TSkumNdGTqM8ji9znOJO7ibv9VjfO4v1ApWk19I6N7QJjjPRXEvO6hZbdVi7qlcWNJIYHAUK1Gzdb+O9oxsu7HZEOXSto4Ks9M6r8p2x6TX7K6JpILQmm5aZjDVj9koZYruFrDC4EEe
5qMkPpvsOa75abCms7kxBpY8PG1Fev6HIzLiDXcO2PwV5t8VtscFbOi5Rwc4NkBDH83/AAVDj+Tj+TC69x7fBP4J7sWbYHdhPYqnq3UmjFdGTbTsVj6nntkx9BdUjBbXeQvI5vV3yhzHHfgoteTw/FvLl2rYOuvhL4HuOlcjO6i58pe07nY/K58ji512kO6y
e5h8bHG7R0zibspXOe1xuw4cg7FEsI2qlKskkkk90tOjUP8AiHyNpziaS2t8MeHHiSiYSDI20AAV833+lz3EajSIcknobQGyHJTxMMjwwclPZ7SOGSbVoaXaRqP0rH4c0MQke2mnv4+10MMenUNgDknyVb1SSN8DYyfaD2+FjeT+M+93pjgw2SAMIt12Stb4
YcFusN3croQ2BwYdzyftYMp7p5iXcDYBZ3Ko3bXRxB+Jxner7g7aly8rFdjTFnLezvK3R5P4eARt/NyT4SMgfkvMsxqJv8qsM+oxvWueGgNJvfwtbMf0GiV7m/FG1sOHDJGX6dIHFdwskx1Al112C0z5dzUVc9+I3wu/ENa0bRjc/KrfktfnMAPta7T9rGMl
0cOiPkncpIWP9UBu8pO58Ln2z6ujnRiV7DXHJ+Fjdj6Y9RNXv9BdbQAzSFjydLpWxN3cSL+AtJyZSeKMc7PEY245DGyv9rDv8q+PD/EW5h0NB5paZYTLob/a0oz5DMSEMYLdVNCf5Mt72fe305ssTopXRu5H8quqK0Zsgc1rzu+qJTwAZERBaAGj83hbznni
VrOTx5ZxM9rdN7JGve2UFpN2nczaxuPKvMYMDaa22ii4Cid7388qs+TGTcFuMWMlfkukbqsmtTj2asWfk+rYa46eFfETpOPEPe8W8+PhZp4WiYRV7RRce64bbWcklXdMDIf/AMmUgXs34C7bHhzQ4dxa83lSGVzYwAGNFaQu/AC2Maj7iASnE5z7MY4rtzG2
TfHdZ34wAGmyrMib062sm6A7lCSYsiAGxvf4W3HyXC/4WNsVGLUy6+1Q6EfoV0oA2TgUHeUsuMWktK9CWZTcaTk05Qj7ULCR8VtvuOVulaG0e/dD0t7rY8peGndijZ2Vwi2qlbHjavcx23yFZocJWRgb8k+As/y4a3srnFUcBe9rW1qJoWoYuHAbOW0xtI9o
otQjYHB0d7H+CnjyY5RHfbJ6Zc2u44V0TLbq7q9kQDXatWsEVXHzaqyZosBhmlPsI4HP6BXvXmp7b8GkjNCVv6ovY1ztTW0x/wA3RU6Tl/joXF8YZqOwvt2VWT1DHw8ce5kjXv0tIPzv+1LO542dt+GN7b6mZHzG4c91bktidjxhsb/XZYe9zr1D+0AdqGyk
c+PkRscyZluIAs1dmgVu/DF8TiAC5uxo2D+vdR4vpjlncfbi5ea9+O0F3uZsCuPI4vcXHkro9QhdG4n+1xS42OxoGtup7u3woyymM3XXxyY47c5kbpHhrRbj2V8cDonF8jCC07AhacaD0M0NcRt4UznSOlcCQAOyyz5PqNbl9QJI45oGz7DQQ0A907sKJ+QH
gWHe8iqA+PpVGN74WNDeewXWgDRAwVyFlMqztsVyY0HqQzOaS9pAFf7rDP0uN2XKTIGNeLjr/N/x/wArr7VVLNkOjY3U48bBOWxMyrnP6K8NjdDINVe4k1R+Fb+GZjUyMagNyTyVsGTFJCWgmhVrNPOwRlrN3FK5WxW7fbnvkPq7O27hGeZ8gLTWmth4SiMF
/u4vdO8DbS3T8KFtj52RW4uGsjkrC7KaGuc1pJHBKpJdNNqduew8KxuNbaJolLdEkhIpJciU+4gd6XQ9SWTS1zzobvXlVRsbEwMaOOflWXpHyUirayQyxmNx35+1jlb7nD9E9/Ky26WewaaNvtVtMi2Foa+zRPYLXi6Ihq/M93dZBUY3O52TwytbZcdvPhEo
sdGab04S7+48BUYkWkl793uNm1nZll1ue2xq9v0ro8pvplzu38p7Tqxfl5LcbHc+6NbLlQysyIfVD9V832WTrGZ+Jm9Gz6bDbj5K580tY2hhI1CiB3HhRc/LXHj8O5pEsQeHBzOxBsKzUTGIYwQDz8rzjs+XHibBFKWt5dpW7Dzcuml0g48ImcO4V6FsAGM0
KTubDjU0bnhcqbq0zzpDtGltGv8AVUw54ADXansJob8J94jpW/Gf6Je48kbkozMDI7u3v3tceXKOVk2CRCw0B5PlamZOl0YldUbdgUu0V1vtrx42seZXi9O4HkrYyZ52J53cVT6aTIyW48elpDn3VWr9I9mllJn180CAromuna1h/KN3fPwsEckvpkkAkDk9
ytTskQ42gA63Ci7ivlLYsdEzNibq7A1shmdQLYdQ0uN0FxZ8ggRlptt/ulmeHN25vc+Fc5csZqUpgsnmkneW6qc/k1wFs9Ssb0waI2vyFz25AMrGsHPJWoupRMr5/wBVY345DYWhxAJ4Fqt2Uxs1NGr/ADOWEudTjZJGw+FXDIGtJPFkD5R2Lq6T+ows2FuN
1sqxkiASOcRXO3nwuSxkkk2oWBqvdXvdpBaT7W8BHY+saPxkuRMZGuINDvsFzc6UZMxMsmpzTpsq8y/hoBf5nDYf7rmFpO3Y+Urlb7q8Y6GDmPige9jiDFs3Zcudxl9Ng/K0V+q3zRlmOI2bCgXFUMx7exgPucf2U/4qanl08b+pTgKa3YbLq4s3oMMglLXO
9vP8LnNe2JoZdBoVOU802nUCdlUumVnbw6L3+pBI6QAjUKJWeBrZclxc7SGe5Y58iSWRkFkNBF9rVrp4oY30bd3Hkp9h18NHrepkPe1ult+0nkqqVpLjbrJ3XPjyZNQJO18eStkh144N2SOUtnrTTFKKaGNs1V2t8btMYs7n+FwYpHQQucz3ath9+VuZmFuP
qmNNaLPwnKm4tLtcpOh522u1lzMqFrRjlxDmEWa2tc/B6xN/VJaHN3oHt4WUSveJ5ZPzOs7Kbn/FzDz5dmPIYQ5sRB0+11G90gZva5XTZHY7nSPYWsd+b/ld0NBGxsFPG7LKdWcssqFhJ3WgM3TsYNW6pO2GKNsbdufKYuAJqtR/hY25gLD/AJvCBm0gucfc
7soaaahK1hu/pIyR0r9V00FYBNredwr45K3OzQg+rc+QNYSSkhIa0uO3+yziXXuf2Vc8+2kGh3QUiT5duvUGjtZVORlOaxkbXUHGzXdc2aUT5GxtrRt8pJZC19/3f6KLWswdaLNdqLNVit/haZcxjccBpBPYLi496djzyU8sgiYSO6JSuM2XIyCXu3txKTXU
JDdzW5WYvskq9rmiMAcDclS00ZsWzSdyV0mvbGz4AXOhJcQT52CeWcF7Wg+1u5PlNNmzzznQQPzP2pXRkMx7Bs1V9lzjIXyh10T/AAFqbIHt0A+0CkDS3GcLLz7WN2aPKUy/icsAH2M4+SsuTPREbeAmxTpr5QNfbonPyIngRvNRt0tHISwtOz3uJeTZ+1WH
C7UEwLqB4TTp0Y8xwIDqLQq25X4yVzeGs5K5uRklgLGbuP8ACMB9KLTfu5Key6/bozzai2tg0bKt2UwsLGnvufJWGbIIHNk7BJHJ6ULnnmkbOYtDsx0E4r83YfK6kEznta5x3A3A8rz2M8uldM88LfFlaD8FKUZYujPPpaWtNOKrjlax9E32WWSUOeEjZQTd
q0zFu/FOLzXtaPCd0o1tfV/a5jchrpNAd8lWzZTKa1pS2OrTK/8Aq26iaoDwqW0HAlUiUHclR0uo2g9NJlLxueTatxnNa4yO5ugsAkHF78pmStbd8oLToOcC8nyrRpe7U4bCqXNZOdQNoZOc4Ne2MjxaNl1bntHrl2/m1nkIMhJKz/iXtYBq2qkomLiB45Rs
5i0wsD5KPAW99OipprwuaJ2R0Gncq1uR7NzZTKxe6RkEY1bu/tCzZmUZINJIAveu6578p02WXOPt4akyZyBpHHlTaqYpC94L9IockqzDe71n7WDSzxzVA5gNE8lCGd8RIB2Oylpp2A6wQQrIp3w/keQAbq9lzY5XOfqur7IZeU5g0NoWNymjr9N4yDK5xLiX
HkrXh5hicGPOprjyeQVwsJzy4m6b3+Vu1pylcfpl9Sjdqp85AJv4AVTpaaTapZbjbjsOyGkjXC4tbZO5WgT6yAVg9T5U9WtwUQadI5IjFdysOTlF/sYdjyVmdMS877lVOfQKNiYn9TS6xwEpk1OJJ3Kp1IA2VLTTpwPqPlUZMtuq7Vfr6WUFQX2STymmRZqV
rHbcrLrREiFabRLoYa/MePgKov2AVAkslQOqygtLi7elcyXSwgLJqTB21J6GjB1usrVC+mrEHUVYJKbQT0VjS+Yng7XSWOUMB33WZ0mwA7JNaNDTUJrk1Hcq1stNq9ysDX90RId90DS6SYF9dglkyHSe0bNWYu3Ua7dTo9NYnAAaOBt9q9smy5zXAOslWevQ
2T0LGyTIc2MgHlASlsdX23WJ8urfwj6wEaC00MmDC891GSl0uorFrJ2CZstDbZI9Ol6vykdkOLqvusQyLKgcS0+Sgura2e5CbquErsgvsC6WZrw1p8qRur7T0NN34gsjAvdIyYuHOyySPve0hmOmh9JDq3uyreADYpNHke6j37LnRyho+VGy1Kg+rqa/6mq0
rpj7yXcrF61oSS+077lBdWmKUF4KmRIC4VwsLJdJsFMZdSR6XhyLTbgs4ema+imNOlGNJtVzuYT5JSNl9gFqiV++xQmR0YXtbGK4SzTO0uAKxxy8N3NKwvBad0DSgyb0kdPpBrlUa6SOdaa9LmSkk2U5l2WQOpHXskNLvU9xVb5LKr1IEoPRw5MHKkIhyZrr
2SlyTUhaC0fUoHJQpSNGsaUwOyrajdKpCPqTB+yptG0wtDgjqVNqakFpcXWElpQ5TUgGvZKXoakhdukZiVA4qvUmB2SM1lHUlUQAc9TXarcULSC3XSXWqiULSPS4PtWtdsqGbq5oTkKm1bqa0qUlMljnWEmpLqSuKR6HUoH73aRAqTX+tSQy6iqrQtIaXh6c
OWYFO1ycGmgORDlSHJg5UlobJSbUNys4cprQWl+sA7KxsmkLIHbp7QNKbtBBFNQKWoSgCkBtLaKVBmBQQRpAQFEFKmAQDt4RQBpS1RCECULSkpAdW6YFVWiCiU1toaktpSjZHDlC9V2l1JbPS3WlJtV6kwKWwITByVRMLAVCUjTRRJTIHJUUFJk7oo0iAkDM
CuCqZsrAVcJCUhKJOyrKLRBtTlKiAkY0hScKEI0FRalpWpaS0ChMEaQQDtKNpQimB1Ia0pS2gLQ9EPVQKlpbCxRGlFRFKATUhwkaKUoimAApFRMOEEWlAE4CiNAqiiCAlpCiSgkaBGkoTXsiALU7I6VKpAJ2SEJypSkyBO0KUmApEhIojWyICoFTHhClCNkA
KQRRAtIAoEdKmnZMCoCoECEBLUrZKSoCjYGk4GyS04KIERQtQJkBCVOhSRgAjpRCiAWkLpMUhQEJSqUopNEQUELQGm0FFFaQQpMlQYJr2QCNICIgpUQgHClKN4RTSUjZISmJVZSphalpSoFJmGyKA4UQDAqIhuygCYLVqUn4URoAGqFqYBQpkU8KDhCkRska
IJgLR0pgqIUpEBAMBsoQgDSNpkUhIU5NoFqQVd1BwnLVNKnRlCccJapEcJwCmCUFOE4SVsgnpCkwVRGkCkAKrKYlKlTApbRKWlJpaiCgSNrBUQCi0QCVMpSDAIkoId0AQN0wCVMEQjBAooJgtJCFaVW5TTIUESlUmIKYJAnaE4SwIqNCiokUGyICDtkBAVCg
ogAmCHZEBAEBFEBAhMg7JSaTVskdwkYakQ5Ii1LZrAnpIEwVQgIQpMeEtoCabU0ogpgEgQNTgbIgKVsnotgpSiITAUlITKJBSQlVpCrKmqLSlIohIE0paVqBCWgtCNKAKWrIEEbQJQEQpC1AUjMiELUBTI6BKFoWgCkcE1pXHZAVOO6W0SN1AFmoWq1qrATh
VCWNKZIOEwVElocokKAJgKQCYoBIDSgRCiYEbKFAKIILSOTEIdkjVp2hSgiEoYpgUqI4TIUh5TFKUBArAqgrG8IgOCilCZURSoESEqAiCKiQKeFW4Kw8JSkcV0iEUEjRBFBILilRSkqiQlKpalpGgCiloFAG1LSpgEgYFRTsoEwiUpidkhKAWt1AEVLUgaRC
W1LTCwFO1VBOCqhGtS0toEoAkoA7pVGpbNa0puyVoTdlUJAigFEEBSolLaRlPKLUCo1IzgJkAdlCVRIeEKUtG9kgUJgUFAgGtMCkHKYJwjKUoEUwUhKrCEhCAU8JSnpKQpMlKJlKQZEpT0hSkHSkooUmCoBMl7pAVCpaCAgCZAIogG0CVEpKANpSVLSkpGZR
AJkAKUCiFoBwU1qsFMCnCMChagQpAFFo3QTtCcB2ogWgE42VRIUgU6QpghSlEpSpUCFoqKQZpTDdIE7VUJKUpNSgTBQEwCNKIItIhRRBmCYJAaTg2E4SIIpSmEKQpkCpBVEFLSNKSpkpSMShahKCAiCiiQAoIlRIC1FAI2mAKVFRIFpSkwUIQYIJkEAFFEQg
CAmrZAIpkIUKCiYQKxqUBOOE4RgE4ShEKoQpSEyiYVOCSlaUlKDgAKEJgEaQFYCdvClKAUgGUpQIhUQgKEIhFPQVEIJ3BLSkBaYFKhaDWakpKANoFBDalpUUjAoWj2SIMbQQtS1IRRAIoCKKKICAKUiogAhaNIFARAIFRIzAopQjaCBKSiUqDTlO0INCdoRA
ICKakKVECgCiIQDNCYKAbI1sqSigKiCAsBUtIDQRtMAUtbplKSAUiiApSAFIJwlPKYRFqCYIBhwoFFLVBKSEJ0DwkFRCUpykPCg4jSikHKZAQqKKIMEqJQSAJU6BCQf/2Q==
]],
    aurora_Dn = [[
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
TWKqWjCIqtMqWBVGjQBMTpgP/9k=
]],
    aurora_Ft = [[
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
2Q==
]],
    aurora_Lf = [[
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
]],
    aurora_Rt = [[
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
]],
    aurora_Up = [[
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
]],
    aurora_board = [[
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
NbXWyZGoGlymlBQo1H//2Q==
]],
    galaxy_Bk = [[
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
]],
    galaxy_Dn = [[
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
9xICWamcR//Z
]],
    galaxy_Ft = [[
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
]],
    galaxy_Lf = [[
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
]],
    galaxy_Rt = [[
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
]],
    galaxy_Up = [[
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
]],
    galaxy_board = [[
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
PrSyHOfTtUG/B64qUSqy428jvV83Qdz/2Q==
]],
    snow_Bk = [[
/9j/4AAQSkZJRgABAQAAAQABAAD/2wBDAAcFBQYFBAcGBgYIBwcICxILCwoKCxYPEA0SGhYbGhkWGRgcICgiHB4mHhgZIzAkJiorLS4tGyIyNTEsNSgsLSz/2wBDAQcICAsJCxULCxUsHRkdLCwsLCwsLCwsLCwsLCwsLCwsLCwsLCwsLCwsLCwsLCwsLCws
LCwsLCwsLCwsLCwsLCz/wAARCAGAAYADASIAAhEBAxEB/8QAGwAAAgMBAQEAAAAAAAAAAAAAAgMAAQQFBgf/xAA4EAACAgEDAwQABAUDAwQDAAABAgARAwQSITFBUQUTImEUMnGRI0KBodEVUrEGweEzRGLwY3Lx/8QAGgEAAwEBAQEAAAAAAAAAAAAAAAEC
AwQFBv/EACMRAAMBAAMAAwADAAMAAAAAAAABEQIDEiEEMUETIlEUQmH/2gAMAwEAAhEDEQA/AOuRB2xtSto5ufcpnxcFkkqBQ4+oNUYypePHvcL5jooaNNhXIPudfTDbsxnlZydNjrKBzVz1PpuhXMgDGyJxc+1lenZwZ7fRmPpq5juCkj6HSOxaRsLMTyp4
IqdpfT3RTsbp1H1KbTsqNzuXzPP/AJ75TuXDPTyWvx+7jddvOMHaZ5Zl5M9v6rpWOkdsYNrzxPHZcZDmxPW+Lq5PM+RmMz1KqN2wanYmcgqpVRtStsdAVUqo9sYGMEHnuIuo0wAVNzAeZ1NNpCMDY26PyPM56fFw3ibF1rMQDM91/RphpfZz8uPY5XxF1NWp
xFMp5BDciBkc5Alqo2KEG0Vf2fJ+5on4Q16IqVUZUm2UIXUlQ9sIpQuAAnIxwLipdqsWBA55rqf6QKh7ZNsAAqdD0vYuUlqP1MdRmzJgylWVkcdQwoydKqDy46ew0i/icRKLZmjJ62PT9NsJtlPScT0/X5U2ot2B2mP1TI75uu6+Sfueb/B23NfR3/zdc3P2
doeoDPk/E/JUY80Yj1H147URL2g9LnM0uoO1lblFFATNq0JylgKXtNc8Ge3plrm118A1Gc5cpYGg3NRFQwhN0Ca5NSbZ2Lzw5W6CBLAhhZYEKIELG5XXIwK4lxAKFpb5odf1MECEBFRggSwIQEsCKhCgseuIDGSYsCHZIqKjgFcywJYEZjx7m54EmjSAVbnX
9Lwp8XNEjrMBTwKE26Fgikkiukx5Hc+G3Gpo9dpbcLtI58Tp6fTl86nIN4HYmp5307VnFl3Mf/5O/g1yuV2k2etzw+bOk/D2eLSa9Pm9QSI4rBKz3aeJBVSLasCODD2yqjojo6VlahkUWT1E9HoFbEwcHcljpPNaJk9wBiJ6PDqMeLEMW4U3Nzh58ueHdwaX
6drFrcYzhRyrd5ofCCpAFieV9xw4dVPx5sT0Gk12/ACDZnmcnE8+o9Hj5FrxnO1mL2S9i0PieTz6YZdWeByZ6n1TV47dd2wMbH6zyrahTnI3cXQnofGWpTg+Q82GPWenPiyHbyJhZCpogiewwLp8iLlf5nvca/o2LOXAVds6V8rr5o538bt7k8Rts1KZCjFW
BDA0Qe072v8A+n20ql1sqZyDhJyVySfM68cmdq5ObXHrLjFrjtCa4izjNE1wJvONUxdrEdpMC5MBJHMO8VBYvhx9sqqm3Wab2MtCqPImbbNFqqmbUcFkEwds04EVsoDdDG6rTDT5CrXyLEOysH1cph2yqjdsm2VSRVSVGbZNsdAXtkqM2ybYUBe2G75MuQ5M
js7nqzGyZe2XtiAdo8zY8oA7nmajjVnYk8HmzMC2psdRGrmZST9VM9ZrqNM6ijLyYnxswX8pjPbOTBY7CjFDIwTbffvNGFgMJFiJ1AozNhz5tOmZMWQoM6e3kA/mWwa/cCLAhkcmWFlkABZYWGBLVbNDrFRggQ3Cbv4YYCh+bz3kqWBFQBAhAQgJYWKjgIEs
LDCywIqOAhY7GwU8iUuMlSwHA6nxIFkv0peDHbdwOkmP8w61BAjMbbTwOZH4Uvs7GnIVeTyZ3dBioqSOT9zzGmxsxDMeb6T1no2AMwfIxP1PN+R/VHofH9Z4orUErOvrtA2I8D+055xm6qdmdrSqOPWHlxmfbBKzZjxAkjuIl02sRUtaJeRWJij8Tp48hCgv
VTnqFptwJaviQeh+5oOS1APYd4tejz4dPFrMa4yQ3Sc3F6tm02ZijfEnpEsVB+JmdgT1EnPFn2l65Nfhp1/qB1YBFg9xMF+Y32ycRfcvBAq+f2i6m2UsqIx03p1j/wAXlGJE3UB4novQtaz4HVh8Qes8wgUmnup6T0TLhwY2BYcj95z/ACMrp9HR8dvt9nby
5NPqtM4K2a8TwnqeI6fXtQ4uxPTNrArE4QQpNG5wPV3GXNZ/NXMy+Ll41Pw0+Tpaz/6c/KQ3PS+0Z74x6fah5iNsqp6MRwVgOWc2xswdsZtlbZaZI/R/h0V3yM4zqy+2ABsI5u+99K/rH+pZVzquQspYGqEw7ZVSOt12KWouosjmVtjdsrbNKRBe2TbGbZKh
QgvbIFF89IypNsKEF7YSpZqFthL8TcKEAbGVNGVtjshVtpUkmvlY7/UHbChANsJOLsXLqXtioykxl2AAmvJ6e6AAAknmdL0jRK+1gAxbzO7qNCqYsjsOaHE4+T5PXUR1cfx+2azw7Y2Q0RKAnU9SwBFQ7rJmALOjO+yphrPVwALLCwwssLHRQELLCfUMLHhk
XDVcxUcMwWEFhbYZxMoUspAYWCRVjyJNHBYEILDCywsVHCseI5MioCAWIAJNCbMGlYZGWg201Y6H9IjHStZFzqaclvkCB5Mx3po1xlMvDpW3hV6z0vpgGDGd/W+TMXpxxF/y7z9xutyO24JYH1PO5dPb6nocaWF2O7qvTcOoxEFRurrODqfQ1QNdftPVkTLq
8O9Cbqu88/i5tZ8p3cnFnXsPF/6Zsysb+MyazRlWIAup6nPiVMJZUsTKNOMy72x/U9HHO/tnn64V9I8xp9OpLb7BHSFqNL8SwE9Bl9NVG44vmYtbonXCSOK/vN88y0zF8LyjzpWUELcTQ6Ux7QsWmyObUTr7eHL1MZxkdpVMFK9jyeJ3dPoFyH5C756zQ/pu
HYSR/wCZm+dJw0XA2qeXqo/Dn9v8wJH1NGp0Jxm0+SzK2Mg0RNk1pGUeWO/F/wAIoGPPP6TMx9zJeRrvuZeyzUtcJaxVmNJIVbE5ECuQDYi9s0spDXX5fMWRZJ8y0yWgDhYYRlNbWYqORdiu39YG2N2ytsaYoK2ytsbtk2x0UFbZW2N2ywo5sHpxzChBO2So
0gbQK57m+sgFHpcKKCqko1XaM2y9sKEFbZe2M2ybYUIL2y9sZtk2wo4AFk2xm2WFioQfotbk0bWvmbtV61my43AblpywsLbxMtYy3WjXO9JRMrJkfKbdiakQKqsSFYkbQDfH3LCywssgALLCxgWWFio4AFlhYwLCCXFRwWFhks9bmLbRtFm6HiFsqWFk0cAC
wgsMLD2i+L/rFRwWFjsLlD14lBZYWS3Sl4a9PrGXIADQPedJ9crY1VQWYziBYxCym1Yg/Uw1xpum2eRpQ+mk0LgnbkBF3BOUOnEBMRD2pNT59I96gnRI26+/aWmiVVIr+k0jpLh3YdEYsmhVwBwKmfVekjNpiqn5TqgWCeOILXXErPJpfRL48v7PDan0jY+0
8EdeJlCPpsgoXZrp1nsNfhG05Sl/U5r6PC4BZQOek9LHyKvTzt8Efhj0mlyDOyuhRgfytxU6OXQq4TcAK6/+ZMTDCWBG/wDuYOHUP7jLkJI7XM9a1p1Gmc5SjMnqHp6YkO0EWJ5zPpTdjk957HMjZtp4I7gzG3pqZNZVUg6gTbi5uq9MuXh7Pw8cUI6iadHi
yB9wHUz0us9HxYtNv9slRxcyel4f4mTG6BhR2idP/IWsto5v4HnUZzNbotmUNYIrmu85uXHtbpx2nuX9GGRVFUOpvmY9R/00FUufyqP2k8fysrxsvfxtfaR47bK2zt63QY0tkAJHbzMX4HI1lV4nXnlTVOR8bThg2yts0nA4HKmBsmi0RBO2VtjwCL+5W2Oi
gnbJtjtsrbChBW2TbHbJNn1ChBW2TbHP83ZtqrZulFAfpK2woQWFk2xu2XtioQUFlhY4IQpPEgWKjgoLLCx+LYmUNkx+4o6ruq/6iCFio4LCwgsYFlhYqOCwssLGBYQWKjgsLN3py6Vc4bVB2xi7CcE+JnCywsluqDShMu1nO0UIIWMCywsVHAAssLGBYQWK
jgsLLCxgWEFk0cBYKT8VKih1NyBY1eEK0OTd1zIFio4e/wAWGuvE0AUJjw6sFueB5mxWDCwQZ89pP9PoMNP6LlVClVILKAuSqhDgyE3ABWRA6EEWJwtThyI5PLJfA8T0BFipyNc3tWAeBOjhfsMOVeUx6Vw2RhtjX05GZQSArGYF1aK1g83+0d/qAybS3QGd
Tzq1HIt5kZ3E0WMY6F8iLXRpiyBzZIk0uuD0lWK4M1bC1m+DONvWXGdiWdLw5utVs+FwikAcE9pl9N0RxZeQNw6ztBCvBWwesViUJmKgHjpc0XJMvKIfHdVjhhWw3eTNiGXGVPQ8RoHEDIdqEmYJ+m8UPM630rGMhF/pZ4hjQggYhjoXe7xNWo9w5a27gT4m
nDhdsY3/AM33VTtfJpZVZxLjTbiOW3pONgw2WV7med9T0AwNvUj7AE96+moKVY8dfucH13RnFgdyLDfU1+PzvtKZ8/Auth47bJtmgoK4H9ZWyerTyoI2mq7SbY84qA+5WyHYIKVU2NYbdxtrp93LYLu+IIFDr57xoxk8Sxitq8Qo4Z9v1Um2P2VJshRQTtlh
Y7ZJshRwVtkCR2yXsioQTshBI0JLCRUcACJ7V22++lcV+vmUFjQksJFRwXt8ywsaElhIqOCwksLNOLAzN0qHkwhVHmR3K6mUJLCRoWWFhQgsLCCxgQm+IQQkHjpFRwUFhBYwJCCSaOCgsILH42KI6hVO8USRZH6eJYP8I49q1e7dXP6X4k9ioejy4CF4HTxF
ply4iPk1TuHGpvgTFqNKWvaKnk55E/Getrja9RWDWswFgn7m1WVxYM5qYSg61NOLIUHkSNZX4XjT/TWKvnkSoKZFccGHMjUogczz3rIcgnsO4nopw/Vjkt0RyFcbWHkTfgf9jDnX9Ty5U3CXcOb4E0rpmZiAOnWNbRWo2nmp6r2jylhmr0/JQGQG67T0Wnyj
Kg4IPfxPM6BPYzhXWwZ6fT7dlDpPP+RKej8duDKk2iXUlTjOsqUQCKMKpIwFnGh6qJe0eIcqFFCqnK/6gxB/TmPcd51qmXX4Rn05Q9DL4tddJkcmblo+eDGSaqdLD6V7mC9nI63OufTcLLtCqOeoFE/rOlp9MpQeFFT0+T5Pnh5nH8b308hl9Pyhimwnb3qH
g9Kcud69OSJ7IJgxXwCWFczB+H3ZC3IkL5TaNH8ZJnm8+jGBbK8+RMmQ7s7MqLjBP5V6D953fUsAZAVN81XecdsVMe06+PfZVnLyZ6uIzMtsSBUPIMrLj9wkgLSX2UE8D+txmyTZNaZQRsl7I/ZJsh2CCdkvZHbJeyLsEEhJYSOCSwkXYcEhJYSOCSwkXYcF
BI3BjByC+kJU5mjGqoL4qQ9FZyX7ZL/AdTF58RR2VhTDgiukeuocE7QKjcWEZdzHr1PeZdp6zWXxHMCQgk0ZcWzIR1kOKlU2Pl4PI/WadjPqJUEAgEgHr9ywsYFhBIqEFqsvbGBIQSKjgoLLCxoWWFio4e1qVUKpU8Q9wx5wFY2OPqJDnIhC9vE6DIjLzUzj
F7bGgAJrnShlrLpifOdPzULH6qD1Fy9YA6EULE5LYmDUOJvnOdL059b1h+HdXXI3j9Jm1qNmUsO/TiczGjHMAxIPmeiwYlGEA/LiTpLidReNPlTTPOJgdchBUi5tXT4sRG8D5DrOll04u6FTJqcAGOgLHWV/J2I/j6iPbUZRsUFfM2YMhBCrwL5uY8A9u7ah
NKD5KxPT6i1/hWGdKSolc4sjx3l+8LvtOaM6ahlSVM6a7Ezst0RG+/j/ANwh1aBaTDqSpAQehkJqIZR4mfU5QiFusa53jg9Jg1SucJAFnwO00wq/TPeml4ZxkxHJuL9eZ0EZMiUnfuJy9Lpt+Qq67fudTBpzjLKOnaa8kRlx1mXNgLZOW3belSjp3SueSOPq
axgAzBubEacO8m+knvCulPP67TuUrd07Tm5NIVBsi6nd12Jt5AHPUGczPhyq9Nzx1E7eLfhxcmPTmbJAg5mn2qejLfGFYhTY8zp7HN1MuyWEj9kvZDsEEBJYx30jtkIKR0i7DgjZxIEj9ksJF2CCfaYCypq66d5ow6QMhLGvEoJNCZSqVXSTpv8AC8pfpny6
Y4q5uL2TWwfMWdiOALs19QRivpEtf6Dz/gChW2gJtoUebs+Z0cQVMBFf2mdNOyt+s1pzwZlt01woZX06s19LmUpTGp0s/QcUa6zHs5jxoW0LxFsWQOlBh0sXK2xoSWElUiCgsILGhJYWKjgoLLCRoWXtio4erqpXmpaENLInknrmXJvuhEZNw6Xc313k2g9p
a1CHmnNTEM35zX3UJNHbcixN+xfAEsACP+R/glxr9MDaRVb8v9Y7E9LRP5egj3IoqZnXDWQtuhavQ69X4Wz2SDcxajIwsdpvyBCOOsRnxpss1wJWGidpw5G5lez0uMOtNV2i8gtj4gbZ2RP7OLs19Gj8aStD+8X+KYDqQYrZJtgsoO+gGysWscGPTNWMEk3F
bJNtSomSm0btHrMhy/I8HidhaZbnncONt4YeZ3MJahxOXlyrUdfBptRjwoF8VcBsS3urmGl83LM56dP2hOTGrDgUZasQSsvKAiF/EwHVE5OOly8p6RnrSyzeiEMbrmMqDjO5LMIGxIZojOdODm3VKy6XGUIoftNQAgZWVcbE9o1p0Tyoec1+nUNxXH1MOydn
V5MeQ2Oo8znlOTPR49Oenm8mVfDNsl7I/wBuXsmnYzggIObv6k2R+yX7ZB5BEXYIIVLIF19y9nMeMZIJANDqfEsIO4uLsOGfZLGOaDjK1dci+sauL432MXYazTJtJEJQV6TSmAMevEJsS3xQEnsill/Ylch7mHjchjK9vnjpGolde0Tg1QchBUdzEFbM1ug2
RISLLDSFbZYWN2S9sqkwDYntXuO+/wAtcV5uDtjQssLFRwVtl7Y3bLCxUcO2nEaDYgoOOkM0oJPAE89npIkkFMiP+VgYVRFEldpdQMuRcOJsjGgouAEK7u0gCrSkiz0+5nw6p8iF3UKo5/SLbJ72qwP8lCWVH+4nv+1/vL6sz7I1nEDzcw6ltgK9ZrfNsX7m
LKwyOxa+nFeZWE76RyNTwwlbMrZH7ZW2dVOOCNkmyP2ybRX3HQhn2SbI/bIE5h2CDdFhvtc6aY9q1Mul2glb5AuasmfHp8RfK4VQLszk5G2zs4klkYBUk89q/Xm1mfDo/TxkRsmQbsnSh3A/zO8rUADZ46ydYeV6aLaf0DqEL4yBONkDDLU7r/kNTk5L9y+/
czTiZjzIfizMgFg0JsXKr9CLnObJ8eBFjK4uo3jsJcnU6mTMEHNXMOo1YZSF7zO7tk/MbgbbuzKzxpfZOuVv6EFSzEmT2z4j9ksKQrUaB4PPWbdjnhn2SbI/ZLCR9ggjZJsvrzH7BUm2LsEE7SARZo9RJsjtkvbCjgkJL2xu2XtioQVyRUIYi36QwlxgUgVE
2UkJGJh05kPXpNSoQPiILYas3cS0PqINkQdsdtlbY6TBe2TbG7b5A6ybYqEF7ZNsbtlGlWzwIUcBVCb46cwc2THp9O2bK23GvUmKx6k5tUcXCIB3gf8AUGXBk0aYHakVr47V2h7UiklKa/8AVM+o1TJpyFx/lHH95fqGtbT6ZDle+KA/3H7gaZU0brjPLHk1
3M4vqOXJq9UWe6BoDxFnKvhb056eh9JyPm0wzubJPH1Ooj7wa7dZ5zBrvwekXAo/idSeyyaPHqs2p/FvlbFiTwesz1i1l43PD005fqmqvSuAp2o1k9eB3+uY3HqchxZMhb40aucDU5GbHkLMwU8bQfzfrFx49rK3yeRHV0+T8YqKBtwqLb7+onJrseT1XGqn
4I+3/wDY/wCBOWNfkw6X2sJO9j8iP+BA0uLL+IUIN2oZuSf5R9Tbp9sx7HotZldWXYoI/mJ7TJk1DJh9xkAvnk9B9zpDEBj2j9zObrdj6hNOlNkYgt4Ufczw19FaX6D7znRLmyL7Qf77RujV9SzuD8OgJjM+lOoGJf5FP/0yavW4vTtMMeIAvVIv+ZXaqISy
l9ltjKMVPaCFBHHMwepa8/hAvVmABMb6bnObC3xCog6n/mOOVkT3w1bZNqgEsaA7wMerxvhbKTQB6dzE53fPpiFFKev+IKhAceVtTkzYsR4JBdvCzlesa/3gyY3O38o/T6mzAxCnRYB/EyKWyt4+ph1elRdUNPt+Apsjd/0mmYmD+jT6AuPTr+O1BC7vig/2
r/kmepxuHQMOhFieI9RztqMmPAqhcWMAbB0nsNKpTEu4ncQCfqZcq/TTjf4PLBR8j14mbOgI3DgStZqRh2gAsxB2gdzXEHNn9vAFAANjd9TPKZWnfAVX411gFbjkBOMZAODLGInkCXTKGfZJsj/bNE0eJW2OigrZJsjcQGUbl6HvAyBhqMeFRZY2T4EKHUHb
JsmtsSlSFHK/3igl9OaiWqN5aE7Ze0c8cxtcROq1GLSYGy5m2qP3MdooTbL2cQdHlfU6Nc7Y/bDk0L7QNTrsOmwpkZ1Idto5/eHtgQbtllRfF19wsL4s2MOjgg9I32SRxzFYPqICwxVcxntETK2ce4FX5WeK7w+wkNAYCh/SZfUtUdPhAUcn6ltqVGtx6et3
+7/tOX6u+bJndWIAXgAR5z6Nvw1Jq1/01syELRCrZmtsnuEBBZZQxPYTithy5tLixhetCh0q+s9Jp0xpp8aL8hVWB1j1EGVSEJjTEdpuwBUDL7SZqZwN/wCUTSQKqv6TFrHwYcYfIR8SAK7TLPpbQ72TsBBH3MWpV8uoRMe0gWfkaBj01unz6cqrEgAWZh1m
rxrgZMR3ZD3+jNM0lw42fUMNUKyfHjcB5lazV5c6lCFKV8R4+4K4Qc15BS3zUbmUWNuPZXFGb+GR29Veit3I3sKDEzmCghykdOeY9myazV73G5q4HZZpx+nFsQVmpm+uZmvPsv7+jBosL63VHkherGd9cXvOiuT7Sc7R3P39StPhx6XCMKLwBz5JjrOMc8s1
ATPWr9F5UL1GPdj2g0vecDUJ/EcDkg0Pqek4nLbF+K1J2jZiBqh/MYsOD0jn6DTE5S+wsV6D7m/QLh067/zZX5JmxEXTLwACeBE+0ltlBAr83iN6pMg/U6n2NMz9WI+I+5k9O0xQtly85chskxmK8yb8g7/ETRS/mWghk/ShX36Br9V+F0xZeXPCj/vOGMbH
GMuQks4Js+Ju1WQZNVeYVjXg13ifVdRiy+nomJaLcUOw8TTKkIbpkfAcuFXu0A4Ijd7PgXS4FIU/mr+aZNdr8enx4tIjkFRuf2+ef9o/zOt6HhylRkz1bC6A6A9BLfirEvXDTj0ipoUUgeTB1mRNNoKVfkeFH3NubNi9xsZ42jcfAEw6w49YuNsXJsqAO/3M
U2/s0ahzfTmOB8hAJdx18w9XgOHET1yubJ8R2iVG1W4H+Hiar/3N/gTo6rTYff8AdyttU8c9LP8A9uW3GQlUcLQ4Ew5G1GVQ2wcKe57Tq4tTkagTyfk5H/EyewbrmMyZBgw7VG5zxQ8wfoLwVqNQzaz3asqpVfq+816XFk1yphP5Adz/APy+onFpHfGcjDlV
HbqZ0VI0OMKh5PUntE/8Q0v1mgqB8SK7ReXMcCfEDk1zzMmv1xX2Mqchm/eDqswbH8TRDfI30kLP+lvX+B6jJlyj2Mb7TkPyNcgRutxsmmPt3VUT9TKmuV9ThxYVvdyxPidJ2AFeYPyCXonR8aZAaH1GKAcx2gbqtj/2gD+GuQoKboPqK0uZURieBZC+TXeK
Wsa/wc+qx4zRPN1X3MeLUHG+ayOOT+vPEy4sGo1Gq3qSqDJZLfrzU0umPA2Xn49h9y0kvCa36P02U5i+w2aHHZZx/Un0+fORkcE4n2UT1m/Jqh6dolDWcuQfFR1/WebdC9qCeT36n9TLwvWyNPyHa9M9QP8Apeo+R24LVKH7TzmvynV/h8K/+ljFAeSTyZ3d
Zpnwenpp8A2oFByHyTMWP04nNgwow9xzdjsJeWlWJ1+HpdCV1Cq6rtxoNg4613jMOL8MGZmNk0Oe0JHx6dBiBAXGtXMnqeRqx0+0Mwqc69cNfpBDUZG0+Z+xNKbqY9FpTq9SczMVTGQeOpMrU5XbWYtLj3Iljcbombm1Wl0OmyjGQWXqvcmX6l4SvfsPT4lf
U5MpxgDd8Se/E5PqWifFqGNllY2D1gab1LUe4rOxoEkKO5nW1B93QA7tzMAbEPcsPGjBg1AUImPFbAbbudfC2zCu48nx2nF2Ni0/vJbk/Ffszp/+xLvaFRZENIMsXk9zUsfayEVxYMX6hhZvT8eNAW2EBgB1NSvS9SNRizbF2hDVnvxHaZ8i6TVZX6hfjRvt
/mEgL0565hhBx4hVAXRvtMq4ubM16TR5DpcmZ8BxktuN9TxUYMXHEupfRMMLYtxltiZmtuTNow8xuHCvuW3MXYIbNLpMWnT4jk9TGEqrGq3n+wg58wwpuPN8CZcmX2lZ8ht3/l8TJJs0sHjKmJiSb8D/ALmJxZcmpyl+BjBofcyW+bIzlSFP7ATVgIUbm+KJ
0HmXITTblyDHiJJ7ROlATGcjcf8AYSlb3vk3TsJn12Y7fbU0O8lL8Hf0x6zXs+UlW2LdAmX+IZVw4yaRjZA7zmkLqdYLs416DzG63I2PMG49yuAOiibrJnTs+97pfDi4YC2Pj6/WG2UHTrjQVXbwPJnP9KwP7JpuX5Yk9rmjVuukwMy8E3UzisKvlOV6nrNu
RsaG3/4ihl26BseElmApm/U9BMrAu5Y9TOlhTEulVFHC/J2m30ZmXF6cduJmFsx5nrMbJpsH0o5+z/mcTQI2Zw7XyfivgdzH6rVK2dMat/CxG2PkzLd04aZ/qqK9R1zjAVVf4moJUKOp7ftN2mUYPTd4YF9u2x0HPNTilm1GtTJu2ux4/wDxr/mdrEUz4Dp0
/IgC7r7VDSigZfor0whnbUN/DwJ8cYPc+Yp8/wDqvrKojH2MANV3bzE+q6hAq6fCxtewHFfrGekYjiCnubhP+wX8NOpbJjy5VxLu2qK/XtH6DQe3ix5Mvyfkmx3PWaFRd5fi6lJmDZCinheszbciLSVrHgKAFHbtOXmyDX6o41asOLh2H/EL1LXNhQ4cIJyu
Oo7QtBphptB7JosxJf8AU9oJRUH74Y9c5zZsQxA0g+AqXmxl9N7WPli3y8kxuoCaUb15cnat9pNOw0mhfUOPlVi/H/mafnhH6ZCw9N1AQj3MzC1C+ewnYXf7o3n8o6DzOP6UpzarJrc12tiyeP6TsFwwDDx+8nf3B5EazUHGhxoQHf8AtM+ndMWQBiTQoX46
y9SN2ccfZMQgHuHdYjS8FTR+NynMdvwQccdvMdkce8mXZuFcX3PmY1VnzBCTbcn9Jq1PJx4k+P34hApn1XGq3vTMVpR2AmJMIR1dx3sTTtO7+IDY7GU1PlDZL29Pj1qUvBAvlbKhDn8zWbmj05caO+fJRe6XzEBPiKFnrHYsQxYTlb5E9vHMT+oCNLgPmZgP
zVyZoGJMuTe62FA2g+Zgw5GOQE+eJs1GRhp32Gn6CQ1+FJis2nX8a2WieLvxOdqUDahmY3Y7TsEKMZB5sVczLoseQsCTwODGmDRztHpFzZwH/KOTO5mxK+n2J8QOABMO5dN8EU7+5j8eYjDZ5YQ1X6CiDxYseJUV73A8CX6iyrpD8q56eZzMGpyZtfuyE7Sa
QD/mV6xq3VBiSwO5PeNZdQXxmPQZc6vm9tAuMWzNNXoeTJ+OzgAvjav06zLptQR6dk06mmckux8QdDq82kcqh+DfGaNVMheHrQdwKsBVciAcGLa3xAvv4nM0+fLlzjJvKgkWDB9a9Sy6fGMOEgHIOW7ic6w7Ea9lKdPT5kyYzjSviefoy206lbUfKv3nC9B/
EtldrrF/Ma6meh3Q0ur8Hl1eiA+1t3FjyLmDVsHByOaroB3j8uXYhPftMWDC+Rw2U/FTYHky8qekN/hq0SlcG5+rdvqDlVvcAP5O0bvHnpIW4h+0J4Wh2pQ6zm6wnIRjVjZ/N9R/uneyg9Zny0qsSev95eVCWzEHXHlBUcLwAehgMpy7sz5FLluV7n7/AEhb
ebhJjtuek1IOz6dSaYEi7H6TB6rkOTIUWzt/N9TV+JXDp6A3GqHPSc1gWZiSbbk/czyvaU35DKEm3BitKY8dYsILjkJJPiWyTQMnsadtgrI4oV/KJkZTsXGOvUxq2SxPUy0WgzdzJkH9mdsfyCC67mdDC4xYHC8ACI9uh9mOVfiR27wY0c9MZfLZ5s3Ozo1C
46HUdTMSpTWP6TWrbMW0dTJ16NKBajM7D4HgGv1MVpnGFWO6zd3JmNKqjtM4BswS8HRgyBtQcr2TfSbcZK46v5H+0w4153H+kcgyHHkyUdvS/EGgTMmqzq+oC8nGnjvF6rVZNUBjHxxiuJGQFjULHj+X6S0kiBiZlxquJR8UO2vJ8zoofiPIE5mLGFygnmuZ
qOelNcyGikya1guKwPkTxJs24VBFsOSfuKzZN1MQDt6Ajgw/dCab7IjSADT5hhOZzy3aVgfJl1YyMO1zOELHaO/WPxttx/HjyY4TTftXIwsAn7mRxt1O1SDR/YShqSWAHi7ghS+Jj3YxJQq0ZjdWyuDQA/KBBfUnMSiA7RwPuWgXFjYiix4laVBjBsfKAB5N
uNVZiAa5/WTFlOVOOF8nvF6pSxDXwO0Q+Zhh2rxxX9IJVCsZrza0HMiIdwANgdz2jMGoYZdrCieg8Tn6ZkxIDQ3XCx5a1YrnjkmHVfQdjp7d2cuTxVRLfBMtkVAbKWoDz5idW/8ADYA8nxEkNsrR5Mb6hSascC4r1Wmyrt6VM+JzjyWpr7hZchzGz2lz2k3w
z7OIeLHuzKO194QWMx2jgjqIwOxptOMb76HeZPUBhbIBRLObua8eQewoJ7TBqwpyKLahwa61Ms/Zb+jpaMY8WmUYxQMXrc+T2nVDQAo1MunyAMuMbiq9CTNRU5lZR8j1/pFI6wtUBbIC23rF5dQMamuWi72j7iX+RJlrJNDwZGZzuNjr+s0nJxMaWvSN3cRt
CTKVqyEmJzsWyWeQIZu7gstmUhCivzPFfV3UMLLCQxxAEUF4lEUpUVR5PHMYJCIhidsPGKEYElhI6EBRev3Gqo73X1Iiw+BJGkL22Yz+WpQq+TQl8RFEQAH9IwklixNk94sSy31UUAthYi/b5jAQbsyEiAAbeJZfau1SaI5vzLJiiwuNCAKi5arXSTdCUipR
IIU3L28QhRH3LPftEMS/P6Sq3Dk1XSRzBviUTQhSkmAW7CCTZlA0elxwVDHNTQDQHHSJx8zQi3JZWRdEmQk3QPeNK1AYVEMrJbLUz7e3aPviAwjRLMxFdJaE7yx6xu0QCsskP3QIl3GRmLFuB8a8/cIjiBXMEhUACMUWJAIaqR/WDGilXmWFIa4YEJRzJKG4
nAcb923vXWQhDZIgymPEmDKLAP8AEUJpRwiix1mQLZjqFQaGgesrbCAqSMQNVLEhMiuwDAEgNwR5gBDKobSS1EdBXWSCYxFiVIJdGAEB4hCjAqEogA1BxL6QVapCbklBAymbiDdQGMcChbvvnxCVokG4W8mr7CukISmOuCXg7qgMYQdGB+ZDkid3EAtzHBU0
HJAJid0MNHBUMSw1ShBbvXEQxytwQO8haKQkQyYoOgPz0gQj0g9pSJArmF0kqWBGIZjE0CJx8CMDSGaZCJoRJNwmaxFEmCQmy7EtVLmgLMX1B457GGhKmwSD5jJLYEgKa446QCsZ1NmQiAxJWAUI6gi+RHmDRPU3UdFBQENYW3iUODAQaiXBUwoiiXB3cyE1
F3zGkIdwEDbgSTVdxIGigZAaigUfIeksLKiKBPSUIVSoxEkqWQL+JJH3LAgMoLUupLhARABtlhYwCTtFRwAipJO3T+somMRNxBsHkRbEkmWTBPSNCLEvtAU8w74gIEmQniFtkIqACz0iyIxusqpQgAIaCWFuEoqFBIuQy6lgSSih0lnpKqXXEAAIgiHLCxiB
7VLWXtl7eIhkkBkAqUYAS5KsQC0gaOCCqoYHEAG4YMQ0WOkuDcsE1UQwSIJJIA44+oyVUYgQLl7ZYEkABqpV1CMW0AIzXAl1KlEkhV8N1jrVXzBg7oCNtypJJmaFVKK0L8y+0EmUBUIHiVLqAiXCVoBlrEMaJKkXpLJiKBYUIomGxiWjRLKLcyi1yjKEoihK
IQNyhLEBhXITLC8SARDB23Jt4qMAoSDmFCAqollZYEs9IhgSCVUscRiIZIQFy9kKOASxL2yBYgGKOJColKak3RDAIqAYwm4JWNCEHrIBxGlJNkqkwBTGA8QdtSx0iGgoQgAxiiIaJVCDG1B2xDgIEkIiCYxAmLMMmLJjQmCYJaWYJEoglyj1lGUIxHQBkggy
5mbFHpAh95KgIoSEyQYxFgQwII6QhzENBCUTCEqohgERbCOPSKfpKRLFGVcs9IMoksGGvWLjMYJgCHL0klqOJO8gsqWOJYHEpuIAQGUZUkAKqGKlVxLUQAsLLMNRcphEVAB0gk1Dr41FsI0SwS8sNFGGscJo1TZjAOIocRqm5LLQLCDUNuRF3UAL23Jt4lgw
wLjCCwsYooQgslcSaNIqSuJOkscwGDUArGSiIxQQwiyI9hFNKRDF1Jtl3CA4jJF7IJSPqARGmEHiFUgEu5BoBUksmCTARJQHMrdIDGIOoSmADLBiGMuCTKuVcQ6XFuOIdwHPBjRJnZuYINwiOTKUTQgtY9OBFARq9ImNDFMMVFrDUSC0TdKPylkSwtRDAIoS
CE0oVGIsjiRRzCElRDCBqUZQkMQwS0BuYREGpSJF1zDVZKEsGMSRfSGpgdYSjiIpFkxZ6wzAMEJkWOWJEah4gxoYplwRCBkFgkSDiWRBjEQyrkMnaAgGimEc0WZSJYqoQ4EupVSiSQTCgmAGgwZLgkySiyYBlEyAxiLAk6SXBYxiL3SBoENRAAwZJOkkQy+0
BukIniATBAxVcywsuXcokgEMGLuS4hjwYaxCxoahJKQRPMm6CTBJgFLLSgeYBMtYxUcphdoKCHXEkpEWXKEkRQLAQeJbGBcokE8S1lGRYyRoELpBUipCZJRZ6QakuXYqMABDUypBAQYMNTFL1jBJKQYMhEodYQiKFkQY4rFkRoQBizG1AIlEsXJCqSuIyQCY
BjCIJFiNCGQCYZg1EhizJCIgxoksSjJckAKA5jBBUwoDRdyi1SiagEwQBboBMlwCY4KhiSUsKAFSxKuVcAGKYdxKmMB4iGggYN8yCSqiAlQlHMoRiiA0GvSHVwVEYsgtFbagmNimghim6wTCMCUiCjKBl1KqUSGphjmLEYsllIm2QiodSAXEOAAXDA4l1JUB
wCuYSmS5BAQY5hiKBqNVrEkpFwTLgEwGURFmHcoykSxcuUZVxkkIgGHcExoRZlXITBuAEMGpLl9oxAmVLMkYi1EO4K8S7iGCx5gwpUYgalVGVKIgBVcSj0lyQEDfEglmWIwLUQ6oSlhVJKRFlmTpIIhlARqCABGqOImNBqIYEFYQMktF9oDLzGdpRHESGZ3E
Co5hF1KRDRQEorGASFeI6EFgRi9JW2WBAEFLAlCEJJRYWWV4liF2iGZyIMayxZEpEkBuErQOkq4Co7dxALSgbEowg6QHmXcXLjhJDBuEekWY0Iu5VwSZLjES5IIhA8QAlSjJcg5MBEAuFXEsCSoDAuVcIiDGIlyhKJlAwEMBkgiXcBlQCYRPEXGhFgkxiiCq
xqDmJgggOJcKpVSSypAJci9YAGojAJSjiFXEktInaUDJKiAaDYl3Fg0JLhB0jRdcw5KjEUBLlgS6iGDtlVGCCesAKhLBENYAhg6SCUDLkjKIgMsZBbpGgEMIsxrRTS0QyKYUWsO4CRRkuX1lVACrgkS5IxAGAYwiCRGiT//Z
]],
    snow_Dn = [[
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
]],
    snow_Ft = [[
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
]],
    snow_Lf = [[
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
]],
    snow_Rt = [[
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
]],
    snow_Up = [[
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
rGgk8nmVssR//9k=
]],
    snow_board = [[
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
]],
})
