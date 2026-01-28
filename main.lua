--[[
    ╔══════════════════════════════════════════════════════════════════════════════╗
    ║                                                                              ║
    ║     ███╗   ██╗██████╗  ██████╗     █████╗ ██╗███╗   ███╗██████╗  ██████╗ ████████╗    ║
    ║     ████╗  ██║██╔══██╗██╔════╝    ██╔══██╗██║████╗ ████║██╔══██╗██╔═══██╗╚══██╔══╝    ║
    ║     ██╔██╗ ██║██████╔╝██║         ███████║██║██╔████╔██║██████╔╝██║   ██║   ██║       ║
    ║     ██║╚██╗██║██╔═══╝ ██║         ██╔══██║██║██║╚██╔╝██║██╔══██╗██║   ██║   ██║       ║
    ║     ██║ ╚████║██║     ╚██████╗    ██║  ██║██║██║ ╚═╝ ██║██████╔╝╚██████╔╝   ██║       ║
    ║     ╚═╝  ╚═══╝╚═╝      ╚═════╝    ╚═╝  ╚═╝╚═╝╚═╝     ╚═╝╚═════╝  ╚═════╝    ╚═╝       ║
    ║                                                                              ║
    ║                    PREMIUM NPC AIMBOT SYSTEM v3.0                            ║
    ║                    Rayfield-Inspired Premium UI                              ║
    ║                    Mobile + PC Compatible                                    ║
    ║                                                                              ║
    ╚══════════════════════════════════════════════════════════════════════════════╝
]]

-- ═══════════════════════════════════════════════════════════════════
-- SERVICES
-- ═══════════════════════════════════════════════════════════════════

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")
local GuiService = game:GetService("GuiService")
local CoreGui = game:GetService("CoreGui")
local Camera = Workspace.CurrentCamera

local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()

-- ═══════════════════════════════════════════════════════════════════
-- THEME CONFIGURATION (Rayfield Style)
-- ═══════════════════════════════════════════════════════════════════

local Theme = {
    -- Main Colors
    Background = Color3.fromRGB(15, 15, 20),
    SecondaryBackground = Color3.fromRGB(20, 20, 28),
    TertiaryBackground = Color3.fromRGB(25, 25, 35),
    CardBackground = Color3.fromRGB(28, 28, 38),
    
    -- Accent Colors
    Accent = Color3.fromRGB(96, 130, 255),
    AccentDark = Color3.fromRGB(70, 100, 200),
    AccentLight = Color3.fromRGB(130, 160, 255),
    
    -- Status Colors
    Success = Color3.fromRGB(80, 200, 120),
    Warning = Color3.fromRGB(255, 180, 50),
    Error = Color3.fromRGB(255, 80, 80),
    Info = Color3.fromRGB(80, 180, 255),
    
    -- Text Colors
    Text = Color3.fromRGB(255, 255, 255),
    TextDark = Color3.fromRGB(180, 180, 190),
    TextDarker = Color3.fromRGB(120, 120, 135),
    
    -- Other
    Divider = Color3.fromRGB(40, 40, 55),
    Shadow = Color3.fromRGB(0, 0, 0),
    Glow = Color3.fromRGB(96, 130, 255),
    
    -- Gradients
    GradientStart = Color3.fromRGB(96, 130, 255),
    GradientEnd = Color3.fromRGB(160, 100, 255),
    
    -- Fonts
    Font = Enum.Font.GothamMedium,
    FontBold = Enum.Font.GothamBold,
    FontLight = Enum.Font.Gotham,
    
    -- Sizes
    CornerRadius = UDim.new(0, 8),
    CornerRadiusSmall = UDim.new(0, 6),
    CornerRadiusLarge = UDim.new(0, 12),
    
    -- Animation
    TweenSpeed = 0.25,
    TweenSpeedFast = 0.15,
    TweenEasing = Enum.EasingStyle.Quart,
}

-- ═══════════════════════════════════════════════════════════════════
-- CONFIGURATION
-- ═══════════════════════════════════════════════════════════════════

local Config = {
    -- Aimbot Settings
    Aimbot = {
        Enabled = true,
        TeamCheck = false,
        AliveCheck = true,
        WallCheck = true,
        FOVCheck = true,
        FOVRadius = 200,
        Smoothness = 0.12,
        MaxDistance = 500,
        AimPart = "Head",
        TargetPriority = "FOV",
        StickyAim = true,
        PredictMovement = true,
        PredictionStrength = 0.12,
    },
    
    -- FOV Circle Settings
    FOVCircle = {
        Enabled = true,
        Color = Theme.Accent,
        Thickness = 2,
        Transparency = 0.6,
        Filled = false,
        Segments = 80,
        Rainbow = false,
        PulseEffect = true,
    },
    
    -- ESP Settings
    ESP = {
        Enabled = true,
        ShowName = true,
        ShowHealth = true,
        ShowDistance = true,
        ShowAimPoint = true,
        MaxDistance = 1000,
        
        Highlight = {
            Enabled = true,
            FillTransparency = 1,
            OutlineTransparency = 0,
            OutlineColor = Color3.fromRGB(255, 50, 50),
            FillColor = Color3.fromRGB(255, 50, 50),
            DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
        },
        
        TargetIndicator = {
            Enabled = true,
            Color = Theme.Success,
            Thickness = 2,
        },
    },
    
    -- Aura Settings
    Aura = {
        Enabled = true,
        OutlineColor = Theme.Accent,
        OutlineTransparency = 0,
        FillTransparency = 0.85,
        FillColor = Theme.AccentLight,
        PulseEffect = true,
        PulseSpeed = 3,
    },
    
    -- NPC Detection
    NPCDetection = {
        SearchLocations = {Workspace},
        NPCIdentifiers = {
            "Zombie", "Enemy", "NPC", "Monster", "Boss", "Mob",
            "Skeleton", "Creature", "Hostile", "Target", "Dummy",
            "Bot", "AI", "Bandit", "Guard", "Soldier", "Mutant"
        },
        Exclusions = {"Rig", "Mannequin", "Display", "Accessory"},
        AutoDetectNPCs = true,
    },
    
    -- Keybinds
    Keybinds = {
        ToggleAimbot = Enum.KeyCode.RightShift,
        ToggleESP = Enum.KeyCode.RightControl,
        ToggleUI = Enum.KeyCode.RightAlt,
    },
}

-- ═══════════════════════════════════════════════════════════════════
-- VARIABLES
-- ═══════════════════════════════════════════════════════════════════

local CurrentTarget = nil
local NPCCache = {}
local ESPCache = {}
local HighlightCache = {}
local IsAiming = false
local IsMobile = UserInputService.TouchEnabled
local UIOpen = true
local Minimized = false
local CurrentTab = "Aimbot"

-- ═══════════════════════════════════════════════════════════════════
-- UTILITY FUNCTIONS
-- ═══════════════════════════════════════════════════════════════════

local Utilities = {}

function Utilities.Create(className, properties)
    local instance = Instance.new(className)
    for prop, value in pairs(properties or {}) do
        if prop ~= "Parent" then
            instance[prop] = value
        end
    end
    if properties and properties.Parent then
        instance.Parent = properties.Parent
    end
    return instance
end

function Utilities.Tween(instance, properties, duration, style, direction)
    local tween = TweenService:Create(
        instance,
        TweenInfo.new(duration or Theme.TweenSpeed, style or Theme.TweenEasing, direction or Enum.EasingDirection.Out),
        properties
    )
    tween:Play()
    return tween
end

function Utilities.IsAlive(humanoid)
    if not humanoid then return false end
    return humanoid.Health > 0 and humanoid:GetState() ~= Enum.HumanoidStateType.Dead
end

function Utilities.GetCharacter(model)
    if not model then return nil end
    local humanoid = model:FindFirstChildOfClass("Humanoid")
    local rootPart = model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Torso") or model:FindFirstChild("UpperTorso")
    if humanoid and rootPart then
        return model, humanoid, rootPart
    end
    return nil
end

function Utilities.IsPlayer(model)
    for _, player in pairs(Players:GetPlayers()) do
        if player.Character == model then
            return true
        end
    end
    return false
end

function Utilities.IsNPC(model)
    if Utilities.IsPlayer(model) then return false end
    
    local character, humanoid, rootPart = Utilities.GetCharacter(model)
    if not character then return false end
    
    for _, exclusion in pairs(Config.NPCDetection.Exclusions) do
        if string.find(string.lower(model.Name), string.lower(exclusion)) then
            return false
        end
    end
    
    if Config.NPCDetection.AutoDetectNPCs then
        return true
    end
    
    for _, identifier in pairs(Config.NPCDetection.NPCIdentifiers) do
        if string.find(string.lower(model.Name), string.lower(identifier)) then
            return true
        end
    end
    
    return false
end

function Utilities.WorldToScreen(position)
    local screenPos, onScreen = Camera:WorldToScreenPoint(position)
    local guiInset = GuiService:GetGuiInset()
    return Vector2.new(screenPos.X, screenPos.Y - guiInset.Y), onScreen, screenPos.Z
end

function Utilities.GetDistance2D(pos1, pos2)
    return (Vector2.new(pos1.X, pos1.Y) - Vector2.new(pos2.X, pos2.Y)).Magnitude
end

function Utilities.GetDistance3D(pos1, pos2)
    return (pos1 - pos2).Magnitude
end

function Utilities.IsVisible(origin, targetPos, targetModel)
    local rayParams = RaycastParams.new()
    rayParams.FilterType = Enum.RaycastFilterType.Exclude
    
    local excludeList = {LocalPlayer.Character, targetModel}
    for _, player in pairs(Players:GetPlayers()) do
        if player.Character then
            table.insert(excludeList, player.Character)
        end
    end
    rayParams.FilterDescendantsInstances = excludeList
    
    local direction = (targetPos - origin).Unit * Utilities.GetDistance3D(origin, targetPos)
    local result = Workspace:Raycast(origin, direction, rayParams)
    
    return result == nil
end

function Utilities.GetAimPart(model)
    local partName = Config.Aimbot.AimPart
    local part = model:FindFirstChild(partName)
    
    if not part then
        part = model:FindFirstChild("Head")
            or model:FindFirstChild("HumanoidRootPart")
            or model:FindFirstChild("Torso")
            or model:FindFirstChild("UpperTorso")
    end
    
    return part
