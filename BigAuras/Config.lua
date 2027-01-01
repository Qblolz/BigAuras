local Config = BigAuras:NewModule("Config")

local CONFIG_SCALE = 1
local TEX = "Interface\\AddOns\\BigAuras\\Media\\UI\\"
local FONT = STANDARD_TEXT_FONT or "Fonts\\FRIZQT__.TTF"

local C = {
    text = { 0.94, 0.93, 0.90, 1 },
    muted = { 0.58, 0.62, 0.65, 1 },
    gold = { 0.74, 0.64, 0.44, 1 },
    goldBright = { 0.95, 0.92, 0.84, 1 },
    teal = { 0.36, 0.83, 0.80, 1 },
    dark = { 0.06, 0.08, 0.10, 1 },
    disabled = { 0.46, 0.48, 0.50, 1 },
}

local IS_RU = (GetLocale and GetLocale() or "") == "ruRU"

local L = setmetatable({}, { __index = function(_, key) return key end })
if IS_RU then
    L = setmetatable({
        -- Navigation / pages
        ["General"] = "Общее",
        ["Units"] = "Юниты",
        ["Custom Spells"] = "Свои заклинания",
        ["Profiles"] = "Профили",
        ["Settings"] = "Настройки",
        ["Categories"] = "Категории",
        -- Units
        ["Solo"] = "Соло",
        ["Groups"] = "Группы",
        ["Party"] = "Группа",
        ["Arena"] = "Арена",
        ["party1-4 + pets"] = "party1-4 + питомцы",
        ["arena1-5 + pets"] = "arena1-5 + питомцы",
        ["player"] = "Игрок",
        ["pet"] = "Питомец",
        ["target"] = "Цель",
        ["focus"] = "Фокус",
        ["party"] = "Группа",
        ["arena"] = "Арена",
        ["party pet"] = "питомец группы ",
        ["arena pet"] = "питомец арены ",
        -- General
        ["Anchor"] = "Привязка",
        ["Screen anchor the auras are positioned from."] = "Экранная привязка, от которой позиционируются ауры.",
        ["Blizzard Raid (Party)"] = "Blizzard Raid (Группа)",
        ["Need reload UI - type /reload in chat and press enter!"] = "Нужна перезагрузка интерфейса — введите /reload в чат и нажмите Enter!",
        -- Units / Settings
        ["Test"] = "Тест",
        ["Copy data from"] = "Копировать данные с",
        ["None"] = "Нет",
        ["Behavior"] = "Поведение",
        ["Enable unit"] = "Включить юнита",
        ["Unlock frame"] = "Разблокировать",
        ["Enable swipe"] = "Включить свайп",
        ["Appearance"] = "Внешний вид",
        ["Alpha"] = "Прозрачность",
        ["Size"] = "Размер",
        -- Categories
        ["%d categories - %d spells"] = "Категорий: %d — заклинаний: %d",
        ["Priority 0 disables a category"] = "Приоритет 0 отключает категорию",
        ["%d spells"] = "%d закл.",
        ["Priority"] = "Приоритет",
        ["Highlight sArena"] = "Подсветка sArena",
        ["Total immunity"] = "Полный иммунитет",
        ["Immunity"] = "Иммунитет",
        ["Crowd control"] = "Контроль",
        ["Defensive"] = "Защита",
        ["Offensive"] = "Атака",
        ["Roots"] = "Обездвиживание",
        ["Other"] = "Прочее",
        -- Custom Spells
        ["Add custom spell"] = "Добавить своё заклинание",
        ["Spell ID"] = "ID заклинания",
        ["Parent spellID (optional)"] = "ID родительского (необяз.)",
        ["Category"] = "Категория",
        ["Select category"] = "Выберите категорию",
        ["Add spell"] = "Добавить",
        -- Profiles
        ["Current profile"] = "Текущий профиль",
        ["Select the active profile for BigAuras."] = "Выберите активный профиль BigAuras.",
        ["Create profile from current"] = "Создать профиль из текущего",
        ["Copies the current profile into a new named profile."] = "Копирует текущий профиль в новый с указанным именем.",
        ["Create"] = "Создать",
        ["Enter a profile name first."] = "Сначала введите имя профиля.",
        ["Profile already exists."] = "Профиль уже существует.",
        ["Created profile: "] = "Создан профиль: ",
        ["Copy from profile"] = "Копировать из профиля",
        ["Copies another profile into the current profile."] = "Копирует выбранный профиль в текущий.",
        ["Select profile"] = "Выберите профиль",
        ["Copy"] = "Копировать",
        ["Select a profile to copy."] = "Выберите профиль для копирования.",
        ["Could not copy profile: "] = "Не удалось скопировать профиль: ",
        ["Copied profile into current: "] = "Профиль скопирован в текущий: ",
        ["Reset / delete profile"] = "Сброс / удаление профиля",
        ["Reset profile"] = "Сбросить профиль",
        ["Must leave combat to reset the profile."] = "Нужно выйти из боя, чтобы сбросить профиль.",
        ["Profile reset."] = "Профиль сброшен.",
        ["Profile to delete"] = "Профиль для удаления",
        ["Delete"] = "Удалить",
        ["Select a profile to delete."] = "Выберите профиль для удаления.",
        ["Could not delete profile: "] = "Не удалось удалить профиль: ",
        ["Deleted profile."] = "Профиль удалён.",
        -- Messages
        ["Must leave combat to change unit settings."] = "Нужно выйти из боя, чтобы менять настройки юнита.",
        ["You forgot fill some required field (SpellID / Category)"] = "Заполните обязательные поля (ID заклинания / Категория)",
        ["Must leave combat and arena to do that."] = "Нужно выйти из боя и арены.",
        ["Invalid spell ID"] = "Неверный ID заклинания",
        ["Invalid parent spell ID"] = "Неверный ID родительского заклинания",
        ["Current spell already exist in current category"] = "Это заклинание уже есть в выбранной категории",
        ["Spell was added"] = "Заклинание добавлено",
        ["Spell "] = "Заклинание ",
        -- Footer / about / author
        ["Ctrl+Shift+Click to move various elements"] = "Ctrl+Shift+клик — переместить элементы",
        ["Close"] = "Закрыть",
        ["About"] = "О дополнении",
        ["BigAuras - ability tracker for Sirus Reborn client."] = "BigAuras — отслеживание способностей для клиента Sirus Reborn.",
        ["Author"] = "Автор",
        ["Version"] = "Версия",
        ["Discord"] = "Discord",
        ["author: Qb"] = "автор: Qb",
        ["discord: qblolz"] = "discord: qblolz",
        ["credit"] = "BigAuras  •  автор: Qb  •  |cff4cc2e0discord: qblolz|r",
    }, { __index = function(_, key) return key end })
end

local function GetAddonVersion()
    local ok, version = pcall(function()
        return GetAddOnMetadata("BigAuras", "Version")
    end)
    if ok and version and version ~= "" then
        return version
    end
    return "1.0.20"
end

local SLICE = {
    window = { w = 512, h = 512, cx = 64, cy = 64, dx = 24, dy = 24 },
    border = { w = 256, h = 256, cx = 48, cy = 48, dx = 24, dy = 24 },
    button = { w = 256, h = 64, cx = 24, cy = 16, dx = 11, dy = 11 },
    card = { w = 128, h = 128, cx = 18, cy = 18, dx = 10, dy = 10 },
    dropdown = { w = 128, h = 64, cx = 22, cy = 22, dx = 9, dy = 9 },
    tab = { w = 128, h = 64, cx = 18, cy = 18, dx = 8, dy = 8 },
    slider = { w = 64, h = 32, cx = 12, cy = 8, dx = 6, dy = 4 },
}

local UI
local hiddenParent
local activeDropdownClose
local addSpellData = {
    spellID = "",
    category = "",
    parent = "",
}
local SpellIcons = {}

local UNIT_GROUPS = {
    { header = L["Solo"], units = {
        { key = "player", members = { "player" } },
        { key = "pet", members = { "pet" } },
        { key = "target", members = { "target" } },
        { key = "focus", members = { "focus" } },
    } },
    { header = L["Party"], units = {
        { key = "party", members = { "party1", "party2", "party3", "party4", "partypet1", "partypet2", "partypet3", "partypet4" } },
    } },
    { header = L["Arena"], units = {
        { key = "arena", members = { "arena1", "arena2", "arena3", "arena4", "arena5", "arenapet1", "arenapet2", "arenapet3", "arenapet4", "arenapet5" } },
    } },
}

local UI_UNIT_KEYS = { "player", "pet", "target", "focus", "party", "arena" }
local SOLO_UNIT_KEYS = { "player", "pet", "target", "focus" }
local GROUP_SELECTION = {
    { key = "party", label = L["Party"], hint = L["party1-4 + pets"] },
    { key = "arena", label = L["Arena"], hint = L["arena1-5 + pets"] },
}
local GROUP_MEMBERS = {}
local GROUP_CANONICAL = { party = "party1", arena = "arena1" }
for _, group in ipairs(UNIT_GROUPS) do
    for _, entry in ipairs(group.units) do
        GROUP_MEMBERS[entry.key] = entry.members
    end
end

local function GetGroupMembers(key)
    if not key then
        return {}
    end
    return GROUP_MEMBERS[key] or { key }
end

local function GetCanonicalUnit(key)
    if not key then
        return "player"
    end
    return GROUP_CANONICAL[key] or key
end

local function DeepCopy(value)
    if type(value) ~= "table" then
        return value
    end
    local copy = {}
    for k, v in pairs(value) do
        copy[k] = DeepCopy(v)
    end
    return copy
end

local function SetColor(target, color)
    if target.SetTextColor then
        target:SetTextColor(color[1], color[2], color[3], color[4] or 1)
    elseif target.SetVertexColor then
        target:SetVertexColor(color[1], color[2], color[3], color[4] or 1)
    end
end

local function CreateFS(parent, size, color, text, flags)
    local fs = parent:CreateFontString(nil, "OVERLAY")
    fs:SetFont(FONT, size, flags or "OUTLINE")
    color = color or C.text
    fs:SetTextColor(color[1], color[2], color[3], color[4] or 1)
    if text then
        fs:SetText(text)
    end
    return fs
end

local function CreateSolid(parent, color, layer)
    local t = parent:CreateTexture(nil, layer or "BACKGROUND")
    t:SetTexture("Interface\\Buttons\\WHITE8X8")
    t:SetVertexColor(color[1], color[2], color[3], color[4] or 1)
    return t
end

local function SetSliceTexture(slices, texture)
    for _, tex in ipairs(slices) do
        tex:SetTexture(TEX .. texture)
    end
end

