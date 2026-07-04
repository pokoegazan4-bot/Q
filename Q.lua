-- Touch Fling Script for Roblox Executor
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Camera = workspace.CurrentCamera

local player = Players.LocalPlayer
local character = nil
local rootPart = nil

local flingPower = 1500 -- регулируйте силу полёта
local bodyVelocity = nil
local touchDown = false
local toggleFling = false

local function setupCharacter(newChar)
    character = newChar
    if character then
        rootPart = character:WaitForChild("HumanoidRootPart")
        if bodyVelocity then
            bodyVelocity:Destroy()
            bodyVelocity = nil
        end
    end
end

if player.Character then
    setupCharacter(player.Character)
end
player.CharacterAdded:Connect(setupCharacter)

local function createBodyVelocity()
    if bodyVelocity then bodyVelocity:Destroy() end
    if not rootPart or not rootPart.Parent then return end
    bodyVelocity = Instance.new("BodyVelocity")
    bodyVelocity.MaxForce = Vector3.new(1e9, 1e9, 1e9)
    bodyVelocity.Parent = rootPart
end

local function updateFling()
    local isFlinging = touchDown or toggleFling
    if not isFlinging or not rootPart or not rootPart.Parent then
        if bodyVelocity then
            bodyVelocity:Destroy()
            bodyVelocity = nil
        end
        return
    end
    
    if not bodyVelocity then
        createBodyVelocity()
        if not bodyVelocity then return end
    end
    
    local direction = Camera.CFrame.LookVector
    local velocity = direction * flingPower + Vector3.new(0, flingPower * 0.4, 0) -- небольшой подъём
    bodyVelocity.Velocity = velocity
end

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        touchDown = true
    end
    if input.KeyCode == Enum.KeyCode.T then
        toggleFling = not toggleFling
        print("Toggle Fling: " .. tostring(toggleFling))
    end
end)

UserInputService.InputEnded:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        touchDown = false
    end
end)

RunService.Heartbeat:Connect(updateFling)
