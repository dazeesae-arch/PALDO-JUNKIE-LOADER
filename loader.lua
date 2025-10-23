--⚡ Junkie Development Key System Loader
-- by PALDO | Key: paldonanaman

-- CONFIGURATION --
local keyURL = "https://pastebin.com/raw/yF6fR5af" -- key list
local scriptURL = "https://pastebin.com/raw/MQyMuYZ7" -- PALDO Farm script

-- GUI Setup --
local ScreenGui = Instance.new("ScreenGui", game:GetService("CoreGui"))
ScreenGui.Name = "JunkieKeySystem"

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 350, 0, 180)
Frame.Position = UDim2.new(0.5, -175, 0.5, -90)
Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Frame.Active = true
Frame.Draggable = true
Frame.Parent = ScreenGui
Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 12)

local Title = Instance.new("TextLabel", Frame)
Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundTransparency = 1
Title.Text = "🔑 Junkie Development Key System"
Title.TextColor3 = Color3.fromRGB(0, 255, 100)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 16

local KeyBox = Instance.new("TextBox", Frame)
KeyBox.Size = UDim2.new(1, -40, 0, 40)
KeyBox.Position = UDim2.new(0, 20, 0, 60)
KeyBox.PlaceholderText = "Enter your key here..."
KeyBox.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
KeyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyBox.Font = Enum.Font.Gotham
KeyBox.TextSize = 14
Instance.new("UICorner", KeyBox).CornerRadius = UDim.new(0, 8)

local Status = Instance.new("TextLabel", Frame)
Status.Size = UDim2.new(1, -40, 0, 25)
Status.Position = UDim2.new(0, 20, 0, 110)
Status.BackgroundTransparency = 1
Status.Text = "Awaiting key input..."
Status.TextColor3 = Color3.fromRGB(200, 200, 200)
Status.Font = Enum.Font.Gotham
Status.TextSize = 13

local SubmitBtn = Instance.new("TextButton", Frame)
SubmitBtn.Size = UDim2.new(1, -40, 0, 35)
SubmitBtn.Position = UDim2.new(0, 20, 0, 140)
SubmitBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
SubmitBtn.Text = "✔️ Submit Key"
SubmitBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
SubmitBtn.Font = Enum.Font.GothamBold
SubmitBtn.TextSize = 14
Instance.new("UICorner", SubmitBtn).CornerRadius = UDim.new(0, 8)

-- Key Validation Logic --
SubmitBtn.MouseButton1Click:Connect(function()
    local inputKey = KeyBox.Text
    Status.Text = "🔍 Checking key..."
    task.spawn(function()
        local success, validKeys = pcall(function()
            return game:HttpGet(keyURL)
        end)

        if success and string.find(validKeys, inputKey) then
            Status.Text = "✅ Key valid! Loading script..."
            task.wait(1)
            ScreenGui:Destroy()
            loadstring(game:HttpGet(scriptURL))()
        else
            Status.Text = "❌ Invalid key. Please get a valid one."
        end
    end)
end)