end

function Utilities.GetScreenCenter()
    local viewport = Camera.ViewportSize
    local guiInset = GuiService:GetGuiInset()
    return Vector2.new(viewport.X / 2, (viewport.Y / 2))
end

function Utilities.Lerp(a, b, t)
    return a + (b - a) * t
end

function Utilities.HSVToRGB(h, s, v)
    local r, g, b
    local i = math.floor(h * 6)
    local f = h * 6 - i
    local p = v * (1 - s)
    local q = v * (1 - f * s)
    local t = v * (1 - (1 - f) * s)
    i = i % 6
    if i == 0 then r, g, b = v, t, p
    elseif i == 1 then r, g, b = q, v, p
    elseif i == 2 then r, g, b = p, v, t
    elseif i == 3 then r, g, b = p, q, v
    elseif i == 4 then r, g, b = t, p, v
    elseif i == 5 then r, g, b = v, p, q
    end
    return Color3.new(r, g, b)
end

-- ═══════════════════════════════════════════════════════════════════
-- FOV CIRCLE SYSTEM (Enhanced)
-- ═══════════════════════════════════════════════════════════════════

local FOVSystem = {}
FOVSystem.Circle = nil
FOVSystem.InnerCircle = nil
FOVSystem.CenterDot = nil
FOVSystem.CrosshairH = nil
FOVSystem.CrosshairV = nil
FOVSystem.TargetLine = nil
FOVSystem.RainbowHue = 0
FOVSystem.PulseTime = 0

function FOVSystem.Initialize()
    -- Main FOV Circle
    FOVSystem.Circle = Drawing.new("Circle")
    FOVSystem.Circle.Visible = false
    FOVSystem.Circle.Thickness = Config.FOVCircle.Thickness
    FOVSystem.Circle.Color = Config.FOVCircle.Color
    FOVSystem.Circle.Transparency = Config.FOVCircle.Transparency
    FOVSystem.Circle.Filled = false
    FOVSystem.Circle.NumSides = Config.FOVCircle.Segments
    FOVSystem.Circle.Radius = Config.Aimbot.FOVRadius
    
    -- Inner glow circle
    FOVSystem.InnerCircle = Drawing.new("Circle")
    FOVSystem.InnerCircle.Visible = false
    FOVSystem.InnerCircle.Thickness = 1
    FOVSystem.InnerCircle.Color = Config.FOVCircle.Color
    FOVSystem.InnerCircle.Transparency = 0.3
    FOVSystem.InnerCircle.Filled = false
    FOVSystem.InnerCircle.NumSides = Config.FOVCircle.Segments
    
    -- Center dot
    FOVSystem.CenterDot = Drawing.new("Circle")
    FOVSystem.CenterDot.Visible = false
    FOVSystem.CenterDot.Thickness = 0
    FOVSystem.CenterDot.Color = Config.FOVCircle.Color
    FOVSystem.CenterDot.Transparency = 1
    FOVSystem.CenterDot.Filled = true
    FOVSystem.CenterDot.NumSides = 16
    FOVSystem.CenterDot.Radius = 3
    
    -- Crosshair Horizontal
    FOVSystem.CrosshairH = Drawing.new("Line")
    FOVSystem.CrosshairH.Visible = false
    FOVSystem.CrosshairH.Thickness = 1
    FOVSystem.CrosshairH.Color = Color3.fromRGB(255, 255, 255)
    FOVSystem.CrosshairH.Transparency = 0.8
    
    -- Crosshair Vertical
    FOVSystem.CrosshairV = Drawing.new("Line")
    FOVSystem.CrosshairV.Visible = false
    FOVSystem.CrosshairV.Thickness = 1
    FOVSystem.CrosshairV.Color = Color3.fromRGB(255, 255, 255)
    FOVSystem.CrosshairV.Transparency = 0.8
    
    -- Target line
    FOVSystem.TargetLine = Drawing.new("Line")
    FOVSystem.TargetLine.Visible = false
    FOVSystem.TargetLine.Thickness = 2
    FOVSystem.TargetLine.Color = Theme.Success
    FOVSystem.TargetLine.Transparency = 1
end

function FOVSystem.Update(dt)
    if not Config.FOVCircle.Enabled or not Config.Aimbot.Enabled then
        FOVSystem.Circle.Visible = false
        FOVSystem.InnerCircle.Visible = false
        FOVSystem.CenterDot.Visible = false
        FOVSystem.CrosshairH.Visible = false
        FOVSystem.CrosshairV.Visible = false
        return
    end
    
    local center = Utilities.GetScreenCenter()
    
    -- Rainbow effect
    if Config.FOVCircle.Rainbow then
        FOVSystem.RainbowHue = (FOVSystem.RainbowHue + dt * 0.5) % 1
        local rainbowColor = Utilities.HSVToRGB(FOVSystem.RainbowHue, 0.8, 1)
        FOVSystem.Circle.Color = rainbowColor
        FOVSystem.InnerCircle.Color = rainbowColor
        FOVSystem.CenterDot.Color = rainbowColor
    else
        FOVSystem.Circle.Color = Config.FOVCircle.Color
        FOVSystem.InnerCircle.Color = Config.FOVCircle.Color
        FOVSystem.CenterDot.Color = Config.FOVCircle.Color
    end
    
    -- Pulse effect
    local pulseOffset = 0
    if Config.FOVCircle.PulseEffect and IsAiming then
        FOVSystem.PulseTime = FOVSystem.PulseTime + dt * 4
        pulseOffset = math.sin(FOVSystem.PulseTime) * 5
    end
    
    -- Main circle
    FOVSystem.Circle.Position = center
    FOVSystem.Circle.Radius = Config.Aimbot.FOVRadius + pulseOffset
    FOVSystem.Circle.Thickness = Config.FOVCircle.Thickness
    FOVSystem.Circle.Transparency = Config.FOVCircle.Transparency
    FOVSystem.Circle.NumSides = Config.FOVCircle.Segments
    FOVSystem.Circle.Visible = true
    
    -- Inner circle
    FOVSystem.InnerCircle.Position = center
    FOVSystem.InnerCircle.Radius = (Config.Aimbot.FOVRadius + pulseOffset) * 0.7
    FOVSystem.InnerCircle.Visible = true
    
    -- Center dot
    FOVSystem.CenterDot.Position = center
    FOVSystem.CenterDot.Visible = true
    
    -- Crosshair
    local crossSize = 8
    local crossGap = 4
    
    FOVSystem.CrosshairH.From = Vector2.new(center.X - crossSize - crossGap, center.Y)
    FOVSystem.CrosshairH.To = Vector2.new(center.X - crossGap, center.Y)
    FOVSystem.CrosshairH.Visible = true
    
    FOVSystem.CrosshairV.From = Vector2.new(center.X, center.Y - crossSize - crossGap)
    FOVSystem.CrosshairV.To = Vector2.new(center.X, center.Y - crossGap)
    FOVSystem.CrosshairV.Visible = true
    
    -- Update target line
    if CurrentTarget and Config.ESP.TargetIndicator.Enabled then
        local aimPart = Utilities.GetAimPart(CurrentTarget.Model)
        if aimPart then
            local screenPos, onScreen = Utilities.WorldToScreen(aimPart.Position)
            if onScreen then
                FOVSystem.TargetLine.From = center
                FOVSystem.TargetLine.To = screenPos
                FOVSystem.TargetLine.Color = Config.ESP.TargetIndicator.Color
                FOVSystem.TargetLine.Visible = true
            else
                FOVSystem.TargetLine.Visible = false
            end
        end
    else
        FOVSystem.TargetLine.Visible = false
    end
end

function FOVSystem.Cleanup()
    if FOVSystem.Circle then FOVSystem.Circle:Remove() end
    if FOVSystem.InnerCircle then FOVSystem.InnerCircle:Remove() end
    if FOVSystem.CenterDot then FOVSystem.CenterDot:Remove() end
    if FOVSystem.CrosshairH then FOVSystem.CrosshairH:Remove() end
    if FOVSystem.CrosshairV then FOVSystem.CrosshairV:Remove() end
    if FOVSystem.TargetLine then FOVSystem.TargetLine:Remove() end
end

-- ═══════════════════════════════════════════════════════════════════
-- NPC SCANNER
-- ═══════════════════════════════════════════════════════════════════

local NPCScanner = {}

function NPCScanner.ScanWorkspace()
    NPCCache = {}
    
    local function ScanDescendants(parent)
        for _, child in pairs(parent:GetChildren()) do
            if child:IsA("Model") and Utilities.IsNPC(child) then
                local character, humanoid, rootPart = Utilities.GetCharacter(child)
                if character and humanoid and rootPart then
                    table.insert(NPCCache, {
                        Model = character,
                        Humanoid = humanoid,
                        RootPart = rootPart,
                    })
                end
            end
            
            if #child:GetChildren() > 0 and not child:IsA("Model") then
                ScanDescendants(child)
            end
        end
    end
    
    for _, location in pairs(Config.NPCDetection.SearchLocations) do
        ScanDescendants(location)
    end
    
    return NPCCache
end

