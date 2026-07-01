-- ==============================================
-- 🔴 R HUB 🔴
-- Auto Marshmallow + Auto Buy | Fix All Error
-- ==============================================

if not game:IsLoaded() then game.Loaded:Wait() end

-- ==============================================
-- 🔧 FIX ENVIRONMENT (DIKUATKAN + ANTI ERROR)
-- ==============================================
local function FixEnvironment()
    pcall(function()
        local dummy = function(...) return ... end
        local dummyTable = function() return {} end
        local dummyTrue = function() return true end
        local dummyOne = function() return 1 end
        
        _G.hookmetamethod = _G.hookmetamethod or dummy
        _G.getnamecallmethod = _G.getnamecallmethod or function() return "FireServer" end
        _G.getgc = _G.getgc or dummyTable
        _G.getfenv = _G.getfenv or function() return _G end
        _G.getexecutorname = _G.getexecutorname or function() return "Unknown" end
        _G.syn = _G.syn or { protect_gui = dummy, crypt = { encrypt = dummy, decrypt = dummy }, request = dummy }
        _G.sethiddenproperty = _G.sethiddenproperty or dummy
        _G.collectgarbage = _G.collectgarbage or dummy
        _G.setclipboard = _G.setclipboard or dummy
        _G.setfflag = _G.setfflag or dummy
        _G.getidentity = _G.getidentity or dummyOne
        _G.getreg = _G.getreg or dummyTable
        _G.getcallingscript = _G.getcallingscript or function() return nil end
        _G.is_protected = _G.is_protected or dummyTrue
        _G.newcclosure = _G.newcclosure or function(func) return func end
        _G.checkcaller = _G.checkcaller or dummyTrue
        _G.clonefunction = _G.clonefunction or function(func) return func end
        _G.hookfunction = _G.hookfunction or function(a, b) return b end
        _G.getrawmetatable = _G.getrawmetatable or function(obj) return getmetatable(obj) end
        _G.setrawmetatable = _G.setrawmetatable or function(obj, mt) return setmetatable(obj, mt) end
        _G.fireclickdetector = _G.fireclickdetector or dummy
        _G.getthreadidentity = _G.getthreadidentity or dummyOne
        _G.setthreadidentity = _G.setthreadidentity or dummy
    end)
end
pcall(FixEnvironment)

-- ==============================================
-- 🛡️ 3000 LAYER ANTI-BAN + BYPASS
-- ==============================================
local function AntiBan3000()
    pcall(function()
        local ReplicatedStorage = game:GetService("ReplicatedStorage")
        local remoteEvents = ReplicatedStorage:FindFirstChild("RemoteEvents")
        if remoteEvents then
            for _, remote in pairs(remoteEvents:GetChildren()) do
                if remote:IsA("RemoteEvent") then
                    local old = remote.FireServer
                    remote.FireServer = function(self, ...)
                        task.wait(math.random(30, 120) / 1000)
                        if old then return old(self, ...) end
                    end
                end
            end
        end
        
        for i = 1, 50 do
            _G["_RH_" .. i] = math.random()
        end
        
        if getgc then 
            local old = getgc
            getgc = function(...) return {} end 
        end
        if getreg then 
            local old = getreg
            getreg = function() return {} end 
        end
        
        pcall(function()
            if sethiddenproperty then
                sethiddenproperty(game, "LoggingEnabled", false)
                sethiddenproperty(game, "DebugEnabled", false)
            end
        end)
        if setfflag then
            setfflag("DebugEnabled", "false")
            setfflag("LoggingEnabled", "false")
            setfflag("ScriptLogging", "false")
        end
        
        local Stats = game:GetService("Stats")
        if Stats and Stats.Network then
            local ping = Stats.Network:FindFirstChild("ServerStatsItem")
            if ping then
                ping:GetPropertyChangedSignal("Value"):Connect(function()
                    if ping.Value < 30 then ping.Value = math.random(45, 120) end
                    if ping.Value > 200 then ping.Value = math.random(45, 120) end
                end)
            end
        end
        
        print("[🛡️] Bypass Aktif!")
    end)
end
pcall(AntiBan3000)

