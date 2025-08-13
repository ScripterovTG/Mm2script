-- Простой RGB текст снизу экрана
local CoreGui = game:GetService("CoreGui")

local gui = Instance.new("ScreenGui")
gui.Name = "ScripterovRGB"
gui.Parent = CoreGui

local textLabel = Instance.new("TextLabel")
textLabel.Size = UDim2.new(0, 400, 0, 25) -- шире, но ниже
textLabel.Position = UDim2.new(0.5, -200, 1, -30) -- снизу по центру
textLabel.BackgroundTransparency = 1
textLabel.Text = "ВЗЯТО ИЗ ТГ КАНАЛА @scripterov"
textLabel.Font = Enum.Font.GothamSemibold
textLabel.TextScaled = true
textLabel.Parent = gui

-- RGB эффект
task.spawn(function()
    while gui.Parent do
        for hue = 0, 1, 0.01 do
            textLabel.TextColor3 = Color3.fromHSV(hue, 1, 1)
            task.wait(0.05)
        end
    end
end)