function NPCScanner.GetValidNPCs()
    local validNPCs = {}
    local localChar = LocalPlayer.Character
    local localRoot = localChar and localChar:FindFirstChild("HumanoidRootPart")
    
    if not localRoot then return validNPCs end
    
    for _, npcData in pairs(NPCCache) do
        local isValid = true
        local model = npcData.Model
        local humanoid = npcData.Humanoid
        local rootPart = npcData.RootPart
        
        if not model or not model.Parent then
            isValid = false
        end
        
        if isValid and Config.Aimbot.AliveCheck then
            if not Utilities.IsAlive(humanoid) then
                isValid = false
            end
        end
        
        if isValid then
            local distance = Utilities.GetDistance3D(localRoot.Position, rootPart.Position)
            if distance > Config.Aimbot.MaxDistance then
                isValid = false
            end
            npcData.Distance = distance
        end
        
        if isValid then
            local aimPart = Utilities.GetAimPart(model)
            if aimPart then
                local screenPos, onScreen, depth = Utilities.WorldToScreen(aimPart.Position)
                if onScreen and depth > 0 then
                    npcData.AimPart = aimPart
                    npcData.ScreenPos = screenPos
                    npcData.OnScreen = onScreen
                    
                    if Config.Aimbot.FOVCheck then
                        local center = Utilities.GetScreenCenter()
                        local fovDistance = Utilities.GetDistance2D(screenPos, center)
                        if fovDistance > Config.Aimbot.FOVRadius then
                            isValid = false
                        end
                        npcData.FOVDistance = fovDistance
                    end
                else
                    isValid = false
                end
            else
                isValid = false
            end
        end
        
        if isValid and Config.Aimbot.WallCheck then
            local cameraPos = Camera.CFrame.Position
            local targetPos = npcData.AimPart.Position
            if not Utilities.IsVisible(cameraPos, targetPos, model) then
                isValid = false
            end
        end
        
        if isValid then
            table.insert(validNPCs, npcData)
        end
    end
    
    return validNPCs
end

function NPCScanner.GetBestTarget(validNPCs)
    if #validNPCs == 0 then return nil end
    
    if Config.Aimbot.StickyAim and CurrentTarget then
        for _, npcData in pairs(validNPCs) do
            if npcData.Model == CurrentTarget.Model then
                return npcData
            end
        end
    end
    
    local priority = Config.Aimbot.TargetPriority
    
    table.sort(validNPCs, function(a, b)
        if priority == "Distance" then
            return a.Distance < b.Distance
        elseif priority == "Health" then
            return a.Humanoid.Health < b.Humanoid.Health
        elseif priority == "FOV" then
            return (a.FOVDistance or 9999) < (b.FOVDistance or 9999)
        end
        return a.Distance < b.Distance
    end)
    
    return validNPCs[1]
end

-- ═══════════════════════════════════════════════════════════════════
-- ESP SYSTEM
-- ═══════════════════════════════════════════════════════════════════

local ESPSystem = {}

function ESPSystem.CreateHighlight(model, isTarget)
    if HighlightCache[model] then
        ESPSystem.UpdateHighlight(model, isTarget)
        return HighlightCache[model]
    end
    
    local highlight = Instance.new("Highlight")
    highlight.Name = "NPCAimbotHighlight"
    highlight.Adornee = model
    highlight.DepthMode = Config.ESP.Highlight.DepthMode
    
    if isTarget then
        highlight.OutlineColor = Config.Aura.OutlineColor
        highlight.FillColor = Config.Aura.FillColor
        highlight.OutlineTransparency = Config.Aura.OutlineTransparency
        highlight.FillTransparency = Config.Aura.FillTransparency
    else
        highlight.OutlineColor = Config.ESP.Highlight.OutlineColor
        highlight.FillColor = Config.ESP.Highlight.FillColor
        highlight.OutlineTransparency = Config.ESP.Highlight.OutlineTransparency
        highlight.FillTransparency = Config.ESP.Highlight.FillTransparency
    end
    
    highlight.Parent = model
    HighlightCache[model] = highlight
    
    return highlight
end

function ESPSystem.UpdateHighlight(model, isTarget)
    local highlight = HighlightCache[model]
    if not highlight then return end
    
    if isTarget then
        highlight.OutlineColor = Config.Aura.OutlineColor
        highlight.FillColor = Config.Aura.FillColor
        highlight.OutlineTransparency = Config.Aura.OutlineTransparency
        highlight.FillTransparency = Config.Aura.FillTransparency
    else
        highlight.OutlineColor = Config.ESP.Highlight.OutlineColor
        highlight.FillColor = Config.ESP.Highlight.FillColor
        highlight.OutlineTransparency = Config.ESP.Highlight.OutlineTransparency
        highlight.FillTransparency = Config.ESP.Highlight.FillTransparency
    end
end

function ESPSystem.RemoveHighlight(model)
    if HighlightCache[model] then
        HighlightCache[model]:Destroy()
        HighlightCache[model] = nil
    end
end

function ESPSystem.CreateESPDrawings(npcData)
    local model = npcData.Model
    
    if ESPCache[model] then
        return ESPCache[model]
    end
    
    local elements = {
        NameText = Drawing.new("Text"),
        HealthText = Drawing.new("Text"),
        HealthBarBg = Drawing.new("Square"),
        HealthBarFill = Drawing.new("Square"),
        DistanceText = Drawing.new("Text"),
        AimPointCircle = Drawing.new("Circle"),
    }
    
    -- Setup text elements
    for name, element in pairs(elements) do
        if element.ClassName == "Text" then
            element.Visible = false
            element.Size = 13
            element.Color = Color3.fromRGB(255, 255, 255)
            element.Center = true
            element.Outline = true
            element.OutlineColor = Color3.fromRGB(0, 0, 0)
            element.Font = Drawing.Fonts.UI
        end
    end
    
    -- Health bar background
    elements.HealthBarBg.Visible = false
    elements.HealthBarBg.Filled = true
    elements.HealthBarBg.Color = Color3.fromRGB(30, 30, 30)
    elements.HealthBarBg.Transparency = 0.8
    
    -- Health bar fill
    elements.HealthBarFill.Visible = false
    elements.HealthBarFill.Filled = true
    elements.HealthBarFill.Color = Color3.fromRGB(0, 255, 0)
    elements.HealthBarFill.Transparency = 1
    
    -- Aim point circle
    elements.AimPointCircle.Visible = false
    elements.AimPointCircle.Filled = false
    elements.AimPointCircle.Color = Theme.Accent
    elements.AimPointCircle.Thickness = 1
    elements.AimPointCircle.NumSides = 16
    elements.AimPointCircle.Radius = 5
    
    ESPCache[model] = elements
    return elements
end

function ESPSystem.UpdateESP(npcData, isTarget)
    local model = npcData.Model
    local humanoid = npcData.Humanoid
    local rootPart = npcData.RootPart
    
    if not model or not model.Parent then
        ESPSystem.CleanupESP(model)
        return
    end
    
    local localRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not localRoot then return end
    
    local distance = Utilities.GetDistance3D(localRoot.Position, rootPart.Position)
    
    if distance > Config.ESP.MaxDistance then
        ESPSystem.HideESP(model)
        return
    end
    
    -- Update 3D Highlight
    if Config.ESP.Highlight.Enabled then
        ESPSystem.CreateHighlight(model, isTarget)
    end
    
    local head = model:FindFirstChild("Head")
    if not head then return end
    
    local headPos, onScreen = Utilities.WorldToScreen(head.Position + Vector3.new(0, 1.5, 0))
    
    if not onScreen then
        ESPSystem.HideDrawings(model)
        return
    end
    
    local elements = ESPSystem.CreateESPDrawings(npcData)
    local yOffset = 0
    
    -- Name
    if Config.ESP.ShowName then
        local displayName = isTarget and "⦿ " .. model.Name .. " ⦿" or model.Name
        elements.NameText.Text = displayName
        elements.NameText.Position = headPos + Vector2.new(0, yOffset)
        elements.NameText.Color = isTarget and Theme.Success or Color3.fromRGB(255, 255, 255)
        elements.NameText.Size = isTarget and 14 or 13
        elements.NameText.Visible = true
        yOffset = yOffset + 16
    else
        elements.NameText.Visible = false
    end
    
    -- Health bar
    if Config.ESP.ShowHealth then
        local healthPercent = humanoid.Health / humanoid.MaxHealth
        local barWidth = 60
        local barHeight = 4
        
        local healthColor = Color3.fromRGB(
            255 - (healthPercent * 255),
            healthPercent * 255,
            0
        )
        
        elements.HealthBarBg.Position = headPos + Vector2.new(-barWidth/2, yOffset)
        elements.HealthBarBg.Size = Vector2.new(barWidth, barHeight)
        elements.HealthBarBg.Visible = true
        
        elements.HealthBarFill.Position = headPos + Vector2.new(-barWidth/2, yOffset)
        elements.HealthBarFill.Size = Vector2.new(barWidth * healthPercent, barHeight)
        elements.HealthBarFill.Color = healthColor
        elements.HealthBarFill.Visible = true
        
        yOffset = yOffset + 8
        
        elements.HealthText.Text = string.format("%d/%d", math.floor(humanoid.Health), math.floor(humanoid.MaxHealth))
        elements.HealthText.Position = headPos + Vector2.new(0, yOffset)
        elements.HealthText.Color = healthColor
        elements.HealthText.Size = 11
        elements.HealthText.Visible = true
        yOffset = yOffset + 14
    else
        elements.HealthBarBg.Visible = false
        elements.HealthBarFill.Visible = false
        elements.HealthText.Visible = false
    end
    
    -- Distance
    if Config.ESP.ShowDistance then
        elements.DistanceText.Text = string.format("[%.0f studs]", distance)
        elements.DistanceText.Position = headPos + Vector2.new(0, yOffset)
        elements.DistanceText.Color = Theme.TextDark
        elements.DistanceText.Size = 11
        elements.DistanceText.Visible = true
    else
        elements.DistanceText.Visible = false
    end
    
    -- Aim point indicator
    if Config.ESP.ShowAimPoint and npcData.AimPart then
        local aimPos, aimOnScreen = Utilities.WorldToScreen(npcData.AimPart.Position)
        if aimOnScreen then
            elements.AimPointCircle.Position = aimPos
            elements.AimPointCircle.Color = isTarget and Theme.Success or Theme.Accent
            elements.AimPointCircle.Visible = true
        else
            elements.AimPointCircle.Visible = false
        end
    else
        elements.AimPointCircle.Visible = false
    end
end

function ESPSystem.HideDrawings(model)
    local elements = ESPCache[model]
    if elements then
        for _, element in pairs(elements) do
            element.Visible = false
        end
    end
end

function ESPSystem.HideESP(model)
    ESPSystem.HideDrawings(model)
    ESPSystem.RemoveHighlight(model)
end

function ESPSystem.CleanupESP(model)
    local elements = ESPCache[model]
    if elements then
        for _, element in pairs(elements) do
            element:Remove()
        end
        ESPCache[model] = nil
    end
    ESPSystem.RemoveHighlight(model)
end

