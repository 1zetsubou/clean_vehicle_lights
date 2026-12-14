CleanLights = CleanLights or {}

local Visuals = {}
CleanLights.Visuals = Visuals

local originalValues = {}
local activePreset = 'default'
local sentinelKey = nil
local sentinelValue = nil

---@return string[]
local function collectManagedKeys()
    local seen = {}
    local keys = {}

    local function registerKeys(tbl)
        if type(tbl) ~= 'table' then return end
        for k in pairs(tbl) do
            if not seen[k] then
                seen[k] = true
                keys[#keys + 1] = k
            end
        end
    end

    registerKeys(Config.FallbackDefaults)
    if type(Config.Presets) == 'table' then
        for _, entries in pairs(Config.Presets) do
            registerKeys(entries)
        end
    end

    return keys
end

local managedKeys = collectManagedKeys()

---@param key string
local function captureOriginal(key)
    if originalValues[key] ~= nil then return end

    if type(GetVisualSettingFloat) == 'function' then
        local ok, val = pcall(GetVisualSettingFloat, key)
        if ok and type(val) == 'number' then
            originalValues[key] = val
            return
        end
    end

    local fb = Config.FallbackDefaults and Config.FallbackDefaults[key]
    if type(fb) == 'number' then
        originalValues[key] = fb
    end
end

function Visuals.SnapshotOriginals()
    for i = 1, #managedKeys do
        captureOriginal(managedKeys[i])
    end
end

function Visuals.RestoreOriginals()
    sentinelKey = nil
    sentinelValue = nil
    if type(SetVisualSettingFloat) ~= 'function' then return end
    for i = 1, #managedKeys do
        local key = managedKeys[i]
        local orig = originalValues[key]
        if type(orig) == 'number' then
            SetVisualSettingFloat(key, orig + 0.0)
        end
    end
end

---@param presetName any
---@return boolean
function Visuals.IsValidPreset(presetName)
    if presetName == 'default' then return true end
    return type(presetName) == 'string' and type(Config.Presets) == 'table' and type(Config.Presets[presetName]) == 'table'
end

---@return string
function Visuals.GetActivePreset()
    return activePreset
end

---@param presetName string
---@return boolean
function Visuals.ApplyPreset(presetName)
    if type(SetVisualSettingFloat) ~= 'function' then return false end
    if not Visuals.IsValidPreset(presetName) then return false end

    Visuals.SnapshotOriginals()
    activePreset = presetName

    if presetName == 'default' then
        Visuals.RestoreOriginals()
        return true
    end

    local preset = Config.Presets[presetName]
    sentinelKey = nil
    sentinelValue = nil

    for key, spec in pairs(preset) do
        local target = type(spec) == 'table' and tonumber(spec.value) or tonumber(spec)
        if target then
            local finalVal = target
            if Config.PreserveHigherEmissive and type(spec) == 'table' and spec.emissive == true then
                local orig = originalValues[key]
                if type(orig) == 'number' and orig > finalVal then
                    finalVal = orig
                end
            end
            local floatVal = finalVal + 0.0
            SetVisualSettingFloat(key, floatVal)

            -- Prefer non-emissive corona key as the drift detection sentinel
            if not sentinelKey or (key == 'misc.coronas.sizeScaleGlobal') then
                sentinelKey = key
                sentinelValue = floatVal
            end
        end
    end

    return true
end

---Quick 1-key sentinel check to detect if GTA engine or another script reset visualsettings.dat.
---@return boolean
function Visuals.HasDrifted()
    if activePreset == 'default' or not sentinelKey or type(sentinelValue) ~= 'number' then
        return false
    end
    if type(GetVisualSettingFloat) ~= 'function' then
        return false
    end

    local ok, liveVal = pcall(GetVisualSettingFloat, sentinelKey)
    if not ok or type(liveVal) ~= 'number' then
        return false
    end
    return math.abs(liveVal - sentinelValue) > 0.001
end
