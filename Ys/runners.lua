-- =========================================
-- INS Sxcript CLEAN LOADING (BOTTOM RIGHT)
-- Premium Fade + Slide
-- =========================================

if _G.InsSxcriptActive then
    return
end

_G.InsSxcriptActive = true

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
if not player then return end

local playerGui = player:WaitForChild("PlayerGui")

-- Destroy old
local old = playerGui:FindFirstChild("InsSxcriptUI")
if old then
    old:Destroy()
end

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "InsSxcriptUI"
gui.ResetOnSpawn = false
gui.Parent = playerGui

-- Background Frame (Glass style)
local bg = Instance.new("Frame")
bg.Size = UDim2.new(0, 200, 0, 45)
bg.AnchorPoint = Vector2.new(1,1)
bg.Position = UDim2.new(1, 200, 1, -20) -- start outside screen
bg.BackgroundColor3 = Color3.fromRGB(15,15,15)
bg.BackgroundTransparency = 0.2
bg.BorderSizePixel = 0
bg.Parent = gui

local corner = Instance.new("UICorner", bg)
corner.CornerRadius = UDim.new(0,12)

-- Text
local text = Instance.new("TextLabel")
text.BackgroundTransparency = 1
text.Size = UDim2.new(1,0,1,0)
text.Text = "INS Sxcript"
text.Font = Enum.Font.GothamBold
text.TextSize = 18
text.TextColor3 = Color3.fromRGB(255,255,255)
text.TextTransparency = 1
text.Parent = bg

-- Soft stroke
text.TextStrokeTransparency = 0.6
text.TextStrokeColor3 = Color3.fromRGB(0,0,0)

-- Animation loop
local running = true

task.spawn(function()

    -- Slide In
    TweenService:Create(bg, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Position = UDim2.new(1, -20, 1, -20)
    }):Play()

    task.wait(0.3)

    while running and gui.Parent do
        
        -- Fade In
        TweenService:Create(text, TweenInfo.new(0.6), {
            TextTransparency = 0
        }):Play()

        task.wait(1)

        -- Fade Out
        TweenService:Create(text, TweenInfo.new(0.6), {
            TextTransparency = 1
        }):Play()

        task.wait(0.6)
    end
end)

-- Destroy function
_G.DestroyInsSxcript = function()
    if not _G.InsSxcriptActive then return end

    _G.InsSxcriptActive = false
    running = false

    if gui then
        gui:Destroy()
    end
end