function ESPSystem.CleanupAll()
    for model, _ in pairs(ESPCache) do
        ESPSystem.CleanupESP(model)
    end
    for model, _ in pairs(HighlightCache) do
        ESPSystem.RemoveHighlight(model)
    end
end

-- ═══════════════════════════════════════════════════════════════════
-- AIMBOT CORE
-- ═══════════════════════════════════════════════════════════════════

local Aimbot = {}

function Aimbot.CalculateAimPosition(npcData)
    local aimPart = npcData.AimPart
    if not aimPart then return nil end
    
    local targetPos = aimPart.Position
    
    if Config.Aimbot.PredictMovement then
        local rootPart = npcData.RootPart
        if rootPart then
            local velocity = rootPart.AssemblyLinearVelocity or rootPart.Velocity or Vector3.new(0, 0, 0)
            targetPos = targetPos + (velocity * Config.Aimbot.PredictionStrength)
        end
    end
    
    return targetPos
end

function Aimbot.AimAt(targetPos)
    if not targetPos then return end
    
    local currentCFrame = Camera.CFrame
    local targetCFrame = CFrame.new(currentCFrame.Position, targetPos)
    
    local smoothness = Config.Aimbot.Smoothness
    local newCFrame = currentCFrame:Lerp(targetCFrame, 1 - smoothness)
    
    Camera.CFrame = newCFrame
end

function Aimbot.Process()
    if not Config.Aimbot.Enabled then 
        CurrentTarget = nil
        return 
    end
    
    if not IsAiming then
        CurrentTarget = nil
        return
    end
    
    NPCScanner.ScanWorkspace()
    local validNPCs = NPCScanner.GetValidNPCs()
    CurrentTarget = NPCScanner.GetBestTarget(validNPCs)
    
    if CurrentTarget then
        local aimPos = Aimbot.CalculateAimPosition(CurrentTarget)
        if aimPos then
            Aimbot.AimAt(aimPos)
        end
    end
end

-- ═══════════════════════════════════════════════════════════════════
-- AURA PULSE EFFECT
-- ═══════════════════════════════════════════════════════════════════

local AuraPulse = {}
AuraPulse.Time = 0

function AuraPulse.Update(dt)
    if not Config.Aura.PulseEffect then return end
    if not CurrentTarget then return end
    
    AuraPulse.Time = AuraPulse.Time + (dt * Config.Aura.PulseSpeed)
    
    local highlight = HighlightCache[CurrentTarget.Model]
    if highlight then
        local pulse = (math.sin(AuraPulse.Time * math.pi) + 1) / 2
        local baseTransparency = Config.Aura.OutlineTransparency
        highlight.OutlineTransparency = baseTransparency + (pulse * 0.4)
        
        -- Color pulse
        local h, s, v = Color3.toHSV(Config.Aura.OutlineColor)
        local newColor = Color3.fromHSV(h, s, 0.7 + pulse * 0.3)
        highlight.OutlineColor = newColor
    end
end

-- ═══════════════════════════════════════════════════════════════════
-- PREMIUM UI SYSTEM (Rayfield Style)
-- ═══════════════════════════════════════════════════════════════════

local UI = {}
UI.ScreenGui = nil
UI.MainFrame = nil
UI.Tabs = {}
UI.TabContents = {}
UI.Notifications = {}

