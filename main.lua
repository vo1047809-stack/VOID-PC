
--[[
    VOID PC MOBILE
    Rayfield + controles virtuais R6/R15
]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local StarterGui = game:GetService("StarterGui")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- RAYFIELD
local Rayfield = loadstring(game:HttpGet(
    "https://sirius.menu/rayfield"
))()

local Window = Rayfield:CreateWindow({
    Name = "VOID PC MOBILE",
    LoadingTitle = "VOID PC",
    LoadingSubtitle = "Virtual Keyboard",
    ConfigurationSaving = {Enabled = false},
    KeySystem = false
})

local Tab = Window:CreateTab("Controles", 4483362458)
local Settings = Window:CreateTab("Personalização", 4483362458)

-- VOID PC | UPDATE SYSTEM
local OWNER = "Zugs_Blox"
local CURRENT_VERSION = "1.1.0"

local VERSION_URL =
"https://raw.githubusercontent.com/vo1047809-stack/VOID-PC/main/version.txt"

local LOADER_URL =
"https://raw.githubusercontent.com/vo1047809-stack/VOID-PC/main/loader.lua"

local function GetLatestVersion()
    local success, result = pcall(function()
        return game:HttpGet(VERSION_URL)
    end)

    if success and result then
        return result:gsub("%s+", "")
    end

    return nil
end

local UpdateTab = Window:CreateTab(
    "Atualizações",
    4483362458
)

UpdateTab:CreateSection("VOID PC Updates")

UpdateTab:CreateParagraph({
    Title = "Versão instalada",
    Content = CURRENT_VERSION
})

UpdateTab:CreateButton({
    Name = "Verificar atualização",
    Callback = function()
        local latest = GetLatestVersion()

        if not latest then
            Rayfield:Notify({
                Title = "VOID PC",
                Content = "Não foi possível verificar.",
                Duration = 5
            })
            return
        end

        if latest ~= CURRENT_VERSION then
            Rayfield:Notify({
                Title = "Atualização disponível!",
                Content = "Nova versão: " .. latest ..
                    ". Execute novamente o loader.",
                Duration = 8
            })
        else
            Rayfield:Notify({
                Title = "VOID PC",
                Content = "Você já está atualizado!",
                Duration = 5
            })
        end
    end
})

UpdateTab:CreateButton({
    Name = "Copiar Loadstring",
    Callback = function()
        local code =
        'loadstring(game:HttpGet("' ..
        LOADER_URL ..
        '"))()'

        if setclipboard then
            setclipboard(code)

            Rayfield:Notify({
                Title = "VOID PC",
                Content = "Loadstring copiado!",
                Duration = 5
            })
        else
            Rayfield:Notify({
                Title = "VOID PC",
                Content = "Seu executor não suporta copiar texto.",
                Duration = 5
            })
        end
    end
})

if Player.Name == OWNER then
    local AdminTab = Window:CreateTab(
        "Administração",
        4483362458
    )

    AdminTab:CreateSection("Proprietário")

    AdminTab:CreateParagraph({
        Title = "Bem-vindo, Zugs_Blox!",
        Content = "Painel administrativo do VOID PC."
    })

    AdminTab:CreateButton({
        Name = "Verificar versão publicada",
        Callback = function()
            local latest = GetLatestVersion()

            Rayfield:Notify({
                Title = "VOID PC ADM",
                Content = "Versão: " ..
                    tostring(latest or "Indisponível"),
                Duration = 6
            })
        end
    })

    AdminTab:CreateButton({
        Name = "Copiar Loadstring",
        Callback = function()
            local code =
            'loadstring(game:HttpGet("' ..
            LOADER_URL ..
            '"))()'

            if setclipboard then
                setclipboard(code)
            end
        end
    })

    AdminTab:CreateSection("Estatísticas locais")

    local ExecutionCount = 1

    AdminTab:CreateParagraph({
        Title = "Execuções nesta sessão",
        Content = tostring(ExecutionCount)
    })
end

-- VOID PC | AUTO UPDATE CHECK

task.spawn(function()
    while task.wait(60) do
        local latest = GetLatestVersion()

        if latest and latest ~= CURRENT_VERSION then
            Rayfield:Notify({
                Title = "VOID PC | NOVA ATUALIZAÇÃO",
                Content = "Versão " .. latest ..
                    " disponível! Abra a aba Atualizações.",
                Duration = 10
            })

            break
        end
    end
end)

-- CONFIGURAÇÕES
local Enabled = true
local Locked = false
local ReplaceJoystick = false
local RGB = true
local ButtonSize = 62
local Active = {}
local Visible = {
    W = true,
    A = true,
    S = true,
    D = true
}

local Positions = {
    W = UDim2.new(0.15, 0, 0.65, 0),
    A = UDim2.new(0.07, 0, 0.73, 0),
    S = UDim2.new(0.15, 0, 0.81, 0),
    D = UDim2.new(0.23, 0, 0.73, 0)
}

local Directions = {
    W = Vector3.new(0, 0, -1),
    S = Vector3.new(0, 0, 1),
    A = Vector3.new(-1, 0, 0),
    D = Vector3.new(1, 0, 0)
}

-- GUI DOS CONTROLES
local Screen = Instance.new("ScreenGui")
Screen.Name = "VOID_PC_CONTROLS"
Screen.ResetOnSpawn = false
Screen.IgnoreGuiInset = true
Screen.Parent = PlayerGui

local Buttons = {}

local function CreateButton(key)
    local Button = Instance.new("TextButton")
    Button.Name = "Key_" .. key
    Button.Size = UDim2.fromOffset(ButtonSize, ButtonSize)
    Button.Position = Positions[key]
    Button.AnchorPoint = Vector2.new(0.5, 0.5)
    Button.BackgroundColor3 = Color3.fromRGB(35, 28, 55)
    Button.BackgroundTransparency = 0.12
    Button.Text = key
    Button.TextColor3 = Color3.new(1, 1, 1)
    Button.TextSize = 25
    Button.Font = Enum.Font.GothamBold
    Button.AutoButtonColor = false
    Button.Visible = Enabled and Visible[key]
    Button.Parent = Screen

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(1, 0)
    Corner.Parent = Button

    local Stroke = Instance.new("UIStroke")
    Stroke.Thickness = 2
    Stroke.Color = Color3.fromRGB(160, 90, 255)
    Stroke.Parent = Button

    Buttons[key] = {
        Button = Button,
        Stroke = Stroke
    }

    -- Segurar para movimentar
    Button.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then
            Active[key] = true
        end
    end)

    Button.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then
            Active[key] = nil
        end
    end)

    -- Arrastar botão
    local Dragging = false
    local DragInput
    local StartPosition
    local StartInputPosition

    Button.InputBegan:Connect(function(input)
        if Locked then return end

        if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then
            Dragging = true
            DragInput = input
            StartPosition = Button.Position
            StartInputPosition = input.Position
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if not Dragging or Locked then return end

        if input == DragInput or
        input.UserInputType == Enum.UserInputType.Touch or
        input.UserInputType == Enum.UserInputType.MouseMovement then

            local Delta = input.Position - StartInputPosition

            Button.Position = UDim2.new(
                StartPosition.X.Scale,
                StartPosition.X.Offset + Delta.X,
                StartPosition.Y.Scale,
                StartPosition.Y.Offset + Delta.Y
            )
        end
    end)

    UIS.InputEnded:Connect(function(input)
        if input == DragInput then
            Dragging = false
        end
    end)
