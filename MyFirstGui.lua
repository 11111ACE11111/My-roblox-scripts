local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer
local Character = nil
local Humanoid = nil

local desiredWalkSpeed = 16
local desiredJumpPower = 50

local walkSpeedHeartbeatConnection = nil
local jumpPowerHeartbeatConnection = nil

local function getHumanoid()
    if not Character or not Character.Parent or not Humanoid or not Humanoid.Parent then
        Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
        Humanoid = Character:WaitForChild("Humanoid")
    end
    return Humanoid
end

local function updateUIWithCurrentStats()
    local currentHumanoid = getHumanoid()
    if currentHumanoid then
        desiredWalkSpeed = currentHumanoid.WalkSpeed
        desiredJumpPower = currentHumanoid.JumpPower

        SpeedTextBox.Text = tostring(desiredWalkSpeed)
        JumpPowerTextBox.Text = tostring(desiredJumpPower)
    else
        SpeedTextBox.Text = "N/A"
        JumpPowerTextBox.Text = "N/A"
    end
end

LocalPlayer.CharacterAdded:Connect(function(newCharacter)
    Character = newCharacter
    Humanoid = nil
    updateUIWithCurrentStats()
end)

local ScreenGui = Instance.new("ScreenGui")

local MainFrame = Instance.new("Frame")

local SpeedLabel = Instance.new("TextLabel")
local SpeedTextBox = Instance.new("TextBox")
local SpeedApplyButton = Instance.new("TextButton")

local JumpPowerLabel = Instance.new("TextLabel")
local JumpPowerTextBox = Instance.new("TextBox")
local JumpPowerApplyButton = Instance.new("TextButton")

local InfJumpLabel = Instance.new("TextLabel")
local InfJumpToggleButton = Instance.new("TextButton")

local infJumpEnabled = false
local jumpRequestConnection = nil

ScreenGui.Name = "PlayerControlsGUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

MainFrame.Name = "ControlsFrame"
MainFrame.Size = UDim2.new(0, 250, 0, 200)
MainFrame.Position = UDim2.new(0.5, -125, 0.5, -100)
MainFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
MainFrame.BorderColor3 = Color3.fromRGB(20, 20, 20)
MainFrame.BorderSizePixel = 1
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

SpeedLabel.Name = "SpeedLabel"
SpeedLabel.Size = UDim2.new(0.8, 0, 0, 20)
SpeedLabel.Position = UDim2.new(0.1, 0, 0.05, 0)
SpeedLabel.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
SpeedLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedLabel.Text = "WalkSpeed:"
SpeedLabel.Font = Enum.Font.SourceSans
SpeedLabel.TextSize = 18
SpeedLabel.TextXAlignment = Enum.TextXAlignment.Left
SpeedLabel.Parent = MainFrame

SpeedTextBox.Name = "SpeedTextBox"
SpeedTextBox.Size = UDim2.new(0.4, 0, 0, 25)
SpeedTextBox.Position = UDim2.new(0.1, 0, 0.18, 0)
SpeedTextBox.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
SpeedTextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedTextBox.PlaceholderText = "Enter speed"
SpeedTextBox.Font = Enum.Font.SourceSans
SpeedTextBox.TextSize = 18
SpeedTextBox.Parent = MainFrame

SpeedApplyButton.Name = "SpeedApplyButton"
SpeedApplyButton.Size = UDim2.new(0.3, 0, 0, 25)
SpeedApplyButton.Position = UDim2.new(0.55, 0, 0.18, 0)
SpeedApplyButton.BackgroundColor3 = Color3.fromRGB(0, 120, 200)
SpeedApplyButton.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedApplyButton.Text = "Apply"
SpeedApplyButton.Font = Enum.Font.SourceSans
SpeedApplyButton.TextSize = 18
SpeedApplyButton.Parent = MainFrame

JumpPowerLabel.Name = "JumpPowerLabel"
JumpPowerLabel.Size = UDim2.new(0.8, 0, 0, 20)
JumpPowerLabel.Position = UDim2.new(0.1, 0, 0.35, 0)
JumpPowerLabel.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
JumpPowerLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
JumpPowerLabel.Text = "JumpPower:"
JumpPowerLabel.Font = Enum.Font.SourceSans
JumpPowerLabel.TextSize = 18
JumpPowerLabel.TextXAlignment = Enum.TextXAlignment.Left
JumpPowerLabel.Parent = MainFrame

JumpPowerTextBox.Name = "JumpPowerTextBox"
JumpPowerTextBox.Size = UDim2.new(0.4, 0, 0, 25)
JumpPowerTextBox.Position = UDim2.new(0.1, 0, 0.48, 0)
JumpPowerTextBox.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
JumpPowerTextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
JumpPowerTextBox.PlaceholderText = "Enter jump power"
JumpPowerTextBox.Font = Enum.Font.SourceSans
JumpPowerTextBox.TextSize = 18
JumpPowerTextBox.Parent = MainFrame