-- Notification System
function UI.Notify(title, message, duration, notifType)
    duration = duration or 3
    notifType = notifType or "Info"
    
    local notifColor = Theme.Info
    if notifType == "Success" then notifColor = Theme.Success
    elseif notifType == "Warning" then notifColor = Theme.Warning
    elseif notifType == "Error" then notifColor = Theme.Error
    end
    
    local notifFrame = Utilities.Create("Frame", {
        Size = UDim2.new(0, 280, 0, 70),
        Position = UDim2.new(1, 300, 1, -80 - (#UI.Notifications * 80)),
        BackgroundColor3 = Theme.CardBackground,
        BorderSizePixel = 0,
        Parent = UI.ScreenGui,
    })
    
    Utilities.Create("UICorner", {CornerRadius = Theme.CornerRadius, Parent = notifFrame})
    Utilities.Create("UIStroke", {Color = notifColor, Thickness = 1, Transparency = 0.5, Parent = notifFrame})
    
    -- Accent bar
    local accentBar = Utilities.Create("Frame", {
        Size = UDim2.new(0, 4, 1, -10),
        Position = UDim2.new(0, 5, 0, 5),
        BackgroundColor3 = notifColor,
        BorderSizePixel = 0,
        Parent = notifFrame,
    })
    Utilities.Create("UICorner", {CornerRadius = UDim.new(0, 2), Parent = accentBar})
    
    -- Icon
    local iconText = "ℹ"
    if notifType == "Success" then iconText = "✓"
    elseif notifType == "Warning" then iconText = "⚠"
    elseif notifType == "Error" then iconText = "✕"
    end
    
    Utilities.Create("TextLabel", {
        Size = UDim2.new(0, 30, 0, 30),
        Position = UDim2.new(0, 15, 0, 10),
        BackgroundTransparency = 1,
        Text = iconText,
        TextColor3 = notifColor,
        TextSize = 20,
        Font = Theme.FontBold,
        Parent = notifFrame,
    })
    
    -- Title
    Utilities.Create("TextLabel", {
        Size = UDim2.new(1, -60, 0, 20),
        Position = UDim2.new(0, 50, 0, 10),
        BackgroundTransparency = 1,
        Text = title,
        TextColor3 = Theme.Text,
        TextSize = 14,
        Font = Theme.FontBold,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = notifFrame,
    })
    
    -- Message
    Utilities.Create("TextLabel", {
        Size = UDim2.new(1, -60, 0, 30),
        Position = UDim2.new(0, 50, 0, 32),
        BackgroundTransparency = 1,
        Text = message,
        TextColor3 = Theme.TextDark,
        TextSize = 12,
        Font = Theme.Font,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextWrapped = true,
        Parent = notifFrame,
    })
    
    table.insert(UI.Notifications, notifFrame)
    
    -- Animate in
    Utilities.Tween(notifFrame, {Position = UDim2.new(1, -300, 1, -80 - ((#UI.Notifications - 1) * 80))}, 0.3)
    
    -- Auto remove
    task.delay(duration, function()
        Utilities.Tween(notifFrame, {Position = UDim2.new(1, 300, notifFrame.Position.Y.Scale, notifFrame.Position.Y.Offset)}, 0.3)
        task.wait(0.3)
        local index = table.find(UI.Notifications, notifFrame)
        if index then
            table.remove(UI.Notifications, index)
        end
        notifFrame:Destroy()
        
        -- Reposition remaining notifications
        for i, notif in pairs(UI.Notifications) do
            Utilities.Tween(notif, {Position = UDim2.new(1, -300, 1, -80 - ((i - 1) * 80))}, 0.2)
        end
    end)
end

-- Create Toggle Element
function UI.CreateToggle(parent, name, default, callback)
    local toggleFrame = Utilities.Create("Frame", {
        Size = UDim2.new(1, -20, 0, 45),
        BackgroundColor3 = Theme.CardBackground,
        BorderSizePixel = 0,
        Parent = parent,
    })
    Utilities.Create("UICorner", {CornerRadius = Theme.CornerRadiusSmall, Parent = toggleFrame})
    
    -- Hover effect
    toggleFrame.MouseEnter:Connect(function()
        Utilities.Tween(toggleFrame, {BackgroundColor3 = Theme.TertiaryBackground}, Theme.TweenSpeedFast)
    end)
    toggleFrame.MouseLeave:Connect(function()
        Utilities.Tween(toggleFrame, {BackgroundColor3 = Theme.CardBackground}, Theme.TweenSpeedFast)
    end)
    
    -- Label
    Utilities.Create("TextLabel", {
        Size = UDim2.new(0.7, 0, 1, 0),
        Position = UDim2.new(0, 15, 0, 0),
        BackgroundTransparency = 1,
        Text = name,
        TextColor3 = Theme.Text,
        TextSize = 13,
        Font = Theme.Font,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = toggleFrame,
    })
    
    -- Toggle button background
    local toggleBg = Utilities.Create("Frame", {
        Size = UDim2.new(0, 50, 0, 26),
        Position = UDim2.new(1, -65, 0.5, -13),
        BackgroundColor3 = default and Theme.Accent or Theme.Divider,
        BorderSizePixel = 0,
        Parent = toggleFrame,
    })
    Utilities.Create("UICorner", {CornerRadius = UDim.new(0.5, 0), Parent = toggleBg})
    
    -- Toggle circle
    local toggleCircle = Utilities.Create("Frame", {
        Size = UDim2.new(0, 20, 0, 20),
        Position = default and UDim2.new(1, -23, 0.5, -10) or UDim2.new(0, 3, 0.5, -10),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BorderSizePixel = 0,
        Parent = toggleBg,
    })
    Utilities.Create("UICorner", {CornerRadius = UDim.new(0.5, 0), Parent = toggleCircle})
    
    local enabled = default
    
    local function UpdateVisual()
        if enabled then
            Utilities.Tween(toggleBg, {BackgroundColor3 = Theme.Accent}, Theme.TweenSpeedFast)
            Utilities.Tween(toggleCircle, {Position = UDim2.new(1, -23, 0.5, -10)}, Theme.TweenSpeedFast)
        else
            Utilities.Tween(toggleBg, {BackgroundColor3 = Theme.Divider}, Theme.TweenSpeedFast)
            Utilities.Tween(toggleCircle, {Position = UDim2.new(0, 3, 0.5, -10)}, Theme.TweenSpeedFast)
        end
    end
    
    -- Click detection
    local clickDetector = Utilities.Create("TextButton", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Text = "",
        Parent = toggleFrame,
    })
    
    clickDetector.MouseButton1Click:Connect(function()
        enabled = not enabled
        UpdateVisual()
        callback(enabled)
    end)
    
    return toggleFrame, function(value)
        enabled = value
        UpdateVisual()
    end
end

-- Create Slider Element
function UI.CreateSlider(parent, name, min, max, default, callback)
    local sliderFrame = Utilities.Create("Frame", {
        Size = UDim2.new(1, -20, 0, 60),
        BackgroundColor3 = Theme.CardBackground,
        BorderSizePixel = 0,
        Parent = parent,
    })
    Utilities.Create("UICorner", {CornerRadius = Theme.CornerRadiusSmall, Parent = sliderFrame})
    
    -- Label
    Utilities.Create("TextLabel", {
        Size = UDim2.new(0.6, 0, 0, 25),
        Position = UDim2.new(0, 15, 0, 5),
        BackgroundTransparency = 1,
        Text = name,
        TextColor3 = Theme.Text,
        TextSize = 13,
        Font = Theme.Font,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = sliderFrame,
    })
    
    -- Value label
    local valueLabel = Utilities.Create("TextLabel", {
        Size = UDim2.new(0.3, 0, 0, 25),
        Position = UDim2.new(0.65, 0, 0, 5),
        BackgroundTransparency = 1,
        Text = tostring(default),
        TextColor3 = Theme.Accent,
        TextSize = 14,
        Font = Theme.FontBold,
        TextXAlignment = Enum.TextXAlignment.Right,
        Parent = sliderFrame,
    })
    
    -- Slider track
    local sliderTrack = Utilities.Create("Frame", {
        Size = UDim2.new(1, -30, 0, 8),
        Position = UDim2.new(0, 15, 0, 38),
        BackgroundColor3 = Theme.Divider,
        BorderSizePixel = 0,
        Parent = sliderFrame,
    })
    Utilities.Create("UICorner", {CornerRadius = UDim.new(0.5, 0), Parent = sliderTrack})
    
    -- Slider fill
    local sliderFill = Utilities.Create("Frame", {
        Size = UDim2.new((default - min) / (max - min), 0, 1, 0),
        BackgroundColor3 = Theme.Accent,
        BorderSizePixel = 0,
        Parent = sliderTrack,
    })
    Utilities.Create("UICorner", {CornerRadius = UDim.new(0.5, 0), Parent = sliderFill})
    
    -- Slider knob
    local sliderKnob = Utilities.Create("Frame", {
        Size = UDim2.new(0, 18, 0, 18),
        Position = UDim2.new((default - min) / (max - min), -9, 0.5, -9),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BorderSizePixel = 0,
        Parent = sliderTrack,
    })
    Utilities.Create("UICorner", {CornerRadius = UDim.new(0.5, 0), Parent = sliderKnob})
    Utilities.Create("UIStroke", {Color = Theme.Accent, Thickness = 2, Parent = sliderKnob})
    
    local dragging = false
    
    local function UpdateSlider(inputPos)
        local relativeX = math.clamp((inputPos.X - sliderTrack.AbsolutePosition.X) / sliderTrack.AbsoluteSize.X, 0, 1)
        local value = math.floor(min + (max - min) * relativeX)
        
        sliderFill.Size = UDim2.new(relativeX, 0, 1, 0)
        sliderKnob.Position = UDim2.new(relativeX, -9, 0.5, -9)
        valueLabel.Text = tostring(value)
        
        callback(value)
    end
    
    sliderTrack.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            UpdateSlider(input.Position)
        end
    end)
    
    sliderTrack.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    
    sliderKnob.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            UpdateSlider(input.Position)
        end
    end)
    
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    
    return sliderFrame
end

-- Create Dropdown Element
function UI.CreateDropdown(parent, name, options, default, callback)
    local dropdownFrame = Utilities.Create("Frame", {
        Size = UDim2.new(1, -20, 0, 45),
        BackgroundColor3 = Theme.CardBackground,
        BorderSizePixel = 0,
        ClipsDescendants = false,
        Parent = parent,
    })
    Utilities.Create("UICorner", {CornerRadius = Theme.CornerRadiusSmall, Parent = dropdownFrame})
    
    -- Label
    Utilities.Create("TextLabel", {
        Size = UDim2.new(0.5, 0, 1, 0),
        Position = UDim2.new(0, 15, 0, 0),
        BackgroundTransparency = 1,
        Text = name,
        TextColor3 = Theme.Text,
        TextSize = 13,
        Font = Theme.Font,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = dropdownFrame,
    })
    
    -- Dropdown button
    local dropButton = Utilities.Create("TextButton", {
        Size = UDim2.new(0.45, 0, 0, 30),
        Position = UDim2.new(0.52, 0, 0.5, -15),
        BackgroundColor3 = Theme.TertiaryBackground,
        Text = default .. "  ▼",
        TextColor3 = Theme.Text,
        TextSize = 12,
        Font = Theme.Font,
        Parent = dropdownFrame,
    })
    Utilities.Create("UICorner", {CornerRadius = Theme.CornerRadiusSmall, Parent = dropButton})
    Utilities.Create("UIStroke", {Color = Theme.Divider, Thickness = 1, Parent = dropButton})
    
    -- Options container
    local optionsContainer = Utilities.Create("Frame", {
        Size = UDim2.new(0.45, 0, 0, 0),
        Position = UDim2.new(0.52, 0, 1, 5),
        BackgroundColor3 = Theme.SecondaryBackground,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        Visible = false,
        ZIndex = 100,
        Parent = dropdownFrame,
    })
    Utilities.Create("UICorner", {CornerRadius = Theme.CornerRadiusSmall, Parent = optionsContainer})
    Utilities.Create("UIStroke", {Color = Theme.Divider, Thickness = 1, Parent = optionsContainer})
    
    local optionsList = Utilities.Create("UIListLayout", {
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = optionsContainer,
    })
    
    local isOpen = false
    
    for i, option in ipairs(options) do
        local optionBtn = Utilities.Create("TextButton", {
            Size = UDim2.new(1, 0, 0, 30),
            BackgroundColor3 = Theme.SecondaryBackground,
            BackgroundTransparency = 0,
            Text = option,
            TextColor3 = Theme.Text,
            TextSize = 12,
            Font = Theme.Font,
            ZIndex = 101,
            Parent = optionsContainer,
        })
        
        optionBtn.MouseEnter:Connect(function()
            Utilities.Tween(optionBtn, {BackgroundColor3 = Theme.TertiaryBackground}, Theme.TweenSpeedFast)
        end)
        optionBtn.MouseLeave:Connect(function()
            Utilities.Tween(optionBtn, {BackgroundColor3 = Theme.SecondaryBackground}, Theme.TweenSpeedFast)
        end)
        
        optionBtn.MouseButton1Click:Connect(function()
            dropButton.Text = option .. "  ▼"
            isOpen = false
            Utilities.Tween(optionsContainer, {Size = UDim2.new(0.45, 0, 0, 0)}, Theme.TweenSpeedFast)
            task.wait(Theme.TweenSpeedFast)
            optionsContainer.Visible = false
            callback(option)
        end)
    end
    
    dropButton.MouseButton1Click:Connect(function()
        isOpen = not isOpen
        if isOpen then
            optionsContainer.Visible = true
            Utilities.Tween(optionsContainer, {Size = UDim2.new(0.45, 0, 0, #options * 30)}, Theme.TweenSpeedFast)
        else
            Utilities.Tween(optionsContainer, {Size = UDim2.new(0.45, 0, 0, 0)}, Theme.TweenSpeedFast)
            task.wait(Theme.TweenSpeedFast)
            optionsContainer.Visible = false
        end
    end)
    
    return dropdownFrame
end

-- Create Color Picker
function UI.CreateColorPicker(parent, name, default, callback)
    local colorFrame = Utilities.Create("Frame", {
        Size = UDim2.new(1, -20, 0, 45),
        BackgroundColor3 = Theme.CardBackground,
        BorderSizePixel = 0,
        Parent = parent,
    })
    Utilities.Create("UICorner", {CornerRadius = Theme.CornerRadiusSmall, Parent = colorFrame})
    
    -- Label
    Utilities.Create("TextLabel", {
        Size = UDim2.new(0.7, 0, 1, 0),
        Position = UDim2.new(0, 15, 0, 0),
        BackgroundTransparency = 1,
        Text = name,
        TextColor3 = Theme.Text,
        TextSize = 13,
        Font = Theme.Font,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = colorFrame,
    })
    
    -- Color preview
    local colorPreview = Utilities.Create("Frame", {
        Size = UDim2.new(0, 35, 0, 25),
        Position = UDim2.new(1, -50, 0.5, -12.5),
        BackgroundColor3 = default,
        BorderSizePixel = 0,
        Parent = colorFrame,
    })
    Utilities.Create("UICorner", {CornerRadius = Theme.CornerRadiusSmall, Parent = colorPreview})
    Utilities.Create("UIStroke", {Color = Theme.Divider, Thickness = 1, Parent = colorPreview})
    
    -- Simple color presets
    local colors = {
        Color3.fromRGB(255, 50, 50),
        Color3.fromRGB(50, 255, 50),
        Color3.fromRGB(50, 50, 255),
        Color3.fromRGB(255, 255, 50),
        Color3.fromRGB(255, 50, 255),
        Color3.fromRGB(50, 255, 255),
        Color3.fromRGB(255, 255, 255),
        Theme.Accent,
    }
    
    local currentIndex = 1
    for i, color in ipairs(colors) do
        if color == default then
            currentIndex = i
            break
        end
    end
    
    local clickDetector = Utilities.Create("TextButton", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Text = "",
        Parent = colorPreview,
    })
    
    clickDetector.MouseButton1Click:Connect(function()
        currentIndex = (currentIndex % #colors) + 1
        local newColor = colors[currentIndex]
        colorPreview.BackgroundColor3 = newColor
        callback(newColor)
    end)
    
    return colorFrame
end

-- Create Section Header
function UI.CreateSection(parent, name)
    local section = Utilities.Create("Frame", {
        Size = UDim2.new(1, -20, 0, 35),
        BackgroundTransparency = 1,
        Parent = parent,
    })
    
    -- Line left
    Utilities.Create("Frame", {
        Size = UDim2.new(0.15, 0, 0, 1),
        Position = UDim2.new(0, 0, 0.5, 0),
        BackgroundColor3 = Theme.Divider,
        BorderSizePixel = 0,
        Parent = section,
    })
    
    -- Text
    Utilities.Create("TextLabel", {
        Size = UDim2.new(0.7, 0, 1, 0),
        Position = UDim2.new(0.15, 0, 0, 0),
        BackgroundTransparency = 1,
        Text = name,
        TextColor3 = Theme.Accent,
        TextSize = 12,
        Font = Theme.FontBold,
        Parent = section,
    })
    
    -- Line right
    Utilities.Create("Frame", {
        Size = UDim2.new(0.15, 0, 0, 1),
        Position = UDim2.new(0.85, 0, 0.5, 0),
        BackgroundColor3 = Theme.Divider,
        BorderSizePixel = 0,
        Parent = section,
    })
    
    return section
end

-- Create Button
function UI.CreateButton(parent, name, callback)
    local buttonFrame = Utilities.Create("TextButton", {
        Size = UDim2.new(1, -20, 0, 40),
        BackgroundColor3 = Theme.Accent,
        Text = name,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextSize = 14,
        Font = Theme.FontBold,
        Parent = parent,
    })
    Utilities.Create("UICorner", {CornerRadius = Theme.CornerRadiusSmall, Parent = buttonFrame})
    
    -- Gradient
    local gradient = Utilities.Create("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Theme.Accent),
            ColorSequenceKeypoint.new(1, Theme.AccentDark),
        }),
        Rotation = 90,
        Parent = buttonFrame,
    })
    
    buttonFrame.MouseEnter:Connect(function()
        Utilities.Tween(buttonFrame, {BackgroundColor3 = Theme.AccentLight}, Theme.TweenSpeedFast)
    end)
    buttonFrame.MouseLeave:Connect(function()
        Utilities.Tween(buttonFrame, {BackgroundColor3 = Theme.Accent}, Theme.TweenSpeedFast)
    end)
    
    buttonFrame.MouseButton1Click:Connect(function()
        -- Click effect
        local originalSize = buttonFrame.Size
        Utilities.Tween(buttonFrame, {Size = UDim2.new(originalSize.X.Scale, originalSize.X.Offset - 4, originalSize.Y.Scale, originalSize.Y.Offset - 2)}, 0.1)
        task.wait(0.1)
        Utilities.Tween(buttonFrame, {Size = originalSize}, 0.1)
        callback()
    end)
    
    return buttonFrame
end

-- Create Main UI
function UI.Create()
    -- Screen Gui
    UI.ScreenGui = Utilities.Create("ScreenGui", {
        Name = "NPCAimbotPremiumUI",
        ResetOnSpawn = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    })
    
    -- Try to parent to CoreGui, fallback to PlayerGui
    local success, err = pcall(function()
        UI.ScreenGui.Parent = CoreGui
    end)
    if not success then
        UI.ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    end
    
    -- Main Container
    UI.MainFrame = Utilities.Create("Frame", {
        Size = UDim2.new(0, 380, 0, 500),
        Position = UDim2.new(0.5, -190, 0.5, -250),
        BackgroundColor3 = Theme.Background,
        BorderSizePixel = 0,
        Parent = UI.ScreenGui,
    })
    Utilities.Create("UICorner", {CornerRadius = Theme.CornerRadiusLarge, Parent = UI.MainFrame})
    
    -- Shadow
    local shadow = Utilities.Create("ImageLabel", {
        Size = UDim2.new(1, 50, 1, 50),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = 1,
        Image = "rbxassetid://6014261993",
        ImageColor3 = Color3.fromRGB(0, 0, 0),
        ImageTransparency = 0.5,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(49, 49, 450, 450),
        ZIndex = -1,
        Parent = UI.MainFrame,
    })
    
    -- Title Bar
    local titleBar = Utilities.Create("Frame", {
        Size = UDim2.new(1, 0, 0, 50),
        BackgroundColor3 = Theme.SecondaryBackground,
        BorderSizePixel = 0,
        Parent = UI.MainFrame,
    })
    Utilities.Create("UICorner", {CornerRadius = Theme.CornerRadiusLarge, Parent = titleBar})
    
    -- Fix bottom corners of title bar
    Utilities.Create("Frame", {
        Size = UDim2.new(1, 0, 0, 15),
        Position = UDim2.new(0, 0, 1, -15),
        BackgroundColor3 = Theme.SecondaryBackground,
        BorderSizePixel = 0,
        Parent = titleBar,
    })
    
    -- Logo/Icon
    local logoFrame = Utilities.Create("Frame", {
        Size = UDim2.new(0, 35, 0, 35),
        Position = UDim2.new(0, 10, 0.5, -17.5),
        BackgroundColor3 = Theme.Accent,
        BorderSizePixel = 0,
        Parent = titleBar,
    })
    Utilities.Create("UICorner", {CornerRadius = Theme.CornerRadiusSmall, Parent = logoFrame})
    
    Utilities.Create("TextLabel", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Text = "⊕",
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextSize = 22,
        Font = Theme.FontBold,
        Parent = logoFrame,
    })
    
    -- Title
    Utilities.Create("TextLabel", {
        Size = UDim2.new(0, 200, 0, 20),
        Position = UDim2.new(0, 55, 0, 8),
        BackgroundTransparency = 1,
        Text = "NPC Aimbot Pro",
        TextColor3 = Theme.Text,
        TextSize = 16,
        Font = Theme.FontBold,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = titleBar,
    })
    
    -- Subtitle
    Utilities.Create("TextLabel", {
        Size = UDim2.new(0, 200, 0, 15),
        Position = UDim2.new(0, 55, 0, 28),
        BackgroundTransparency = 1,
        Text = "Premium Edition v3.0",
        TextColor3 = Theme.TextDarker,
        TextSize = 11,
        Font = Theme.Font,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = titleBar,
    })
    
    -- Window Controls
    local controlsFrame = Utilities.Create("Frame", {
        Size = UDim2.new(0, 80, 0, 30),
        Position = UDim2.new(1, -90, 0.5, -15),
        BackgroundTransparency = 1,
        Parent = titleBar,
    })
    
    -- Minimize Button
    local minimizeBtn = Utilities.Create("TextButton", {
        Size = UDim2.new(0, 30, 0, 30),
        Position = UDim2.new(0, 0, 0, 0),
        BackgroundColor3 = Theme.TertiaryBackground,
        Text = "─",
        TextColor3 = Theme.TextDark,
        TextSize = 16,
        Font = Theme.FontBold,
        Parent = controlsFrame,
    })
    Utilities.Create("UICorner", {CornerRadius = Theme.CornerRadiusSmall, Parent = minimizeBtn})
    
    -- Close Button
    local closeBtn = Utilities.Create("TextButton", {
        Size = UDim2.new(0, 30, 0, 30),
        Position = UDim2.new(0, 40, 0, 0),
        BackgroundColor3 = Theme.Error,
        Text = "✕",
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextSize = 14,
        Font = Theme.FontBold,
        Parent = controlsFrame,
    })
    Utilities.Create("UICorner", {CornerRadius = Theme.CornerRadiusSmall, Parent = closeBtn})
    
    -- Tab Bar
    local tabBar = Utilities.Create("Frame", {
        Size = UDim2.new(1, -20, 0, 40),
        Position = UDim2.new(0, 10, 0, 55),
        BackgroundColor3 = Theme.SecondaryBackground,
        BorderSizePixel = 0,
        Parent = UI.MainFrame,
    })
    Utilities.Create("UICorner", {CornerRadius = Theme.CornerRadiusSmall, Parent = tabBar})
    
    local tabLayout = Utilities.Create("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        Padding = UDim.new(0, 5),
        Parent = tabBar,
    })
    
    local tabPadding = Utilities.Create("UIPadding", {
        PaddingLeft = UDim.new(0, 5),
        PaddingRight = UDim.new(0, 5),
        PaddingTop = UDim.new(0, 5),
        PaddingBottom = UDim.new(0, 5),
        Parent = tabBar,
    })
    
    -- Content Area
    local contentArea = Utilities.Create("Frame", {
        Size = UDim2.new(1, -20, 1, -110),
        Position = UDim2.new(0, 10, 0, 100),
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        Parent = UI.MainFrame,
    })
    
    -- Tab creation helper
    local function CreateTab(name, icon)
        local tabBtn = Utilities.Create("TextButton", {
            Size = UDim2.new(0, 80, 1, 0),
            BackgroundColor3 = name == CurrentTab and Theme.Accent or Theme.TertiaryBackground,
            Text = icon .. " " .. name,
            TextColor3 = name == CurrentTab and Color3.fromRGB(255, 255, 255) or Theme.TextDark,
            TextSize = 11,
            Font = Theme.Font,
            Parent = tabBar,
        })
        Utilities.Create("UICorner", {CornerRadius = Theme.CornerRadiusSmall, Parent = tabBtn})
        
        local tabContent = Utilities.Create("ScrollingFrame", {
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = 1,
            ScrollBarThickness = 3,
            ScrollBarImageColor3 = Theme.Accent,
            CanvasSize = UDim2.new(0, 0, 0, 0),
            Visible = name == CurrentTab,
            Parent = contentArea,
        })
        
        local contentLayout = Utilities.Create("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 8),
            Parent = tabContent,
        })
        
        local contentPadding = Utilities.Create("UIPadding", {
            PaddingLeft = UDim.new(0, 5),
            PaddingRight = UDim.new(0, 5),
            PaddingTop = UDim.new(0, 5),
            PaddingBottom = UDim.new(0, 5),
            Parent = tabContent,
        })
        
        contentLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
            tabContent.CanvasSize = UDim2.new(0, 0, 0, contentLayout.AbsoluteContentSize.Y + 20)
        end)
        
        UI.Tabs[name] = tabBtn
        UI.TabContents[name] = tabContent
        
        tabBtn.MouseButton1Click:Connect(function()
            CurrentTab = name
            for tabName, btn in pairs(UI.Tabs) do
                if tabName == name then
                    Utilities.Tween(btn, {BackgroundColor3 = Theme.Accent}, Theme.TweenSpeedFast)
                    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
                    UI.TabContents[tabName].Visible = true
                else
                    Utilities.Tween(btn, {BackgroundColor3 = Theme.TertiaryBackground}, Theme.TweenSpeedFast)
                    btn.TextColor3 = Theme.TextDark
                    UI.TabContents[tabName].Visible = false
                end
            end
        end)
        
        return tabContent
    end
    
    -- Create Tabs
    local aimbotTab = CreateTab("Aimbot", "🎯")
    local espTab = CreateTab("ESP", "👁")
    local visualsTab = CreateTab("Visuals", "✨")
    local settingsTab = CreateTab("Settings", "⚙")
    
    -- ═══════════════════════════════════════════════════════════════
    -- AIMBOT TAB CONTENT
    -- ═══════════════════════════════════════════════════════════════
    
    UI.CreateSection(aimbotTab, "Main Settings")
    
    UI.CreateToggle(aimbotTab, "Enable Aimbot", Config.Aimbot.Enabled, function(value)
        Config.Aimbot.Enabled = value
        UI.Notify("Aimbot", value and "Aimbot enabled" or "Aimbot disabled", 2, value and "Success" or "Info")
    end)
    
    UI.CreateToggle(aimbotTab, "Wall Check", Config.Aimbot.WallCheck, function(value)
        Config.Aimbot.WallCheck = value
    end)
    
    UI.CreateToggle(aimbotTab, "Alive Check", Config.Aimbot.AliveCheck, function(value)
        Config.Aimbot.AliveCheck = value
    end)
    
    UI.CreateToggle(aimbotTab, "FOV Check", Config.Aimbot.FOVCheck, function(value)
        Config.Aimbot.FOVCheck = value
    end)
    
    UI.CreateToggle(aimbotTab, "Sticky Aim", Config.Aimbot.StickyAim, function(value)
        Config.Aimbot.StickyAim = value
    end)
    
    UI.CreateToggle(aimbotTab, "Predict Movement", Config.Aimbot.PredictMovement, function(value)
        Config.Aimbot.PredictMovement = value
    end)
    
    UI.CreateSection(aimbotTab, "Aim Settings")
    
    UI.CreateSlider(aimbotTab, "FOV Radius", 50, 500, Config.Aimbot.FOVRadius, function(value)
        Config.Aimbot.FOVRadius = value
    end)
    
    UI.CreateSlider(aimbotTab, "Smoothness", 1, 50, math.floor(Config.Aimbot.Smoothness * 100), function(value)
        Config.Aimbot.Smoothness = value / 100
    end)
    
    UI.CreateSlider(aimbotTab, "Max Distance", 100, 2000, Config.Aimbot.MaxDistance, function(value)
        Config.Aimbot.MaxDistance = value
    end)
    
    UI.CreateSlider(aimbotTab, "Prediction", 1, 30, math.floor(Config.Aimbot.PredictionStrength * 100), function(value)
        Config.Aimbot.PredictionStrength = value / 100
    end)
    
    UI.CreateSection(aimbotTab, "Target Settings")
    
    UI.CreateDropdown(aimbotTab, "Aim Part", {"Head", "Torso", "HumanoidRootPart"}, Config.Aimbot.AimPart, function(value)
        Config.Aimbot.AimPart = value
    end)
    
    UI.CreateDropdown(aimbotTab, "Priority", {"FOV", "Distance", "Health"}, Config.Aimbot.TargetPriority, function(value)
        Config.Aimbot.TargetPriority = value
    end)
    
    -- ═══════════════════════════════════════════════════════════════
    -- ESP TAB CONTENT
    -- ═══════════════════════════════════════════════════════════════
    
    UI.CreateSection(espTab, "ESP Settings")
    
    UI.CreateToggle(espTab, "Enable ESP", Config.ESP.Enabled, function(value)
        Config.ESP.Enabled = value
        if not value then ESPSystem.CleanupAll() end
        UI.Notify("ESP", value and "ESP enabled" or "ESP disabled", 2, value and "Success" or "Info")
    end)
    
    UI.CreateToggle(espTab, "3D Highlight", Config.ESP.Highlight.Enabled, function(value)
        Config.ESP.Highlight.Enabled = value
    end)
    
    UI.CreateToggle(espTab, "Show Names", Config.ESP.ShowName, function(value)
        Config.ESP.ShowName = value
    end)
    
    UI.CreateToggle(espTab, "Show Health", Config.ESP.ShowHealth, function(value)
        Config.ESP.ShowHealth = value
    end)
    
    UI.CreateToggle(espTab, "Show Distance", Config.ESP.ShowDistance, function(value)
        Config.ESP.ShowDistance = value
    end)
    
    UI.CreateToggle(espTab, "Show Aim Point", Config.ESP.ShowAimPoint, function(value)
        Config.ESP.ShowAimPoint = value
    end)
    
    UI.CreateToggle(espTab, "Target Line", Config.ESP.TargetIndicator.Enabled, function(value)
        Config.ESP.TargetIndicator.Enabled = value
    end)
    
    UI.CreateSection(espTab, "Colors")
    
    UI.CreateColorPicker(espTab, "ESP Color", Config.ESP.Highlight.OutlineColor, function(color)
        Config.ESP.Highlight.OutlineColor = color
        Config.ESP.Highlight.FillColor = color
    end)
    
    UI.CreateColorPicker(espTab, "Target Color", Config.ESP.TargetIndicator.Color, function(color)
        Config.ESP.TargetIndicator.Color = color
    end)
    
    UI.CreateSlider(espTab, "ESP Distance", 200, 2000, Config.ESP.MaxDistance, function(value)
        Config.ESP.MaxDistance = value
    end)
    
    -- ═══════════════════════════════════════════════════════════════
    -- VISUALS TAB CONTENT
    -- ═══════════════════════════════════════════════════════════════
    
    UI.CreateSection(visualsTab, "FOV Circle")
    
    UI.CreateToggle(visualsTab, "Show FOV Circle", Config.FOVCircle.Enabled, function(value)
        Config.FOVCircle.Enabled = value
    end)
    
    UI.CreateToggle(visualsTab, "Rainbow FOV", Config.FOVCircle.Rainbow, function(value)
        Config.FOVCircle.Rainbow = value
    end)
    
    UI.CreateToggle(visualsTab, "Pulse Effect", Config.FOVCircle.PulseEffect, function(value)
        Config.FOVCircle.PulseEffect = value
    end)
    
    UI.CreateSlider(visualsTab, "FOV Thickness", 1, 5, Config.FOVCircle.Thickness, function(value)
        Config.FOVCircle.Thickness = value
    end)
    
    UI.CreateSlider(visualsTab, "FOV Segments", 16, 128, Config.FOVCircle.Segments, function(value)
        Config.FOVCircle.Segments = value
    end)
    
    UI.CreateColorPicker(visualsTab, "FOV Color", Config.FOVCircle.Color, function(color)
        Config.FOVCircle.Color = color
    end)
    
    UI.CreateSection(visualsTab, "Target Aura")
    
    UI.CreateToggle(visualsTab, "Enable Aura", Config.Aura.Enabled, function(value)
        Config.Aura.Enabled = value
    end)
    
    UI.CreateToggle(visualsTab, "Aura Pulse", Config.Aura.PulseEffect, function(value)
        Config.Aura.PulseEffect = value
    end)
    
    UI.CreateSlider(visualsTab, "Pulse Speed", 1, 10, Config.Aura.PulseSpeed, function(value)
        Config.Aura.PulseSpeed = value
    end)
    
    UI.CreateColorPicker(visualsTab, "Aura Color", Config.Aura.OutlineColor, function(color)
        Config.Aura.OutlineColor = color
        Config.Aura.FillColor = color
    end)
    
    -- ═══════════════════════════════════════════════════════════════
    -- SETTINGS TAB CONTENT
    -- ═══════════════════════════════════════════════════════════════
    
    UI.CreateSection(settingsTab, "Information")
    
    -- Info display
    local infoFrame = Utilities.Create("Frame", {
        Size = UDim2.new(1, -20, 0, 100),
        BackgroundColor3 = Theme.CardBackground,
        BorderSizePixel = 0,
        Parent = settingsTab,
    })
    Utilities.Create("UICorner", {CornerRadius = Theme.CornerRadiusSmall, Parent = infoFrame})
    
    Utilities.Create("TextLabel", {
        Size = UDim2.new(1, -20, 1, -10),
        Position = UDim2.new(0, 10, 0, 5),
        BackgroundTransparency = 1,
        Text = "NPC Aimbot Premium v3.0\n\nPC: Hold Right Mouse Button to aim\nMobile: Use the AIM button\n\nThis script only targets NPCs, not players.",
        TextColor3 = Theme.TextDark,
        TextSize = 11,
        Font = Theme.Font,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        TextWrapped = true,
        Parent = infoFrame,
    })
    
    UI.CreateSection(settingsTab, "Actions")
    
    UI.CreateButton(settingsTab, "🔄 Refresh NPCs", function()
        NPCScanner.ScanWorkspace()
        UI.Notify("Scanner", "Found " .. #NPCCache .. " NPCs", 2, "Info")
    end)
    
    UI.CreateButton(settingsTab, "🗑️ Clear ESP Cache", function()
        ESPSystem.CleanupAll()
        UI.Notify("ESP", "ESP cache cleared", 2, "Success")
    end)
    
    UI.CreateButton(settingsTab, "📋 Copy Config", function()
        -- Would copy config to clipboard if available
        UI.Notify("Config", "Config copied (simulated)", 2, "Info")
    end)
    
    -- ═══════════════════════════════════════════════════════════════
    -- WINDOW CONTROLS
    -- ═══════════════════════════════════════════════════════════════
    
    -- Minimize functionality
    minimizeBtn.MouseButton1Click:Connect(function()
        Minimized = not Minimized
        if Minimized then
            Utilities.Tween(UI.MainFrame, {Size = UDim2.new(0, 380, 0, 50)}, Theme.TweenSpeed)
            minimizeBtn.Text = "+"
        else
            Utilities.Tween(UI.MainFrame, {Size = UDim2.new(0, 380, 0, 500)}, Theme.TweenSpeed)
            minimizeBtn.Text = "─"
        end
    end)
    
    -- Close functionality
    closeBtn.MouseButton1Click:Connect(function()
        UIOpen = false
        Utilities.Tween(UI.MainFrame, {
            Position = UDim2.new(0.5, -190, 1.5, 0),
            BackgroundTransparency = 1
        }, Theme.TweenSpeed)
    end)
    
    -- Dragging functionality
    local dragging = false
    local dragStart = nil
    local startPos = nil
    
    titleBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = UI.MainFrame.Position
        end
    end)
    
    titleBar.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            UI.MainFrame.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + delta.X,
                startPos.Y.Scale, startPos.Y.Offset + delta.Y
            )
        end
    end)
    
    -- ═══════════════════════════════════════════════════════════════
    -- MOBILE AIM BUTTON
    -- ═══════════════════════════════════════════════════════════════
    
    local aimButton = Utilities.Create("TextButton", {
        Size = UDim2.new(0, 70, 0, 70),
        Position = UDim2.new(1, -100, 0.5, -35),
        BackgroundColor3 = Theme.CardBackground,
        Text = "AIM",
        TextColor3 = Theme.Text,
        TextSize = 16,
        Font = Theme.FontBold,
        Parent = UI.ScreenGui,
    })
    Utilities.Create("UICorner", {CornerRadius = UDim.new(0.5, 0), Parent = aimButton})
    Utilities.Create("UIStroke", {Color = Theme.Accent, Thickness = 3, Parent = aimButton})
    
    -- Aim button ring animation
    local aimRing = Utilities.Create("Frame", {
        Size = UDim2.new(1.2, 0, 1.2, 0),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = 1,
        Parent = aimButton,
    })
    Utilities.Create("UICorner", {CornerRadius = UDim.new(0.5, 0), Parent = aimRing})
    local aimRingStroke = Utilities.Create("UIStroke", {
        Color = Theme.Accent,
        Thickness = 2,
        Transparency = 0.5,
        Parent = aimRing,
    })
    
    aimButton.MouseButton1Down:Connect(function()
        IsAiming = true
        Utilities.Tween(aimButton, {BackgroundColor3 = Theme.Success, Size = UDim2.new(0, 65, 0, 65)}, Theme.TweenSpeedFast)
        aimButton.Text = "●"
    end)
    
    aimButton.MouseButton1Up:Connect(function()
        IsAiming = false
        Utilities.Tween(aimButton, {BackgroundColor3 = Theme.CardBackground, Size = UDim2.new(0, 70, 0, 70)}, Theme.TweenSpeedFast)
        aimButton.Text = "AIM"
    end)
    
    -- Touch ended for mobile
    aimButton.TouchEnded:Connect(function()
        IsAiming = false
        Utilities.Tween(aimButton, {BackgroundColor3 = Theme.CardBackground, Size = UDim2.new(0, 70, 0, 70)}, Theme.TweenSpeedFast)
        aimButton.Text = "AIM"
    end)
    
    -- Aim button dragging
    local aimDragging = false
    local aimDragStart = nil
    local aimStartPos = nil
    
    aimButton.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch then
            aimDragging = true
            aimDragStart = input.Position
            aimStartPos = aimButton.Position
        end
    end)
    
    aimButton.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch then
            aimDragging = false
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if aimDragging and input.UserInputType == Enum.UserInputType.Touch then
            local delta = input.Position - aimDragStart
            if delta.Magnitude > 20 then -- Only drag if moved significantly
                aimButton.Position = UDim2.new(
                    aimStartPos.X.Scale, aimStartPos.X.Offset + delta.X,
                    aimStartPos.Y.Scale, aimStartPos.Y.Offset + delta.Y
                )
                IsAiming = false -- Cancel aim while dragging
            end
        end
    end)
    
    -- Toggle button
    local toggleButton = Utilities.Create("TextButton", {
        Size = UDim2.new(0, 50, 0, 50),
        Position = UDim2.new(0, 20, 0, 100),
        BackgroundColor3 = Theme.CardBackground,
        Text = "☰",
        TextColor3 = Theme.Accent,
        TextSize = 24,
        Font = Theme.FontBold,
        Parent = UI.ScreenGui,
    })
    Utilities.Create("UICorner", {CornerRadius = Theme.CornerRadiusSmall, Parent = toggleButton})
    Utilities.Create("UIStroke", {Color = Theme.Accent, Thickness = 2, Parent = toggleButton})
    
    toggleButton.MouseButton1Click:Connect(function()
        UIOpen = not UIOpen
        if UIOpen then
            UI.MainFrame.Visible = true
            Utilities.Tween(UI.MainFrame, {
                Position = UDim2.new(0.5, -190, 0.5, -250),
                BackgroundTransparency = 0
            }, Theme.TweenSpeed)
        else
            Utilities.Tween(UI.MainFrame, {
                Position = UDim2.new(0.5, -190, 1.5, 0),
                BackgroundTransparency = 1
            }, Theme.TweenSpeed)
        end
    end)
    
    -- Opening animation
    UI.MainFrame.Position = UDim2.new(0.5, -190, 1.5, 0)
    UI.MainFrame.BackgroundTransparency = 1
    task.wait(0.1)
    Utilities.Tween(UI.MainFrame, {
        Position = UDim2.new(0.5, -190, 0.5, -250),
        BackgroundTransparency = 0
    }, 0.5)
    
    return UI.ScreenGui
