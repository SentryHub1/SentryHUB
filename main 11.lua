-- Services
local UserInputService = game:GetService("UserInputService")

-- Clipboard function
local Clipboard = setclipboard

-- Key and links
local correctKey = "SENTRY"
local keyLink = "https://rekonise.com/key-moyd2"
local discordLink = "https://discord.gg/uSJSEF6kh"

-- Create ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SentryKeySystem"
ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.ResetOnSpawn = false

-- Main Frame
local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 350, 0, 220)
Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
Frame.AnchorPoint = Vector2.new(0.5, 0.5)
Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Frame.BorderSizePixel = 0
Frame.Parent = ScreenGui

local FrameCorner = Instance.new("UICorner")
FrameCorner.CornerRadius = UDim.new(0, 15)
FrameCorner.Parent = Frame

-- Title / Info Text
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -20, 0, 40)
Title.Position = UDim2.new(0, 10, 0, 10)
Title.BackgroundTransparency = 1
Title.Text = "Enter your key or get one from Discord"
Title.TextColor3 = Color3.fromRGB(255,255,255)
Title.Font = Enum.Font.GothamBold
Title.TextScaled = true
Title.Parent = Frame

-- Key TextBox
local KeyBox = Instance.new("TextBox")
KeyBox.Size = UDim2.new(0.8, 0, 0, 40)
KeyBox.Position = UDim2.new(0.5, -140, 0, 60)
KeyBox.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
KeyBox.TextColor3 = Color3.fromRGB(255,255,255)
KeyBox.PlaceholderText = "Enter key here"
KeyBox.TextScaled = true
KeyBox.ClearTextOnFocus = false
KeyBox.Parent = Frame

local KeyCorner = Instance.new("UICorner")
KeyCorner.CornerRadius = UDim.new(0, 10)
KeyCorner.Parent = KeyBox

-- Get Key Button
local GetKeyButton = Instance.new("TextButton")
GetKeyButton.Size = UDim2.new(0.4, 0, 0, 35)
GetKeyButton.Position = UDim2.new(0.05, 0, 0, 120)
GetKeyButton.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
GetKeyButton.TextColor3 = Color3.fromRGB(255,255,255)
GetKeyButton.Text = "Get Key"
GetKeyButton.TextScaled = true
GetKeyButton.Parent = Frame

local GetKeyCorner = Instance.new("UICorner")
GetKeyCorner.CornerRadius = UDim.new(0, 8)
GetKeyCorner.Parent = GetKeyButton

GetKeyButton.MouseButton1Click:Connect(function()
    Clipboard(keyLink)
    GetKeyButton.Text = "Copied!"
    wait(1.5)
    GetKeyButton.Text = "Get Key"
end)

-- Verify Key Button
local VerifyButton = Instance.new("TextButton")
VerifyButton.Size = UDim2.new(0.4, 0, 0, 35)
VerifyButton.Position = UDim2.new(0.55, 0, 0, 120)
VerifyButton.BackgroundColor3 = Color3.fromRGB(0, 255, 100)
VerifyButton.TextColor3 = Color3.fromRGB(255,255,255)
VerifyButton.Text = "Verify Key"
VerifyButton.TextScaled = true
VerifyButton.Parent = Frame

local VerifyCorner = Instance.new("UICorner")
VerifyCorner.CornerRadius = UDim.new(0, 8)
VerifyCorner.Parent = VerifyButton

-- Join Discord Button
local DiscordButton = Instance.new("TextButton")
DiscordButton.Size = UDim2.new(0.9, 0, 0, 35)
DiscordButton.Position = UDim2.new(0.05, 0, 0, 170)
DiscordButton.BackgroundColor3 = Color3.fromRGB(120, 50, 255)
DiscordButton.TextColor3 = Color3.fromRGB(255,255,255)
DiscordButton.Text = "Join Discord"
DiscordButton.TextScaled = true
DiscordButton.Parent = Frame

local DiscordCorner = Instance.new("UICorner")
DiscordCorner.CornerRadius = UDim.new(0, 8)
DiscordCorner.Parent = DiscordButton

DiscordButton.MouseButton1Click:Connect(function()
    Clipboard(discordLink)
    DiscordButton.Text = "Copied!"
    wait(1.5)
    DiscordButton.Text = "Join Discord"
end)

-- Function to load main script
local function loadMainScript()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/SentryHub1/NFL-universe-sentry-hub-2/refs/heads/main/main%203.lua'))()
end

-- Verify Button Click
VerifyButton.MouseButton1Click:Connect(function()
    if KeyBox.Text == correctKey then
        loadMainScript()
        ScreenGui:Destroy()
    else
        KeyBox.Text = ""
        KeyBox.PlaceholderText = "Incorrect Key!"
    end
end)

-- Make GUI draggable
local dragging
local dragInput
local dragStart
local startPos

Frame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = Frame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

Frame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        Frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)