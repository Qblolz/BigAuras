BigAuras = LibStub("AceAddon-3.0"):NewAddon("BigAuras", "AceEvent-3.0")

BigAuras.defaults = {
    profile = {
        anchor = "Blizzard",
		minimap = {hide = false}
    },
}

BigAuras.frames = {}
BigAuras.spellDataCache = {}

-- Layout defaults carried over from the 3.3.5 profile ("Default")
BigAuras.layoutDefaults = {
    player    = { unlock = true, size = 57, offsetX = 1.2, offsetY = -80.1 },
    pet       = { offsetX = 1.2, offsetY = -80.1 },
    target    = { offsetX = 1.2, offsetY = -80.1 },
    focus     = { offsetX = 1.2, offsetY = -80.1 },
    party1    = { unlock = true, showSwipe = false, offsetX = -704.2, offsetY = 93 },
    party2    = { unlock = true, showSwipe = false, offsetX = -707.6, offsetY = 20.6 },
    party3    = { unlock = true, showSwipe = false, offsetX = -710, offsetY = -63.4 },
    party4    = { unlock = true, showSwipe = false, offsetX = -711.1, offsetY = -145.8 },
    partypet1 = { enable = false },
    partypet2 = { enable = false },
    partypet3 = { enable = false },
    partypet4 = { enable = false },
    arena1    = { offsetX = 1.2, offsetY = -80.1 },
    arena2    = { showSwipe = false, offsetX = 1.2, offsetY = -80.1 },
    arena3    = { showSwipe = false, offsetX = 1.2, offsetY = -80.1 },
    arena4    = { showSwipe = false, offsetX = 1.2, offsetY = -80.1 },
    arena5    = { showSwipe = false, offsetX = 1.2, offsetY = -80.1 },
    arenapet1 = { enable = false },
    arenapet2 = { enable = false },
    arenapet3 = { enable = false },
    arenapet4 = { enable = false },
    arenapet5 = { enable = false },
}

-- Per-unit spell priority overrides carried over from the 3.3.5 profile ("Default")
-- (0 = spell disabled for that unit)
BigAuras.spellDefaults = {
    player    = { [71] = 0, [130] = 0, [1850] = 0, [2457] = 0, [2458] = 0, [11426] = 0, [12042] = 0, [12043] = 0, [12472] = 0, [31842] = 0, [32182] = 0, [41425] = 0, [49222] = 0, [53563] = 0, [73975] = 0, [104270] = 0, [145629] = 0 },
    pet       = { [71] = 0, [130] = 0, [1850] = 0, [2457] = 0, [2458] = 0, [1463] = 0, [11426] = 0, [12472] = 0, [31842] = 0, [32182] = 0, [41425] = 0, [49222] = 0, [53563] = 0, [73975] = 0, [104270] = 0, [145629] = 0 },
    target    = { [71] = 0, [130] = 0, [1850] = 0, [2457] = 0, [2458] = 0, [1463] = 0, [11426] = 0, [12472] = 0, [31842] = 0, [32182] = 0, [41425] = 0, [49222] = 0, [53563] = 0, [73975] = 0, [104270] = 0, [145629] = 0 },
    focus     = { [71] = 0, [130] = 0, [1850] = 0, [2457] = 0, [2458] = 0, [1463] = 0, [11426] = 0, [12472] = 0, [31842] = 0, [32182] = 0, [41425] = 0, [49222] = 0, [53563] = 0, [73975] = 0, [104270] = 0, [145629] = 0 },
    party1    = { [71] = 0, [130] = 0, [1850] = 0, [2457] = 0, [2458] = 0, [1463] = 0, [11426] = 0, [12472] = 0, [31842] = 0, [32182] = 0, [41425] = 0, [49222] = 0, [53563] = 0, [73975] = 0, [104270] = 0, [145629] = 0 },
    party2    = { [71] = 0, [130] = 0, [1850] = 0, [2457] = 0, [2458] = 0, [1463] = 0, [11426] = 0, [12472] = 0, [31842] = 0, [32182] = 0, [41425] = 0, [49222] = 0, [53563] = 0, [73975] = 0, [104270] = 0, [145629] = 0 },
    party3    = { [71] = 0, [130] = 0, [1850] = 0, [2457] = 0, [2458] = 0, [1463] = 0, [11426] = 0, [12472] = 0, [31842] = 0, [32182] = 0, [41425] = 0, [49222] = 0, [53563] = 0, [73975] = 0, [104270] = 0, [145629] = 0 },
    party4    = { [71] = 0, [130] = 0, [1850] = 0, [2457] = 0, [2458] = 0, [1463] = 0, [11426] = 0, [12472] = 0, [31842] = 0, [32182] = 0, [41425] = 0, [49222] = 0, [53563] = 0, [73975] = 0, [104270] = 0, [145629] = 0 },
    arena1    = { [71] = 0, [130] = 0, [1850] = 0, [2457] = 0, [2458] = 0, [1463] = 0, [11426] = 0, [12472] = 0, [31842] = 0, [32182] = 0, [41425] = 0, [49222] = 0, [53563] = 0, [73975] = 0, [104270] = 0, [145629] = 0 },
    arena2    = { [71] = 0, [130] = 0, [1850] = 0, [2457] = 0, [2458] = 0, [1463] = 0, [11426] = 0, [12472] = 0, [31842] = 0, [32182] = 0, [41425] = 0, [49222] = 0, [53563] = 0, [73975] = 0, [104270] = 0, [145629] = 0 },
    arena3    = { [71] = 0, [130] = 0, [1850] = 0, [2457] = 0, [2458] = 0, [1463] = 0, [11426] = 0, [12472] = 0, [31842] = 0, [32182] = 0, [41425] = 0, [49222] = 0, [53563] = 0, [73975] = 0, [104270] = 0, [145629] = 0 },
    arena4    = { [71] = 0, [130] = 0, [1850] = 0, [2457] = 0, [2458] = 0, [1463] = 0, [11426] = 0, [12472] = 0, [31842] = 0, [32182] = 0, [41425] = 0, [49222] = 0, [53563] = 0, [73975] = 0, [104270] = 0, [145629] = 0 },
    arena5    = { [71] = 0, [130] = 0, [1850] = 0, [2457] = 0, [2458] = 0, [1463] = 0, [11426] = 0, [12472] = 0, [31842] = 0, [32182] = 0, [41425] = 0, [49222] = 0, [53563] = 0, [73975] = 0, [104270] = 0, [145629] = 0 },
}