end

-- ═══════════════════════════════════════════════════════════════════
-- INPUT HANDLING
-- ═══════════════════════════════════════════════════════════════════

local function SetupInputs()
    UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then return end
        
        if input.UserInputType == Enum.UserInputType.MouseButton2 then
            IsAiming = true
        end
        
        if input.KeyCode == Config.Keybinds.ToggleAimbot then
            Config.Aimbot.Enabled = not Config.Aimbot.Enabled
            UI.Notify("Aimbot", Config.Aimbot.Enabled and "Enabled" or "Disabled", 2, Config.Aimbot.Enabled and "Success" or "Info")
        elseif input.KeyCode == Config.Keybinds.ToggleESP then
            Config.ESP.Enabled = not Config.ESP.Enabled
            if not Config.ESP.Enabled then ESPSystem.CleanupAll() end
            UI.Notify("ESP", Config.ESP.Enabled and "Enabled" or "Disabled", 2, Config.ESP.Enabled and "Success" or "Info")
        elseif input.KeyCode == Config.Keybinds.ToggleUI then
            UIOpen = not UIOpen
            if UIOpen then
                UI.MainFrame.Visible = true
                Utilities.Tween(UI.MainFrame, {
                    Position = UDim2.new(0.5, -190, 0.5, -250),
                    BackgroundTransparency = 0
                }, Theme.TweenSpeed)
            else
                Utilities.Tween(UI.MainFrame, {
                    Position = UDim2.new(0.5, -190, 1.5, 0),
                    BackgroundTransparency = 1
                }, Theme.TweenSpeed)
            end
        end
    end)
    
    UserInputService.InputEnded:Connect(function(input, gameProcessed)
        if input.UserInputType == Enum.UserInputType.MouseButton2 then
            IsAiming = false
        end
    end)