end

for key in pairs(Directions) do
    CreateButton(key)
end

-- PERSONAGEM
local function GetHumanoid()
    local Character = Player.Character
    if not Character then return nil end
    return Character:FindFirstChildOfClass("Humanoid")
end

-- ESCONDER JOYSTICK ORIGINAL
local function UpdateJoystick()
    local TouchGui = PlayerGui:FindFirstChild("TouchGui")

    if TouchGui then
        local ControlFrame = TouchGui:FindFirstChild("TouchControlFrame")

        if ControlFrame then
            local DynamicThumbstick = ControlFrame:FindFirstChild(
                "DynamicThumbstick"
            )

            local ThumbstickFrame = ControlFrame:FindFirstChild(
                "ThumbstickFrame"
            )

            if DynamicThumbstick then
                DynamicThumbstick.Visible = not ReplaceJoystick
            end

            if ThumbstickFrame then
                ThumbstickFrame.Visible = not ReplaceJoystick
            end
        end
    end
end

-- MOVIMENTO
RunService.RenderStepped:Connect(function()
    if not Enabled then return end

    local Humanoid = GetHumanoid()
    if not Humanoid then return end

    local Camera = workspace.CurrentCamera
    if not Camera then return end

    local Direction = Vector3.zero

    for key, IsActive in pairs(Active) do
        if IsActive then
            Direction += Directions[key]
        end
    end

    if Direction.Magnitude > 0 then
        local Forward = Vector3.new(
            Camera.CFrame.LookVector.X,
            0,
            Camera.CFrame.LookVector.Z
        )

        local Right = Vector3.new(
            Camera.CFrame.RightVector.X,
            0,
            Camera.CFrame.RightVector.Z
        )

        if Forward.Magnitude > 0 then
            Forward = Forward.Unit
        end

        if Right.Magnitude > 0 then
            Right = Right.Unit
        end

        local MoveDirection =
            Right * Direction.X + Forward * -Direction.Z

        if MoveDirection.Magnitude > 0 then
            Humanoid:Move(MoveDirection.Unit, false)
        end
    end
end)