BigAuras.ui = {
    ["Blizzard"] = "Blizzard",
    ["BlizzardRaid"] = "Blizzard Raid (Party)",
    ["Perl"] = "Perl",
    ["XPerl"] = "XPerl",
    ["ElvUI"] = "ElvUI",
    ["ShadowedUnitFrames"] = "ShadowedUnitFrames",
}

BigAuras.portraitSupport = {
    ["Blizzard"] = true,
    ["BlizzardRaid"] = false,
    ["Perl"] = true,
    ["XPerl"] = true,
    ["ElvUI"] = false,
    ["ShadowedUnitFrames"] =false,
}

BigAuras.anchors2frames = {
    ["player"] = {
        ["Blizzard"] = "PlayerPortrait",
        ["Perl"] = "Perl_Player_Portrait",
        ["XPerl"] = "XPerl_PlayerportraitFrameportrait",
        ["ElvUI"] = "ElvUF_Player",
        ["ShadowedUnitFrames"] = "SUFUnitplayer"
    },
    ["pet"] = {
        ["Blizzard"] = "PetPortrait",
        ["Perl"] = nil,
        ["XPerl"] = "XPerl_Player_PetportraitFrame",
        ["ElvUI"] = "ElvUF_Pet",
        ["ShadowedUnitFrames"] = "SUFUnitpet"
    },
    ["target"] = {
        ["Blizzard"] = "TargetFramePortrait",
        ["Perl"] = "Perl_Target_Portrait",
        ["XPerl"] = "XPerl_TargetportraitFrameportrait",
        ["ElvUI"] = "ElvUF_Target",
        ["ShadowedUnitFrames"] = "SUFUnittarget"
    },
    ["focus"] = {
        ["Blizzard"] = "FocusFramePortrait",
        ["Perl"] = "Perl_Focus_Portrait",
        ["XPerl"] = "XPerl_FocusportraitFrameportrait",
        ["ElvUI"] = "ElvUF_Focus",
        ["ShadowedUnitFrames"] = "SUFUnitfocus"
    },
    ["party1"] = {
        ["Blizzard"] = "PartyMemberFrame1Portrait",
        ["Perl"] = "Perl_Party_MemberFrame1_Portrait",
        ["XPerl"] = "XPerl_party1portraitFrameportrait",
        ["ElvUI"] = "ElvUF_PartyGroup1UnitButton1",
        ["ShadowedUnitFrames"] = "SUFHeaderpartyUnitButton2"
    },
    ["party2"] = {
        ["Blizzard"] = "PartyMemberFrame2Portrait",
        ["Perl"] = "Perl_Party_MemberFrame2_Portrait",
        ["XPerl"] = "XPerl_party2portraitFrameportrait",
        ["ElvUI"] = "ElvUF_PartyGroup1UnitButton2",
        ["ShadowedUnitFrames"] = "SUFHeaderpartyUnitButton2"
    },
    ["party3"] = {
        ["Blizzard"] = "PartyMemberFrame3Portrait",
        ["Perl"] = "Perl_Party_MemberFrame3_Portrait",
        ["XPerl"] = "XPerl_party3portraitFrameportrait",
        ["ElvUI"] = "ElvUF_PartyGroup1UnitButton3",
        ["ShadowedUnitFrames"] = "SUFHeaderpartyUnitButton3"
    },
    ["party4"] = {
        ["Blizzard"] = "PartyMemberFrame4Portrait",
        ["Perl"] = "Perl_Party_MemberFrame4_Portrait",
        ["XPerl"] = "XPerl_party4portraitFrameportrait",
        ["ElvUI"] = "ElvUF_PartyGroup1UnitButton4",
        ["ShadowedUnitFrames"] = "SUFHeaderpartyUnitButton4"
    },
    ["partypet1"] = {
        ["Blizzard"] = "PartyMemberFrame1PetFramePortrait",
        ["Perl"] = nil,
        ["XPerl"] = nil,
        ["ElvUI"] = nil,
        ["ShadowedUnitFrames"] = nil
    },
    ["partypet2"] = {
        ["Blizzard"] = "PartyMemberFrame2PetFramePortrait",
        ["Perl"] = nil,
        ["XPerl"] = nil,
        ["ElvUI"] = nil,
        ["ShadowedUnitFrames"] = nil
    },
    ["partypet3"] = {
        ["Blizzard"] = "PartyMemberFrame3PetFramePortrait",
        ["Perl"] = nil,
        ["XPerl"] = nil,
        ["ElvUI"] = nil,
        ["ShadowedUnitFrames"] = nil
    },
    ["partypet4"] = {
        ["Blizzard"] = "PartyMemberFrame4PetFramePortrait",
        ["Perl"] = nil,
        ["XPerl"] = nil,
        ["ElvUI"] = nil,
        ["ShadowedUnitFrames"] = nil
    },
    ["arena1"] = {
        ["Blizzard"] = "ArenaEnemyFrame1ClassPortrait",
        ["Perl"] = nil,
        ["XPerl"] = nil,
        ["ElvUI"] = "ElvUF_Arena1",
        ["ShadowedUnitFrames"] = nil
    },
    ["arena2"] = {
        ["Blizzard"] = "ArenaEnemyFrame2ClassPortrait",
        ["Perl"] = nil,
        ["XPerl"] = nil,
        ["ElvUI"] = "ElvUF_Arena2",
        ["ShadowedUnitFrames"] = nil
    },
    ["arena3"] = {
        ["Blizzard"] = "ArenaEnemyFrame3ClassPortrait",
        ["Perl"] = nil,
        ["XPerl"] = nil,
        ["ElvUI"] = "ElvUF_Arena3",
        ["ShadowedUnitFrames"] = nil
    },
    ["arena4"] = {
        ["Blizzard"] = "ArenaEnemyFrame4ClassPortrait",
        ["Perl"] = nil,
        ["XPerl"] = nil,
        ["ElvUI"] = "ElvUF_Arena4",
        ["ShadowedUnitFrames"] = nil
    },
    ["arena5"] = {
        ["Blizzard"] = "ArenaEnemyFrame5ClassPortrait",
        ["Perl"] = nil,
        ["XPerl"] = nil,
        ["ElvUI"] = "ElvUF_Arena5",
        ["ShadowedUnitFrames"] = nil
    },
    ["arenapet1"] = {
        ["Blizzard"] = "ArenaEnemyFrame1PetFramePortrait",
        ["Perl"] = nil,
        ["XPerl"] = nil,
        ["ElvUI"] = nil,
        ["ShadowedUnitFrames"] = nil
    },
    ["arenapet2"] = {
        ["Blizzard"] = "ArenaEnemyFrame2PetFramePortrait",
        ["Perl"] = nil,
        ["XPerl"] = nil,
        ["ElvUI"] = nil,
        ["ShadowedUnitFrames"] = nil
    },
    ["arenapet3"] = {
        ["Blizzard"] = "ArenaEnemyFrame3PetFramePortrait",
        ["Perl"] = nil,
        ["XPerl"] = nil,
        ["ElvUI"] = nil,
        ["ShadowedUnitFrames"] = nil
    },
    ["arenapet4"] = {
        ["Blizzard"] = "ArenaEnemyFrame4PetFramePortrait",
        ["Perl"] = nil,
        ["XPerl"] = nil,
        ["ElvUI"] = nil,
        ["ShadowedUnitFrames"] = nil
    },
    ["arenapet5"] = {
        ["Blizzard"] = "ArenaEnemyFrame5PetFramePortrait",
        ["Perl"] = nil,
        ["XPerl"] = nil,
        ["ElvUI"] = nil,
        ["ShadowedUnitFrames"] = nil
    }
}

