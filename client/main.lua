local Visuals = CleanLights.Visuals
local isReady = false
local reapplyPending = false

local LOCAL_REAPPLY_EVENTS = {
    'playerSpawned',
}

local NET_REAPPLY_EVENTS = {
    'QBCore:Client:OnPlayerLoaded',
    'esx:playerLoaded',
    'qbx_medical:client:playerRevived',
    'hospital:client:Revive',
}

---@param delayMs? integer
local function scheduleReapply(delayMs)
    if not isReady or reapplyPending or Visuals.GetActivePreset() == 'default' then return end
    reapplyPending = true
    SetTimeout(delayMs or 1500, function()
        reapplyPending = false
        local current = Visuals.GetActivePreset()
        if current ~= 'default' then
            Visuals.ApplyPreset(current)
        end
    end)
end

---@param intervalMs integer
local function runForceReapplyLoop(intervalMs)
    while true do
        Wait(intervalMs)
        local active = Visuals.GetActivePreset()
        if active ~= 'default' then
            Visuals.ApplyPreset(active)
        end
    end
end

---@param intervalMs integer
local function runStateWatcherLoop(intervalMs)
    local ped = PlayerPedId()
    local lastInterior = ped ~= 0 and GetInteriorFromEntity(ped) or 0
    local wasCutscene = IsCutscenePlaying() == true

    while true do
        Wait(intervalMs)
        local active = Visuals.GetActivePreset()
        if active ~= 'default' then
            ped = PlayerPedId()
            local curInterior = ped ~= 0 and GetInteriorFromEntity(ped) or 0
            local inCutscene = IsCutscenePlaying() == true

            local changedInterior = curInterior ~= lastInterior
            local exitedCutscene = wasCutscene and not inCutscene
            lastInterior = curInterior
            wasCutscene = inCutscene

            if changedInterior or exitedCutscene then
                scheduleReapply(600)
            elseif Visuals.HasDrifted() then
                Visuals.ApplyPreset(active)
            end
        end
    end
end

CreateThread(function()
    while not NetworkIsSessionStarted() do
        Wait(250)
    end
    Wait(1500)

    local targetPreset = Visuals.IsValidPreset(Config.DefaultPreset) and Config.DefaultPreset or 'off'
    Visuals.SnapshotOriginals()
    Visuals.ApplyPreset(targetPreset)
    isReady = true

    local forceInterval = tonumber(Config.ReapplyIntervalMs) or 0
    if forceInterval > 0 then
        runForceReapplyLoop(forceInterval)
        return
    end

    local watchInterval = tonumber(Config.StateCheckIntervalMs) or 0
    if watchInterval > 0 then
        runStateWatcherLoop(watchInterval)
    end
end)

for i = 1, #LOCAL_REAPPLY_EVENTS do
    AddEventHandler(LOCAL_REAPPLY_EVENTS[i], function()
        scheduleReapply(1500)
    end)
end

for i = 1, #NET_REAPPLY_EVENTS do
    RegisterNetEvent(NET_REAPPLY_EVENTS[i], function()
        scheduleReapply(1500)
    end)
end

AddEventHandler('onResourceStop', function(resName)
    if resName ~= GetCurrentResourceName() then return end
    Visuals.RestoreOriginals()
end)

exports('GetActivePreset', function()
    return Visuals.GetActivePreset()
end)

exports('SetPreset', function(presetName)
    return Visuals.ApplyPreset(presetName)
end)