-- RGB
local Hue = 0

RunService.RenderStepped:Connect(function(delta)
    if not RGB then return end

    Hue = (Hue + delta * 0.25) % 1
    local Color = Color3.fromHSV(Hue, 0.85, 1)

    for _, Data in pairs(Buttons) do
        Data.Stroke.Color = Color
    end
end)

-- ATUALIZAR BOTÕES
local function RefreshButtons()
    for key, Data in pairs(Buttons) do
        Data.Button.Visible = Enabled and Visible[key]
        Data.Button.Size = UDim2.fromOffset(ButtonSize, ButtonSize)

        if not Enabled or not Visible[key] then
            Active[key] = nil
        end
    end
end

-- RAYFIELD: CONTROLES
Tab:CreateToggle({
    Name = "Ativar controles",
    CurrentValue = true,
    Callback = function(value)
        Enabled = value
        if not value then
            table.clear(Active)
        end
        RefreshButtons()
    end
})

Tab:CreateToggle({
    Name = "Substituir joystick",
    CurrentValue = false,
    Callback = function(value)
        ReplaceJoystick = value
        UpdateJoystick()
    end
})

Tab:CreateToggle({
    Name = "Bloquear posição (LOCK)",
    CurrentValue = false,
    Callback = function(value)
        Locked = value
    end
})

Tab:CreateToggle({
    Name = "Animação RGB",
    CurrentValue = true,
    Callback = function(value)
        RGB = value
    end
})

-- CADA TECLA
for _, key in ipairs({"W", "A", "S", "D"}) do
    Tab:CreateToggle({
        Name = "Mostrar tecla " .. key,
        CurrentValue = true,
        Callback = function(value)
            Visible[key] = value
            RefreshButtons()
        end
    })
end

-- PERSONALIZAÇÃO
Settings:CreateSlider({
    Name = "Tamanho das teclas",
    Range = {35, 110},
    Increment = 1,
    CurrentValue = 62,
    Callback = function(value)
        ButtonSize = value
        RefreshButtons()
    end
})

Settings:CreateColorPicker({
    Name = "Cor das teclas",
    Color = Color3.fromRGB(160, 90, 255),
    Callback = function(color)
        RGB = false

        for _, Data in pairs(Buttons) do
            Data.Stroke.Color = color
        end
    end
})

-- BOLINHA FLUTUANTE
local Orb = Instance.new("TextButton")
Orb.Name = "VOID_ORB"
Orb.Size = UDim2.fromOffset(54, 54)
Orb.Position = UDim2.new(0.85, 0, 0.45, 0)
Orb.BackgroundColor3 = Color3.fromRGB(100, 45, 190)
Orb.Text = "V"
Orb.TextColor3 = Color3.new(1, 1, 1)
Orb.TextSize = 25
Orb.Font = Enum.Font.GothamBold
Orb.Parent = Screen

local OrbCorner = Instance.new("UICorner")
OrbCorner.CornerRadius = UDim.new(1, 0)
OrbCorner.Parent = Orb

local OrbStroke = Instance.new("UIStroke")
OrbStroke.Color = Color3.fromRGB(190, 130, 255)
OrbStroke.Thickness = 2
OrbStroke.Parent = Orb

local PadVisible = true

Orb.Activated:Connect(function()
    PadVisible = not PadVisible

    for _, Data in pairs(Buttons) do
        Data.Button.Visible = PadVisible and Enabled
            and Visible[Data.Button.Name:sub(5)]
    end
end)

-- Arrastar bolinha
do
    local Dragging = false
    local Start
    local Original
    local DragInput

    Orb.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then
            Dragging = true
            Start = input.Position
            Original = Orb.Position
            DragInput = input
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if Dragging and (
            input.UserInputType == Enum.UserInputType.Touch
            or input.UserInputType == Enum.UserInputType.MouseMovement
        ) then
            local Delta = input.Position - Start

            Orb.Position = UDim2.new(
                Original.X.Scale,
                Original.X.Offset + Delta.X,
                Original.Y.Scale,
                Original.Y.Offset + Delta.Y
            )
        end
    end)

    UIS.InputEnded:Connect(function(input)
        if input == DragInput then
            Dragging = false
        end
    end)
end

Player.CharacterAdded:Connect(function()
    table.clear(Active)
    task.wait(1)
    UpdateJoystick()
end)

Rayfield:Notify({
    Title = "VOID PC",
    Content = "Controles carregados!",
    Duration = 5
})
