-- LocalScript en StarterPlayerScripts (RAW / DELTA)

if not game:IsLoaded() then game.Loaded:Wait() end

local Players = game:GetService("Players")
local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")
local UserInputService = game:GetService("UserInputService")

-- ===== PERSONAJE =====
local Character = Player.Character or Player.CharacterAdded:Wait()
local HRP = Character:WaitForChild("HumanoidRootPart")

Player.CharacterAdded:Connect(function(char)
    Character = char
    HRP = char:WaitForChild("HumanoidRootPart")
end)

-- ===== GUI PRINCIPAL =====
local gui = Instance.new("ScreenGui")
gui.Name = "MultiTP_HUB_Chapter4"
gui.ResetOnSpawn = false
gui.Parent = PlayerGui

-- ===== FRAME PRINCIPAL =====
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 350, 0, 350)
frame.Position = UDim2.new(0.5, -175, 0.5, -200)
frame.BackgroundColor3 = Color3.fromRGB(35,35,35)
frame.Parent = gui
Instance.new("UICorner", frame).CornerRadius = UDim.new(0,12)

-- ===== BARRA DE TÍTULO =====
local titleBar = Instance.new("Frame")
titleBar.Size = UDim2.new(1,0,0,30)
titleBar.Position = UDim2.new(0,0,0,0)
titleBar.BackgroundColor3 = Color3.fromRGB(50,50,50)
titleBar.Parent = frame

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1,0,1,0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "MULTI TP HUB - CHAPTER 4"
titleLabel.TextColor3 = Color3.new(1,1,1)
titleLabel.Font = Enum.Font.SourceSansBold
titleLabel.TextSize = 18
titleLabel.Parent = titleBar

-- ===== BOTÓN DE MINIMIZAR =====
local minBtn = Instance.new("TextButton")
minBtn.Size = UDim2.new(0, 30, 0, 30)
minBtn.Position = UDim2.new(1, -35, 0, 0)
minBtn.Text = "-"
minBtn.Font = Enum.Font.SourceSansBold
minBtn.TextSize = 20
minBtn.TextColor3 = Color3.new(1,1,1)
minBtn.BackgroundColor3 = Color3.fromRGB(80,80,80)
minBtn.Parent = titleBar
Instance.new("UICorner", minBtn)

-- ===== SCROLLING FRAME =====
local scroll = Instance.new("ScrollingFrame")
scroll.Size = UDim2.new(1, -10, 1, -40)
scroll.Position = UDim2.new(0,5,0,35)
scroll.CanvasSize = UDim2.new(0,0,0,0)
scroll.ScrollBarThickness = 8
scroll.BackgroundTransparency = 1
scroll.Parent = frame

local layout = Instance.new("UIListLayout")
layout.FillDirection = Enum.FillDirection.Vertical
layout.Padding = UDim.new(0, 10)
layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
layout.Parent = scroll

-- ===== DRAG FRAME (SOLO BARRA TÍTULO) =====
local dragging, dragStart, startPos
titleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = frame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

titleBar.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        frame.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

-- ===== FUNCIÓN CREAR FILA DE BOTONES =====
local function createRow(buttons)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, -20, 0, 45)
    row.BackgroundTransparency = 1
    row.Parent = scroll

    local rowLayout = Instance.new("UIListLayout")
    rowLayout.FillDirection = Enum.FillDirection.Horizontal
    rowLayout.Padding = UDim.new(0, 10)
    rowLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    rowLayout.Parent = row

    for _, info in ipairs(buttons) do
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(0, 140, 0, 40)
        btn.Text = info.name
        btn.TextSize = 15
        btn.Font = Enum.Font.SourceSansBold
        btn.TextColor3 = Color3.new(0,0,0)
        btn.BackgroundColor3 = info.color
        btn.Parent = row
        Instance.new("UICorner", btn)

        btn.MouseButton1Click:Connect(function()
            if info.func then
                info.func()
            elseif HRP then
                HRP.CFrame = CFrame.new(info.pos + Vector3.new(0, 3, 0))
            end
        end)
    end

    scroll.CanvasSize = UDim2.new(0,0,0,layout.AbsoluteContentSize.Y + 20)
end

-- ===== FILAS DE TELEPORT - CHAPTER 4 =====

-- Rojo
createRow({
    { name = "Cubo rojo", pos = Vector3.new(47, 6, -1), color = Color3.fromRGB(255, 0, 0) },
    { name = "Puerta roja", pos = Vector3.new(156, 2, -68), color = Color3.fromRGB(255, 0, 0) }
})

-- PuzzlePiece
createRow({
    { name = "PuzzlePiece", pos = Vector3.new(148, 2, -66), color = Color3.fromRGB(200,200,200) },
    { name = "Usar PuzzlePiece", pos = Vector3.new(244, 2, 158), color = Color3.fromRGB(200,200,200) }
})

-- Naranja
createRow({
    { name = "Cubo naranja", pos = Vector3.new(220, 2, 164), color = Color3.fromRGB(255, 165, 0) },
    { name = "Puerta naranja", pos = Vector3.new(280, 2, -150), color = Color3.fromRGB(255, 165, 0) }
})

-- Amarillo
createRow({
    { name = "Cubo amarillo", pos = Vector3.new(283, 5, -166), color = Color3.fromRGB(255, 255, 0) },
    { name = "Puerta amarilla", pos = Vector3.new(81, 2, 27), color = Color3.fromRGB(255, 255, 0) }
})

-- Verde
createRow({
    { name = "Cubo verde", pos = Vector3.new(811, 404, 1250), color = Color3.fromRGB(0, 255, 0) },
    { name = "Puerta verde", pos = Vector3.new(329, 2, 130), color = Color3.fromRGB(0, 255, 0) }
})

