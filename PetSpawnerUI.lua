-- Educational Pet Spawner & Trader UI for Roblox
-- Client-side LocalScript implementation
-- For learning purposes only

return function()
    local Players = game:GetService("Players")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local Player = Players.LocalPlayer
    local PlayerGui = Player:WaitForChild("PlayerGui")
    
    -- Check if we're in Roblox Studio (for safety)
    if not game:GetService("RunService"):IsStudio() then
        warn("Educational script - For Roblox Studio use only")
        return
    end
    
    -- Try to get remote events (they might not exist in your game)
    local SpawnPetRemote, GetPetsRemote, TradePetRemote
    
    -- Create dummy remotes if they don't exist
    if not ReplicatedStorage:FindFirstChild("SpawnPetRemote") then
        print("Creating dummy remote events for educational purposes")
        SpawnPetRemote = Instance.new("RemoteEvent")
        SpawnPetRemote.Name = "SpawnPetRemote"
        SpawnPetRemote.Parent = ReplicatedStorage
        
        GetPetsRemote = Instance.new("RemoteEvent")
        GetPetsRemote.Name = "GetPetsRemote"
        GetPetsRemote.Parent = ReplicatedStorage
        
        TradePetRemote = Instance.new("RemoteEvent")
        TradePetRemote.Name = "TradePetRemote"
        TradePetRemote.Parent = ReplicatedStorage
    else
        SpawnPetRemote = ReplicatedStorage:WaitForChild("SpawnPetRemote")
        GetPetsRemote = ReplicatedStorage:WaitForChild("GetPetsRemote")
        TradePetRemote = ReplicatedStorage:WaitForChild("TradePetRemote")
    end
    
    -- UI Setup
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "EducationalPetSpawnerUI"
    ScreenGui.Parent = PlayerGui
    
    -- Main Frame
    local MainFrame = Instance.new("Frame")
    MainFrame.Size = UDim2.new(0, 300, 0, 400)
    MainFrame.Position = UDim2.new(0.5, -150, 0.5, -200)
    MainFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    MainFrame.BorderSizePixel = 0
    MainFrame.Active = true
    MainFrame.Draggable = true
    MainFrame.Parent = ScreenGui
    
    -- Title
    local Title = Instance.new("TextLabel")
    Title.Text = "EDUCATIONAL Pet Spawner"
    Title.Size = UDim2.new(1, 0, 0, 30)
    Title.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    Title.TextColor3 = Color3.white
    Title.Font = Enum.Font.GothamBold
    Title.Parent = MainFrame
    
    -- Subtitle
    local Subtitle = Instance.new("TextLabel")
    Subtitle.Text = "For learning purposes only"
    Subtitle.Size = UDim2.new(1, 0, 0, 20)
    Subtitle.Position = UDim2.new(0, 0, 0, 30)
    Subtitle.BackgroundTransparency = 1
    Subtitle.TextColor3 = Color3.fromRGB(200, 200, 100)
    Subtitle.Font = Enum.Font.Gotham
    Subtitle.FontSize = Enum.FontSize.Size12
    Subtitle.Parent = MainFrame
    
    -- Pet Selection
    local PetSelectionFrame = Instance.new("ScrollingFrame")
    PetSelectionFrame.Size = UDim2.new(1, -10, 0.5, -60)
    PetSelectionFrame.Position = UDim2.new(0, 5, 0, 55)
    PetSelectionFrame.BackgroundTransparency = 1
    PetSelectionFrame.ScrollBarThickness = 5
    PetSelectionFrame.Parent = MainFrame
    
    local UIListLayout = Instance.new("UIListLayout")
    UIListLayout.Padding = UDim.new(0, 5)
    UIListLayout.Parent = PetSelectionFrame
    
    -- Selected Pet Display
    local SelectedPetFrame = Instance.new("Frame")
    SelectedPetFrame.Size = UDim2.new(1, -10, 0.3, -10)
    SelectedPetFrame.Position = UDim2.new(0, 5, 0.55, 5)
    SelectedPetFrame.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    SelectedPetFrame.BorderSizePixel = 0
    SelectedPetFrame.Parent = MainFrame
    
    local SelectedPetLabel = Instance.new("TextLabel")
    SelectedPetLabel.Text = "Selected: None"
    SelectedPetLabel.Size = UDim2.new(1, 0, 0, 25)
    SelectedPetLabel.BackgroundTransparency = 1
    SelectedPetLabel.TextColor3 = Color3.fromRGB(220, 220, 220)
    SelectedPetLabel.Parent = SelectedPetFrame
    
    -- Status Label
    local StatusLabel = Instance.new("TextLabel")
    StatusLabel.Text = "Status: Ready"
    StatusLabel.Size = UDim2.new(1, 0, 0, 20)
    StatusLabel.Position = UDim2.new(0, 0, 0, 25)
    StatusLabel.BackgroundTransparency = 1
    StatusLabel.TextColor3 = Color3.fromRGB(150, 220, 150)
    StatusLabel.FontSize = Enum.FontSize.Size12
    StatusLabel.Parent = SelectedPetFrame
    
    -- Buttons
    local SpawnButton = Instance.new("TextButton")
    SpawnButton.Text = "Spawn Pet"
    SpawnButton.Size = UDim2.new(0.45, 0, 0, 30)
    SpawnButton.Position = UDim2.new(0.025, 0, 0.9, -35)
    SpawnButton.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
    SpawnButton.TextColor3 = Color3.white
    SpawnButton.Parent = MainFrame
    
    local TradeButton = Instance.new("TextButton")
    TradeButton.Text = "Show Trade UI"
    TradeButton.Size = UDim2.new(0.45, 0, 0, 30)
    TradeButton.Position = UDim2.new(0.525, 0, 0.9, -35)
    TradeButton.BackgroundColor3 = Color3.fromRGB(0, 120, 255)
    TradeButton.TextColor3 = Color3.white
    TradeButton.Parent = MainFrame
    
    -- Close Button
    local CloseButton = Instance.new("TextButton")
    CloseButton.Text = "X"
    CloseButton.Size = UDim2.new(0, 25, 0, 25)
    CloseButton.Position = UDim2.new(1, -25, 0, 0)
    CloseButton.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
    CloseButton.TextColor3 = Color3.white
    CloseButton.Parent = MainFrame
    
    -- Pet catalog (client-side display data)
    local petCatalog = {
        {
            name = "Dog",
            rarity = "Common",
            color = Color3.fromRGB(150, 150, 150),
            tradeable = true,
            description = "A loyal companion"
        },
        {
            name = "Cat",
            rarity = "Uncommon",
            color = Color3.fromRGB(255, 200, 100),
            tradeable = true,
            description = "An independent feline"
        },
        {
            name = "Dragon",
            rarity = "Legendary",
            color = Color3.fromRGB(255, 100, 100),
            tradeable = true,
            description = "A mythical creature"
        },
        {
            name = "Phoenix",
            rarity = "Mythical",
            color = Color3.fromRGB(255, 50, 50),
            tradeable = true,
            description = "Reborn from ashes"
        }
    }
    
    -- Variables
    local selectedPet = nil
    
    -- Create pet display buttons
    local function createPetButton(petData)
        local button = Instance.new("TextButton")
        button.Size = UDim2.new(1, -10, 0, 60)
        button.BackgroundColor3 = petData.color
        button.Text = petData.name .. "\n" .. petData.rarity .. "\n" .. petData.description
        button.TextColor3 = Color3.white
        button.TextWrapped = true
        button.Font = Enum.Font.Gotham
        
        button.MouseButton1Click:Connect(function()
            selectedPet = petData
            SelectedPetLabel.Text = "Selected: " .. petData.name .. " (" .. petData.rarity .. ")"
            StatusLabel.Text = "Status: " .. petData.name .. " selected"
        end)
        
        return button
    end
    
    -- Populate pet selection
    for _, pet in ipairs(petCatalog) do
        local button = createPetButton(pet)
        button.Parent = PetSelectionFrame
    end
    
    -- Spawn pet function
    local function spawnPet()
        if not selectedPet then
            StatusLabel.Text = "Status: No pet selected!"
            return
        end
        
        -- Request server to spawn pet
        SpawnPetRemote:FireServer(selectedPet.name)
        
        -- Show message
        StatusLabel.Text = "Status: Requesting " .. selectedPet.name .. "..."
        
        -- Simulate server response after 1 second
        task.delay(1, function()
            StatusLabel.Text = "Status: Educational spawn complete!\n(Real game needs server code)"
            print("Educational: Would spawn " .. selectedPet.name)
        end)
    end
    
    -- Show trade window
    local function showTradeWindow()
        if not selectedPet then
            StatusLabel.Text = "Status: Select a pet first!"
            return
        end
        
        local TradeGui = Instance.new("ScreenGui")
        TradeGui.Name = "EducationalTradeWindow"
        TradeGui.Parent = PlayerGui
        
        local TradeFrame = Instance.new("Frame")
        TradeFrame.Size = UDim2.new(0, 400, 0, 350)
        TradeFrame.Position = UDim2.new(0.5, -200, 0.5, -175)
        TradeFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
        TradeFrame.BorderSizePixel = 0
        TradeFrame.Active = true
        TradeFrame.Draggable = true
        TradeFrame.Parent = TradeGui
        
        -- Trade title
        local TradeTitle = Instance.new("TextLabel")
        TradeTitle.Text = "EDUCATIONAL Trade System"
        TradeTitle.Size = UDim2.new(1, 0, 0, 40)
        TradeTitle.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
        TradeTitle.TextColor3 = Color3.white
        TradeTitle.Font = Enum.Font.GothamBold
        TradeTitle.Parent = TradeFrame
        
        local TradeSubtitle = Instance.new("TextLabel")
        TradeSubtitle.Text = "Demonstrates proper trade UI patterns"
        TradeSubtitle.Size = UDim2.new(1, 0, 0, 20)
        TradeSubtitle.Position = UDim2.new(0, 0, 0, 40)
        TradeSubtitle.BackgroundTransparency = 1
        TradeSubtitle.TextColor3 = Color3.fromRGB(200, 200, 100)
        TradeSubtitle.FontSize = Enum.FontSize.Size12
        TradeSubtitle.Parent = TradeFrame
        
        -- Your offer (left side)
        local YourOffer = Instance.new("Frame")
        YourOffer.Size = UDim2.new(0.45, 0, 0.6, -70)
        YourOffer.Position = UDim2.new(0.025, 0, 0, 65)
        YourOffer.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
        YourOffer.Parent = TradeFrame
        
        local YourLabel = Instance.new("TextLabel")
        YourLabel.Text = "Your Offer:"
        YourLabel.Size = UDim2.new(1, 0, 0, 30)
        YourLabel.BackgroundTransparency = 1
        YourLabel.TextColor3 = Color3.white
        YourLabel.Parent = YourOffer
        
        local PetDisplay = Instance.new("TextLabel")
        PetDisplay.Text = selectedPet.name .. "\n" .. selectedPet.rarity .. "\n" .. selectedPet.description
        PetDisplay.Size = UDim2.new(0.8, 0, 0.6, 0)
        PetDisplay.Position = UDim2.new(0.1, 0, 0.2, 0)
        PetDisplay.BackgroundColor3 = selectedPet.color
        PetDisplay.TextColor3 = Color3.white
        PetDisplay.TextWrapped = true
        PetDisplay.Parent = YourOffer
        
        -- Their offer (right side)
        local TheirOffer = Instance.new("Frame")
        TheirOffer.Size = UDim2.new(0.45, 0, 0.6, -70)
        TheirOffer.Position = UDim2.new(0.525, 0, 0, 65)
        TheirOffer.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
        TheirOffer.Parent = TradeFrame
        
        local TheirLabel = Instance.new("TextLabel")
        TheirLabel.Text = "Their Offer:"
        TheirLabel.Size = UDim2.new(1, 0, 0, 30)
        TheirLabel.BackgroundTransparency = 1
        TheirLabel.TextColor3 = Color3.white
        TheirLabel.Parent = TheirOffer
        
        local TheirPetDisplay = Instance.new("TextLabel")
        TheirPetDisplay.Text = "Dragon\nLegendary\nA mythical creature"
        TheirPetDisplay.Size = UDim2.new(0.8, 0, 0.6, 0)
        TheirPetDisplay.Position = UDim2.new(0.1, 0, 0.2, 0)
        TheirPetDisplay.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
        TheirPetDisplay.TextColor3 = Color3.white
        TheirPetDisplay.TextWrapped = true
        TheirPetDisplay.Parent = TheirOffer
        
        -- Trade status
        local TradeStatus = Instance.new("TextLabel")
        TradeStatus.Text = "Trade Status: Waiting for acceptance"
        TradeStatus.Size = UDim2.new(1, 0, 0, 30)
        TradeStatus.Position = UDim2.new(0, 0, 0.6, 0)
        TradeStatus.BackgroundTransparency = 1
        TradeStatus.TextColor3 = Color3.fromRGB(200, 200, 100)
        TradeStatus.Parent = TradeFrame
        
        -- Trade buttons
        local AcceptButton = Instance.new("TextButton")
        AcceptButton.Text = "ACCEPT TRADE"
        AcceptButton.Size = UDim2.new(0.45, 0, 0, 40)
        AcceptButton.Position = UDim2.new(0.025, 0, 0.8, 0)
        AcceptButton.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
        AcceptButton.TextColor3 = Color3.white
        AcceptButton.Parent = TradeFrame
        
        local DeclineButton = Instance.new("TextButton")
        DeclineButton.Text = "DECLINE"
        DeclineButton.Size = UDim2.new(0.45, 0, 0, 40)
        DeclineButton.Position = UDim2.new(0.525, 0, 0.8, 0)
        DeclineButton.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
        DeclineButton.TextColor3 = Color3.white
        DeclineButton.Parent = TradeFrame
        
        -- Close trade button
        local CloseTrade = Instance.new("TextButton")
        CloseTrade.Text = "X"
        CloseTrade.Size = UDim2.new(0, 25, 0, 25)
        CloseTrade.Position = UDim2.new(1, -25, 0, 0)
        CloseTrade.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
        CloseTrade.TextColor3 = Color3.white
        CloseTrade.Parent = TradeFrame
        
        -- Button connections
        AcceptButton.MouseButton1Click:Connect(function()
            TradeStatus.Text = "Trade Status: Accepted! (Educational)"
            AcceptButton.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
            DeclineButton.Visible = false
            
            task.delay(2, function()
                TradeGui:Destroy()
                StatusLabel.Text = "Status: Trade demonstration complete!"
            end)
        end)
        
        DeclineButton.MouseButton1Click:Connect(function()
            TradeStatus.Text = "Trade Status: Declined"
            DeclineButton.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
            
            task.delay(1, function()
                TradeGui:Destroy()
                StatusLabel.Text = "Status: Trade declined"
            end)
        end)
        
        CloseTrade.MouseButton1Click:Connect(function()
            TradeGui:Destroy()
            StatusLabel.Text = "Status: Trade window closed"
        end)
    end
    
    -- Button connections
    SpawnButton.MouseButton1Click:Connect(spawnPet)
    TradeButton.MouseButton1Click:Connect(showTradeWindow)
    CloseButton.MouseButton1Click:Connect(function()
        ScreenGui:Destroy()
        print("Educational Pet Spawner UI closed")
    end)
    
    -- Set up remote event handlers for educational purposes
    SpawnPetRemote.OnClientEvent:Connect(function(success, petName, petId)
        if success then
            StatusLabel.Text = "Status: Server spawned " .. petName
            print("Educational: Server response received for " .. petName)
        else
            StatusLabel.Text = "Status: Server refused spawn"
        end
    end)
    
    -- Auto-load pets when GUI loads
    task.delay(0.5, function()
        StatusLabel.Text = "Status: Educational UI loaded successfully!"
        print("==========================================")
        print("EDUCATIONAL PET SPAWNER UI LOADED")
        print("This demonstrates:")
        print("1. UI creation in Roblox")
        print("2. Client-server communication")
        print("3. Trade interface patterns")
        print("4. Event handling")
        print("==========================================")
    end)
    
    -- Return UI controller for external access
    return {
        GUI = ScreenGui,
        Show = function()
            ScreenGui.Enabled = true
        end,
        Hide = function()
            ScreenGui.Enabled = false
        end,
        Destroy = function()
            ScreenGui:Destroy()
        end
    }
end
