-- ===== Toggleable Infinite Stamina =====
local infStaminaEnabled = false
local staminaConn = nil

local function applyInfiniteStamina()
    if not infStaminaEnabled then return end

    local char = plr.Character
    if not char then return end

    -- Deltarune uses a "Stamina" value on the Humanoid or a custom stat script.
    -- The exact path depends on the game, but these are the most common targets:
    local humanoid = char:FindFirstChildOfClass("Humanoid")
    if humanoid then
        humanoid.WalkSpeed = humanoid.WalkSpeed -- keep speed normal
    end

    -- If the game uses a leaderstats or a custom "Stamina" NumberValue:
    local stamina = char:FindFirstChild("Stamina")
    if stamina and stamina:IsA("NumberValue") then
        stamina.Value = math.huge
    end

    -- If stamina is stored in ReplicatedStorage or Player:
    local playerStamina = plr:FindFirstChild("Stamina")
    if playerStamina and playerStamina:IsA("NumberValue") then
        playerStamina.Value = math.huge
    end
end

local function setInfiniteStamina(state)
    infStaminaEnabled = state and true or false

    if staminaConn then
        staminaConn:Disconnect()
        staminaConn = nil
    end

    if infStaminaEnabled then
        applyInfiniteStamina()
        staminaConn = RunService.Heartbeat:Connect(applyInfiniteStamina)
    end
end

-- Connect it to the GUI toggle
tab:CreateToggle({
    Name = "Infinite Stamina",
    CurrentValue = false,
    Flag = "InfStamina",
    Callback = function(state)
        setInfiniteStamina(state)
    end,
})
