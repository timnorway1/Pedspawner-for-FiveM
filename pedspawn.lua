-- qb-pedspawn.lua
-- Spawner en PED automatisk på et vector4 når scriptet starter
-- Default ped er Trevor ("player_zero")

local spawnCoords = vector4(456.93, 5571.99, 780.18, 105.15) -- Endre til ønsket vec4
local defaultPedModel = "csb_johnny_guns" -- Trevor

-- Funksjon for å laste modell
local function loadModel(model)
    local hash = GetHashKey(model)
    RequestModel(hash)
    while not HasModelLoaded(hash) do
        Wait(10)
    end
    return hash
end

-- Funksjon for å spawn ped
local function spawnPed(model, coords)
    local pedHash = loadModel(model)
    local ped = CreatePed(4, pedHash, coords.x, coords.y, coords.z, coords.w, false, true)
    SetEntityAsMissionEntity(ped, true, true)
    SetBlockingOfNonTemporaryEvents(ped, true)
    FreezeEntityPosition(ped, true) -- Ped står stille
    return ped
end

-- Når client starter, spawn ped automatisk
CreateThread(function()
    spawnPed(defaultPedModel, spawnCoords)
    print("PED spawnet automatisk på coords: " .. tostring(spawnCoords))
end)