end

-- ═══════════════════════════════════════════════════════════════════
-- MAIN LOOP
-- ═══════════════════════════════════════════════════════════════════

local function MainLoop()
    NPCScanner.ScanWorkspace()
    
    -- Periodic NPC refresh
    task.spawn(function()
        while task.wait(1) do
            NPCScanner.ScanWorkspace()
        end
    end)
    
    -- Main render loop
    RunService.RenderStepped:Connect(function(dt)
        -- Update FOV
        FOVSystem.Update(dt)
        
        -- Process aimbot
        Aimbot.Process()
        
        -- Aura pulse
        AuraPulse.Update(dt)
        
        -- ESP
        if Config.ESP.Enabled then
            local activeModels = {}
            
            for _, npcData in pairs(NPCCache) do
                if npcData.Model and npcData.Model.Parent then
                    activeModels[npcData.Model] = true
                    local isTarget = CurrentTarget and CurrentTarget.Model == npcData.Model
                    ESPSystem.UpdateESP(npcData, isTarget)
                end
            end
            
            for model, _ in pairs(ESPCache) do
                if not activeModels[model] then
                    ESPSystem.CleanupESP(model)
                end
            end
            for model, _ in pairs(HighlightCache) do
                if not activeModels[model] then
                    ESPSystem.RemoveHighlight(model)
                end
            end
        else
            for model, _ in pairs(ESPCache) do
                ESPSystem.HideESP(model)
            end
        end
    end)