function BigAuras:GetLayouts()
    local _table = {}

    for index, value in pairs(self.ui) do
        _table[value] = index
    end

    return _table
end

local units = {"player","pet","target","focus","party1","party2","party3","party4","partypet1","partypet2","partypet3","partypet4","arena1","arena2","arena3","arena4","arena5","arenapet1","arenapet2","arenapet3","arenapet4","arenapet5"}
function BigAuras:GetUnits()
    return units
end

-- Build the per-unit defaults once at load, so BigAuras.defaults is the single
-- source of truth for AceDB (new profiles and resets). Each unit gets its own
-- deep copy of the spell/category tables: the options edit priorities per unit,
-- so those tables must not be shared between units.
local function BuildUnitDefaults(unit)
    local unitDefaults = {
        enable = true,
        alpha = 1,
        showSwipe = true,
        unlock = false,
        offsetX = 0,
        offsetY = 0,
        size = 40,
        categories = CopyTable(BigAurasCategories),
        spells = CopyTable(BigAurasSpells.spells),
    }

    for key, value in pairs(BigAuras.layoutDefaults[unit] or {}) do
        unitDefaults[key] = value
    end

    -- sArena highlight is enabled per category for arena units; default it on.
    for _, category in pairs(unitDefaults.categories) do
        if category.sArenaHighlight == nil then
            category.sArenaHighlight = true
        end
    end

    for spellID, priority in pairs(BigAuras.spellDefaults[unit] or {}) do
        local spellData = unitDefaults.spells[spellID]
        if spellData then
            spellData.priority = priority
        end
    end

    return unitDefaults
end

for _, unit in ipairs(units) do
    BigAuras.defaults.profile[unit] = BuildUnitDefaults(unit)
end

function BigAuras:Print(msg)
    DEFAULT_CHAT_FRAME:AddMessage("|cff33ff99BigAuras|r: " .. msg)
end

function BigAuras:roundFloat(value)
    return floor(value * 10 + 0.5 ) / 10
end

local auraFilters = {"HARMFUL", "HELPFUL"}
local function DETECT_UNIT_AURA(self, unit)
    if self.db and not self.db.enable then
        BigAuras:UpdateArenaHighlight(unit, nil)
        return
    end
    if unit ~= self.unit then return end

    local frame = self
    for _, auraFilter in ipairs(auraFilters) do
        for i = 1, 40 do
            local _, _, icon, _, _, duration, expirationTime, _, _, _, spellID = UnitAura(unit, i, auraFilter)
            if spellID ~= nil then
                local categoryPriority, spellPriority
                local spellData = BigAuras:GetSpellDataBySpellID(unit, spellID)
                if spellData ~= nil then
                    categoryPriority = spellData.categoryPriority
                    spellPriority = spellData.spellPriority
                end

                if spellPriority and spellPriority > 0 and categoryPriority and categoryPriority > 0 then
                    local hasAura = frame.auraTrackerStorage[spellID] and frame.auraTrackerStorage[spellID].status

                    frame.auraTrackerStorage[spellID] = {
                        categoryPriority = categoryPriority,
                        spellPriority = spellPriority,
                        status = false,
                        auraFilter = auraFilter,
                        expirationTime = expirationTime,
                    }

                    if (not hasAura and not frame.showingSpellID)
                            or (hasAura and not frame.showingSpellID)
                            or (frame.showingSpellID and (frame.showingCategoryPriority < categoryPriority or (frame.showingCategoryPriority == categoryPriority and frame.showingSpellPriority < spellPriority)))
                            or (frame.showingSpellID and frame.showingSpellID == spellID and frame.showingSpellExpirationTime > expirationTime)
                            or (frame.showingSpellID and frame.showingCategoryPriority == categoryPriority and frame.showingSpellPriority == spellPriority and frame.showingSpellExpirationTime < expirationTime)
                    then
                        frame.showingSpellID = spellID
                        frame.showingSpellPriority = spellPriority
                        frame.showingCategoryPriority = categoryPriority
                        frame.showingSpellDuration = duration
                        frame.showingSpellExpirationTime = expirationTime

                        if frame.db.unlock or BigAuras.db.profile.anchor ~= "Blizzard" or frame.compact then
                            frame.Icon:SetTexture(icon)
                        else
                            if (BigAuras:support_s_Arena() or BigAuras:IsGladdyLoaded()) and BigAuras:isArenaUnit(unit) then
                                frame.Icon:SetTexture(icon)
                            else
                                SetPortraitToTexture(frame.Icon, icon)
                            end
                        end

                        frame:SetTime(expirationTime, duration)
                        frame:SetMovable(false)
                        frame:EnableMouse(false)
                        frame:EnableMouseWheel(false)
                    end
                end
            end
        end
    end

    for spellID, spellData in pairs(frame.auraTrackerStorage) do
        if not spellData.status then
            frame.auraTrackerStorage[spellID].status = true
        else
            frame.auraTrackerStorage[spellID] = nil

            if frame.showingSpellID == spellID then
                frame.showingSpellID = nil
                frame.showingSpellPriority = nil
                frame.showingCategoryPriority = nil
                frame.showingSpellDuration = nil
                frame.showingSpellExpirationTime = nil
                frame:UNIT_AURA(unit)
                break
            end
        end
    end

    if not frame.showingCategoryPriority and not frame.testMode then
        frame:Hide()
    end

    BigAuras:UpdateArenaHighlight(unit, frame.showingSpellID)