local function CreateSlice(parent, texture, info, layer, sublevel)
    local iw, ih = info.w, info.h
    local u = info.cx / iw
    local v = info.cy / ih
    local dx, dy = info.dx, info.dy
    local slices = {}
    local function mk(left, right, top, bottom)
        local tex = parent:CreateTexture(nil, layer or "BACKGROUND", nil, sublevel or 0)
        tex:SetTexture(TEX .. texture)
        tex:SetTexCoord(left, right, top, bottom)
        slices[#slices + 1] = tex
        return tex
    end
    local t
    t = mk(0, u, 0, v)
    t:SetPoint("TOPLEFT", parent, "TOPLEFT", 0, 0)
    t:SetSize(dx, dy)
    t = mk(1 - u, 1, 0, v)
    t:SetPoint("TOPRIGHT", parent, "TOPRIGHT", 0, 0)
    t:SetSize(dx, dy)
    t = mk(0, u, 1 - v, 1)
    t:SetPoint("BOTTOMLEFT", parent, "BOTTOMLEFT", 0, 0)
    t:SetSize(dx, dy)
    t = mk(1 - u, 1, 1 - v, 1)
    t:SetPoint("BOTTOMRIGHT", parent, "BOTTOMRIGHT", 0, 0)
    t:SetSize(dx, dy)
    t = mk(u, 1 - u, 0, v)
    t:SetPoint("TOPLEFT", parent, "TOPLEFT", dx, 0)
    t:SetPoint("TOPRIGHT", parent, "TOPRIGHT", -dx, 0)
    t:SetHeight(dy)
    t = mk(u, 1 - u, 1 - v, 1)
    t:SetPoint("BOTTOMLEFT", parent, "BOTTOMLEFT", dx, 0)
    t:SetPoint("BOTTOMRIGHT", parent, "BOTTOMRIGHT", -dx, 0)
    t:SetHeight(dy)
    t = mk(0, u, v, 1 - v)
    t:SetPoint("TOPLEFT", parent, "TOPLEFT", 0, -dy)
    t:SetPoint("BOTTOMLEFT", parent, "BOTTOMLEFT", 0, dy)
    t:SetWidth(dx)
    t = mk(1 - u, 1, v, 1 - v)
    t:SetPoint("TOPRIGHT", parent, "TOPRIGHT", 0, -dy)
    t:SetPoint("BOTTOMRIGHT", parent, "BOTTOMRIGHT", 0, dy)
    t:SetWidth(dx)
    t = mk(u, 1 - u, v, 1 - v)
    t:SetPoint("TOPLEFT", parent, "TOPLEFT", dx, -dy)
    t:SetPoint("BOTTOMRIGHT", parent, "BOTTOMRIGHT", -dx, dy)
    return slices
end

local function CreatePanel(parent, texture, sliceInfo, layer, sublevel)
    local frame = CreateFrame("Frame", nil, parent)
    frame.slices = CreateSlice(frame, texture or "card_bg", sliceInfo or SLICE.card, layer, sublevel)
    frame.SetTexture = function(self, name)
        SetSliceTexture(self.slices, name)
    end
    return frame
end

local function CloseAllDropdowns()
    if activeDropdownClose then
        local close = activeDropdownClose
        activeDropdownClose = nil
        close()
    end
end

local function CreateButton(parent, text, style, width, height, onClick, options)
    if style == "teal" then
        style = "red"
    end
    options = options or {}
    local button = CreateFrame("Button", nil, parent)
    button:SetSize(width, height)
    local names = {
        normal = "button_" .. style .. "_normal",
        hover = "button_" .. style .. "_hover",
        pressed = "button_" .. style .. "_pressed",
        disabled = "button_" .. style .. "_disabled",
    }
    local slices = CreateSlice(button, names.normal, SLICE.button, "BACKGROUND", 0)
    local color = options.color or C.text
    local label = CreateFS(button, options.fontSize or 14, color, text)
    label:SetPoint("CENTER", button, "CENTER", 0, 0)
    label:SetJustifyH("CENTER")

    local function Apply(state)
        SetSliceTexture(slices, names[state] or names.normal)
        if state == "disabled" then
            SetColor(label, C.disabled)
        else
            SetColor(label, color)
        end
    end

    local function OnEnter(self)
        if not self.disabled then
            Apply("hover")
        end
    end
    local function OnLeave(self)
        Apply(self.disabled and "disabled" or "normal")
    end

    button:SetScript("OnEnter", OnEnter)
    button:SetScript("OnLeave", OnLeave)
    button:SetScript("OnMouseDown", function(self)
        if not self.disabled then
            Apply("pressed")
        end
    end)
    button:SetScript("OnMouseUp", function(self, mouseButton)
        if not self.disabled then
            Apply("hover")
        end
    end)
    button:SetScript("OnClick", function(self)
        if not self.disabled and onClick then
            onClick(self)
        end
    end)
    button.SetEnabledState = function(self, enabled)
        self.disabled = not enabled
        Apply(self.disabled and "disabled" or "normal")
    end
    button.SetLabel = function(self, newText)
        label:SetText(newText or "")
    end
    button.label = label
    return button
end

local function CreateTabButton(parent, text, width, height, onClick)
    local button = CreateFrame("Button", nil, parent)
    button:SetSize(width, height)
    local slices = CreateSlice(button, "tab_inactive", SLICE.tab, "BACKGROUND", 0)
    local label = CreateFS(button, 14, C.text, text)
    label:SetPoint("CENTER", button, "CENTER", 0, 1)
    button.label = label
    button.SetActive = function(self, active)
        self.active = active
        if active then
            SetSliceTexture(slices, "tab_active")
            SetColor(label, C.text)
        else
            SetSliceTexture(slices, "tab_inactive")
            SetColor(label, C.muted)
        end
    end
    button:SetScript("OnEnter", function(self)
        if not self.active then
            SetSliceTexture(slices, "tab_hover")
            SetColor(label, C.text)
        end
    end)
    button:SetScript("OnLeave", function(self)
        if not self.active then
            SetSliceTexture(slices, "tab_inactive")
            SetColor(label, C.muted)
        end
    end)
    button:SetScript("OnClick", function()
        if onClick then
            onClick()
        end
    end)
    return button
end

local NAV_DARK_TEXT = { 0.94, 0.93, 0.90, 1 }

local function CreateNavButton(parent, text, width, height, onClick)
    local button = CreateFrame("Button", nil, parent)
    button:SetSize(width, height)
    button.bg = button:CreateTexture(nil, "BACKGROUND")
    button.bg:SetAllPoints(button)
    button.bg:SetTexture(TEX .. "nav_inactive")
    local label = CreateFS(button, 13, NAV_DARK_TEXT, text)
    label:SetPoint("LEFT", button, "LEFT", 15, 0)
    button.label = label
    button.SetActive = function(self, active)
        self.active = active
        button.bg:SetTexture(TEX .. (active and "nav_active" or "nav_inactive"))
        SetColor(label, active and C.text or NAV_DARK_TEXT)
    end
    button:SetScript("OnEnter", function(self)
        if not self.active then
            button.bg:SetTexture(TEX .. "nav_hover")
            SetColor(label, NAV_DARK_TEXT)
        end
    end)
    button:SetScript("OnLeave", function(self)
        if not self.active then
            button.bg:SetTexture(TEX .. "nav_inactive")
            SetColor(label, NAV_DARK_TEXT)
        end
    end)
    button:SetScript("OnClick", function()
        if onClick then
            onClick()
        end
    end)
    return button
end

local SWITCH_ANIM_TIME = 0.2

local function CreateSwitch(parent, labelText, width, getter, setter)
    local holder = CreateFrame("Frame", nil, parent)
    holder:SetSize(width, 28)
    local button = CreateFrame("Button", nil, holder)
    button:SetSize(52, 26)
    button:SetPoint("LEFT", holder, "LEFT", 0, 0)
    local trackOff = button:CreateTexture(nil, "ARTWORK")
    trackOff:SetAllPoints(button)
    trackOff:SetTexture(TEX .. "toggle_off")
    local trackOn = button:CreateTexture(nil, "ARTWORK", nil, 1)
    trackOn:SetAllPoints(button)
    trackOn:SetTexture(TEX .. "toggle_on")
    trackOn:SetAlpha(0)
    local knob = button:CreateTexture(nil, "OVERLAY", nil, 2)
    knob:SetSize(26, 26)
    knob:SetTexture(TEX .. "toggle_knob")
    local label = CreateFS(holder, 14, C.text, labelText)
    label:SetPoint("LEFT", button, "RIGHT", 14, 0)

    local current = getter() and 1 or 0
    local target = current
    local animFrom = current
    local elapsed = 0
    local animating = false

    local function ApplyVisual(frac)
        trackOn:SetAlpha(frac)
        local x = 13 + 26 * frac
        knob:ClearAllPoints()
        knob:SetPoint("CENTER", button, "LEFT", x, 0)
    end

    local function OnUpdate(_, dt)
        elapsed = elapsed + (dt or 0)
        local t = elapsed / SWITCH_ANIM_TIME
        if t >= 1 then
            t = 1
            animating = false
            current = target
            ApplyVisual(current)
            holder:SetScript("OnUpdate", nil)
            return
        end
        local eased = t * t * (3 - 2 * t)
        current = animFrom + (target - animFrom) * eased
        ApplyVisual(current)
    end

    local function Refresh(animate)
        local newTarget = getter() and 1 or 0
        if newTarget == target then
            if not animating then
                current = newTarget
                ApplyVisual(current)
            end
            return
        end
        target = newTarget
        if animate then
            animFrom = current
            elapsed = 0
            animating = true
            holder:SetScript("OnUpdate", OnUpdate)
        else
            animating = false
            current = target
            ApplyVisual(current)
            holder:SetScript("OnUpdate", nil)
        end
    end

    button:SetScript("OnClick", function()
        setter(not (getter() and true or false))
        Refresh(true)
    end)
    button:SetScript("OnEnter", function()
        trackOff:SetAlpha(1)
    end)
    button:SetScript("OnLeave", function()
        trackOff:SetAlpha(0.96)
    end)
    trackOff:SetAlpha(0.96)
    Refresh(false)
    holder.Refresh = Refresh
    return holder
end

local function CreateEditBox(parent, width, height, options)
    options = options or {}
    local holder = CreateFrame("Frame", nil, parent)
    holder:SetSize(width, height)
    CreateSlice(holder, "dropdown_bg", SLICE.dropdown, "BACKGROUND", 0)
    local edit = CreateFrame("EditBox", nil, holder)
    edit:SetFont(FONT, options.fontSize or 13, "OUTLINE")
    local color = options.color or C.text
    edit:SetTextColor(color[1], color[2], color[3], 1)
    edit:SetJustifyH(options.justify or "LEFT")
    edit:SetAutoFocus(false)
    edit:SetMaxLetters(options.maxLetters or 30)
    edit:SetHeight(height)
    local inset = options.inset or 8
    edit:SetPoint("LEFT", holder, "LEFT", inset, 0)
    edit:SetPoint("RIGHT", holder, "RIGHT", -inset, 0)
    if options.text then
        edit:SetText(options.text)
    end
    edit:SetScript("OnEscapePressed", function(self)
        self:ClearFocus()
    end)
    if options.onChange then
        edit:SetScript("OnTextChanged", function(self, userInput)
            if userInput then
                options.onChange(self:GetText() or "")
            end
        end)
    end
    if options.onEnter then
        edit:SetScript("OnEnterPressed", function(self)
            options.onEnter(self:GetText() or "")
            self:ClearFocus()
        end)
    end
    holder.edit = edit
    return holder
end

local function SnapValue(raw, minVal, maxVal, step)
    local val = tonumber(raw)
    if not val then
        return nil
    end
    if val < minVal then
        val = minVal
    elseif val > maxVal then
        val = maxVal
    end
    if step and step > 0 then
        val = minVal + floor((val - minVal) / step + 0.5) * step
    end
    return floor(val * 1000 + 0.5) / 1000
end

local function CreateSlider(parent, width, labelText, minVal, maxVal, step, getter, setter, fmt, labelColor)
    local holder = CreateFrame("Frame", nil, parent)
    holder:SetSize(width, 76)
    local label = CreateFS(holder, 15, labelColor or C.text, labelText)
    label:SetPoint("TOPLEFT", holder, "TOPLEFT", 0, 0)
    local visual = CreateFrame("Frame", nil, holder)
    visual:SetSize(width, 10)
    visual:SetPoint("TOPLEFT", holder, "TOPLEFT", 0, -21)
    local trackSlices = CreateSlice(visual, "slider_track", SLICE.slider, "BACKGROUND", 0)
    local fill = CreateFrame("Frame", nil, visual)
    fill:SetHeight(10)
    fill:SetPoint("LEFT", visual, "LEFT", 0, 0)
    local fillSlices = CreateSlice(fill, "slider_fill", SLICE.slider, "BACKGROUND", 1)
    local thumb = holder:CreateTexture(nil, "OVERLAY")
    thumb:SetSize(20, 20)
    thumb:SetTexture(TEX .. "slider_thumb")
    local minLabel = CreateFS(holder, 11, C.muted, string.format(fmt, minVal))
    minLabel:SetPoint("TOPLEFT", visual, "BOTTOMLEFT", 0, -13)
    local maxLabel = CreateFS(holder, 11, C.muted, string.format(fmt, maxVal))
    maxLabel:SetPoint("TOPRIGHT", visual, "BOTTOMRIGHT", 0, -13)
    local editHolder = CreateEditBox(holder, 84, 24, {
        justify = "CENTER",
        fontSize = 13,
        maxLetters = 8,
    })
    editHolder:SetPoint("TOP", visual, "BOTTOM", 0, -8)
    local edit = editHolder.edit

    local dragging = false
    local currentValue = minVal

    local function RefreshDisplay()
        local actual = tonumber(getter())
        if not actual then
            actual = minVal
        end
        if actual < minVal then
            actual = minVal
        elseif actual > maxVal then
            actual = maxVal
        end
        currentValue = actual
        local frac = (actual - minVal) / (maxVal - minVal)
        if frac < 0 then
            frac = 0
        elseif frac > 1 then
            frac = 1
        end
        local fillWidth = width * frac
        if fillWidth < 12 then
            fill:Hide()
        else
            fill:Show()
            fill:SetWidth(fillWidth)
        end
        thumb:ClearAllPoints()
        thumb:SetPoint("CENTER", visual, "LEFT", fillWidth, 0)
        if not edit:HasFocus() then
            edit:SetText(string.format(fmt, actual))
        end
    end

    local function ApplyValue(raw)
        local val = SnapValue(raw, minVal, maxVal, step)
        if not val then
            RefreshDisplay()
            return
        end
        setter(val)
        RefreshDisplay()
    end

    local function SetFromCursor()
        local x = GetCursorPosition() / visual:GetEffectiveScale()
        local left = visual:GetLeft() or 0
        local w = visual:GetWidth()
        local frac = (x - left) / math.max(1, w)
        if frac < 0 then
            frac = 0
        elseif frac > 1 then
            frac = 1
        end
        ApplyValue(minVal + (maxVal - minVal) * frac)
    end

    local hit = CreateFrame("Button", nil, holder)
    hit:SetSize(width, 26)
    hit:SetPoint("TOPLEFT", holder, "TOPLEFT", 0, -13)
    hit:SetScript("OnMouseDown", function()
        dragging = true
        SetFromCursor()
    end)
    hit:SetScript("OnMouseUp", function()
        dragging = false
    end)
    hit:SetScript("OnEnter", function()
        SetSliceTexture(fillSlices, "slider_fill_hover")
        SetSliceTexture(trackSlices, "slider_track")
    end)
    hit:SetScript("OnLeave", function()
        SetSliceTexture(fillSlices, "slider_fill")
    end)
    holder:SetScript("OnUpdate", function()
        if dragging then
            if IsMouseButtonDown("LeftButton") then
                SetFromCursor()
            else
                dragging = false
            end
        end
    end)

    edit:SetScript("OnEnterPressed", function(self)
        ApplyValue(self:GetText())
        self:ClearFocus()
    end)
    edit:SetScript("OnEditFocusLost", function()
        RefreshDisplay()
    end)

    holder.Refresh = RefreshDisplay
    RefreshDisplay()
    return holder
end

local function CreateCompactSlider(parent, width, labelText, minVal, maxVal, step, getter, setter, fmt)
    local holder = CreateFrame("Frame", nil, parent)
    holder:SetSize(width, 26)
    local labelWidth = 0
    if labelText and labelText ~= "" then
        local label = CreateFS(holder, 11, C.muted, labelText)
        label:SetPoint("LEFT", holder, "LEFT", 0, 0)
        labelWidth = 44
    end
    local boxWidth = 34
    local trackWidth = math.max(24, width - labelWidth - boxWidth - 8)
    local visual = CreateFrame("Frame", nil, holder)
    visual:SetSize(trackWidth, 14)
    visual:SetPoint("LEFT", holder, "LEFT", labelWidth, 0)
    CreateSlice(visual, "slider_track", SLICE.slider, "BACKGROUND", 0)
    local fill = CreateFrame("Frame", nil, visual)
    fill:SetHeight(14)
    fill:SetPoint("LEFT", visual, "LEFT", 0, 0)
    local fillSlices = CreateSlice(fill, "slider_fill", SLICE.slider, "BACKGROUND", 1)
    local thumb = holder:CreateTexture(nil, "OVERLAY")
    thumb:SetSize(16, 16)
    thumb:SetTexture(TEX .. "slider_thumb")
    local valueBox = CreateFrame("Frame", nil, holder)
    valueBox:SetSize(boxWidth, 20)
    valueBox:SetPoint("RIGHT", holder, "RIGHT", 0, 0)
    CreateSlice(valueBox, "dropdown_bg", SLICE.dropdown, "BACKGROUND", 0)
    local valueText = CreateFS(valueBox, 11, C.text, "")
    valueText:SetPoint("CENTER", valueBox, "CENTER", 0, 0)
    local dragging = false

    local function RefreshDisplay()
        local actual = tonumber(getter())
        if not actual then
            actual = minVal
        end
        if actual < minVal then
            actual = minVal
        elseif actual > maxVal then
            actual = maxVal
        end
        local frac = (actual - minVal) / (maxVal - minVal)
        if frac < 0 then
            frac = 0
        elseif frac > 1 then
            frac = 1
        end
        local fillWidth = trackWidth * frac
        if fillWidth < 12 then
            fill:Hide()
        else
            fill:Show()
            fill:SetWidth(fillWidth)
        end
        thumb:ClearAllPoints()
        thumb:SetPoint("CENTER", visual, "LEFT", fillWidth, 0)
        valueText:SetText(string.format(fmt, actual))
    end

    local function ApplyValue(raw)
        local val = SnapValue(raw, minVal, maxVal, step)
        if not val then
            RefreshDisplay()
            return
        end
        setter(val)
        RefreshDisplay()
    end

    local function SetFromCursor()
        local x = GetCursorPosition() / visual:GetEffectiveScale()
        local left = visual:GetLeft() or 0
        local frac = (x - left) / math.max(1, trackWidth)
        if frac < 0 then
            frac = 0
        elseif frac > 1 then
            frac = 1
        end
        ApplyValue(minVal + (maxVal - minVal) * frac)
    end

    local hit = CreateFrame("Button", nil, holder)
    hit:SetSize(trackWidth, 24)
    hit:SetPoint("LEFT", holder, "LEFT", labelWidth, 0)
    hit:SetScript("OnMouseDown", function()
        dragging = true
        SetFromCursor()
    end)
    hit:SetScript("OnMouseUp", function()
        dragging = false
    end)
    hit:SetScript("OnEnter", function()
        SetSliceTexture(fillSlices, "slider_fill_hover")
    end)
    hit:SetScript("OnLeave", function()
        SetSliceTexture(fillSlices, "slider_fill")
    end)
    holder:SetScript("OnUpdate", function()
        if dragging then
            if IsMouseButtonDown("LeftButton") then
                SetFromCursor()
            else
                dragging = false
            end
        end
    end)
    holder.Refresh = RefreshDisplay
    RefreshDisplay()
    return holder
end

local function CreateDropdown(parent, width, height, getItems, getValue, setValue, options)
    options = options or {}
    local button = CreateFrame("Button", nil, parent)
    button:SetSize(width, height)
    local slices = CreateSlice(button, "dropdown_bg", SLICE.dropdown, "BACKGROUND", 0)
    local label = CreateFS(button, 14, C.text, "")
    label:SetPoint("LEFT", button, "LEFT", 14, 0)
    label:SetPoint("RIGHT", button, "RIGHT", -30, 0)
    label:SetJustifyH("LEFT")
    local arrow = button:CreateTexture(nil, "OVERLAY")
    arrow:SetTexture(TEX .. "dropdown_arrow")
    arrow:SetSize(16, 16)
    arrow:SetPoint("RIGHT", button, "RIGHT", -9, 0)

    local menu = CreateFrame("Frame", nil, UIParent)
    menu:SetFrameStrata("FULLSCREEN_DIALOG")
    menu:SetWidth(width)
    menu:Hide()
    menu.slices = CreateSlice(menu, "card_bg", SLICE.card, "BACKGROUND", 0)
    local catcher = CreateFrame("Button", nil, UIParent)
    catcher:SetAllPoints(UIParent)
    catcher:SetFrameStrata("FULLSCREEN")
    catcher:EnableMouse(true)
    catcher:Hide()

    local rows = {}
    local showing = false

    local function UpdateLabel()
        local items = getItems()
        local value = getValue()
        local found
        for _, item in ipairs(items) do
            if item.key == value then
                found = item
                break
            end
        end
        if found then
            label:SetText(tostring(found.text or found.key))
            SetColor(label, C.text)
        else
            label:SetText(options.placeholder or "")
            SetColor(label, C.muted)
        end
    end

    local function CloseMenu()
        if not showing then
            return
        end
        showing = false
        menu:Hide()
        catcher:Hide()
        SetSliceTexture(slices, "dropdown_bg")
        if activeDropdownClose == CloseMenu then
            activeDropdownClose = nil
        end
    end

    local function OpenMenu()
        CloseAllDropdowns()
        local items = getItems()
        for _, row in ipairs(rows) do
            row:Hide()
            row:SetParent(hiddenParent)
        end
        rows = {}
        local rowHeight = 26
        local pad = 4
        for index, item in ipairs(items) do
            local row = CreateFrame("Button", nil, menu)
            row:SetHeight(rowHeight)
            row:SetPoint("TOPLEFT", menu, "TOPLEFT", pad, -pad - (index - 1) * rowHeight)
            row:SetPoint("TOPRIGHT", menu, "TOPRIGHT", -pad, -pad - (index - 1) * rowHeight)
            local bg = row:CreateTexture(nil, "BACKGROUND")
            bg:SetTexture(TEX .. "dropdown_row_hover")
            bg:SetAllPoints(row)
            bg:Hide()
            local text = CreateFS(row, 12, C.text, tostring(item.text or item.key))
            text:SetPoint("LEFT", row, "LEFT", 8, 0)
            row.bg = bg
            row:SetScript("OnEnter", function(self)
                self.bg:Show()
            end)
            row:SetScript("OnLeave", function(self)
                self.bg:Hide()
            end)
            row:SetScript("OnClick", function()
                setValue(item.key)
                CloseMenu()
                UpdateLabel()
            end)
            rows[#rows + 1] = row
        end
        local total = pad * 2 + #items * rowHeight
        menu:SetHeight(math.max(total, 20))
        menu:ClearAllPoints()
        menu:SetPoint("TOPLEFT", button, "BOTTOMLEFT", 0, -2)
        menu:Show()
        catcher:Show()
        showing = true
        SetSliceTexture(slices, "dropdown_bg_hover")
        activeDropdownClose = CloseMenu
    end

    button:SetScript("OnClick", function()
        if showing then
            CloseMenu()
        else
            OpenMenu()
        end
    end)
    button:SetScript("OnEnter", function()
        if not showing then
            SetSliceTexture(slices, "dropdown_bg_hover")
        end
    end)
    button:SetScript("OnLeave", function()
        if not showing then
            SetSliceTexture(slices, "dropdown_bg")
        end
    end)
    catcher:SetScript("OnClick", CloseMenu)
    menu:SetScript("OnHide", function()
        if showing then
            CloseMenu()
        end
    end)
    button.UpdateLabel = UpdateLabel
    button.CloseMenu = CloseMenu
    UpdateLabel()
    return button
end

-- ---------------------------------------------------------------------------
-- Data helpers
-- ---------------------------------------------------------------------------

local function DisplayUnit(unit, header)
    local name
    local petIndex = unit:match("^partypet(%d)$")
    if petIndex then
        name = L["party pet"] .. petIndex
    else
        petIndex = unit:match("^arenapet(%d)$")
        if petIndex then
            name = L["arena pet"] .. petIndex
        else
            name = L[unit] or unit
        end
    end
    -- Byte slicing breaks multi-byte UTF-8 (Cyrillic) text; localized names
    -- are already capitalized in the L table.
    if header and not IS_RU then
        return name:sub(1, 1):upper() .. name:sub(2)
    end
    return name
end

local CATEGORY_LABELS = {
    totalImmunity = "Total immunity",
    immunity = "Immunity",
    crowdControl = "Crowd control",
    defensive = "Defensive",
    offensive = "Offensive",
    roots = "Roots",
    other = "Other",
}

local function DisplayCategory(name)
    local label = CATEGORY_LABELS[name]
    if label then
        return L[label]
    end
    return tostring(name)
end

local function GetSortedCategories()
    local names = BigAurasSpells:GetListCategories()
    local list = {}
    for _, name in pairs(names) do
        list[#list + 1] = name
    end
    table.sort(list, function(a, b)
        local pa = BigAurasCategories[a] and BigAurasCategories[a].priority or 0
        local pb = BigAurasCategories[b] and BigAurasCategories[b].priority or 0
        if pa ~= pb then
            return pa > pb
        end
        return tostring(a) < tostring(b)
    end)
    return list
end

local function GetUnitProfile(unit)
    unit = GetCanonicalUnit(unit or UI.unit)
    return BigAuras.db.profile[unit]
end

local function PropagateSetting(unitKey, key, value)
    for _, member in ipairs(GetGroupMembers(unitKey)) do
        local profile = BigAuras.db.profile[member]
        if profile then
            profile[key] = value
            local frame = BigAuras.frames[member]
            if frame then
                frame.db = profile
            end
            BigAuras:getOrCreate(member)
        end
    end
end

local function UpdateUnitSetting(unitKey, key, value)
    if InCombatLockdown() then
        BigAuras:Print(L["Must leave combat to change unit settings."])
        return
    end
    PropagateSetting(unitKey, key, value)
end

local function SyncGroupedUnitProfiles()
    local db = BigAuras.db
    if not db or not db.profile then
        return
    end
    for _, groupKey in ipairs({ "party", "arena" }) do
        local canonical = GetCanonicalUnit(groupKey)
        local source = db.profile[canonical]
        if source then
            for _, member in ipairs(GetGroupMembers(groupKey)) do
                if member ~= canonical then
                    db.profile[member] = DeepCopy(source)
                    local frame = BigAuras.frames[member]
                    if frame then
                        frame.db = db.profile[member]
                    end
                end
            end
        end
    end
end

local function RefreshFramesForProfile()
    SyncGroupedUnitProfiles()
    local db = BigAuras.db
    for _, unit in ipairs(BigAuras:GetUnits()) do
        local frame = BigAuras.frames[unit]
        if frame then
            frame.db = db.profile[unit]
        end
        BigAuras:getOrCreate(unit)
    end
end

local function PropagateCategoryPriority(unitKey, categoryName, value)
    for _, member in ipairs(GetGroupMembers(unitKey)) do
        local profile = BigAuras.db.profile[member]
        local category = profile and profile.categories and profile.categories[categoryName]
        if category then
            category.priority = value
        end
    end
end

local function PropagateSpellPriority(unitKey, spellID, value)
    for _, member in ipairs(GetGroupMembers(unitKey)) do
        local profile = BigAuras.db.profile[member]
        local data = profile and profile.spells and profile.spells[spellID]
        if data then
            data.priority = value
        end
    end
end

local function PropagateArenaHighlight(categoryName, value)
    for _, member in ipairs(GetGroupMembers("arena")) do
        local profile = BigAuras.db.profile[member]
        local category = profile and profile.categories and profile.categories[categoryName]
        if category then
            category.sArenaHighlight = value and true or false
        end
        BigAuras:RefreshArenaHighlight(member)
    end
end

local function GetProfiles()
    local list = BigAuras.db:GetProfiles()
    table.sort(list, function(a, b) return tostring(a) < tostring(b) end)
    return list
end

local function GetProfileItems(excludeCurrent)
    local current = BigAuras.db:GetCurrentProfile()
    local items = {}
    for _, name in ipairs(GetProfiles()) do
        if not excludeCurrent or name ~= current then
            items[#items + 1] = { key = name, text = name }
        end
    end
    return items
end

local function SwitchProfile(name)
    local db = BigAuras.db
    if not name or db:GetCurrentProfile() == name then
        return
    end
    db:SetProfile(name)
    RefreshFramesForProfile()
    if UI and UI.Refresh then
        UI.Refresh()
    end
end

local function RunTestUnit(unit)
    local _, instanceType = IsInInstance()
    if InCombatLockdown() or instanceType == "arena" then
        return
    end
    local frame = BigAuras:getOrCreate(unit, true)
    if not frame then
        return
    end
    if not frame:GetParent():IsShown() then
        return
    end
    local texturePath = UnitFactionGroup("player") == "Horde"
        and "Interface\\Icons\\inv_jewelry_trinketpvp_02"
        or "Interface\\Icons\\inv_jewelry_trinketpvp_01"
    if not frame.testMode then
        if frame.db.unlock or frame.compact or (BigAuras:isArenaUnit(unit) and (BigAuras:support_s_Arena() or BigAuras:IsGladdyLoaded())) then
            frame.Icon:SetTexture(texturePath)
        else
            SetPortraitToTexture(frame.Icon, texturePath)
        end
        local now = GetTime()
        local duration = math.random(45, 120)
        frame:SetTime(now + duration, duration)
        frame.UnitText:Show()
        frame.testMode = true
    else
        frame.testMode = false
        frame:Hide()
        frame.UnitText:Hide()
        BigAuras:getOrCreate(unit)
    end
    if frame.db.unlock and frame.testMode then
        frame:SetMovable(true)
        frame:EnableMouse(true)
        frame:EnableMouseWheel(true)
        BigAuras:SetupDrag(frame, frame)
    else
        frame:SetMovable(false)
        frame:EnableMouse(false)
        frame:EnableMouseWheel(false)
    end
end

local function RunTest(unitKey)
    for _, member in ipairs(GetGroupMembers(unitKey)) do
        RunTestUnit(member)
    end
end

local function CopyUnitData(fromUnitKey)
    if not fromUnitKey or fromUnitKey == "none" or fromUnitKey == UI.unit then
        return
    end
    local source = DeepCopy(GetUnitProfile(fromUnitKey))
    if not source then
        return
    end
    for _, member in ipairs(GetGroupMembers(UI.unit)) do
        BigAuras.db.profile[member] = DeepCopy(source)
        local frame = BigAuras.frames[member]
        if frame then
            frame.db = BigAuras.db.profile[member]
        end
        BigAuras:getOrCreate(member)
    end
    if UI.Refresh then
        UI.Refresh()
    end
end

local function AddCustomSpell()
    if not addSpellData.spellID or addSpellData.spellID == ""
        or not addSpellData.category or addSpellData.category == "" then
        BigAuras:Print(L["You forgot fill some required field (SpellID / Category)"])
        return
    end
    local _, instanceType = IsInInstance()
    if InCombatLockdown() or instanceType == "arena" then
        BigAuras:Print(L["Must leave combat and arena to do that."])
        return
    end
    local categoryName = addSpellData.category
    local spellID = tonumber(addSpellData.spellID)
    if not spellID then
        BigAuras:Print(L["Invalid spell ID"])
        return
    end
    local parentID
    if addSpellData.parent and addSpellData.parent ~= "" then
        parentID = tonumber(addSpellData.parent)
        if not parentID then
            BigAuras:Print(L["Invalid parent spell ID"])
            return
        end
    end
    for _, unit in ipairs(BigAuras:GetUnits()) do
        local profile = BigAuras.db.profile[unit]
        if profile.spells[spellID] then
            BigAuras:Print(L["Current spell already exist in current category"])
            return
        end
        if parentID then
            if not profile.spells[parentID] then
                profile.spells[parentID] = { category = categoryName, priority = 1 }
            end
            profile.spells[spellID] = { parent = parentID }
        else
            profile.spells[spellID] = { category = categoryName, priority = 1 }
        end
    end
    BigAuras:Print(L["Spell was added"])
    if UI and UI.Refresh then
        UI.Refresh()
    end
end

local function GetSpellNameIcon(spellID)
    local info = GetSpellInfo(spellID)
    local name = info
    if not name then
        name = L["Spell "] .. tostring(spellID)
    end
    local icon = SpellIcons[spellID]
    if not icon then
        icon = select(3, GetSpellInfo(spellID)) or "Interface\\Icons\\INV_Misc_QuestionMark"
        SpellIcons[spellID] = icon
    end
    return name, icon
end

local function ShowSpellTooltip(frame, spellID)
    if not GameTooltip or not spellID then
        return
    end
    GameTooltip:SetOwner(frame, "ANCHOR_RIGHT")
    local ok = pcall(function()
        GameTooltip:SetHyperlink("spell:" .. tostring(spellID))
    end)
    if not ok then
        pcall(function()
            GameTooltip:SetSpellByID(spellID)
        end)
    end
    GameTooltip:Show()
end

-- ---------------------------------------------------------------------------
-- Main window
-- ---------------------------------------------------------------------------

local function CreateWindow()
    hiddenParent = CreateFrame("Frame", nil, UIParent)
    hiddenParent:Hide()

    local frame = CreateFrame("Frame", "BigAurasConfigFrame", UIParent)
    frame:SetSize(1080, 712)
    frame:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
    frame:SetScale(CONFIG_SCALE)
    frame:SetFrameStrata("DIALOG")
    frame:SetClampedToScreen(true)
    frame:EnableMouse(true)
    frame:Hide()
    frame:SetMovable(true)

    frame.bgSlices = CreateSlice(frame, "window_bg", SLICE.window, "BACKGROUND", 0)
    frame.borderSlices = CreateSlice(frame, "window_border", SLICE.border, "BORDER", 1)

    local plaque = frame:CreateTexture(nil, "ARTWORK")
    plaque:SetTexture(TEX .. "header_plaque")
    plaque:SetSize(300, 54)
    plaque:SetPoint("TOP", frame, "TOP", 0, 1)
    local title = CreateFS(frame, 22, C.goldBright, "BigAuras", "THICKOUTLINE")
    title:SetPoint("CENTER", plaque, "CENTER", 0, 0)

    -- Drag handle at the top of the window.
    local drag = CreateFrame("Frame", nil, frame)
    drag:SetPoint("TOPLEFT", frame, "TOPLEFT", 16, -4)
    drag:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -16, -4)
    drag:SetHeight(40)
    drag:EnableMouse(true)
    drag:RegisterForDrag("LeftButton")
    drag:SetScript("OnDragStart", function()
        frame:StartMoving()
    end)
    drag:SetScript("OnDragStop", function()
        frame:StopMovingOrSizing()
    end)

    -- Left navigation.
    local nav = CreateFrame("Frame", nil, frame)
    nav:SetPoint("TOPLEFT", frame, "TOPLEFT", 29, -54)
    nav:SetSize(160, 32 * 4 + 2 * 3)
    frame.nav = nav
    frame.navButtons = {}
    local navDefs = {
        { id = "general", text = L["General"] },
        { id = "units", text = L["Units"] },
        { id = "spells", text = L["Custom Spells"] },
        { id = "profiles", text = L["Profiles"] },
    }
    for index, def in ipairs(navDefs) do
        local button = CreateNavButton(nav, def.text, 160, 32, function()
            UI:ShowPage(def.id)
        end)
        button:SetPoint("TOPLEFT", nav, "TOPLEFT", 0, -(index - 1) * 34)
        frame.navButtons[def.id] = button
    end

    -- Unit column (only visible on the Units page). Party and arena are
    -- merged into single selection rows; edits apply to every member unit.
    local unitColumn = CreateFrame("Frame", nil, frame)
    unitColumn:SetPoint("TOPLEFT", frame, "TOPLEFT", 190, -54)
    unitColumn:SetWidth(194)
    unitColumn:SetHeight(592)
    unitColumn.slices = CreateSlice(unitColumn, "card_bg", SLICE.card, "BACKGROUND", 0)
    frame.unitColumn = unitColumn
    frame.unitRows = {}

    local function CreateUnitRow(unitKey, yPos, height, labelText, hintText)
        local row = CreateFrame("Button", nil, unitColumn)
        row:SetPoint("TOPLEFT", unitColumn, "TOPLEFT", 20, yPos)
        row:SetPoint("TOPRIGHT", unitColumn, "TOPRIGHT", -20, yPos)
        row:SetHeight(height)
        row.bg = row:CreateTexture(nil, "BACKGROUND")
        row.bg:SetAllPoints(row)
        row.bg:Hide()
        if hintText then
            row.label = CreateFS(row, 14, C.text, labelText)
            row.label:SetPoint("TOPLEFT", row, "TOPLEFT", 14, -7)
            row.hint = CreateFS(row, 10, C.muted, hintText)
            row.hint:SetPoint("TOPLEFT", row, "TOPLEFT", 14, -23)
        else
            row.label = CreateFS(row, 14, C.text, labelText)
            row.label:SetPoint("LEFT", row, "LEFT", 14, 0)
        end
        row.unit = unitKey
        row:SetScript("OnClick", function()
            UI:SelectUnit(unitKey)
        end)
        row:SetScript("OnEnter", function(self)
            if UI.unit ~= unitKey then
                self.bg:SetTexture(TEX .. "unit_row_hover")
                self.bg:Show()
            end
        end)
        row:SetScript("OnLeave", function(self)
            if UI.unit ~= unitKey then
                self.bg:Hide()
            end
        end)
        frame.unitRows[unitKey] = row
        return row
    end

    local soloHeader = CreateFS(unitColumn, 11, C.muted, L["Solo"])
    soloHeader:SetPoint("TOPLEFT", unitColumn, "TOPLEFT", 34, -10)
    local y = -33
    for _, unitKey in ipairs(SOLO_UNIT_KEYS) do
        CreateUnitRow(unitKey, y, 29, DisplayUnit(unitKey, false), nil)
        y = y - 30
    end
    local groupsHeader = CreateFS(unitColumn, 11, C.muted, L["Groups"])
    groupsHeader:SetPoint("TOPLEFT", unitColumn, "TOPLEFT", 34, -166)
    y = -182
    for _, entry in ipairs(GROUP_SELECTION) do
        CreateUnitRow(entry.key, y, 42, entry.label, entry.hint)
        y = y - 56
    end

    -- Right content area with its own panel background.
    local contentPanel = CreateFrame("Frame", nil, frame)
    contentPanel.slices = CreateSlice(contentPanel, "card_bg", SLICE.card, "BACKGROUND", 0)
    frame.contentPanel = contentPanel

    local mainContent = CreateFrame("Frame", nil, frame)
    frame.mainContent = mainContent

    -- Footer hint, divider and close button.
    local footerLine = frame:CreateTexture(nil, "ARTWORK")
    footerLine:SetTexture("Interface\\Buttons\\WHITE8X8")
    footerLine:SetVertexColor(0.20, 0.17, 0.13, 0.9)
    footerLine:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", 29, 64)
    footerLine:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -29, 64)
    footerLine:SetHeight(1)

    local hint = CreateFS(frame, 12, C.muted, L["Ctrl+Shift+Click to move various elements"])
    hint:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", 40, 30)

    local credit = CreateFS(frame, 11, C.muted, L["credit"])
    credit:SetPoint("BOTTOM", frame, "BOTTOM", 0, 33)

    local close = CreateButton(frame, L["Close"], "red", 134, 31, function()
        frame:Hide()
    end, { fontSize = 15 })
    close:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -36, 24)
    frame.closeButton = close

    frame:SetScript("OnHide", function()
        CloseAllDropdowns()
    end)
    frame:SetScript("OnShow", function()
        frame:Raise()
    end)

    tinsert(UISpecialFrames, "BigAurasConfigFrame")

    UI.frame = frame
    return frame
end

-- ---------------------------------------------------------------------------
-- Pages
-- ---------------------------------------------------------------------------

local function ClearChildren(parent)
    local regions = { parent:GetRegions() }
    for _, region in ipairs(regions) do
        region:Hide()
    end
    local children = { parent:GetChildren() }
    for _, child in ipairs(children) do
        if child.CloseMenu then
            child:CloseMenu()
        end
        child:Hide()
        child:SetParent(hiddenParent)
    end
end

local function BuildGeneralPage(content, width, height)
    local title = CreateFS(content, 22, C.goldBright, L["General"], "OUTLINE")
    title:SetPoint("TOPLEFT", content, "TOPLEFT", 20, -14)

    local card = CreatePanel(content, "card_bg", SLICE.card, "BACKGROUND", 0)
    card:SetPoint("TOPLEFT", content, "TOPLEFT", 20, -50)
    card:SetPoint("TOPRIGHT", content, "TOPRIGHT", -20, -50)
    card:SetHeight(180)

    local heading = CreateFS(card, 14, C.gold, L["Anchor"])
    heading:SetPoint("TOPLEFT", card, "TOPLEFT", 16, -14)
    local desc = CreateFS(card, 12, C.muted, L["Screen anchor the auras are positioned from."], "OUTLINE")
    desc:SetPoint("TOPLEFT", card, "TOPLEFT", 16, -38)

    local items = {}
    local order = {}
    for key in pairs(BigAuras.ui) do
        order[#order + 1] = key
    end
    table.sort(order)
    for _, key in ipairs(order) do
        local display = BigAuras.ui[key] or key
        if key == "BlizzardRaid" then
            display = L["Blizzard Raid (Party)"]
        end
        items[#items + 1] = { key = key, text = display }
    end

    local dropdown = CreateDropdown(card, 280, 36, function()
        return items
    end, function()
        return BigAuras.db.profile.anchor
    end, function(value)
        BigAuras.db.profile.anchor = value
        if value == "BlizzardRaid" then
            for i = 1, 4 do
                local party = BigAuras.db.profile["party" .. i]
                if party then
                    party.offsetX = 0
                    party.offsetY = 0
                    party.unlock = false
                end
            end
        end
        for _, unit in ipairs(BigAuras:GetUnits()) do
            BigAuras:getOrCreate(unit)
        end
        BigAuras:Print(L["Need reload UI - type /reload in chat and press enter!"])
    end)
    dropdown:SetPoint("TOPLEFT", card, "TOPLEFT", 16, -66)

    -- About card with author credits.
    local about = CreatePanel(content, "card_bg", SLICE.card, "BACKGROUND", 0)
    about:SetPoint("TOPLEFT", content, "TOPLEFT", 20, -242)
    about:SetPoint("TOPRIGHT", content, "TOPRIGHT", -20, -242)
    about:SetHeight(176)
    local aboutHeading = CreateFS(about, 15, C.gold, L["About"])
    aboutHeading:SetPoint("TOPLEFT", about, "TOPLEFT", 16, -14)
    local aboutDesc = CreateFS(about, 12, C.muted, L["BigAuras - ability tracker for Sirus Reborn client."], "OUTLINE")
    aboutDesc:SetPoint("TOPLEFT", about, "TOPLEFT", 16, -42)
    local aboutSep = about:CreateTexture(nil, "ARTWORK")
    aboutSep:SetTexture("Interface\\Buttons\\WHITE8X8")
    aboutSep:SetVertexColor(1, 1, 1, 0.05)
    aboutSep:SetPoint("TOPLEFT", about, "TOPLEFT", 16, -70)
    aboutSep:SetPoint("TOPRIGHT", about, "TOPRIGHT", -16, -70)
    aboutSep:SetHeight(1)
    local function AboutRow(y, labelKey, value, color)
        local label = CreateFS(about, 12, C.muted, L[labelKey])
        label:SetPoint("TOPLEFT", about, "TOPLEFT", 16, y)
        local val = CreateFS(about, 13, color or C.text, value)
        val:SetPoint("TOPLEFT", about, "TOPLEFT", 132, y - 1)
    end
    AboutRow(-82, "Author", "Qb")
    AboutRow(-110, "Discord", "qblolz", C.teal)
    AboutRow(-138, "Version", tostring(GetAddonVersion()))
end

local function BuildSettingsTab(tabContent, width, height)
    local unit = UI.unit
    local profile = GetUnitProfile(unit)

    -- Action row.
    local test = CreateButton(tabContent, L["Test"], "red", 259, 40, function()
        RunTest(unit)
    end, { fontSize = 15 })
    test:SetPoint("TOPLEFT", tabContent, "TOPLEFT", 17, -22)

    local copyLabel = CreateFS(tabContent, 13, C.muted, L["Copy data from"])
    copyLabel:SetPoint("TOPLEFT", tabContent, "TOPLEFT", 298, -16)
    local unitItems = { { key = "none", text = L["None"] } }
    for _, u in ipairs(UI_UNIT_KEYS) do
        if u ~= unit then
            unitItems[#unitItems + 1] = { key = u, text = DisplayUnit(u, false) }
        end
    end
    local copyDropdown = CreateDropdown(tabContent, 286, 32, function()
        return unitItems
    end, function()
        return "none"
    end, function(value)
        CopyUnitData(value)
    end)
    copyDropdown:SetPoint("TOPLEFT", tabContent, "TOPLEFT", 298, -34)

    -- Behavior card.
    local behavior = CreatePanel(tabContent, "card_bg", SLICE.card, "BACKGROUND", 0)
    behavior:SetPoint("TOPLEFT", tabContent, "TOPLEFT", 0, -82)
    behavior:SetPoint("TOPRIGHT", tabContent, "TOPRIGHT", 0, -82)
    behavior:SetHeight(93)
    local behaviorTitle = CreateFS(behavior, 15, C.gold, L["Behavior"])
    behaviorTitle:SetPoint("TOPLEFT", behavior, "TOPLEFT", 15, -12)

    local function MakeGetter(key)
        return function()
            return GetUnitProfile(unit)[key]
        end
    end
    local function MakeSetter(key)
        return function(value)
            UpdateUnitSetting(unit, key, value)
        end
    end

    local enableSwitch = CreateSwitch(behavior, L["Enable unit"], 190, MakeGetter("enable"), MakeSetter("enable"))
    enableSwitch:SetPoint("TOPLEFT", behavior, "TOPLEFT", 17, -46)
    local unlockSwitch = CreateSwitch(behavior, L["Unlock frame"], 185, MakeGetter("unlock"), MakeSetter("unlock"))
    unlockSwitch:SetPoint("TOPLEFT", behavior, "TOPLEFT", 219, -46)
    local swipeSwitch = CreateSwitch(behavior, L["Enable swipe"], 200, MakeGetter("showSwipe"), MakeSetter("showSwipe"))
    swipeSwitch:SetPoint("TOPLEFT", behavior, "TOPLEFT", 418, -46)

    -- Appearance card.
    local appearance = CreatePanel(tabContent, "card_bg", SLICE.card, "BACKGROUND", 0)
    appearance:SetPoint("TOPLEFT", tabContent, "TOPLEFT", 0, -176)
    appearance:SetPoint("TOPRIGHT", tabContent, "TOPRIGHT", 0, -176)
    appearance:SetHeight(115)
    local appearanceTitle = CreateFS(appearance, 15, C.gold, L["Appearance"])
    appearanceTitle:SetPoint("TOPLEFT", appearance, "TOPLEFT", 15, -12)

    -- Preview state is shared so both sliders can update it.
    local previewUpdater

    local alphaSlider = CreateSlider(appearance, 258, L["Alpha"], 0.1, 1, 0.1, function()
        return GetUnitProfile(unit).alpha
    end, function(value)
        UpdateUnitSetting(unit, "alpha", value)
        if previewUpdater then
            previewUpdater()
        end
    end, "%.1f")
    alphaSlider:SetPoint("TOPLEFT", appearance, "TOPLEFT", 16, -40)

    local sizeSlider = CreateSlider(appearance, 258, L["Size"], 10, 80, 1, function()
        return GetUnitProfile(unit).size
    end, function(value)
        UpdateUnitSetting(unit, "size", value)
        if previewUpdater then
            previewUpdater()
        end
    end, "%.0f")
    sizeSlider:SetPoint("TOPLEFT", appearance, "TOPLEFT", 321, -40)

    -- Preview card.
    local previewCard = CreatePanel(tabContent, "card_inset", SLICE.card, "BACKGROUND", 0)
    previewCard:SetPoint("TOPLEFT", tabContent, "TOPLEFT", 0, -292)
    previewCard:SetPoint("TOPRIGHT", tabContent, "TOPRIGHT", 0, -292)
    previewCard:SetHeight(height - 292)
    if previewCard:GetHeight() < 150 then
        previewCard:SetHeight(150)
    end

    local preview = CreateFrame("Frame", nil, previewCard)
    preview:SetSize(160, 150)
    preview:SetPoint("CENTER", previewCard, "CENTER", 0, -39)

    local icon = preview:CreateTexture(nil, "ARTWORK")
    icon:SetTexture(TEX .. "preview_icon")
    local number = CreateFS(preview, 16, C.text, "12", "THICKOUTLINE")
    local bar = preview:CreateTexture(nil, "ARTWORK")
    bar:SetTexture(TEX .. "preview_bar")

    previewUpdater = function()
        local db = GetUnitProfile(unit)
        local size = tonumber(db.size) or 40
        local shown = math.max(26, math.min(104, size * 1.35))
        local alpha = tonumber(db.alpha) or 1
        icon:SetSize(shown, shown)
        icon:ClearAllPoints()
        icon:SetPoint("CENTER", preview, "CENTER", 0, 6)
        icon:SetAlpha(alpha)
        number:SetFont(FONT, math.max(12, floor(shown * 0.25)), "THICKOUTLINE")
        number:ClearAllPoints()
        number:SetPoint("CENTER", icon, "CENTER", shown * 0.28, -shown * 0.20)
        number:SetAlpha(alpha)
        bar:SetSize(shown * 2.0, 4)
        bar:ClearAllPoints()
        bar:SetPoint("TOP", icon, "BOTTOM", 0, -10)
        bar:SetAlpha(alpha)
    end
    previewUpdater()
end

local function BuildCategoriesTab(tabContent, width, height)
    local unit = UI.unit
    local profile = GetUnitProfile(unit)
    local categories = GetSortedCategories()
    local totalSpells = 0
    for _, categoryName in ipairs(categories) do
        if profile.categories[categoryName] then
            for _, spellData in pairs(profile.spells) do
                if not spellData.parent and spellData.category == categoryName then
                    totalSpells = totalSpells + 1
                end
            end
        end
    end

    local summary = CreateFrame("Frame", nil, tabContent)
    summary:SetPoint("TOPLEFT", tabContent, "TOPLEFT", 0, 0)
    summary:SetPoint("TOPRIGHT", tabContent, "TOPRIGHT", 0, 0)
    summary:SetHeight(30)
    local summaryText = CreateFS(summary, 13, C.goldBright, string.format(L["%d categories - %d spells"], #categories, totalSpells))
    summaryText:SetPoint("LEFT", summary, "LEFT", 2, 0)
    local summaryHint = CreateFS(summary, 12, C.muted, L["Priority 0 disables a category"])
    summaryHint:SetPoint("RIGHT", summary, "RIGHT", -2, 0)

    local scrollTop = -36
    local scrollHeight = math.max(100, height + scrollTop)
    local scrollbarWidth = 14
    local contentWidth = width - scrollbarWidth - 8
    local scroll = CreateFrame("ScrollFrame", nil, tabContent)
    scroll:SetPoint("TOPLEFT", tabContent, "TOPLEFT", 0, scrollTop)
    scroll:SetPoint("BOTTOMRIGHT", tabContent, "BOTTOMRIGHT", -scrollbarWidth, 0)
    scroll:EnableMouseWheel(true)
    local content = CreateFrame("Frame", nil, scroll)
    content:SetWidth(contentWidth)
    scroll:SetScrollChild(content)

    local track = tabContent:CreateTexture(nil, "ARTWORK")
    track:SetTexture(TEX .. "scroll_track")
    track:SetWidth(6)
    track:SetPoint("TOPRIGHT", tabContent, "TOPRIGHT", -2, scrollTop)
    track:SetPoint("BOTTOMRIGHT", tabContent, "BOTTOMRIGHT", -2, 0)
    local thumb = tabContent:CreateTexture(nil, "OVERLAY")
    thumb:SetTexture(TEX .. "scroll_thumb")
    thumb:SetWidth(6)
    thumb:Hide()

    local scrollOffset = 0
    local contentHeight = 0
    local currentMaxScroll = 0
    local currentThumbHeight = 0
    local currentTravel = 0
    local function UpdateScroll()
        local maxScroll = math.max(0, contentHeight - scrollHeight)
        if scrollOffset > maxScroll then
            scrollOffset = maxScroll
        end
        if scrollOffset < 0 then
            scrollOffset = 0
        end
        scroll:SetVerticalScroll(scrollOffset)
        currentMaxScroll = maxScroll
        if maxScroll > 0 then
            local thumbHeight = math.max(30, scrollHeight * scrollHeight / contentHeight)
            local travel = scrollHeight - thumbHeight
            local y = (scrollOffset / maxScroll) * travel
            currentThumbHeight = thumbHeight
            currentTravel = travel
            thumb:ClearAllPoints()
            thumb:SetHeight(thumbHeight)
            thumb:SetPoint("TOP", track, "TOP", 0, -y)
            thumb:Show()
        else
            currentThumbHeight = 0
            currentTravel = 0
            thumb:Hide()
        end
    end
    local function OnWheel(_, delta)
        scrollOffset = scrollOffset - delta * 48
        UpdateScroll()
    end
    scroll:SetScript("OnMouseWheel", OnWheel)
    content:EnableMouseWheel(true)
    content:SetScript("OnMouseWheel", OnWheel)

    -- Draggable scrollbar: clicking or dragging the track/thumb moves the list.
    local scrollHit = CreateFrame("Button", nil, tabContent)
    scrollHit:SetPoint("TOPRIGHT", tabContent, "TOPRIGHT", 0, scrollTop)
    scrollHit:SetPoint("BOTTOMRIGHT", tabContent, "BOTTOMRIGHT", 0, 0)
    scrollHit:SetWidth(14)
    scrollHit:SetFrameLevel(tabContent:GetFrameLevel() + 5)
    scrollHit:EnableMouseWheel(true)
    scrollHit:SetScript("OnMouseWheel", OnWheel)
    local draggingScroll = false
    local grabOffset = 0

    local function ScrollFromCursor(cursorY)
        if currentMaxScroll <= 0 or currentTravel <= 0 then
            return
        end
        local top = scrollHit:GetTop()
        if not top then
            return
        end
        local y = (top - cursorY) - grabOffset
        if y < 0 then
            y = 0
        elseif y > currentTravel then
            y = currentTravel
        end
        scrollOffset = (y / currentTravel) * currentMaxScroll
        UpdateScroll()
    end

    scrollHit:SetScript("OnMouseDown", function(self)
        if currentMaxScroll <= 0 then
            return
        end
        local _, rawY = GetCursorPosition()
        local cursorY = rawY / (self:GetEffectiveScale() or 1)
        local top = self:GetTop() or 0
        local offset = top - cursorY
        local thumbOffset = currentTravel > 0 and (scrollOffset / currentMaxScroll) * currentTravel or 0
        if offset >= thumbOffset and offset <= thumbOffset + currentThumbHeight then
            grabOffset = offset - thumbOffset
        else
            grabOffset = currentThumbHeight / 2
        end
        draggingScroll = true
        ScrollFromCursor(cursorY)
    end)
    scrollHit:SetScript("OnMouseUp", function()
        draggingScroll = false
    end)
    scrollHit:SetScript("OnUpdate", function(self)
        if not draggingScroll then
            return
        end
        if not IsMouseButtonDown("LeftButton") then
            draggingScroll = false
            return
        end
        local _, rawY = GetCursorPosition()
        ScrollFromCursor(rawY / (self:GetEffectiveScale() or 1))
    end)

    local expanded = UI.expanded[unit]
    if not expanded then
        expanded = {}
        UI.expanded[unit] = expanded
    end

    local y = 0
    for _, categoryName in ipairs(categories) do
        local categoryData = profile.categories[categoryName]
        if categoryData then
            local spells = {}
            for spellID, spellData in pairs(profile.spells) do
                if not spellData.parent and spellData.category == categoryName then
                    spells[#spells + 1] = tonumber(spellID) or spellID
                end
            end
            table.sort(spells, function(a, b)
                local na = GetSpellNameIcon(a)
                local nb = GetSpellNameIcon(b)
                if na ~= nb then
                    return tostring(na) < tostring(nb)
                end
                return tostring(a) < tostring(b)
            end)
            local isExpanded = expanded[categoryName] and true or false
            local cardHeight = 62
            if isExpanded then
                cardHeight = cardHeight + math.max(1, #spells) * 27 + 6
            end
            local card = CreatePanel(content, "card_bg", SLICE.card, "BACKGROUND", 0)
            card:SetPoint("TOPLEFT", content, "TOPLEFT", 8, -y)
            card:SetSize(contentWidth, cardHeight)

            local catTitle = CreateFS(card, 14, C.text, DisplayCategory(categoryName))
            catTitle:SetPoint("TOPLEFT", card, "TOPLEFT", 14, -13)
            local spellCount = CreateFS(card, 11, C.muted, string.format(L["%d spells"], #spells))
            spellCount:SetPoint("TOPLEFT", card, "TOPLEFT", 14, -34)

            local priority = CreateCompactSlider(card, 190, L["Priority"], 0, 20, 1, function()
                return tonumber(profile.categories[categoryName].priority) or 0
            end, function(value)
                PropagateCategoryPriority(unit, categoryName, value)
            end, "%.0f")
            priority:SetPoint("TOPLEFT", card, "TOPLEFT", 168, -14)

            if unit == "arena" then
                local highlight = CreateSwitch(card, L["Highlight sArena"], 165, function()
                    return profile.categories[categoryName].sArenaHighlight ~= false
                end, function(value)
                    PropagateArenaHighlight(categoryName, value)
                end)
                highlight:SetPoint("TOPLEFT", card, "TOPLEFT", 370, -14)
            end

            local expand = CreateButton(card, isExpanded and "-" or "+", "dark", 28, 28, function()
                expanded[categoryName] = not isExpanded
                UI:RefreshScrollPosition(scrollOffset)
            end, { fontSize = 16 })
            expand:SetPoint("TOPRIGHT", card, "TOPRIGHT", -12, -12)

            if isExpanded then
                local rowY = -64
                for _, spellID in ipairs(spells) do
                    local name, iconPath = GetSpellNameIcon(spellID)
                    local spellName = select(1, GetSpellInfo(spellID)) or name
                    local rowHover = CreateFrame("Button", nil, card)
                    rowHover:SetPoint("TOPLEFT", card, "TOPLEFT", 10, rowY + 3)
                    rowHover:SetPoint("TOPRIGHT", card, "TOPRIGHT", -235, rowY + 3)
                    rowHover:SetHeight(26)
                    local hoverBg = rowHover:CreateTexture(nil, "BACKGROUND")
                    hoverBg:SetTexture("Interface\\Buttons\\WHITE8X8")
                    hoverBg:SetVertexColor(1, 1, 1, 0.045)
                    hoverBg:SetAllPoints(rowHover)
                    hoverBg:Hide()
                    rowHover:SetScript("OnEnter", function(self)
                        hoverBg:Show()
                        ShowSpellTooltip(self, spellID)
                    end)
                    rowHover:SetScript("OnLeave", function()
                        hoverBg:Hide()
                        if GameTooltip then
                            GameTooltip:Hide()
                        end
                    end)
                    local spellIcon = card:CreateTexture(nil, "ARTWORK")
                    spellIcon:SetTexture(iconPath)
                    spellIcon:SetSize(18, 18)
                    spellIcon:SetPoint("TOPLEFT", card, "TOPLEFT", 18, rowY)
                    local spellLabel = CreateFS(card, 12, C.text, tostring(spellName) .. " (" .. tostring(spellID) .. ")")
                    spellLabel:SetPoint("LEFT", spellIcon, "RIGHT", 8, 0)
                    spellLabel:SetPoint("RIGHT", card, "RIGHT", -245, 0)
                    spellLabel:SetJustifyH("LEFT")
                    local spellPriority = CreateCompactSlider(card, 180, L["Priority"], 0, 20, 1, function()
                        local data = profile.spells[spellID]
                        return tonumber(data and data.priority) or 0
                    end, function(value)
                        PropagateSpellPriority(unit, spellID, value)
                    end, "%.0f")
                    spellPriority:SetPoint("TOPRIGHT", card, "TOPRIGHT", -44, rowY + 2)
                    rowY = rowY - 27
                end
            end
            y = y + cardHeight + 8
        end
    end
    contentHeight = math.max(1, y)
    content:SetHeight(contentHeight)
    UI.currentScrollUpdate = UpdateScroll
    UI.scrollOffset = UI.pendingScrollOffset or 0
    UI.pendingScrollOffset = nil
    UpdateScroll()
    UI.scrollContent = content
end

local function BuildUnitsPage(content, width, height)
    local unit = UI.unit
    local title = CreateFS(content, 21, C.goldBright, DisplayUnit(unit, true), "OUTLINE")
    title:SetPoint("TOPLEFT", content, "TOPLEFT", 20, -14)
    local shield = content:CreateTexture(nil, "ARTWORK")
    shield:SetTexture(TEX .. "shield")
    shield:SetSize(20, 20)
    shield:SetPoint("LEFT", title, "RIGHT", 8, 0)

    local tabBar = CreateFrame("Frame", nil, content)
    tabBar:SetPoint("TOPLEFT", content, "TOPLEFT", 6, -47)
    tabBar:SetSize(width - 12, 37)
    local settingsTab = CreateTabButton(tabBar, L["Settings"], 132, 37, function()
        UI.unitTab = "settings"
        UI:Refresh()
    end)
    settingsTab:SetPoint("LEFT", tabBar, "LEFT", 0, 0)
    settingsTab:SetActive(UI.unitTab == "settings")
    local categoriesTab = CreateTabButton(tabBar, L["Categories"], 126, 37, function()
        UI.unitTab = "categories"
        UI:Refresh()
    end)
    categoriesTab:SetPoint("LEFT", settingsTab, "RIGHT", 1, 0)
    categoriesTab:SetActive(UI.unitTab == "categories")

    -- Thin separator under the tab row, continuing to the panel edge.
    local tabLine = content:CreateTexture(nil, "ARTWORK")
    tabLine:SetTexture("Interface\\Buttons\\WHITE8X8")
    tabLine:SetVertexColor(0.16, 0.15, 0.13, 1)
    tabLine:SetPoint("TOPLEFT", content, "TOPLEFT", 6, -84)
    tabLine:SetPoint("TOPRIGHT", content, "TOPRIGHT", -4, -84)
    tabLine:SetHeight(1)

    local tabContent = CreateFrame("Frame", nil, content)
    tabContent:SetPoint("TOPLEFT", content, "TOPLEFT", 9, -90)
    tabContent:SetPoint("BOTTOMRIGHT", content, "BOTTOMRIGHT", -13, 3)
    local tabWidth = width - 22
    local tabHeight = height - 93

    if UI.unitTab == "categories" then
        BuildCategoriesTab(tabContent, tabWidth, tabHeight)
    else
        BuildSettingsTab(tabContent, tabWidth, tabHeight)
    end
end

local function BuildSpellsPage(content, width, height)
    local title = CreateFS(content, 22, C.goldBright, L["Custom Spells"], "OUTLINE")
    title:SetPoint("TOPLEFT", content, "TOPLEFT", 20, -14)

    local card = CreatePanel(content, "card_bg", SLICE.card, "BACKGROUND", 0)
    card:SetPoint("TOPLEFT", content, "TOPLEFT", 20, -52)
    card:SetPoint("TOPRIGHT", content, "TOPRIGHT", -20, -52)
    card:SetHeight(330)

    local heading = CreateFS(card, 14, C.gold, L["Add custom spell"])
    heading:SetPoint("TOPLEFT", card, "TOPLEFT", 18, -16)

    local function AddField(labelText, yOffset, widthVal, key, placeholder)
        local label = CreateFS(card, 12, C.muted, labelText)
        label:SetPoint("TOPLEFT", card, "TOPLEFT", 18, yOffset)
        local box = CreateEditBox(card, widthVal, 34, {
            text = addSpellData[key] or "",
            maxLetters = 16,
            onChange = function(value)
                addSpellData[key] = value
            end,
        })
        box:SetPoint("TOPLEFT", card, "TOPLEFT", 18, yOffset - 20)
        return box
    end

    AddField(L["Spell ID"], -48, 240, "spellID")
    AddField(L["Parent spellID (optional)"], -118, 240, "parent")

    local catLabel = CreateFS(card, 12, C.muted, L["Category"])
    catLabel:SetPoint("TOPLEFT", card, "TOPLEFT", 18, -188)
    local catItems = {}
    for _, name in ipairs(GetSortedCategories()) do
        catItems[#catItems + 1] = { key = name, text = DisplayCategory(name) }
    end
    local catDropdown = CreateDropdown(card, 280, 36, function()
        return catItems
    end, function()
        return addSpellData.category
    end, function(value)
        addSpellData.category = value
    end, { placeholder = L["Select category"] })
    catDropdown:SetPoint("TOPLEFT", card, "TOPLEFT", 18, -210)

    local add = CreateButton(card, L["Add spell"], "teal", 180, 38, function()
        AddCustomSpell()
    end)
    add:SetPoint("TOPLEFT", card, "TOPLEFT", 18, -266)
end

local function BuildProfilesPage(content, width, height)
    local title = CreateFS(content, 22, C.goldBright, L["Profiles"], "OUTLINE")
    title:SetPoint("TOPLEFT", content, "TOPLEFT", 20, -14)

    local currentCard = CreatePanel(content, "card_bg", SLICE.card, "BACKGROUND", 0)
    currentCard:SetPoint("TOPLEFT", content, "TOPLEFT", 20, -52)
    currentCard:SetPoint("TOPRIGHT", content, "TOPRIGHT", -20, -52)
    currentCard:SetHeight(112)
    local currentHeading = CreateFS(currentCard, 14, C.gold, L["Current profile"])
    currentHeading:SetPoint("TOPLEFT", currentCard, "TOPLEFT", 18, -14)
    local currentDesc = CreateFS(currentCard, 12, C.muted, L["Select the active profile for BigAuras."])
    currentDesc:SetPoint("TOPLEFT", currentCard, "TOPLEFT", 18, -36)
    local profileItems = {}
    for _, name in ipairs(GetProfiles()) do
        profileItems[#profileItems + 1] = { key = name, text = name }
    end
    local profileDropdown = CreateDropdown(currentCard, 300, 36, function()
        return profileItems
    end, function()
        return BigAuras.db:GetCurrentProfile()
    end, function(value)
        SwitchProfile(value)
    end)
    profileDropdown:SetPoint("TOPLEFT", currentCard, "TOPLEFT", 18, -62)

    local newCard = CreatePanel(content, "card_bg", SLICE.card, "BACKGROUND", 0)
    newCard:SetPoint("TOPLEFT", content, "TOPLEFT", 20, -176)
    newCard:SetPoint("TOPRIGHT", content, "TOPRIGHT", -20, -176)
    newCard:SetHeight(142)
    local newHeading = CreateFS(newCard, 14, C.gold, L["Create profile from current"])
    newHeading:SetPoint("TOPLEFT", newCard, "TOPLEFT", 18, -14)
    local newDesc = CreateFS(newCard, 12, C.muted, L["Copies the current profile into a new named profile."])
    newDesc:SetPoint("TOPLEFT", newCard, "TOPLEFT", 18, -36)
    local newName = ""
    local newInput = CreateEditBox(newCard, 280, 34, {
        maxLetters = 40,
        onChange = function(value)
            newName = value
        end,
    })
    newInput:SetPoint("TOPLEFT", newCard, "TOPLEFT", 18, -62)
    local createButton = CreateButton(newCard, L["Create"], "teal", 150, 36, function()
        local name = strtrim(newName or "")
        if not name or name == "" then
            BigAuras:Print(L["Enter a profile name first."])
            return
        end
        local existing = {}
        for _, profileName in ipairs(GetProfiles()) do
            existing[profileName] = true
        end
        if existing[name] then
            BigAuras:Print(L["Profile already exists."])
            return
        end
        local db = BigAuras.db
        local snapshot = DeepCopy(db.profile)
        db:SetProfile(name)
        for key in pairs(db.profile) do
            db.profile[key] = nil
        end
        for key, value in pairs(snapshot) do
            db.profile[key] = DeepCopy(value)
        end
        RefreshFramesForProfile()
        BigAuras:Print(L["Created profile: "] .. name)
        UI:Refresh()
    end)
    createButton:SetPoint("TOPLEFT", newCard, "TOPLEFT", 314, -62)

    local copyCard = CreatePanel(content, "card_bg", SLICE.card, "BACKGROUND", 0)
    copyCard:SetPoint("TOPLEFT", content, "TOPLEFT", 20, -330)
    copyCard:SetPoint("TOPRIGHT", content, "TOPRIGHT", -20, -330)
    copyCard:SetHeight(126)
    local copyHeading = CreateFS(copyCard, 14, C.gold, L["Copy from profile"])
    copyHeading:SetPoint("TOPLEFT", copyCard, "TOPLEFT", 18, -14)
    local copyDesc = CreateFS(copyCard, 12, C.muted, L["Copies another profile into the current profile."])
    copyDesc:SetPoint("TOPLEFT", copyCard, "TOPLEFT", 18, -36)
    local copySource = nil
    local copyDropdown = CreateDropdown(copyCard, 280, 36, function()
        return GetProfileItems(true)
    end, function()
        return copySource
    end, function(value)
        copySource = value
    end, { placeholder = L["Select profile"] })
    copyDropdown:SetPoint("TOPLEFT", copyCard, "TOPLEFT", 18, -62)
    local copyButton = CreateButton(copyCard, L["Copy"], "dark", 150, 36, function()
        if not copySource or copySource == "" then
            BigAuras:Print(L["Select a profile to copy."])
            return
        end
        local ok, err = pcall(function()
            BigAuras.db:CopyProfile(copySource)
        end)
        if not ok then
            BigAuras:Print(L["Could not copy profile: "] .. tostring(err))
            return
        end
        RefreshFramesForProfile()
        BigAuras:Print(L["Copied profile into current: "] .. copySource)
        UI:Refresh()
    end)
    copyButton:SetPoint("TOPLEFT", copyCard, "TOPLEFT", 314, -62)

    local deleteCard = CreatePanel(content, "card_bg", SLICE.card, "BACKGROUND", 0)
    deleteCard:SetPoint("TOPLEFT", content, "TOPLEFT", 20, -468)
    deleteCard:SetPoint("TOPRIGHT", content, "TOPRIGHT", -20, -468)
    deleteCard:SetHeight(126)
    local deleteHeading = CreateFS(deleteCard, 14, C.gold, L["Reset / delete profile"])
    deleteHeading:SetPoint("TOPLEFT", deleteCard, "TOPLEFT", 18, -14)
    local resetButton = CreateButton(deleteCard, L["Reset profile"], "dark", 180, 36, function()
        if InCombatLockdown() then
            BigAuras:Print(L["Must leave combat to reset the profile."])
            return
        end
        BigAuras.db:ResetProfile()
        RefreshFramesForProfile()
        BigAuras:Print(L["Profile reset."])
        UI:Refresh()
    end)
    resetButton:SetPoint("TOPLEFT", deleteCard, "TOPLEFT", 18, -48)

    local deleteSource = nil
    local deleteDropdown = CreateDropdown(deleteCard, 240, 36, function()
        return GetProfileItems(true)
    end, function()
        return deleteSource
    end, function(value)
        deleteSource = value
    end, { placeholder = L["Profile to delete"] })
    deleteDropdown:SetPoint("TOPLEFT", deleteCard, "TOPLEFT", 376, -48)
    local deleteButton = CreateButton(deleteCard, L["Delete"], "red", 110, 36, function()
        if not deleteSource or deleteSource == "" then
            BigAuras:Print(L["Select a profile to delete."])
            return
        end
        local ok, err = pcall(function()
            BigAuras.db:DeleteProfile(deleteSource, true)
        end)
        if not ok then
            BigAuras:Print(L["Could not delete profile: "] .. tostring(err))
            return
        end
        deleteSource = nil
        BigAuras:Print(L["Deleted profile."])
        UI:Refresh()
    end)
    deleteButton:SetPoint("TOPLEFT", deleteCard, "TOPRIGHT", -18 - 110, -48)
end

-- ---------------------------------------------------------------------------
-- UI controller
-- ---------------------------------------------------------------------------

UI = {
    page = "units",
    unit = "player",
    unitTab = "settings",
    expanded = {},
    frame = nil,
}

function UI:CloseAllMenus()
    CloseAllDropdowns()
end

function UI:UpdateLayout()
    local frame = self.frame
    if not frame then
        return
    end
    local content = frame.mainContent
    local panel = frame.contentPanel
    content:ClearAllPoints()
    panel:ClearAllPoints()
    if self.page == "units" then
        frame.unitColumn:Show()
        panel:SetPoint("TOPLEFT", frame, "TOPLEFT", 385, -54)
        panel:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -30, 66)
        content:SetPoint("TOPLEFT", frame, "TOPLEFT", 385, -54)
        content:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -30, 66)
    else
        frame.unitColumn:Hide()
        panel:SetPoint("TOPLEFT", frame, "TOPLEFT", 190, -54)
        panel:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -30, 66)
        content:SetPoint("TOPLEFT", frame, "TOPLEFT", 190, -54)
        content:SetPoint("BOTTOMRIGHT", frame, "BOTTOMRIGHT", -30, 66)
    end
end

function UI:UpdateNav()
    local frame = self.frame
    if not frame then
        return
    end
    for id, button in pairs(frame.navButtons) do
        button:SetActive(id == self.page)
    end
end

function UI:UpdateUnitRows()
    local frame = self.frame
    if not frame then
        return
    end
    for unit, row in pairs(frame.unitRows) do
        if unit == self.unit then
            row.bg:SetTexture(TEX .. "unit_row_active")
            row.bg:Show()
            SetColor(row.label, C.text)
            if row.hint then
                SetColor(row.hint, { 0.82, 0.86, 0.88, 1 })
            end
        else
            row.bg:Hide()
            SetColor(row.label, C.text)
            if row.hint then
                SetColor(row.hint, C.muted)
            end
        end
    end
end

function UI:Refresh()
    local frame = self.frame
    if not frame then
        frame = CreateWindow()
    end
    CloseAllDropdowns()
    self:UpdateLayout()
    self:UpdateNav()
    self:UpdateUnitRows()

    local content = frame.mainContent
    CloseAllDropdowns()
    ClearChildren(content)
    local width = self.page == "units" and 665 or 860
    local height = 712 - 54 - 66
    if self.page == "general" then
        BuildGeneralPage(content, width, height)
    elseif self.page == "spells" then
        BuildSpellsPage(content, width, height)
    elseif self.page == "profiles" then
        BuildProfilesPage(content, width, height)
    else
        BuildUnitsPage(content, width, height)
    end
end

function UI:ShowPage(page)
    self.page = page
    if page ~= "units" then
        self.pendingScrollOffset = nil
    end
    self:Refresh()
end

function UI:SelectUnit(unit)
    self.unit = unit
    self.pendingScrollOffset = nil
    self:Refresh()
end

function UI:RefreshScrollPosition(offset)
    self.pendingScrollOffset = offset or 0
    self:Refresh()
end

function UI:Open()
    if not self.frame then
        self:Refresh()
    else
        self:Refresh()
    end
    self.frame:Show()
    self.frame:Raise()
end

function UI:Close()
    if self.frame then
        self.frame:Hide()
    end
end

function UI:Toggle()
    if self.frame and self.frame:IsShown() then
        self:Close()
    else
        self:Open()
    end
end

function Config:OnInitialize()
    RefreshFramesForProfile()

    local LDB = LibStub("LibDataBroker-1.1"):NewDataObject("BigAuras", {
        type = "launcher",
        icon = "Interface\\AddOns\\BigAuras\\logo",
        OnTooltipShow = function(tooltip)
            tooltip:AddLine("BigAuras")
        end,
        OnClick = function()
            if UI then
                UI:Toggle()
            end
        end,
    })

    BigAuras.icon = LibStub("LibDBIcon-1.0")
    BigAuras.icon:Register("BigAuras", LDB, BigAuras.db.profile.minimap)
end

SLASH_BIGAURAS1 = "/bigauras"
SLASH_BIGAURAS2 = "/biga"
SlashCmdList["BIGAURAS"] = function(msg)
    msg = string.lower(msg or "")
    if msg == "ui" or msg == "" then
        if UI then
            UI:Open()
        end
    end
end

BigAuras.UI = UI