end

-- ═══════════════════════════════════════════════════════════════════
-- INITIALIZATION
-- ═══════════════════════════════════════════════════════════════════

local function Initialize()
    print([[
╔══════════════════════════════════════════════════════════════════╗
║                                                                  ║
║     ███╗   ██╗██████╗  ██████╗     █████╗ ██╗███╗   ███╗        ║
║     ████╗  ██║██╔══██╗██╔════╝    ██╔══██╗██║████╗ ████║        ║
║     ██╔██╗ ██║██████╔╝██║         ███████║██║██╔████╔██║        ║
║     ██║╚██╗██║██╔═══╝ ██║         ██╔══██║██║██║╚██╔╝██║        ║
║     ██║ ╚████║██║     ╚██████╗    ██║  ██║██║██║ ╚═╝ ██║        ║
║     ╚═╝  ╚═══╝╚═╝      ╚═════╝    ╚═╝  ╚═╝╚═╝╚═╝     ╚═╝        ║
║                                                                  ║
║              PREMIUM NPC AIMBOT v3.0 - LOADED                    ║
║                                                                  ║
╚══════════════════════════════════════════════════════════════════╝
    ]])
    
    -- Initialize FOV system
    FOVSystem.Initialize()
    
    -- Setup inputs
    SetupInputs()
    
    -- Create UI
    UI.Create()
    
    -- Start main loop
    MainLoop()
    
    -- Welcome notification
    task.wait(0.5)
    UI.Notify("Welcome!", "NPC Aimbot Premium loaded successfully", 3, "Success")
    task.wait(0.3)
    UI.Notify("Controls", "PC: Right Click to aim | Mobile: AIM button", 4, "Info")
end

-- Run
Initialize()

-- Return for external access
return {
    Config = Config,
    Theme = Theme,
    UI = UI,
    Cleanup = function()
        FOVSystem.Cleanup()
        ESPSystem.CleanupAll()
        if UI.ScreenGui then UI.ScreenGui:Destroy() end
    end
}