end

local function PLAYER_TARGET_CHANGED()
    local frame = BigAuras:getOrCreate("target")
    if frame then
        frame:UNIT_AURA("target")
    end
end

local function PLAYER_FOCUS_CHANGED()
    local frame = BigAuras:getOrCreate("focus")
    if frame then
        frame:UNIT_AURA("focus")
    end
end

local function PLAYER_ENTERING_WORLD(self)
    self.Icon:SetTexture(nil)
    self.auraTrackerStorage = {}
    self.showingSpellID = nil
    self.showingSpellPriority = nil
    self.showingCategoryPriority = nil
    self.showingSpellDuration = nil
    self.showingSpellExpirationTime = nil
end

local function UPDATE_PARTY_ANCHORS()
    if not BigAuras.db or BigAuras.db.profile.anchor ~= "Blizzard" then return end

    for i = 1, 4 do
        local unit = "party" .. i
        local frame = BigAuras.frames[unit]

        if frame and frame.db.enable and not frame.db.unlock then
            local parent = BigAuras:GetParent(unit)

            if parent and parent ~= frame:GetParent() then
                BigAuras:getOrCreate(unit)
                PLAYER_ENTERING_WORLD(frame)
                frame:UNIT_AURA(unit)
            end
        end
    end
end

local function SetCooldownTime(self, expiration, duration)
    self:Show()

    if expiration > 0 and duration > 0 then
        self.Cooldown:Show()
        self.Cooldown:SetFrameLevel(self:GetFrameLevel())
        self.Cooldown:SetCooldown(expiration - duration, duration)
    else
        self.Cooldown:SetCooldown(0, 0)
        self.Cooldown:Hide()
        self.Cooldown:SetFrameLevel(self:GetFrameLevel() - 1)
    end
end

local function SetCircuitCooldownTime(self, expiration, duration)
    self:Show()

    if expiration > 0 and duration > 0 then
        self.CircuitCooldown:Show()
        self.CircuitCooldown:SetFrameLevel(self:GetFrameLevel())
        self.CircuitCooldown:SetCooldown(expiration - duration, duration)
    else
        self.CircuitCooldown:SetCooldown(0, 0)
        self.CircuitCooldown:Hide()
        self.CircuitCooldown:SetFrameLevel(self:GetFrameLevel() - 1)
    end
end

local function UPDATE_BATTLEFIELD_STATUS(_, index)
    -- 5.4.8: status, mapName, teamSize, registeredMatch, ...
    local status, _, teamSize = GetBattlefieldStatus(index)
    teamSize = tonumber(teamSize) or 0
    local instanceType = select(2, IsInInstance())
    if ((instanceType == "arena" or GetNumArenaOpponents() > 0) and status == "active") then
        if teamSize > 0 then
            BigAuras:EnsureArenaFrames()
            if C_Timer and C_Timer.After then
                C_Timer.After(0, function() BigAuras:EnsureArenaFrames() end)
                C_Timer.After(0.5, function() BigAuras:EnsureArenaFrames() end)
                C_Timer.After(1.5, function() BigAuras:EnsureArenaFrames() end)
            end
        end
    end
end

function BigAuras:OnInitialize()
    self.db = LibStub:GetLibrary("AceDB-3.0"):New("BigAurasDB", self.defaults, true)
    self.db.RegisterCallback(self, "OnProfileChanged", "RefreshProfile")
    self.db.RegisterCallback(self, "OnProfileCopied", "RefreshProfile")
    self.db.RegisterCallback(self, "OnProfileReset", "RefreshProfile")

	if self.db.profile["minimap"] == nil then
		self.db.profile = CopyTable(self.defaults.profile)
	end

    for _, unit in pairs(self:GetUnits()) do
        local frame = self:getOrCreate(unit)

        if frame then
            frame.PLAYER_ENTERING_WORLD = PLAYER_ENTERING_WORLD
            if unit == "target" then
                frame:RegisterEvent("PLAYER_TARGET_CHANGED")
                frame.PLAYER_TARGET_CHANGED = PLAYER_TARGET_CHANGED
            elseif unit == "focus" then
                frame:RegisterEvent("PLAYER_FOCUS_CHANGED")
                frame.PLAYER_FOCUS_CHANGED = PLAYER_FOCUS_CHANGED
            end
        end
    end

    if CompactPartyFrame and CompactPartyFrame.RefreshMembers then
        hooksecurefunc(CompactPartyFrame, "RefreshMembers", UPDATE_PARTY_ANCHORS)
    end
end

function BigAuras:RefreshProfile()
    for _, unit in pairs(self:GetUnits()) do
        local frame = self.frames[unit]

        if frame then
            frame.db = self.db.profile[unit]
        end

        self:getOrCreate(unit)
    end
end

function BigAuras:GetArenaAttachment(unit)
    if not unit or not self:isArenaUnit(unit) then return end

    local sArenaFrame = self:GetSArenaFrame(unit)
    local gladdyParent = _G['GladdyAura_' .. unit]

    -- Prefer sArena when it exists; only use Gladdy when sArena is absent or hidden.
    if sArenaFrame and sArenaFrame.ClassIcon then
        local sArenaVisible = sArenaFrame:IsShown()
        local gladdyVisible = gladdyParent and gladdyParent:IsShown()
        if sArenaVisible or not gladdyVisible then
            return sArenaFrame, sArenaFrame.ClassIcon
        end
    end
    if gladdyParent then
        return gladdyParent, nil, gladdyParent.frame
    end
    if sArenaFrame and sArenaFrame.ClassIcon then
        return sArenaFrame, sArenaFrame.ClassIcon
    end
end

