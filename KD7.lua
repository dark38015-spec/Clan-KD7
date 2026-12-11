local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local player = game.Players.LocalPlayer

local flying = false
local speed = 60
local velocity, attachment

UIS.InputBegan:Connect(function(input, processed)
    if processed then return end

    if input.KeyCode == Enum.KeyCode.G then
        flying = not flying

        local char = player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if not root then return end

        if flying then
            attachment = Instance.new("Attachment", root)
            velocity = Instance.new("LinearVelocity")
            velocity.Attachment0 = attachment
            velocity.MaxForce = math.huge
            velocity.VectorVelocity = Vector3.zero
            velocity.Parent = root
        else
            if velocity then velocity:Destroy() end
            if attachment then attachment:Destroy() end
        end
    end
end)

RunService.RenderStepped:Connect(function()
    if not flying or not velocity then return end

    local char = player.Character
    local humanoid = char and char:FindFirstChildOfClass("Humanoid")
    local camera = workspace.CurrentCamera

    if not humanoid then return end

    local direction = Vector3.zero

    if UIS:IsKeyDown(Enum.KeyCode.W) then direction += camera.CFrame.LookVector end
    if UIS:IsKeyDown(Enum.KeyCode.S) then direction -= camera.CFrame.LookVector end
    if UIS:IsKeyDown(Enum.KeyCode.D) then direction += camera.CFrame.RightVector end
    if UIS:IsKeyDown(Enum.KeyCode.A) then direction -= camera.CFrame.RightVector end
    if UIS:IsKeyDown(Enum.KeyCode.Space) then direction += Vector3.yAxis end
    if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then direction -= Vector3.yAxis end

    velocity.VectorVelocity = direction.Magnitude > 0
        and direction.Unit * speed
        or Vector3.zero
end)
