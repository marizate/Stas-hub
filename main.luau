local OrionLib = loadstring(game:HttpGet(('https://raw.githubusercontent.com/jensonhirst/Orion/main/source')))()
local Window = OrionLib:MakeWindow({Name = "DarkVoid hub v1 | private version", HidePremium = false, SaveConfig = true, ConfigFolder = "DarkVoidHubConfig", IntroEnabled = false})

local MainTab = Window:MakeTab({
    Name = "Main",
    Icon = "rbxassetid://99558056188472",
    PremiumOnly = false
})

local Section1 = MainTab:AddSection({
Name = "Scripts"
})

MainTab:AddButton({
    Name = "Fly gui v3",
    Callback = function()
        loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-FLY-GUI-V3-19840"))()
    end
})

local AvatarTab = Window:MakeTab({
    Name = "Avatar",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

local Section2 = AvatarTab:AddSection({
Name = "Analog horror"
})

AvatarTab:AddButton({
    Name = "Gabriel",
    Callback = function()
        local args = {
            [1] = "wear",
            [2] = 14916851594
        }
        game:GetService("ReplicatedStorage").RE:FindFirstChild("1Updat1eAvata1r"):FireServer(unpack(args))
    end
})

AvatarTab:AddButton({
    Name = "Scary Woman Horror",
    Callback = function()
        local args = {
            [1] = "wear",
            [2] = 79937257096453
        }
        game:GetService("ReplicatedStorage").RE:FindFirstChild("1Updat1eAvata1r"):FireServer(unpack(args))
    end
})

AvatarTab:AddButton({
    Name = "Scary Smile",
    Callback = function()
        local args = {
            [1] = "wear",
            [2] = 18535682226
        }
        game:GetService("ReplicatedStorage").RE:FindFirstChild("1Updat1eAvata1r"):FireServer(unpack(args))
    end
})

AvatarTab:AddButton({
    Name = "Scary Horror Face Creepy",
    Callback = function()
        local args = {
            [1] = "wear",
            [2] = 131341742032124
        }
        game:GetService("ReplicatedStorage").RE:FindFirstChild("1Updat1eAvata1r"):FireServer(unpack(args))
    end
})

AvatarTab:AddButton({
    Name = "Giant Scary Face",
    Callback = function()
        local args = {
            [1] = "wear",
            [2] = 17192220086
        }
        game:GetService("ReplicatedStorage").RE:FindFirstChild("1Updat1eAvata1r"):FireServer(unpack(args))
    end
})

local JogadorTab = Window:MakeTab({
    Name = "Jogador",
    Icon = "rbxassetid://116045797483004",
    PremiumOnly = false
})

local Section3 = JogadorTab:AddSection({
Name = "Mudanças no jogador"
})

JogadorTab:AddTextbox({
Name = "Velocidade",
Default = "",
TextDisappear = true,
Callback = function(Value)
local Speed = tonumber(Value)
if Speed then
game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = Speed
end
end
})

JogadorTab:AddTextbox({
Name = "Pulo",
Default = "",
TextDisappear = true,
Callback = function(Value)
local Jump = tonumber(Value)
if Jump then
game.Players.LocalPlayer.Character.Humanoid.JumpPower = Jump
end
end
})

local Section4 = JogadorTab:AddSection({
Name = "Outros"
})

local TargetPlayer = ""

JogadorTab:AddTextbox({
Name = "Nome do Jogador",
Default = "",
TextDisappear = false,
Callback = function(Value)
for _, player in ipairs(game.Players:GetPlayers()) do
if string.find(string.lower(player.Name), string.lower(Value), 1, true) then
TargetPlayer = player.Name
break
end
end
end
})

JogadorTab:AddButton({
Name = "Teleportar para o jogador",
Callback = function()
local player = game.Players.LocalPlayer
local char = player.Character

if char and char:FindFirstChild("HumanoidRootPart") then  
        local target = game.Players:FindFirstChild(TargetPlayer)  
        if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then  
            char:SetPrimaryPartCFrame(target.Character.HumanoidRootPart.CFrame)  
        end  
    end  
end

})

local LagTab = Window:MakeTab({
    Name = "Lag server",
    Icon = "rbxassetid://86766937567241",
    PremiumOnly = false
})

local Section5 = LagTab:AddSection({
Name = "Lag forte"
})

LagTab:AddButton({
    Name = "Lag Iphone",
    Callback = function()
        local function duplicarIphone()
            local Player = game.Players.LocalPlayer
            local Character = Player.Character or Player.CharacterAdded:Wait()
            local RootPart = Character:WaitForChild("HumanoidRootPart")
            local Storage = game:GetService("Workspace"):FindFirstChild("WorkspaceCom")
            and game:GetService("Workspace").WorkspaceCom["001_CommercialStores"].CommercialStorage1.Store.Tools

            if Storage and Storage:FindFirstChild("Iphone") then  
                local Iphone = Storage:FindFirstChild("Iphone")  
                local OldPos = RootPart.CFrame  

                for i = 1, 12 do  
                    RootPart.CFrame = Iphone.CFrame  
                    fireclickdetector(Iphone:FindFirstChild("ClickDetector"))  
                    task.wait(0)  
                end  

                RootPart.CFrame = OldPos  
            else  
                warn("Erro ao encontrar o Iphone! Tente novamente.")  
            end  
        end  

        for i = 1, 2000 do  
            duplicarIphone()  
            task.wait(0.001)  
        end  
    end  
})

LagTab:AddButton({
    Name = "Lag Laptop",
    Callback = function()
        local function duplicarLaptop()
            local Player = game.Players.LocalPlayer
            local Character = Player.Character or Player.CharacterAdded:Wait()
            local RootPart = Character:WaitForChild("HumanoidRootPart")
            local Storage = game:GetService("Workspace"):FindFirstChild("WorkspaceCom")
            and game:GetService("Workspace").WorkspaceCom["001_CommercialStores"].CommercialStorage1.Store.Tools

            if Storage and Storage:FindFirstChild("Laptop") then  
                local Laptop = Storage:FindFirstChild("Laptop")  
                local OldPos = RootPart.CFrame  

                for i = 1, 12 do  
                    RootPart.CFrame = Laptop.CFrame  
                    fireclickdetector(Laptop:FindFirstChild("ClickDetector"))  
                    task.wait(0)  
                end  

                RootPart.CFrame = OldPos  
            else  
                warn("Erro ao encontrar o Laptop! Tente novamente.")  
            end  
        end  

        for i = 1, 2000 do  
            duplicarLaptop()  
            task.wait(0.001)  
        end  
    end  
})

LagTab:AddToggle({
    Name = "Lag SoccerBall",
    Default = false,
    Callback = function(state)
        if state then
            local function duplicarBola()
                local Player = game.Players.LocalPlayer
                local Character = Player.Character or Player.CharacterAdded:Wait()
                local RootPart = Character:WaitForChild("HumanoidRootPart")
                local Storage = game:GetService("Workspace"):FindFirstChild("WorkspaceCom")
                    and game:GetService("Workspace").WorkspaceCom["001_GiveTools"]

                if Storage and Storage:FindFirstChild("SoccerBall") then  
                    local Bola = Storage:FindFirstChild("SoccerBall")  
                    local OldPos = RootPart.CFrame  

                    for i = 1, 100 do  
                        RootPart.CFrame = Bola.CFrame  
                        fireclickdetector(Bola:FindFirstChild("ClickDetector"))  
                        task.wait(0)  
                    end  

                    RootPart.CFrame = OldPos  
                else  
                    warn("Erro ao encontrar a SoccerBall! Tente novamente.")  
                end  
            end  

            duplicarBola()
        end  
    end  
})

local Section5 = LagTab:AddSection({
Name = "Lag mais ou menos"
})

LagTab:AddButton({
    Name = "Lag Basketball",
    Callback = function()
        local function duplicarBasketball()
            local Player = game.Players.LocalPlayer
            local Character = Player.Character or Player.CharacterAdded:Wait()
            local RootPart = Character:WaitForChild("HumanoidRootPart")
            local Storage = game:GetService("Workspace"):FindFirstChild("WorkspaceCom")
            and game:GetService("Workspace").WorkspaceCom["001_GiveTools"]

            if Storage and Storage:FindFirstChild("Basketball") then  
                local Basketball = Storage:FindFirstChild("Basketball")  
                local OldPos = RootPart.CFrame  

                for i = 1, 12 do  
                    RootPart.CFrame = Basketball.CFrame  
                    fireclickdetector(Basketball:FindFirstChild("ClickDetector"))  
                    task.wait(0)  
                end  

                RootPart.CFrame = OldPos  
            else  
                warn("Erro ao encontrar o Basketball! Tente novamente.")  
            end  
        end  

        for i = 1, 2000 do  
            duplicarBasketball()  
            task.wait(0.001)  
        end  
    end  
})

LagTab:AddButton({
    Name = "Lag FireX",
    Callback = function()
        local function duplicarFireX()
            local Player = game.Players.LocalPlayer
            local Character = Player.Character or Player.CharacterAdded:Wait()
            local RootPart = Character:WaitForChild("HumanoidRootPart")
            local Storage = game:GetService("Workspace"):FindFirstChild("WorkspaceCom")
            and game:GetService("Workspace").WorkspaceCom["001_GiveTools"]

            if Storage and Storage:FindFirstChild("FireX") then  
                local FireX = Storage:FindFirstChild("FireX")  
                local OldPos = RootPart.CFrame  

                for i = 1, 12 do  
                    RootPart.CFrame = FireX.CFrame  
                    fireclickdetector(FireX:FindFirstChild("ClickDetector"))  
                    task.wait(0)  
                end  

                RootPart.CFrame = OldPos  
            else  
                warn("Erro ao encontrar o FireX! Tente novamente.")  
            end  
        end  

        for i = 1, 2000 do  
            duplicarFireX()  
            task.wait(0.001)  
        end  
    end  
})

local TrollTab = Window:MakeTab({
    Name = "Troll",
    Icon = "rbxassetid://100626894486990",
    PremiumOnly = false
})

local Section6 = TrollTab:AddSection({
Name = "Tamanho do jogador"
})

TrollTab:AddButton({
    Name = "Deixar pequeno",
    Callback = function()
        local args = {
            [1] = "CharacterSizeUp",
            [2] = 2
        }
        game:GetService("ReplicatedStorage").RE:FindFirstChild("1Clothe1s"):FireServer(unpack(args))
    end
})

TrollTab:AddButton({
    Name = "Voltar ao normal",
    Callback = function()
        local args = {
            [1] = "CharacterSizeUp",
            [2] = 1
        }
        game:GetService("ReplicatedStorage").RE:FindFirstChild("1Clothe1s"):FireServer(unpack(args))
    end
})

local Section7 = TrollTab:AddSection({
Name = "Fling e bring"
})

TrollTab:AddTextbox({
Name = "Nome do Jogador",
Default = "",
TextDisappear = false,
Callback = function(Value)
for _, player in ipairs(game.Players:GetPlayers()) do
if string.find(string.lower(player.Name), string.lower(Value), 1, true) then
TargetPlayer = player.Name
break
end
end
end
})

local forceValue = 9999999999

TrollTab:AddToggle({
    Name = "Fling",
    Default = false,
    Callback = function(state)
        teleportLoop = state
        local previousPosition

        if teleportLoop then
            local player = game.Players.LocalPlayer
            local char = player.Character

            if char and char:FindFirstChild("HumanoidRootPart") then
                previousPosition = char.HumanoidRootPart.Position
                local humanoid = char:FindFirstChildOfClass("Humanoid")
                task.wait(0.1)

                if humanoid then
                    humanoid.PlatformStand = false
                end

                local args = {
                    [1] = "PickingTools",
                    [2] = "Couch"
                }
                game:GetService("ReplicatedStorage").RE:FindFirstChild("1Too1l"):InvokeServer(unpack(args))

                local backpack = player:FindFirstChild("Backpack")
                if backpack then
                    local couch = backpack:FindFirstChild("Couch")
                    if couch and couch:IsA("Tool") then
                        couch.Parent = char
                    end
                end

                task.wait(1)

                task.spawn(function()
                    while teleportLoop do
                        task.wait()
                        for _, part in pairs(char:GetChildren()) do
                            if part:IsA("BasePart") then
                                part.CanCollide = false
                            end
                        end
                    end
                end)

                task.spawn(function()
                    local startTime = tick()

                    while teleportLoop do
                        task.wait(0.1)
                        local target = game.Players:FindFirstChild(TargetPlayer)
                        if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
                            local targetPosition = target.Character.HumanoidRootPart.Position
                            local sideMovement = math.sin(tick() * 10) * 5
                            local newPosition = Vector3.new(targetPosition.X + sideMovement, targetPosition.Y - 5, targetPosition.Z)

                            char:SetPrimaryPartCFrame(CFrame.new(newPosition))

                            if target.Character:FindFirstChild("Humanoid") and target.Character.Humanoid.SeatPart then
                                local humanoidRootPart = char:FindFirstChild("HumanoidRootPart")
                                if humanoidRootPart then
                                    local forceDirection = math.random() > 0.5 and 1 or -1
                                    humanoidRootPart.Velocity = Vector3.new(forceValue * forceDirection, 0, 0)
                                end
                            end
                        end

                        if tick() - startTime >= 1 then
                            task.wait(1.5)

                            local args = {
                                [1] = "ClearAllTools"
                            }
                            game:GetService("ReplicatedStorage").RE:FindFirstChild("1Clea1rTool1s"):FireServer(unpack(args))

                            teleportLoop = false
                        end
                    end
                end)
            end
        else
            local char = game.Players.LocalPlayer.Character
            if char then
                for _, part in pairs(char:GetChildren()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = true
                    end
                end
            end
        end
    end
})

TrollTab:AddToggle({
    Name = "Bring",
    Default = false,
    Callback = function(state)
        teleportLoop = state

        if teleportLoop then
            local player = game.Players.LocalPlayer
            local char = player.Character

            if char and char:FindFirstChild("HumanoidRootPart") then
                local args = {
                    [1] = "PickingTools",
                    [2] = "Couch"
                }
                game:GetService("ReplicatedStorage").RE:FindFirstChild("1Too1l"):InvokeServer(unpack(args))

                task.wait(0.5)

                local backpack = player:FindFirstChild("Backpack")
                if backpack then
                    local couch = backpack:FindFirstChild("Couch")
                    if couch and couch:IsA("Tool") then
                        couch.Parent = char
                    end
                end

                local lastPosition = char.HumanoidRootPart.CFrame

                task.spawn(function()
                    local startTime = tick()

                    while tick() - startTime < 1 do
                        task.wait(0.1)
                        local target = game.Players:FindFirstChild(TargetPlayer)
                        if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
                            local targetPosition = target.Character.HumanoidRootPart.Position
                            local sideMovement = math.sin(tick() * 10) * 5
                            local newPosition = Vector3.new(targetPosition.X + sideMovement, targetPosition.Y - 5, targetPosition.Z)

                            char:SetPrimaryPartCFrame(CFrame.new(newPosition))
                        end
                    end

                    char:SetPrimaryPartCFrame(lastPosition)

                    task.wait(1.3)

                    local args = {
                        [1] = "ClearAllTools"
                    }

                    game:GetService("ReplicatedStorage").RE:FindFirstChild("1Clea1rTool1s"):FireServer(unpack(args))

                    teleportLoop = false
                end)
            end
        end
    end
})

local LoopTab = Window:MakeTab({
    Name = "Loop",
    Icon = "rbxassetid://100626894486990",
    PremiumOnly = false
})

local loopAtivo = false

TrollTab:AddToggle({
    Name = "Spammar carros",
    Default = false,
    Callback = function(state)
        loopAtivo = state
        
        if loopAtivo then
            task.spawn(function()
                while loopAtivo do
                    local args1 = {
                        [1] = "PickingCar",
                        [2] = "SchoolBus"
                    }
                    game:GetService("ReplicatedStorage").RE:FindFirstChild("1Ca1r"):FireServer(unpack(args1))
                    wait(0.1)

                    local args2 = {
                        [1] = "PickingCar",
                        [2] = "Tank"
                    }
                    game:GetService("ReplicatedStorage").RE:FindFirstChild("1Ca1r"):FireServer(unpack(args2))
                    wait(0.1)

                    local args3 = {
                        [1] = "PickingCar",
                        [2] = "Semi"
                    }
                    game:GetService("ReplicatedStorage").RE:FindFirstChild("1Ca1r"):FireServer(unpack(args3))
                    wait(0.1)

                    local args4 = {
                        [1] = "PickingCar",
                        [2] = "FireTruck"
                    }
                    game:GetService("ReplicatedStorage").RE:FindFirstChild("1Ca1r"):FireServer(unpack(args4))
                    wait(0.1)

                    local args5 = {
                        [1] = "PickingCar",
                        [2] = "Bus"
                    }
                    game:GetService("ReplicatedStorage").RE:FindFirstChild("1Ca1r"):FireServer(unpack(args5))
                    wait(0.1)
                end
            end)
        end
    end
})

OrionLib:Init()