function BigAuras:IsUsingArenaFrameProvider(unit)
    if not self:isArenaUnit(unit) then return false end
    if self:GetSArenaFrame(unit) then return true end
    if _G['GladdyAura_' .. unit] then return true end
    return IsAddOnLoaded("Gladdy") and true or false
end

local function GetClassicUIBorderTexture(unit)
    if not IsAddOnLoaded("ClassicUI") then return nil end
    local unitFrame
    if unit == "player" then
        unitFrame = _G.PlayerFrame
    elseif unit == "target" then
        unitFrame = _G.TargetFrame
    elseif unit == "focus" then
        unitFrame = _G.FocusFrame
    end
    return unitFrame and unitFrame.borderTexture
end

-- ClassicUI skins the frame border texture (the dragon ring around the
-- portrait) on TargetFrameContainer/PlayerFrameContainer. Move it onto a host
-- frame above the aura so the ring still frames the icon instead of being
-- covered by it.
local function RaiseClassicUIBorderAbove(unit, auraFrame, container)
    local texture = GetClassicUIBorderTexture(unit)
    if not texture or not container then return nil end

    local host = container.BigAurasBorderHost
    if not host then
        if InCombatLockdown() then return nil end
        host = CreateFrame("Frame", nil, container)
        host:SetAllPoints(container)
        container.BigAurasBorderHost = host
    end

    if texture.SetParent and texture:GetParent() ~= host then
        if InCombatLockdown() then return nil end
        texture:SetParent(host)
    end
    host:SetFrameStrata(auraFrame:GetFrameStrata())
    host:SetFrameLevel(auraFrame:GetFrameLevel() + 1)
    return host
end

-- Keep the unit frame's level number above the aura overlay (ClassicUI and
-- the DF unit frames place LevelText on TargetFrameContentMain /
-- PlayerFrameContentMain, which otherwise shares the aura frame's level).
local function RaiseUnitLevelTextAbove(unit, auraFrame, borderHost)
    local levelText
    if unit == "player" then
        levelText = _G.PlayerLevelText
    elseif unit == "target" then
        levelText = _G.TargetFrame and _G.TargetFrame.levelText
    elseif unit == "focus" then
        levelText = _G.FocusFrame and _G.FocusFrame.levelText
    end

    local parent = levelText and levelText.GetParent and levelText:GetParent()
    if parent and parent.SetFrameLevel then
        local wanted = auraFrame:GetFrameLevel() + 1
        if borderHost and borderHost:GetFrameLevel() >= wanted then
            wanted = borderHost:GetFrameLevel() + 1
        end
        if parent:GetFrameLevel() < wanted then
            parent:SetFrameLevel(wanted)
        end
    end
end