JumpPowerApplyButton.Name = "JumpPowerApplyButton"
JumpPowerApplyButton.Size = UDim2.new(0.3, 0, 0, 25)
JumpPowerApplyButton.Position = UDim2.new(0.55, 0, 0.48, 0)
JumpPowerApplyButton.BackgroundColor3 = Color3.fromRGB(0, 120, 200)
JumpPowerApplyButton.TextColor3 = Color3.fromRGB(255, 255, 255)
JumpPowerApplyButton.Text = "Apply"
JumpPowerApplyButton.Font = Enum.Font.SourceSans
JumpPowerApplyButton.TextSize = 18
JumpPowerApplyButton.Parent = MainFrame

InfJumpLabel.Name = "InfJumpLabel"
InfJumpLabel.Size = UDim2.new(0.8, 0, 0, 20)
InfJumpLabel.Position = UDim2.new(0.1, 0, 0.7, 0)
InfJumpLabel.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
InfJumpLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
InfJumpLabel.Text = "Infinite Jump:"
InfJumpLabel.Font = Enum.Font.SourceSans
InfJumpLabel.TextSize = 18
InfJumpLabel.TextXAlignment = Enum.TextXAlignment.Left
InfJumpLabel.Parent = MainFrame

InfJumpToggleButton.Name = "InfJumpToggleButton"
InfJumpToggleButton.Size = UDim2.new(0.3, 0, 0, 25)
InfJumpToggleButton.Position = UDim2.new(0.55, 0, 0.7, 0)
InfJumpToggleButton.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
InfJumpToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
InfJumpToggleButton.Text = "OFF"
InfJumpToggleButton.Font = Enum.Font.SourceSans
InfJumpToggleButton.TextSize = 18
InfJumpToggleButton.Parent = MainFrame

local function applySpeed()
    local currentHumanoid = getHumanoid()
    if not currentHumanoid then return end

    local success, newSpeed = pcall(tonumber, SpeedTextBox.Text)
    if success and newSpeed and newSpeed > 0 then
        desiredWalkSpeed = newSpeed
        currentHumanoid.WalkSpeed = desiredWalkSpeed
        SpeedTextBox.Text = tostring(desiredWalkSpeed)
    else
        SpeedTextBox.Text = "Invalid!"
        task.wait(1)
        SpeedTextBox.Text = tostring(desiredWalkSpeed)
    end
end

local function applyJumpPower()
    local currentHumanoid = getHumanoid()
    if not currentHumanoid then return end

    local success, newJumpPower = pcall(tonumber, JumpPowerTextBox.Text)
    if success and newJumpPower and newJumpPower >= 0 then
        desiredJumpPower = newJumpPower
        currentHumanoid.JumpPower = desiredJumpPower
        JumpPowerTextBox.Text = tostring(desiredJumpPower)
    else
        JumpPowerTextBox.Text = "Invalid!"
        task.wait(1)
        JumpPowerTextBox.Text = tostring(desiredJumpPower)
    end
end

local function applyWalkSpeedLoop()
    local currentHumanoid = getHumanoid()
    if currentHumanoid and currentHumanoid.WalkSpeed ~= desiredWalkSpeed then
        currentHumanoid.WalkSpeed = desiredWalkSpeed
    end
end

local function applyJumpPowerLoop()
    local currentHumanoid = getHumanoid()
    if currentHumanoid and currentHumanoid.JumpPower ~= desiredJumpPower then
        currentHumanoid.JumpPower = desiredJumpPower
    end
end

local function toggleInfJump()
    infJumpEnabled = not infJumpEnabled
    if infJumpEnabled then
        InfJumpToggleButton.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
        InfJumpToggleButton.Text = "ON"

        jumpRequestConnection = UserInputService.JumpRequest:Connect(function()
            local currentHumanoid = getHumanoid()
            if currentHumanoid then
                currentHumanoid:ChangeState(Enum.HumanoidStateType.Jumping)
            end
        end) -- Corrected from '})' to 'end)'
    else
        InfJumpToggleButton.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
        InfJumpToggleButton.Text = "OFF"

        if jumpRequestConnection then
            jumpRequestConnection:Disconnect()
            jumpRequestConnection = nil
        end
    end
end

SpeedApplyButton.MouseButton1Click:Connect(applySpeed)
JumpPowerApplyButton.MouseButton1Click:Connect(applyJumpPower)
InfJumpToggleButton.MouseButton1Click:Connect(toggleInfJump)

task.spawn(function()
    getHumanoid()
    updateUIWithCurrentStats()

    walkSpeedHeartbeatConnection = RunService.Heartbeat:Connect(applyWalkSpeedLoop)
    jumpPowerHeartbeatConnection = RunService.Heartbeat:Connect(applyJumpPowerLoop)
end)