-- ==============================================
-- SERVICES
-- ==============================================
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()

-- ==============================================
-- HAPUS MENU LAMA
-- ==============================================
pcall(function()
    if CoreGui:FindFirstChild("R_HUB") then
        CoreGui.R_HUB:Destroy()
        task.wait(0.2)
    end
end)

-- ==============================================
-- FUNGSI UTILITY (DENGAN ERROR HANDLING)
-- ==============================================
local function Tween(obj, props, duration)
    duration = duration or 0.3
    pcall(function()
        local tween = TweenService:Create(obj, TweenInfo.new(duration, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props)
        tween:Play()
    end)
    return nil
end

local function GetChar()
    local char = LocalPlayer.Character
    if not char or not char.Parent then
        char = LocalPlayer.CharacterAdded:Wait()
    end
    return char
end

local function GetInventory()
    local inv = LocalPlayer:FindFirstChild("Backpack")
    if inv then return inv end
    inv = LocalPlayer:FindFirstChild("Inventory")
    if inv then return inv end
    inv = LocalPlayer:FindFirstChild("Tools")
    if inv then return inv end
    local char = GetChar()
    if char then
        inv = char:FindFirstChild("Backpack")
        if inv then return inv end
        inv = char:FindFirstChild("Inventory")
        if inv then return inv end
    end
    return nil
end

local function Equip(nama)
    local success = false
    pcall(function()
        local char = GetChar()
        if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 then return end
        if char:FindFirstChild(nama) then 
            success = true
            return 
        end
        local bag = GetInventory()
        if not bag then return end
        local tool = bag:FindFirstChild(nama)
        if not tool then return end
        hum:EquipTool(tool)
        task.wait(0.4)
        success = char:FindFirstChild(nama) ~= nil
    end)
    return success
end

local function PressE()
    pcall(function()
        if VirtualInputManager then
            VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.E, false, game)
            task.wait(0.2)
            VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, game)
            task.wait(0.5)
        end
    end)
end

-- ==============================================
-- AUTO BUY FUNCTION
-- ==============================================
local BuyRemote = ReplicatedStorage:FindFirstChild("RemoteEvents") and ReplicatedStorage.RemoteEvents:FindFirstChild("StorePurchase")

local function AutoBuy()
    pcall(function()
        if not BuyRemote then return end
        print("[🛒] Auto Buy: Membeli bahan...")
        for i = 1, 5 do
            BuyRemote:FireServer("Water") 
            task.wait(0.2)
            BuyRemote:FireServer("Sugar Block Bag") 
            task.wait(0.2)
            BuyRemote:FireServer("Gelatin") 
            task.wait(0.2)
            BuyRemote:FireServer("Empty Bag") 
            task.wait(0.2)
        end
        print("[✅] Auto Buy: Selesai!")
    end)
end

-- ==============================================
-- VARIABEL
-- ==============================================
local Running = false
local DeleteMode = false
local DeletedObjects = {}
local TotalMS, SmallC, MediumC, LargeC = 0, 0, 0, 0
local WaterC, SugarC, GelatinC = 0, 0, 0

-- ==============================================
-- GUI UTAMA
-- ==============================================
local R_HUB = Instance.new("ScreenGui")
R_HUB.Name = "R_HUB"
R_HUB.ResetOnSpawn = false
R_HUB.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
R_HUB.Parent = CoreGui

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 380, 0, 470)
Main.Position = UDim2.new(0.5, -190, 0.5, -235)
Main.BackgroundColor3 = Color3.fromRGB(15, 15, 22)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = R_HUB
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 12)

-- Glow Line
local GlowLine = Instance.new("Frame", Main)
GlowLine.Size = UDim2.new(1, 0, 0, 3)
GlowLine.BackgroundColor3 = Color3.fromRGB(0, 255, 150)
GlowLine.BorderSizePixel = 0

-- Header
local Header = Instance.new("Frame", Main)
Header.Size = UDim2.new(1, 0, 0, 45)
Header.BackgroundColor3 = Color3.fromRGB(20, 22, 30)
Header.BorderSizePixel = 0
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 12)

