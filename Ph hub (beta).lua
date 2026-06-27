-- [[ PH HUB - PRODUCTION CODE ]] --
-- Base language: Luau (Roblox Studio)
-- UI Framework: Kavo UI (BloodTheme - Fire & Dark)

-- 1. LOAD UI LIBRARY
local Kavo = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()
local Window = Kavo.CreateLib("🔥 PH HUB | [NO KEY] 🔥", "BloodTheme")

-- 2. CREATE TABS & SECTIONS
local MainTab = Window:NewTab("Blox Fruit")
local MainSection = MainTab:NewSection("⚡ Script Activation")

local UtilTab = Window:NewTab("Utilities")
local UtilSection = UtilTab:NewSection("🛠️ System Optimization")

-- 3. PROGRAMMING BUTTON LOGIC

-- Button: Execute GravityHub
MainSection:NewButton("Execute GravityHub", "Runs the requested Blox Fruit script", function()
    local success, err = pcall(function()
        -- Calls the external source code provided by user
        loadstring(game:HttpGet("https://raw.githubusercontent.com/Dev-GravityHub/BloxFruit/refs/heads/main/Main.lua"))()
    end)
    
    -- Error handling if the script fails to load
    if not success then
        warn("PH HUB Error: Cannot load GravityHub -> " .. tostring(err))
    end
end)

-- Button: FPS Boost (Reduces lag)
UtilSection:NewButton("Enable FPS Boost", "Changes part materials to smooth plastic", function()
    local workspace = game:GetService("Workspace")
    for _, object in pairs(workspace:GetDescendants()) do
        if object:IsA("BasePart") and not object:IsA("MeshPart") then
            object.Material = Enum.Material.SmoothPlastic
        end
    end
end)

-- Button: Clear Fog (Enhances visibility)
UtilSection:NewButton("Clear Fog", "Destroys game atmosphere and fog", function()
    local lighting = game:GetService("Lighting")
    lighting.FogEnd = 999999
    if lighting:FindFirstChild("Atmosphere") then
        lighting.Atmosphere:Destroy()
    end
end)