function BigAuras:getOrCreate(unit, test)
    if not self.db.profile[unit].enable then
        return
    end

    local parent, portrait
    local parentForExecPosition
    local compact

    local arenaParent, arenaPortrait, arenaExec = self:GetArenaAttachment(unit)
    if arenaParent then
        parent, portrait, parentForExecPosition = arenaParent, arenaPortrait, arenaExec
    elseif self:isArenaUnit(unit) and self:IsUsingArenaFrameProvider(unit) then
        -- Arena addon is loaded but its frames are not built yet; retry later.
        return nil
    else
        parent, portrait, parentForExecPosition = self:GetParent(unit)
        compact = parentForExecPosition ~= nil and not self.db.profile[unit].unlock
        test = test or (self.frames[unit] and self.frames[unit].testMode)

        if self.db.profile[unit].unlock
            or (test and compact and self:isArenaUnit(unit) and parent and not parent:IsVisible()) then
            parent = UIParent
        end
    end

    if parent == nil then
        return
    end

    local frame = self.frames[unit] or CreateFrame("Frame", "BigAura_"..unit, parent, "BigAurasIconTemplate")

    if not self.frames[unit] then
        self.frames[unit] = frame
        frame.auraTrackerStorage = {}
        frame.showingSpellID = nil
        frame.showingSpellPriority = nil
        frame.showingCategoryPriority = nil
        frame.showingSpellDuration = nil
        frame.showingSpellExpirationTime = nil

        frame.db = self.db.profile[unit]
        frame.unit = unit
        frame.testMode = false

        frame:RegisterEvent("UNIT_AURA")
        frame.UNIT_AURA = DETECT_UNIT_AURA
        frame:SetScript("OnEvent", function(_self, _event, ...)
            _self[_event](_self, ...)
        end)

        frame:SetParent(parent)

        frame.UnitText:SetPoint("BOTTOM", frame, "TOP")
        frame.UnitText:SetText(unit)
        frame.UnitText:Hide()

        frame.CircuitCooldown:SetFrameLevel(frame:GetFrameLevel())
        frame.CircuitCooldown:SetAllPoints()
        frame.CircuitCooldown:SetReverse(true)

        frame.Cooldown:SetFrameLevel(frame:GetFrameLevel())
        frame.Cooldown:SetAllPoints()
        frame.Cooldown:SetReverse(true)
    else
        frame = self.frames[unit]
    end

    if parent and frame:GetParent() ~= parent then
        frame:SetParent(parent)
    end

    frame.compact = compact

    if frame.db.unlock or parent == UIParent then
        frame:ClearAllPoints()
        frame:SetParent(parent)
        frame:SetScale(1)
        frame:SetPoint("CENTER", frame.db.offsetX, frame.db.offsetY)
        frame:SetSize(frame.db.size, frame.db.size)
        frame:SetAlpha(frame.db.alpha)

        frame.CircuitCooldown:ClearAllPoints()
        frame.CircuitCooldown:SetAllPoints()
        frame.Cooldown:ClearAllPoints()
        frame.Cooldown:SetAllPoints()
        frame:SetFrameLevel(100)
    else
        frame:SetAlpha(frame.db.alpha)
        if self.db.profile.anchor == "BlizzardRaid" and unit:match("^party%d$") then
            frame:SetFrameLevel(parent:GetFrameLevel() + 10)
            frame:SetScale(parent:GetScale())
            frame:SetSize(frame.db.size, frame.db.size)
            frame:ClearAllPoints()
            frame:SetPoint("BOTTOMLEFT", parent, "BOTTOMLEFT",
                frame.db.offsetX or 0, frame.db.offsetY or 0)

            frame.Cooldown:ClearAllPoints()
            frame.Cooldown:SetAllPoints()
            frame.CircuitCooldown:ClearAllPoints()
            frame.CircuitCooldown:SetAllPoints()
        elseif portrait and (self.db.profile.anchor == "Blizzard" or self.db.profile.anchor == "BlizzardRaid"
                or (self:isArenaUnit(unit) and self:support_s_Arena())) then
            local sArenaFrame = self:GetSArenaFrame(unit)
            if sArenaFrame then
                -- ClassIcon is a child of the sArena frame; keep the aura icon
                -- above it and inherit the frame's scale.
                frame:SetParent(sArenaFrame)
                frame:SetFrameStrata(portrait:GetFrameStrata())
                frame:SetFrameLevel(portrait:GetFrameLevel() + 5)
                frame:SetScale(1)
                frame:SetAllPoints(portrait)
            else
                portrait:SetDrawLayer("BACKGROUND")

                -- Keep the aura frame above the unit frame's portrait textures.
                -- At parent level + 0 the cooldown child remains visible, but the
                -- icon texture is rendered underneath the portrait on 5.4.8.
                frame:SetFrameLevel(parent:GetFrameLevel() + 1)
                frame:SetScale(parent:GetScale())

                -- The DF UI portrait ring is a little wider than the native
                -- Portrait texture; nudge the aura slightly outward so its
                -- edge does not leave a visible border inside that ring.
                local isDFPortrait = unit == "player" or unit == "pet"
                    or unit == "target" or unit == "focus"
                if isDFPortrait and not IsAddOnLoaded("ClassicUI") then
                    local width = portrait:GetWidth() or 0
                    local height = portrait:GetHeight() or 0
                    local pad = math.max(1, math.min(width, height) * 0.03)
                    frame:ClearAllPoints()
                    frame:SetPoint("TOPLEFT", portrait, "TOPLEFT", -pad, pad)
                    frame:SetPoint("BOTTOMRIGHT", portrait, "BOTTOMRIGHT", pad, -pad)
                else
                    frame:SetAllPoints(portrait)
                end

                local borderHost = RaiseClassicUIBorderAbove(unit, frame, parent)
                RaiseUnitLevelTextAbove(unit, frame, borderHost)
            end

            if sArenaFrame then
                frame.CircuitCooldown:ClearAllPoints()
                frame.CircuitCooldown:SetPoint("TOPLEFT", portrait, 0, 0)
                frame.CircuitCooldown:SetPoint("BOTTOMRIGHT", portrait, 0, 0)

                frame.Cooldown:ClearAllPoints()
                frame.Cooldown:SetPoint("TOPLEFT", portrait, 0, 0)
                frame.Cooldown:SetPoint("BOTTOMRIGHT", portrait, 0, 0)
            elseif (self:support_s_Arena() and self:isArenaUnit(frame.unit)) then
                frame.CircuitCooldown:ClearAllPoints()
                frame.CircuitCooldown:SetPoint("TOPLEFT", portrait, 0, 0)
                frame.CircuitCooldown:SetPoint("BOTTOMRIGHT", portrait, 0, 0)

                frame.Cooldown:ClearAllPoints()
                frame.Cooldown:SetPoint("TOPLEFT", portrait, 0, 0)
                frame.Cooldown:SetPoint("BOTTOMRIGHT", portrait, 0, 0)
            else
                frame.CircuitCooldown:ClearAllPoints()
                frame.CircuitCooldown:SetAllPoints()
                frame.Cooldown:ClearAllPoints()
                frame.Cooldown:SetAllPoints()
            end
        else
            if parentForExecPosition then
                frame:ClearAllPoints()
                frame:SetFrameLevel(parentForExecPosition:GetFrameLevel() + 10)
                frame:SetScale(parentForExecPosition:GetScale())
                frame:SetAllPoints(parentForExecPosition)

                frame.Cooldown:ClearAllPoints()
                frame.Cooldown:SetAllPoints(parentForExecPosition)
                frame.CircuitCooldown:ClearAllPoints()
                frame.CircuitCooldown:SetAllPoints(parentForExecPosition)
            else
                frame:ClearAllPoints()
                frame:SetFrameLevel(parent:GetFrameLevel() + 10)
                frame:SetScale(parent:GetScale())
                frame:SetAllPoints(parent)

                frame.Cooldown:ClearAllPoints()
                frame.Cooldown:SetAllPoints(parent)
                frame.CircuitCooldown:ClearAllPoints()
                frame.CircuitCooldown:SetAllPoints(parent)
            end
        end
    end

    frame.Cooldown:Show()
    frame.CircuitCooldown:Hide()
    frame.SetTime = SetCooldownTime

    if
        (
            self.db.profile.anchor == "Blizzard" and
            not frame.db.unlock
        ) or
        (frame.db.unlock and not frame.db.showSwipe)
    then
        if (self:isArenaUnit(frame.unit) and not self:support_s_Arena()) or frame.compact then
            --dump
        else
            frame.Cooldown:Hide()
            frame.CircuitCooldown:Show()
            frame.CircuitCooldown:SetDrawSwipe(frame.db.showSwipe)
            frame.SetTime = SetCircuitCooldownTime
        end
    end

    if not frame.testMode then
        frame.Cooldown:Hide()
        frame.CircuitCooldown:Hide()
        frame:Hide()
    end

    return frame
end

function BigAuras:SetupDrag(frame, frameToClick, frameToMove)
    if not frameToMove then
        frameToMove = frameToClick
    end

    if not frame or (frame and not frame.testMode) then
        return
    end

    frameToClick:HookScript("OnMouseDown", function()
        if IsShiftKeyDown() and IsControlKeyDown() and not frameToMove.isMoving then
            if InCombatLockdown() then
                print(addonName .. ": Must leave combat to do that.")
                return
            end
            frameToMove:StartMoving()
            frameToMove:SetUserPlaced(false)
            frameToMove.isMoving = true
        end
    end)

    frameToClick:HookScript("OnMouseUp", function()
        if InCombatLockdown() then return end

        if frameToMove.isMoving then
            frameToMove:StopMovingOrSizing()
            frameToMove.isMoving = false

            local settings = frame.db

            local parentX, parentY = frameToMove:GetParent():GetCenter()
            local frameX, frameY = frameToMove:GetCenter()
            local scale = frameToMove:GetScale()

            frameX = ((frameX * scale) - parentX) / scale
            frameY = ((frameY * scale) - parentY) / scale

            -- round to 1 decimal place
            frameX = floor(frameX * 10 + 0.5 ) / 10
            frameY = floor(frameY * 10 + 0.5 ) / 10

            settings.offsetX, settings.offsetY = frameX, frameY
        end
    end)
