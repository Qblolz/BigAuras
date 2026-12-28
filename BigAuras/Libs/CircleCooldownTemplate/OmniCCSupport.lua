if OmniCC == nil or OmniCC.Cooldown == nil then return end

local function AddOmniCC(self, start, duration)
    local cooldown = OmniCC.Cooldown
    if type(cooldown.OnSetCooldown) == "function" then
        -- Current OmniCC (the 5.4.8 backport) replaces the old Start() API.
        -- The first argument is the CircleCooldown frame, not OmniCC.Cooldown.
        cooldown.OnSetCooldown(self, start, duration)
    elseif type(cooldown.SetTimer) == "function" then
        if type(cooldown.Initialize) == "function" then
            cooldown.Initialize(self)
        end
        cooldown.SetTimer(self, start, duration)
    elseif type(cooldown.Start) == "function" then
        -- Older OmniCC API, kept as a fallback.
        cooldown.Start(self, start, duration)
    end
end

hooksecurefunc('CircleCooldownFrame_SetCooldown', AddOmniCC)