-- Teal
createRow({
    { name = "Cubo teal", pos = Vector3.new(-1863, 1011, 2337), color = Color3.fromRGB(0, 180, 170) },
    { name = "Puerta teal", pos = Vector3.new(130, 2, -65), color = Color3.fromRGB(0, 180, 170) }
})

-- Code
createRow({
    { name = "Code", pos = Vector3.new(125, 6, -64), color = Color3.fromRGB(200,200,200) },
    { name = "Usar Code", pos = Vector3.new(149, 2, 110), color = Color3.fromRGB(200,200,200) }
})

-- Azul oscuro
createRow({
    { name = "Cubo azul", pos = Vector3.new(150, 6, 98), color = Color3.fromRGB(0, 0, 139) },
    { name = "Puerta azul", pos = Vector3.new(390, 2, -54), color = Color3.fromRGB(0, 0, 139) }
})

-- DoorKnob
createRow({
    { name = "DoorKnob", pos = Vector3.new(403, 2, -55), color = Color3.fromRGB(200,200,200) },
    { name = "Usar DoorKnob", pos = Vector3.new(814, 287, 1430), color = Color3.fromRGB(200,200,200) }
})

-- Gear
createRow({
    { name = "Gear", pos = Vector3.new(830, 287, 1425), color = Color3.fromRGB(200,200,200) },
    { name = "Usar Gear", pos = Vector3.new(271, 2, 30), color = Color3.fromRGB(200,200,200) }
})

-- Morado
createRow({
    { name = "Cubo morado", pos = Vector3.new(271, 2, 41), color = Color3.fromRGB(128, 0, 128) },
    { name = "Puerta morada", pos = Vector3.new(-1841, 993, 2338), color = Color3.fromRGB(128, 0, 128) }
})

-- StaffPass
createRow({
    { name = "StaffPass", pos = Vector3.new(-1866, 993, 2338), color = Color3.fromRGB(200,200,200) },
    { name = "Usar StaffPass", pos = Vector3.new(197, 2, -139), color = Color3.fromRGB(200,200,200) }
})

-- Rosa
createRow({
    { name = "Cubo rosa", pos = Vector3.new(196, 5, -176), color = Color3.fromRGB(255, 105, 180) },
    { name = "Puerta rosa", pos = Vector3.new(386, 2, 52), color = Color3.fromRGB(255, 105, 180) }
})

-- Libro
createRow({
    { name = "Libro", pos = Vector3.new(388, 2, 41), color = Color3.fromRGB(200,200,200) },
    { name = "Usar Libro", pos = Vector3.new(24, 2, -89), color = Color3.fromRGB(200,200,200) }
})

-- Blanco
createRow({
    { name = "Cubo blanco", pos = Vector3.new(3128, -69, 401), color = Color3.fromRGB(255, 255, 255) },
    { name = "Puerta blanca", pos = Vector3.new(-21, 2, 16), color = Color3.fromRGB(255, 255, 255) }
})

-- ===== PIXELS - CHAPTER 4 =====
createRow({
    { name = "Pixel 1", pos = Vector3.new(243, 2, -129), color = Color3.fromRGB(255,255,255) },
    { name = "Pixel 2", pos = Vector3.new(209, 2, 150), color = Color3.fromRGB(255,255,255) }
})

createRow({
    { name = "Pixel 3", pos = Vector3.new(102, 2, 89), color = Color3.fromRGB(255,255,255) },
    { name = "Pixel 4", pos = Vector3.new(150, 2, 41), color = Color3.fromRGB(255,255,255) }
})

createRow({
    { name = "Pixel 5", pos = Vector3.new(224, 2, 8), color = Color3.fromRGB(255,255,255) },
    { name = "Pixel 6", pos = Vector3.new(90, 2, 5), color = Color3.fromRGB(255,255,255) }
})

createRow({
    { name = "Pixel 7", pos = Vector3.new(221, 2, 158), color = Color3.fromRGB(255,255,255) },
    { name = "Pixel 8", pos = Vector3.new(812, 404, 1266), color = Color3.fromRGB(255,255,255) }
})

createRow({
    { name = "Pixel 9", pos = Vector3.new(123, 6, -68), color = Color3.fromRGB(255,255,255) },
    { name = "Pixel 10", pos = Vector3.new(404, 2, -53), color = Color3.fromRGB(255,255,255) }
})

createRow({
    { name = "Pixel 11", pos = Vector3.new(267, 2, 41), color = Color3.fromRGB(255,255,255) },
    { name = "Pixel 12", pos = Vector3.new(199, 5, -177), color = Color3.fromRGB(255,255,255) }
})

createRow({
    { name = "Pixel 13", pos = Vector3.new(19, 2, -90), color = Color3.fromRGB(255,255,255) }
})

-- ===== BOTÓN COLECTAR PIXELS =====
createRow({
    { name = "Colectar Pixels", pos = Vector3.new(0,0,0), color = Color3.fromRGB(255,255,255),
      func = function()
          loadstring(game:HttpGet("https://raw.githubusercontent.com/davidsebas348-hub/Text37/refs/heads/main/Text37.lua", true))()
      end
    }
})
-- ===== LOGICA DE MINIMIZAR =====
local minimized = false
local originalSize = frame.Size

minBtn.MouseButton1Click:Connect(function()
    if not minimized then
        frame.Size = UDim2.new(0, 350, 0, 30) -- Solo barra de título visible
        scroll.Visible = false
        minimized = true
        minBtn.Text = "+"
    else
        frame.Size = originalSize
        scroll.Visible = true
        minimized = false
        minBtn.Text = "-"
    end
end)