end

-- Current 50400 unit frames expose their portraits as nested parentKeys
-- (PlayerFrame.PlayerFrameContainer.PlayerPortrait,
-- TargetFrame.TargetFrameContainer.Portrait, ...) instead of the old
-- global PlayerPortrait / TargetFramePortrait / FocusFramePortrait textures.
-- Resolve both layouts so DF UI and ClassicUI skins keep working.
local function ResolveBlizzardUnitAnchor(unit)
    local frame, container, portrait

    if unit == "player" then
        frame = _G.PlayerFrame
        container = frame and frame.PlayerFrameContainer
        portrait = (container and container.PlayerPortrait) or _G.PlayerPortrait
    elseif unit == "pet" then
        frame = _G.PetFrame
        container = frame and (frame.PetFrameContainer or frame)
        portrait = (frame and frame.Portrait) or (container and container.Portrait) or _G.PetPortrait
    elseif unit == "target" or unit == "focus" then
        frame = _G[unit == "target" and "TargetFrame" or "FocusFrame"]
        container = frame and (frame.TargetFrameContainer or frame.TextureFrame)
        portrait = (container and container.Portrait)
            or _G[unit == "target" and "TargetFramePortrait" or "FocusFramePortrait"]
    end

    if portrait then
        local parent = portrait:GetParent() or container or frame
        if parent then
            return parent, portrait
        end
    end

    return nil, nil
end

function BigAuras:GetParent(unit)
    local anchor = self.db.profile.anchor

    -- sArena Reloaded replaces the Blizzard arena frames and keeps the latter
    -- parented inside a hidden frame, so portrait anchoring puts the aura icon
    -- in a hidden hierarchy. Anchor arena units to the sArena class icon instead.
    local arenaFrame = self:GetSArenaFrame(unit)
    if arenaFrame then
        return arenaFrame, arenaFrame.ClassIcon
    end

    -- Dragonflight base UI: arena frames and raid-style party frames are the
    -- compact unit frames (CompactArenaFrame / CompactPartyFrame). Attach the
    -- aura to the member frame's debuff / center-icon slot, like Sirus did.
    if anchor == "Blizzard" and EditModeManagerFrame then
        local useCompact
        if self:isArenaUnit(unit) then
            useCompact = not (IsAddOnLoaded("sArena") or IsAddOnLoaded("sArena_SirusReborn") or IsAddOnLoaded("Gladdy"))
        elseif unit:match("^party%d$") then
            local useRaidStyle = EditModeManagerFrame.UseRaidStylePartyFrames
            useCompact = type(useRaidStyle) == "function" and EditModeManagerFrame:UseRaidStylePartyFrames()
        end

        if useCompact then
            local member, slot = self:GetCompactFrame(unit)
            if member then
                return member, nil, slot
            end
        end
    end

    -- Attach party units to the compact party/raid frame instead of the old
    -- PartyMemberFrame portraits. The frame is anchored to BOTTOMLEFT below.
    if anchor == "BlizzardRaid" then
        local index = tonumber(unit:match("^party(%d)$"))
        if index then
            return _G["CompactPartyFrameMember" .. index] or _G["CompactRaidFrame" .. index]
        end

        -- Other units keep the normal Blizzard portrait anchoring.
        anchor = "Blizzard"
    end

    if anchor == "Blizzard" then
        local blizzardParent, blizzardPortrait = ResolveBlizzardUnitAnchor(unit)
        if blizzardParent or blizzardPortrait then
            return blizzardParent, blizzardPortrait
        end
    end

    if not self.anchors2frames[unit] or not self.anchors2frames[unit][anchor] then
        return
    end

    local parent, portrait = self.anchors2frames[unit][anchor]
    local GetAnchor = {
        ShadowedUnitFrames = function(anchor)
            local frame = _G[anchor]
            if not frame then return end

            if frame.portrait and frame.portrait:IsShown() then
                return frame.portrait
            else
                return frame
            end
        end,
        XPerl = function(anchor)
            local frame = _G[anchor]
            if not frame then return end

            if frame:IsShown() then
                return frame
            else
                return frame:GetParent()
            end
        end,
        ElvUI = function(anchor)
            local frame = _G[anchor]
            if not frame then return end

            return frame
        end
    }

    if not self.portraitSupport[anchor] and parent then
        local getAnchor = GetAnchor[anchor]
        if getAnchor then
            return getAnchor(parent)
        else
            return _G[parent]
        end
    else
        portrait = _G[parent]

        if portrait then
            parent = portrait:GetParent()
        else
            return nil, nil
        end
    end

    return parent, portrait
end

function BigAuras:GetCompactFrame(unit)
    local id = tonumber(unit:match("^arena(%d)$"))

    if id and CompactArenaFrame then
        local member = CompactArenaFrame.memberUnitFrames and CompactArenaFrame.memberUnitFrames[id]
        if member then
            return member, member.DebuffFrame
        end
    elseif unit:match("^party%d$") and CompactPartyFrame and CompactPartyFrame.memberUnitFrames then
        for _, member in ipairs(CompactPartyFrame.memberUnitFrames) do
            if member.unit == unit then
                return member, member.centerStatusIcon
            end
        end
    end
end

-- Returns the sArena Reloaded arena frame for "arena1".."arena5", or nil.
function BigAuras:GetSArenaFrame(unit)
    if not unit or not self:isArenaUnit(unit) then return end

    local arena = _G.sArena
    if not (arena and arena.arena1) then return end

    local frame = arena[unit]
    if frame and frame.ClassIcon then
        return frame
    end
end

function BigAuras:EnsureArenaFrames()
    if not self.db then return end
    for _, unit in pairs(self:GetUnits()) do
        local frame = self:getOrCreate(unit)
        if frame then
            frame.PLAYER_ENTERING_WORLD = PLAYER_ENTERING_WORLD
            if unit == "target" then
                frame:RegisterEvent("PLAYER_TARGET_CHANGED")
                frame.PLAYER_TARGET_CHANGED = PLAYER_TARGET_CHANGED
            elseif unit == "focus" then
                frame:RegisterEvent("PLAYER_FOCUS_CHANGED")
                frame.PLAYER_FOCUS_CHANGED = PLAYER_FOCUS_CHANGED
            end
        end
    end