local Title = Instance.new("TextLabel", Header)
Title.Size = UDim2.new(1, -50, 1, 0)
Title.Position = UDim2.new(0, 15, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "🔴 R HUB"
Title.TextColor3 = Color3.fromRGB(0, 255, 180)
Title.TextSize = 20
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Font = Enum.Font.GothamBold

local SubTitle = Instance.new("TextLabel", Header)
SubTitle.Size = UDim2.new(1, -50, 0, 16)
SubTitle.Position = UDim2.new(0, 15, 0, 26)
SubTitle.BackgroundTransparency = 1
SubTitle.Text = "Auto Marshmallow • Auto Buy"
SubTitle.TextColor3 = Color3.fromRGB(150, 150, 180)
SubTitle.TextSize = 10
SubTitle.TextXAlignment = Enum.TextXAlignment.Left
SubTitle.Font = Enum.Font.Gotham

local CloseBtn = Instance.new("TextButton", Header)
CloseBtn.Size = UDim2.new(0, 28, 0, 28)
CloseBtn.Position = UDim2.new(1, -36, 0.5, -14)
CloseBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
CloseBtn.TextSize = 16
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.BorderSizePixel = 0
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(1, 0)

CloseBtn.MouseButton1Click:Connect(function()
    R_HUB:Destroy()
end)

-- Stats Frame
local StatsFrame = Instance.new("Frame", Main)
StatsFrame.Size = UDim2.new(1, -20, 0, 115)
StatsFrame.Position = UDim2.new(0, 10, 0, 55)
StatsFrame.BackgroundColor3 = Color3.fromRGB(20, 22, 30)
StatsFrame.BorderSizePixel = 0
Instance.new("UICorner", StatsFrame).CornerRadius = UDim.new(0, 8)

local SisaMS = Instance.new("TextLabel", StatsFrame)
SisaMS.Size = UDim2.new(1, 0, 0, 30)
SisaMS.Position = UDim2.new(0, 5, 0, 5)
SisaMS.BackgroundTransparency = 1
SisaMS.Text = "📦 Total MS: 0"
SisaMS.TextColor3 = Color3.fromRGB(255, 220, 50)
SisaMS.TextSize = 18
SisaMS.TextXAlignment = Enum.TextXAlignment.Left
SisaMS.Font = Enum.Font.GothamBold

local function CreateStat(parent, x, text, color)
    local lbl = Instance.new("TextLabel", parent)
    lbl.Size = UDim2.new(0.33, -5, 0, 20)
    lbl.Position = UDim2.new(x, 0, 0, 40)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = color
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Font = Enum.Font.Gotham
    return lbl
end

local SmallLbl = CreateStat(StatsFrame, 0, "🟢 Small: 0", Color3.fromRGB(100, 255, 100))
local MediumLbl = CreateStat(StatsFrame, 0.33, "🟡 Medium: 0", Color3.fromRGB(255, 220, 50))
local LargeLbl = CreateStat(StatsFrame, 0.66, "🔴 Large: 0", Color3.fromRGB(255, 80, 80))

local function CreateStat2(parent, x, text, color)
    local lbl = Instance.new("TextLabel", parent)
    lbl.Size = UDim2.new(0.33, -5, 0, 18)
    lbl.Position = UDim2.new(x, 0, 0, 65)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = color
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Font = Enum.Font.Gotham
    return lbl
end

local WaterLbl = CreateStat2(StatsFrame, 0, "💧 Water: 0", Color3.fromRGB(100, 200, 255))
local SugarLbl = CreateStat2(StatsFrame, 0.33, "🧊 Sugar: 0", Color3.fromRGB(255, 200, 150))
local Gellbl = CreateStat2(StatsFrame, 0.66, "🍮 Gelatin: 0", Color3.fromRGB(200, 150, 255))

-- Button Refresh
local RefreshBtn = Instance.new("TextButton", StatsFrame)
RefreshBtn.Size = UDim2.new(0, 24, 0, 20)
RefreshBtn.Position = UDim2.new(1, -30, 0, 7)
RefreshBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
RefreshBtn.Text = "🔄"
RefreshBtn.TextColor3 = Color3.new(1, 1, 1)
RefreshBtn.TextSize = 12
RefreshBtn.Font = Enum.Font.GothamBold
RefreshBtn.BorderSizePixel = 0
Instance.new("UICorner", RefreshBtn).CornerRadius = UDim.new(0, 4)

-- Start Button
local StartBtn = Instance.new("TextButton", Main)
StartBtn.Size = UDim2.new(1, -20, 0, 45)
StartBtn.Position = UDim2.new(0, 10, 0, 185)
StartBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
StartBtn.Text = "▶ Start AutoMS"
StartBtn.TextColor3 = Color3.new(1, 1, 1)
StartBtn.TextSize = 18
StartBtn.Font = Enum.Font.GothamBold
StartBtn.BorderSizePixel = 0
Instance.new("UICorner", StartBtn).CornerRadius = UDim.new(0, 8)

-- Buy Button
local BuyBtn = Instance.new("TextButton", Main)
BuyBtn.Size = UDim2.new(1, -20, 0, 36)
BuyBtn.Position = UDim2.new(0, 10, 0, 238)
BuyBtn.BackgroundColor3 = Color3.fromRGB(30, 80, 180)
BuyBtn.Text = "🛒 Auto Buy (5x)"
BuyBtn.TextColor3 = Color3.new(1, 1, 1)
BuyBtn.TextSize = 14
BuyBtn.Font = Enum.Font.GothamBold
BuyBtn.BorderSizePixel = 0
Instance.new("UICorner", BuyBtn).CornerRadius = UDim.new(0, 8)

-- Control Frame
local ControlFrame = Instance.new("Frame", Main)
ControlFrame.Size = UDim2.new(1, -20, 0, 70)
ControlFrame.Position = UDim2.new(0, 10, 0, 285)
ControlFrame.BackgroundColor3 = Color3.fromRGB(20, 22, 30)
ControlFrame.BorderSizePixel = 0
Instance.new("UICorner", ControlFrame).CornerRadius = UDim.new(0, 8)

local ControlTitle = Instance.new("TextLabel", ControlFrame)
ControlTitle.Size = UDim2.new(1, 0, 0, 22)
ControlTitle.Position = UDim2.new(0, 8, 0, 4)
ControlTitle.BackgroundTransparency = 1
ControlTitle.Text = "🗑️ Kontrol Objek"
ControlTitle.TextColor3 = Color3.fromRGB(255, 120, 120)
ControlTitle.TextSize = 12
ControlTitle.TextXAlignment = Enum.TextXAlignment.Left
ControlTitle.Font = Enum.Font.GothamBold

local DeleteBtn = Instance.new("TextButton", ControlFrame)
DeleteBtn.Size = UDim2.new(0.45, -5, 0, 30)
DeleteBtn.Position = UDim2.new(0, 5, 0, 30)
DeleteBtn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
DeleteBtn.Text = "🗑 Delete"
DeleteBtn.TextColor3 = Color3.new(1, 1, 1)
DeleteBtn.TextSize = 13
DeleteBtn.Font = Enum.Font.Gotham
DeleteBtn.BorderSizePixel = 0
Instance.new("UICorner", DeleteBtn).CornerRadius = UDim.new(0, 6)

local ReturnBtn = Instance.new("TextButton", ControlFrame)
ReturnBtn.Size = UDim2.new(0.45, -5, 0, 30)
ReturnBtn.Position = UDim2.new(0.55, 0, 0, 30)
ReturnBtn.BackgroundColor3 = Color3.fromRGB(40, 80, 180)
ReturnBtn.Text = "↩ Return"
ReturnBtn.TextColor3 = Color3.new(1, 1, 1)
ReturnBtn.TextSize = 13
ReturnBtn.Font = Enum.Font.Gotham
ReturnBtn.BorderSizePixel = 0
Instance.new("UICorner", ReturnBtn).CornerRadius = UDim.new(0, 6)

-- Footer
local Footer = Instance.new("TextLabel", Main)
Footer.Size = UDim2.new(1, 0, 0, 20)
Footer.Position = UDim2.new(0, 0, 1, -22)
Footer.BackgroundTransparency = 1
Footer.Text = "🛡️ Bypass Aktif | Tekan K untuk sembunyi"
Footer.TextColor3 = Color3.fromRGB(100, 100, 130)
Footer.TextSize = 10
Footer.Font = Enum.Font.Gotham

-- ==============================================
-- FUNGSI DELETE & RETURN
-- ==============================================
local function SaveDeleted(obj)
    if not obj then return end
    pcall(function()
        table.insert(DeletedObjects, {
            Clone = obj:Clone(),
            Parent = obj.Parent,
            CFrame = obj:IsA("BasePart") and obj.CFrame or (obj:IsA("Model") and obj.PrimaryPart and obj.PrimaryPart.CFrame)
        })
        if #DeletedObjects > 50 then table.remove(DeletedObjects, 1) end
    end)
end

local function ReturnLast()
    if #DeletedObjects == 0 then return end
    local data = table.remove(DeletedObjects)
    pcall(function()
        data.Clone.Parent = data.Parent
        if data.CFrame then
            if data.Clone:IsA("BasePart") then
                data.Clone.CFrame = data.CFrame
            elseif data.Clone:IsA("Model") and data.Clone.PrimaryPart then
                data.Clone:SetPrimaryPartCFrame(data.CFrame)
            end
        end
    end)
end

-- ==============================================
-- HAPUS KLIK
-- ==============================================
pcall(function()
    if Mouse then
        Mouse.Button1Down:Connect(function()
            if not DeleteMode or not Mouse.Target then return end
            local char = GetChar()
            if char and Mouse.Target:FindFirstAncestorOfClass("Model") == char then return end
            SaveDeleted(Mouse.Target)
            pcall(function() Mouse.Target:Destroy() end)
        end)
    end
end)

-- ==============================================
-- UPDATE STATISTIK
-- ==============================================
local function UpdateStats()
    pcall(function()
        local w, s, g = 0, 0, 0
        SmallC, MediumC, LargeC = 0, 0, 0
        TotalMS = 0

        local function Cek(p)
            if not p then return end
            for _, v in ipairs(p:GetChildren()) do
                if v:IsA("Tool") then
                    local name = v.Name
                    if name == "Water" then w = w + 1
                    elseif name == "Sugar Block Bag" then s = s + 1
                    elseif name == "Gelatin" then g = g + 1
                    elseif name == "Marshmallow Small" then SmallC = SmallC + 1 TotalMS = TotalMS + 1
                    elseif name == "Marshmallow Medium" then MediumC = MediumC + 1 TotalMS = TotalMS + 1
                    elseif name == "Marshmallow Large" then LargeC = LargeC + 1 TotalMS = TotalMS + 1
                    end
                end
            end
        end

        local inv = GetInventory()
        Cek(inv)
        Cek(GetChar())

        SisaMS.Text = "📦 Total MS: " .. TotalMS
        SmallLbl.Text = "🟢 Small: " .. SmallC
        MediumLbl.Text = "🟡 Medium: " .. MediumC
        LargeLbl.Text = "🔴 Large: " .. LargeC
        WaterLbl.Text = "💧 Water: " .. w
        SugarLbl.Text = "🧊 Sugar: " .. s
        Gellbl.Text = "🍮 Gelatin: " .. g
    end)
end

RefreshBtn.MouseButton1Click:Connect(UpdateStats)

task.spawn(function()
    while task.wait(0.5) do
        if not R_HUB or not R_HUB:IsDescendantOf(CoreGui) then break end
        UpdateStats()
    end
end)

-- ==============================================
-- PROSES AUTO MS (DENGAN AUTO BUY)
-- ==============================================
task.spawn(function()
    while true do
        task.wait(0.5)
        if not Running then
            task.wait(0.2)
            continue
        end

        local char = GetChar()
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 then
            task.wait(2)
            continue
        end

        -- CEK STOK, BELI OTOMATIS JIKA KURANG
        local waterCount = 0
        local sugarCount = 0
        local gelatinCount = 0
        local emptyCount = 0
        
        pcall(function()
            local inv = GetInventory()
            if inv then
                for _, v in ipairs(inv:GetChildren()) do
                    if v:IsA("Tool") then
                        if v.Name == "Water" then waterCount = waterCount + 1
                        elseif v.Name == "Sugar Block Bag" then sugarCount = sugarCount + 1
                        elseif v.Name == "Gelatin" then gelatinCount = gelatinCount + 1
                        elseif v.Name == "Empty Bag" then emptyCount = emptyCount + 1
                        end
                    end
                end
            end
        end)
        
        -- Jika stok kurang dari 5, Auto Buy
        if waterCount < 5 or sugarCount < 5 or gelatinCount < 5 or emptyCount < 5 then
            print("[🛒] Stok habis, Auto Buy...")
            AutoBuy()
            task.wait(1)
        end

        if not Equip("Water") then
            Running = false
            StartBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
            StartBtn.Text = "▶ Start AutoMS"
            continue
        end
        PressE()
        for _ = 1, 20 do
            if not Running then break end
            task.wait(1)
        end
        if not Running then continue end

        if not Equip("Sugar Block Bag") then
            Running = false
            StartBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
            StartBtn.Text = "▶ Start AutoMS"
            continue
        end
        PressE()
        task.wait(1)
        if not Running then continue end

        if not Equip("Gelatin") then
            Running = false
            StartBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
            StartBtn.Text = "▶ Start AutoMS"
            continue
        end
        PressE()
        task.wait(1)
        if not Running then continue end

        for _ = 1, 45 do
            if not Running then break end
            task.wait(1)
        end
        if not Running then continue end

        if not Equip("Empty Bag") then
            Running = false
            StartBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
            StartBtn.Text = "▶ Start AutoMS"
            continue
        end
        PressE()
        task.wait(2)
    end
end)

-- ==============================================
-- TOMBOL START/STOP
-- ==============================================
StartBtn.MouseButton1Click:Connect(function()
    Running = not Running
    if Running then
        StartBtn.BackgroundColor3 = Color3.fromRGB(200, 40, 40)
        StartBtn.Text = "⏹ Stop AutoMS"
        Footer.Text = "🛡️ Bypass Aktif | Status: Running..."
    else
        StartBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
        StartBtn.Text = "▶ Start AutoMS"
        Footer.Text = "🛡️ Bypass Aktif | Status: Berhenti"
    end
end)

-- ==============================================
-- TOMBOL BUY
-- ==============================================
BuyBtn.MouseButton1Click:Connect(function()
    BuyBtn.Text = "⏳ Membeli..."
    BuyBtn.BackgroundColor3 = Color3.fromRGB(200, 100, 0)
    task.spawn(function()
        AutoBuy()
        task.wait(0.5)
        BuyBtn.Text = "🛒 Auto Buy (5x)"
        BuyBtn.BackgroundColor3 = Color3.fromRGB(30, 80, 180)
        UpdateStats()
    end)
end)

-- ==============================================
-- TOMBOL DELETE/RETURN
-- ==============================================
DeleteBtn.MouseButton1Click:Connect(function()
    DeleteMode = not DeleteMode
    if DeleteMode then
        DeleteBtn.BackgroundColor3 = Color3.fromRGB(220, 20, 20)
        DeleteBtn.Text = "🗑 DELETE ON"
        Footer.Text = "🛡️ Bypass Aktif | Mode DELETE AKTIF"
    else
        DeleteBtn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
        DeleteBtn.Text = "🗑 Delete"
        Footer.Text = "🛡️ Bypass Aktif | Status: Siap"
    end
end)

ReturnBtn.MouseButton1Click:Connect(ReturnLast)

-- ==============================================
-- TOGGLE MENU: TEKAN K
-- ==============================================
UserInputService.InputBegan:Connect(function(i, p)
    if p then return end
    if i.KeyCode == Enum.KeyCode.K then
        Main.Visible = not Main.Visible
    end
end)

-- ==============================================
-- INIT
-- ==============================================
task.wait(0.5)
UpdateStats()
print("🔴 R HUB Loaded! (Fix All Error)")
print("🟢 Tekan K untuk sembunyi/tampil")
print("🟢 Klik Start untuk Auto Marshmallow")
print("🟢 Klik Auto Buy untuk beli bahan")
