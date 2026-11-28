-- ===== Toggleable Noclip =====
local noclipEnabled = false
local noclipConn = nil
local originalCollide = setmetatable({}, {__mode = "k"})

local function applyNoclip()
    local char = plr.Character
    if not char then return end

    for _, d in ipairs(char:GetDescendants()) do
        if d:IsA("BasePart") then
            if noclipEnabled then
                if originalCollide[d] == nil then
                    originalCollide[d] = d.CanCollide
                end
                d.CanCollide = false
            else
                if originalCollide[d] ~= nil then
                    d.CanCollide = originalCollide[d]
                    originalCollide[d] = nil
                end
            end
        end
    end
end

local function setNoclip(state)
    noclipEnabled = state and true or false

    if noclipConn then
        noclipConn:Disconnect()
        noclipConn = nil
    end

    if noclipEnabled then
        applyNoclip()
        noclipConn = RunService.Heartbeat:Connect(applyNoclip)
    else
        applyNoclip()
    end
end

-- Connect it to the GUI toggle
tab:CreateToggle({
    Name = "Noclip",
    CurrentValue = false,
    Flag = "Noclip",
    Callback = function(state)
        setNoclip(state)
    end,
})