end

function BigAuras:support_s_Arena()
    if self:GetSArenaFrame("arena1") then
        return true
    end

    if IsAddOnLoaded("sArena") and sArenaIconStyle then
        return sArenaIconStyle()
    end

    return nil
end

function BigAuras:GetSpellDataBySpellID(unit, targetSpellID)
    if not ( unit and targetSpellID ) then
        return;
    end

    local profile = self.db.profile[unit]

    local _spellData
    if profile.spells[targetSpellID] then
        local  _spell = profile.spells[targetSpellID]

        if _spell.parent then
            _spell = profile.spells[_spell.parent]

            if not _spell then
                return nil
            end
        end

        _spellData = {
            spellPriority = _spell.priority,
            categoryPriority = profile.categories[_spell.category].priority,
        }

        return _spellData
    end

    return nil
end

function BigAuras:isArenaUnit(unit)
    return unit:find("arena")
end

-- BigAuras categories -> sArena aura-highlight categories. BigAuras only reports
-- which category it is showing; sArena keeps owning the enable toggle, category
-- toggles, colors, glow style and the onlyOnHealer filter.
local sArenaHighlightCategory = {
    totalImmunity = "defensive",
    immunity      = "defensive",
    defensive     = "defensive",
    crowdControl  = "cc",
    roots         = "cc",
    offensive     = "important",
    other         = "important",
}

function BigAuras:GetArenaHighlightCategory(unit, spellID)
    if not (unit and spellID) then return nil end

    local profile = self.db and self.db.profile[unit]
    local spells = profile and profile.spells
    local spell = spells and spells[spellID]
    if spell and spell.parent and spells[spell.parent] then
        spell = spells[spell.parent]
    end

    local category = spell and spell.category
    if not category then return nil end

    -- One toggle per BigAuras category lets arena units opt out of the sArena
    -- highlight without disabling the aura itself.
    local categorySettings = profile and profile.categories and profile.categories[category]
    if categorySettings and categorySettings.sArenaHighlight == false then
        return nil
    end

    return sArenaHighlightCategory[category]
end

-- Re-evaluates the highlight for a unit; used by the per-category toggles.
function BigAuras:RefreshArenaHighlight(unit)
    if not (unit and self:isArenaUnit(unit)) then return end

    local frame = self.frames[unit]
    self:UpdateArenaHighlight(unit, frame and frame.showingSpellID, true)
end

-- Hands the category of the aura BigAuras is currently showing to sArena.
-- sArena merges it with its own aura and applies its configured highlight.
function BigAuras:UpdateArenaHighlight(unit, spellID, force)
    if not (unit and self:isArenaUnit(unit)) then return end

    local arena = _G.sArena
    if not (arena and arena.SetExternalAuraHighlight) then return end

    local category = self:GetArenaHighlightCategory(unit, spellID)
    self.arenaHighlightCategory = self.arenaHighlightCategory or {}
    if not force and self.arenaHighlightCategory[unit] == category then return end

    self.arenaHighlightCategory[unit] = category
    arena:SetExternalAuraHighlight(unit, category)
end

function BigAuras:IsGladdyLoaded()
    if IsAddOnLoaded("Gladdy") then
        return true
    end

    return nil
end

local function HIDE_UNUSED()
    for index, _frame in pairs(BigAuras.frames) do
        if not UnitExists(_frame.unit) then
            _frame:Hide()
            _frame.Icon:SetTexture(nil)
            _frame.auraTrackerStorage = {}
            _frame.showingSpellID = nil
            _frame.showingSpellPriority = nil
            _frame.showingCategoryPriority = nil
            _frame.showingSpellDuration = nil
            _frame.showingSpellExpirationTime = nil
            BigAuras:UpdateArenaHighlight(_frame.unit, nil)
        end
    end
end

BigAuras.events = CreateFrame("Frame")
local function PLAYER_ENTERING_WORLD_ARENA()
    HIDE_UNUSED()
    if C_Timer and C_Timer.After then
        C_Timer.After(0.5, function()
            if not BigAuras.db then return end
            local inArena = select(2, IsInInstance()) == "arena"
            if not inArena and C_PvP and type(C_PvP.IsMatchConsideredArena) == "function" then
                local ok, considered = pcall(C_PvP.IsMatchConsideredArena)
                inArena = ok and considered
            end
            if inArena then
                BigAuras:EnsureArenaFrames()
            end
        end)
    end
end

local function ARENA_EVENT()
    if not BigAuras.db then return end
    if C_Timer and C_Timer.After then
        C_Timer.After(0.1, function() BigAuras:EnsureArenaFrames() end)
        C_Timer.After(0.7, function() BigAuras:EnsureArenaFrames() end)
    else
        BigAuras:EnsureArenaFrames()
    end
end

BigAuras.events:RegisterEvent("UPDATE_BATTLEFIELD_STATUS")
BigAuras.events:RegisterEvent("PLAYER_ENTERING_WORLD")
BigAuras.events:RegisterEvent("PARTY_MEMBERS_CHANGED")
BigAuras.events:RegisterEvent("GROUP_JOINED")
BigAuras.events:RegisterEvent("ARENA_PREP_OPPONENT_SPECIALIZATIONS")
BigAuras.events:RegisterEvent("PVP_MATCH_STATE_CHANGED")
BigAuras.events.UPDATE_BATTLEFIELD_STATUS = UPDATE_BATTLEFIELD_STATUS
BigAuras.events.PLAYER_ENTERING_WORLD = PLAYER_ENTERING_WORLD_ARENA
BigAuras.events.PARTY_MEMBERS_CHANGED = HIDE_UNUSED
BigAuras.events.GROUP_JOINED = HIDE_UNUSED
BigAuras.events.ARENA_PREP_OPPONENT_SPECIALIZATIONS = ARENA_EVENT
BigAuras.events.PVP_MATCH_STATE_CHANGED = ARENA_EVENT
BigAuras.events:SetScript("OnEvent", function(_self, _event, ...)
    _self[_event](_self, ...)
end)



