-- Скрипт для телепортации всех учеников к учителю.

-- Ждём, пока игрок и его персонаж полностью загрузятся
local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoidRootPart = character:WaitForChild("HumanoidRootPart")

-- Создаем кнопку на экране
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "TeacherTools"
screenGui.Parent = player:WaitForChild("PlayerGui")

local teleportButton = Instance.new("TextButton")
teleportButton.Size = UDim2.new(0, 150, 0, 50)
teleportButton.Position = UDim2.new(0.5, -75, 0.85, 0)
teleportButton.Text = "Собрать учеников"
teleportButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
teleportButton.TextColor3 = Color3.fromRGB(255, 255, 255)
teleportButton.Parent = screenGui

-- Что происходит при нажатии на кнопку
teleportButton.MouseButton1Click:Connect(function()
    -- Получаем позицию учителя (твоего персонажа)
    local teacherPosition = humanoidRootPart.Position
    print("Телепортируем учеников к координатам: " .. tostring(teacherPosition))

    -- Идём по всем игрокам на сервере
    for _, otherPlayer in pairs(game.Players:GetPlayers()) do
        -- Пропускаем самого учителя
        if otherPlayer ~= player then
            local otherCharacter = otherPlayer.Character
            -- Если у игрока есть персонаж и он загружен
            if otherCharacter then
                local otherRootPart = otherCharacter:FindFirstChild("HumanoidRootPart")
                if otherRootPart then
                    -- Телепортируем ученика
                    otherRootPart.CFrame = CFrame.new(teacherPosition)
                    print("Телепортирован игрок: " .. otherPlayer.Name)
                end
            end
        end
    end
    print("Готово!")
end)
