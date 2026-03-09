--[[
  BADDIES DUMPER — run this FIRST in Xeno
  It will print ALL remotes, values, attributes, and tools
  so we can hardcode the real names into the main script.
  
  INSTRUCTIONS:
  1. Run this in Xeno while in the Baddies game
  2. Open the developer console (F9) or check output
  3. Screenshot / copy everything and send it
]]

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local plr = Players.LocalPlayer

local out = {}
local function log(s) table.insert(out, s) print(s) end

log("===== BADDIES DUMPER =====")
log("")

-- 1. ALL REMOTES IN REPLICATEDSTORAGE
log("--- REMOTES (ReplicatedStorage) ---")
for _, v in pairs(RS:GetDescendants()) do
    if v:IsA("RemoteEvent") or v:IsA("RemoteFunction") or v:IsA("BindableEvent") then
        log(v.ClassName .. " | PATH: " .. v:GetFullName())
    end
end

log("")
log("--- REMOTES (Workspace) ---")
for _, v in pairs(game.Workspace:GetDescendants()) do
    if v:IsA("RemoteEvent") or v:IsA("RemoteFunction") then
        log(v.ClassName .. " | PATH: " .. v:GetFullName())
    end
end

-- 2. CHARACTER VALUES (stamina, recovery, etc)
log("")
log("--- CHARACTER VALUES ---")
local char = plr.Character
if char then
    for _, v in pairs(char:GetDescendants()) do
        if v:IsA("NumberValue") or v:IsA("IntValue") or v:IsA("BoolValue") or v:IsA("StringValue") then
            log(v.ClassName .. " | Name: " .. v.Name .. " | Value: " .. tostring(v.Value) .. " | Path: " .. v:GetFullName())
        end
    end
    
    -- Attributes on character
    log("")
    log("--- CHARACTER ATTRIBUTES ---")
    local attrs = char:GetAttributes()
    for k, v in pairs(attrs) do
        log("Attr: " .. k .. " = " .. tostring(v))
    end
    
    -- Humanoid attributes
    local hum = char:FindFirstChildOfClass("Humanoid")
    if hum then
        log("")
        log("--- HUMANOID ATTRIBUTES ---")
        local hattrs = hum:GetAttributes()
        for k, v in pairs(hattrs) do
            log("HumAttr: " .. k .. " = " .. tostring(v))
        end
        log("WalkSpeed: " .. hum.WalkSpeed)
        log("JumpPower: " .. hum.JumpPower)
        log("Health: " .. hum.Health .. "/" .. hum.MaxHealth)
    end
end

-- 3. TOOLS IN BACKPACK
log("")
log("--- TOOLS (Backpack + Equipped) ---")
local bp = plr:FindFirstChild("Backpack")
if bp then
    for _, v in pairs(bp:GetChildren()) do
        log("Tool: " .. v.Name)
        -- Check for remotes inside tool
        for _, child in pairs(v:GetDescendants()) do
            if child:IsA("RemoteEvent") or child:IsA("RemoteFunction") or child:IsA("BindableEvent") then
                log("  -> " .. child.ClassName .. ": " .. child:GetFullName())
            end
        end
    end
end
-- Equipped tool
if char then
    local tool = char:FindFirstChildOfClass("Tool")
    if tool then
        log("EQUIPPED: " .. tool.Name)
        for _, child in pairs(tool:GetDescendants()) do
            if child:IsA("RemoteEvent") or child:IsA("RemoteFunction") or child:IsA("Script") or child:IsA("LocalScript") then
                log("  -> " .. child.ClassName .. ": " .. child:GetFullName())
            end
        end
    end
end

-- 4. PLAYERGUI values (stamina/recovery bars often live here)
log("")
log("--- PLAYERGUI VALUES ---")
local pg = plr:FindFirstChild("PlayerGui")
if pg then
    for _, v in pairs(pg:GetDescendants()) do
        if v:IsA("NumberValue") or v:IsA("IntValue") or v:IsA("BoolValue") then
            log(v.ClassName .. " | " .. v.Name .. " = " .. tostring(v.Value) .. " | " .. v:GetFullName())
        end
    end
end

-- 5. LEADERSTATS
log("")
log("--- LEADERSTATS ---")
local ls = plr:FindFirstChild("leaderstats")
if ls then
    for _, v in pairs(ls:GetChildren()) do
        log(v.Name .. " = " .. tostring(v.Value))
    end
end

-- 6. plr children (data values)
log("")
log("--- PLAYER VALUES ---")
for _, v in pairs(plr:GetChildren()) do
    if v:IsA("NumberValue") or v:IsA("IntValue") or v:IsA("BoolValue") or v:IsA("StringValue") or v:IsA("Folder") then
        log(v.ClassName .. " | " .. v.Name)
        if v:IsA("Folder") then
            for _, c in pairs(v:GetChildren()) do
                log("  -> " .. c.ClassName .. ": " .. c.Name .. " = " .. tostring(pcall(function() return c.Value end) and c.Value or "?"))
            end
        end
    end
end

log("")
log("===== DUMP COMPLETE — copy everything above =====")

-- Also put it in a GUI so its easy to copy
local sg = Instance.new("ScreenGui", game:GetService("CoreGui"))
sg.Name = "DumperGUI" sg.ResetOnSpawn = false sg.DisplayOrder = 9999
local bg = Instance.new("Frame", sg) bg.Size = UDim2.new(0,700,0,500) bg.Position = UDim2.new(0.5,-350,0.5,-250) bg.BackgroundColor3 = Color3.fromRGB(10,10,10) bg.BorderSizePixel=0 bg.Active=true bg.Draggable=true
local corner = Instance.new("UICorner", bg) corner.CornerRadius = UDim.new(0,12)
local title = Instance.new("TextLabel", bg) title.Size=UDim2.new(1,0,0,30) title.BackgroundColor3=Color3.fromRGB(200,0,80) title.Text="💅 BADDIES DUMPER — Copy this output!" title.TextColor3=Color3.fromRGB(255,255,255) title.Font=Enum.Font.GothamBlack title.TextSize=13 title.BorderSizePixel=0
local corner2=Instance.new("UICorner",title) corner2.CornerRadius=UDim.new(0,8)
local close=Instance.new("TextButton",bg) close.Size=UDim2.new(0,28,0,28) close.Position=UDim2.new(1,-32,0,1) close.BackgroundColor3=Color3.fromRGB(255,50,50) close.Text="✕" close.TextColor3=Color3.fromRGB(255,255,255) close.Font=Enum.Font.GothamBold close.TextSize=12 close.BorderSizePixel=0
Instance.new("UICorner",close).CornerRadius=UDim.new(0,6)
close.MouseButton1Click:Connect(function() sg:Destroy() end)
local box = Instance.new("TextBox", bg) box.Size=UDim2.new(1,-20,1,-40) box.Position=UDim2.new(0,10,0,35) box.BackgroundColor3=Color3.fromRGB(20,20,20) box.TextColor3=Color3.fromRGB(200,255,200) box.Font=Enum.Font.Code box.TextSize=10 box.Text=table.concat(out,"\n") box.TextWrapped=true box.ClearTextOnFocus=false box.MultiLine=true box.TextXAlignment=Enum.TextXAlignment.Left box.TextYAlignment=Enum.TextYAlignment.Top box.BorderSizePixel=0
Instance.new("UICorner",box).CornerRadius=UDim.new(0,8)
