-- c00lkidd214anzz ServerSide Hub
print("c00lkidd214anzz serverside LOL")

local function SetupHub()
    local Players = game:GetService("Players")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local Lighting = game:GetService("Lighting")
    
    -- Создаем RemoteEvent для связи сервера с клиентом
    local RemoteName = "AdminRemote_c00lkidd214anzz"
    local Remote = ReplicatedStorage:FindFirstChild(RemoteName) or Instance.new("RemoteEvent", ReplicatedStorage)
    Remote.Name = RemoteName

    -- Функция для показа надписи вверху экрана у всех
    local function ShowGlobalNotification()
        for _, player in pairs(Players:GetPlayers()) do
            spawn(function()
                local screen = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
                screen.Name = "GlobalNotify"
                local label = Instance.new("TextLabel", screen)
                label.Size = UDim2.new(1, 0, 0, 50)
                label.Position = UDim2.new(0, 0, 0, 0)
                label.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                label.BackgroundTransparency = 0.5
                label.TextColor3 = Color3.fromRGB(255, 255, 255)
                label.Text = "c00lkidd214anzz serverside LOL"
                label.Font = Enum.Font.SourceSansBold
                label.TextSize = 24
                task.wait(5)
                screen:Destroy()
            end)
        end
    end

    ShowGlobalNotification()

    -- Скрипт для создания графического меню на клиенте
    local ClientScript = [[
        local player = game.Players.LocalPlayer
        local screen = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
        screen.Name = "MainHubGui"
        
        local frame = Instance.new("Frame", screen)
        frame.Size = UDim2.new(0, 220, 0, 250)
        frame.Position = UDim2.new(0.5, -110, 0.5, -125)
        frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        frame.Active = true; frame.Draggable = true
        
        local title = Instance.new("TextLabel", frame)
        title.Size = UDim2.new(1, 0, 0, 40)
        title.Text = "c00lkidd214anzz Hub"
        title.TextColor3 = Color3.new(1, 1, 1)
        title.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
        
        local function CreateBtn(text, action)
            local btn = Instance.new("TextButton", frame)
            btn.Size = UDim2.new(0, 200, 0, 40)
            btn.Position = UDim2.new(0, 10, 0, 50 + (#frame:GetChildren() - 2) * 45)
            btn.Text = text
            btn.MouseButton1Click:Connect(function()
                game:GetService("ReplicatedStorage"):WaitForChild("]] .. RemoteName .. [["):FireServer(action)
            end)
        end

        CreateBtn("Включить Музыку", "Music")
        CreateBtn("Сменить Небо", "Sky")
    ]]

    -- Отправляем GUI всем игрокам
    for _, p in pairs(Players:GetPlayers()) do
        if not p.PlayerGui:FindFirstChild("MainHubGui") then
            local cl = Instance.new("LocalScript", p:WaitForChild("PlayerGui"))
            cl.Source = ClientScript
        end
    end

    -- Серверный обработчик действий
    Remote.OnServerEvent:Connect(function(player, action)
        if action == "Music" then
            local s = Instance.new("Sound", workspace)
            s.SoundId = "rbxassetid://1842810996" -- Замени на свой ID
            s:Play()
        elseif action == "Sky" then
            local sky = Lighting:FindFirstChildOfClass("Sky") or Instance.new("Sky", Lighting)
            sky.SkyboxBk = "rbxassetid://701337" -- Замени на свой ID
            sky.SkyboxDn = "rbxassetid://701337"
            sky.SkyboxFt = "rbxassetid://701337"
            sky.SkyboxLf = "rbxassetid://701337"
            sky.SkyboxRt = "rbxassetid://701337"
            sky.SkyboxUp = "rbxassetid://701337"
        end
    end)
end

SetupHub()
