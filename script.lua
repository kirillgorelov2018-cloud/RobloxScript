local Players = game:GetService("Players")
local player = Players.LocalPlayer
local petStore = workspace:FindFirstChild("PetStore") or workspace:FindFirstChild("Shop")

-- Создаем интерфейс
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "PetPriceChecker"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 300, 0, 200)
frame.Position = UDim2.new(0.5, -150, 0.1, 0)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
frame.BorderSizePixel = 0
frame.Parent = screenGui

local label = Instance.new("TextLabel")
label.Size = UDim2.new(1, 0, 1, 0)
label.BackgroundTransparency = 1
label.Text = "Загрузка цен..."
label.TextColor3 = Color3.new(1, 1, 1)
label.TextSize = 14
label.Parent = frame

-- Функция для получения цен (имитация доступа к данным)
function getPrice(petName)
    -- Здесь должна быть логика чтения данных из реплицированных свойств или RemoteEvents
    -- Пример заглушки:
    local randomPrice = math.random(100, 10000)
    return randomPrice * 100 -- Пример в монетах
end

-- Логика обновления
task.spawn(function()
    while true do
        task.wait(2) -- Обновление каждые 2 секунды
        local prices = "Список цен:\n"
        
        -- Имитация поиска питомцев в магазине или инвентаре
        -- В реальном скрипте здесь будет итерация по petStore:Children()
        for i = 1, 3 do 
            prices = prices .. "Питомец " .. i .. ": " .. getPrice("RandomPet" .. i) .. " монет\n"
        end
        
        label.Text = prices
    end
end)
