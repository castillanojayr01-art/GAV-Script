local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local R = game:GetService("ReplicatedStorage")
local P = Players.LocalPlayer
local PlantSeed = R:WaitForChild("PlantSeed")

local Fruit = false
local Coin = true
local Event = true
local BuyAll = true
local Water = true
local AutoPlant = false
local SelectedSeed = "Carrot Seed"
local speedOn = true
local InfView = false -- [BAGO] INF VIEW LANG

pcall(function() if P.PlayerGui:FindFirstChild("GAV") then P.PlayerGui.GAV:Destroy() end end)
task.wait(0.1)

local g = Instance.new("ScreenGui", P.PlayerGui)
g.Name = "GAV" g.ResetOnSpawn = false g.DisplayOrder = 9999 g.IgnoreGuiInset = true
local holder = Instance.new("Frame", g)
holder.Size = UDim2.new(0, 330, 0, 380) holder.Position = UDim2.new(0.02, 0, 0.35, 0) holder.BackgroundTransparency = 1 holder.Active = false
local main = Instance.new("Frame", holder)
main.Size = UDim2.new(1, 0, 1, 0) main.BackgroundColor3 = Color3.fromRGB(12,12,20) main.BackgroundTransparency = 0.08 main.ClipsDescendants = true main.BorderSizePixel = 0 main.Active = false
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 20)
local sidebar = Instance.new("Frame", main)
sidebar.Size = UDim2.new(0, 68, 1, 0) sidebar.BackgroundColor3 = Color3.fromRGB(18,18,28) sidebar.BorderSizePixel = 0 sidebar.Active = false
Instance.new("UICorner", sidebar).CornerRadius = UDim.new(0, 20)
local dragHandle = Instance.new("Frame", main)
dragHandle.Size = UDim2.new(1, -68, 0, 28) dragHandle.Position = UDim2.new(0, 68, 0, 0) dragHandle.BackgroundTransparency = 1 dragHandle.Active = true dragHandle.ZIndex = 5
local dragLabel = Instance.new("TextLabel", dragHandle) dragLabel.Size = UDim2.new(1, 0, 1, 0) dragLabel.Text = "⋮⋮ DRAG DITO LANG" dragLabel.TextColor3 = Color3.fromRGB(120,120,150) dragLabel.BackgroundTransparency = 1 dragLabel.Font = Enum.Font.GothamBold dragLabel.TextSize = 7 dragLabel.ZIndex = 5
local logo = Instance.new("TextLabel", sidebar) logo.Size = UDim2.new(1, 0, 0, 50) logo.Position = UDim2.new(0, 0, 0, 8) logo.Text = "🌱" logo.TextSize = 28 logo.BackgroundTransparency = 1 logo.ZIndex = 2
local logoTxt = Instance.new("TextLabel", sidebar) logoTxt.Size = UDim2.new(1, 0, 0, 14) logoTxt.Position = UDim2.new(0, 0, 0, 52) logoTxt.Text = "GAV" logoTxt.TextColor3 = Color3.fromRGB(255,255,255) logoTxt.Font = Enum.Font.GothamBlack logoTxt.TextSize = 10 logoTxt.BackgroundTransparency = 1 logoTxt.ZIndex = 2
local function mkSideBtn(emoji, label, y)
    local b = Instance.new("TextButton", sidebar) b.Size = UDim2.new(1, -14, 0, 56) b.Position = UDim2.new(0, 7, 0, y) b.BackgroundColor3 = Color3.fromRGB(35,35,50) b.Text = "" b.AutoButtonColor = false b.BorderSizePixel = 0 b.ZIndex = 2
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 14)
    local e = Instance.new("TextLabel", b) e.Size = UDim2.new(1, 0, 0, 28) e.Position = UDim2.new(0, 0, 0, 4) e.Text = emoji e.TextSize = 20 e.BackgroundTransparency = 1 e.ZIndex = 3
    local t = Instance.new("TextLabel", b) t.Size = UDim2.new(1, 0, 0, 14) t.Position = UDim2.new(0, 0, 0, 34) t.Text = label t.TextColor3 = Color3.fromRGB(200,200,220) t.Font = Enum.Font.GothamBold t.TextSize = 7 t.BackgroundTransparency = 1 t.ZIndex = 3
    return b
end
local homeBtn = mkSideBtn("🏠", "HOME", 80) local plantBtnSide = mkSideBtn("🌱", "PLANT", 144) local shopBtnSide = mkSideBtn("🛒", "SHOP", 208) local eventBtnSide = mkSideBtn("🎁", "EVENT", 272)
local content = Instance.new("Frame", main) content.Size = UDim2.new(1, -78, 1, -48) content.Position = UDim2.new(0, 78, 0, 38) content.BackgroundTransparency = 1 content.Active = false
local title = Instance.new("TextLabel", content) title.Size = UDim2.new(1, 0, 0, 22) title.Text = "GROW A VILLE" title.TextColor3 = Color3.fromRGB(255,255,255) title.Font = Enum.Font.GothamBlack title.TextSize = 15 title.TextXAlignment = Enum.TextXAlignment.Left title.BackgroundTransparency = 1
local sub = Instance.new("TextLabel", content) sub.Size = UDim2.new(1, 0, 0, 14) sub.Position = UDim2.new(0, 0, 0, 24) sub.Text = "MABILIS MAG-PLANT • SEED ONLY" sub.TextColor3 = Color3.fromRGB(180,180,200) sub.Font = Enum.Font.GothamBold sub.TextSize = 7 sub.TextXAlignment = Enum.TextXAlignment.Left sub.BackgroundTransparency = 1
local statusBg = Instance.new("Frame", content) statusBg.Size = UDim2.new(1, 0, 0, 26) statusBg.Position = UDim2.new(0, 0, 0, 46) statusBg.BackgroundColor3 = Color3.fromRGB(30,30,42) statusBg.BorderSizePixel = 0 Instance.new("UICorner", statusBg).CornerRadius = UDim.new(1, 0)
local dot = Instance.new("Frame", statusBg) dot.Size = UDim2.new(0, 8, 0, 8) dot.Position = UDim2.new(0, 10, 0.5, -4) dot.BackgroundColor3 = Color3.fromRGB(0,255,120) dot.BorderSizePixel = 0 Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
local status = Instance.new("TextLabel", statusBg) status.Size = UDim2.new(1, -28, 0, 26) status.Position = UDim2.new(0, 24, 0, 0) status.Text = "READY! PLANT: Carrot Seed" status.TextColor3 = Color3.fromRGB(255,255,255) status.BackgroundTransparency = 1 status.Font = Enum.Font.GothamBold status.TextSize = 8 status.TextXAlignment = Enum.TextXAlignment.Left
task.spawn(function() while statusBg.Parent do for i=1,10 do dot.BackgroundTransparency = i/20 task.wait(0.05) end for i=10,1,-1 do dot.BackgroundTransparency = i/20 task.wait(0.05) end end end)
local function mkPage() local p = Instance.new("Frame", content) p.Size = UDim2.new(1, 0, 1, -80) p.Position = UDim2.new(0, 0, 0, 80) p.BackgroundTransparency = 1 p.Visible = false return p end
local pageHome = mkPage() pageHome.Visible = true local pagePlant = mkPage() local pageShop = mkPage() local pageEvent = mkPage()
local function mkToggle(parent, emoji, txt, y, col, isOn)
    local btn = Instance.new("TextButton", parent) btn.Size = UDim2.new(1, 0, 0, 40) btn.Position = UDim2.new(0, 0, 0, y) btn.BackgroundColor3 = isOn and col or Color3.fromRGB(28,28,38) btn.Text = "" btn.AutoButtonColor = false btn.BorderSizePixel = 0 Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 14)
    local e = Instance.new("TextLabel", btn) e.Size = UDim2.new(0,28,0,28) e.Position = UDim2.new(0,8,0,6) e.Text = emoji e.TextSize = 16 e.BackgroundTransparency = 1
    local t = Instance.new("TextLabel", btn) t.Size = UDim2.new(1,-70,0,40) t.Position = UDim2.new(0,38,0,0) t.Text = txt t.TextColor3 = Color3.fromRGB(255,255,255) t.BackgroundTransparency = 1 t.Font = Enum.Font.GothamBold t.TextSize = 11 t.TextXAlignment = Enum.TextXAlignment.Left
    local pill = Instance.new("Frame", btn) pill.Size = UDim2.new(0,32,0,18) pill.Position = UDim2.new(1,-38,0.5,-9) pill.BackgroundColor3 = isOn and Color3.fromRGB(255,255,255) or Color3.fromRGB(60,60,75) pill.BorderSizePixel = 0 Instance.new("UICorner", pill).CornerRadius = UDim.new(1,0)
    local knob = Instance.new("Frame", pill) knob.Size = UDim2.new(0,14,0,14) knob.Position = isOn and UDim2.new(1,-16,0.5,-7) or UDim2.new(0,2,0.5,-7) knob.BackgroundColor3 = isOn and col or Color3.fromRGB(180,180,200) knob.BorderSizePixel = 0 Instance.new("UICorner", knob).CornerRadius = UDim.new(1,0)
    btn:SetAttribute("IsOn", isOn) btn:SetAttribute("Color", col) return btn, pill, knob
end
local function setToggle(btn, pill, knob, isOn) local col = btn:GetAttribute("Color") btn:SetAttribute("IsOn", isOn) btn.BackgroundColor3 = isOn and col or Color3.fromRGB(28,28,38) pill.BackgroundColor3 = isOn and Color3.fromRGB(255,255,255) or Color3.fromRGB(60,60,75) knob.BackgroundColor3 = isOn and col or Color3.fromRGB(180,180,200) knob.Position = isOn and UDim2.new(1,-16,0.5,-7) or UDim2.new(0,2,0.5,-7) end
local fruitBtn, fruitPill, fruitKnob = mkToggle(pageHome, "🍎", "FRUIT", 0, Color3.fromRGB(34,197,94), false)
local speedBtn, speedPill, speedKnob = mkToggle(pageHome, "⚡", "SPEED FAST", 48, Color3.fromRGB(236,72,153), true)
local waterBtn, waterPill, waterKnob = mkToggle(pageHome, "💧", "WATER", 96, Color3.fromRGB(6,182,212), true)
local infBtn, infPill, infKnob = mkToggle(pageHome, "👁️", "INF VIEW", 144, Color3.fromRGB(0,200,255), false) -- [BAGO] INF VIEW LANG NADAGDAG DITO
local plantToggle, plantPill, plantKnob = mkToggle(pagePlant, "🌱", "AUTO PLANT", 0, Color3.fromRGB(34,197,94), false)
local selectBtn = Instance.new("TextButton", pagePlant) selectBtn.Size = UDim2.new(1,0,0,38) selectBtn.Position = UDim2.new(0,0,0,48) selectBtn.BackgroundColor3 = Color3.fromRGB(255,170,0) selectBtn.Text = "▼ SELECT SEED: Carrot Seed" selectBtn.TextColor3 = Color3.fromRGB(0,0,0) selectBtn.Font = Enum.Font.GothamBold selectBtn.TextSize = 9 selectBtn.BorderSizePixel = 0 Instance.new("UICorner", selectBtn).CornerRadius = UDim.new(0,12)
local plantInfo = Instance.new("TextLabel", pagePlant) plantInfo.Size = UDim2.new(1,0,0,60) plantInfo.Position = UDim2.new(0,0,0,96) plantInfo.Text = "Mabilis na mag-plant. Seed lang hahawakan." plantInfo.TextColor3 = Color3.fromRGB(160,160,180) plantInfo.BackgroundTransparency = 1 plantInfo.Font = Enum.Font.GothamBold plantInfo.TextSize = 9 plantInfo.TextWrapped = true
local buyBtn, buyPill, buyKnob = mkToggle(pageShop, "🛒", "BUY ALL", 0, Color3.fromRGB(59,130,246), true)
local coinBtn, coinPill, coinKnob = mkToggle(pageEvent, "🪙", "COIN", 0, Color3.fromRGB(250,204,21), true)
local eventBtn, eventPill, eventKnob = mkToggle(pageEvent, "🎁", "EVENT GIFT", 48, Color3.fromRGB(168,85,247), true)
fruitBtn.MouseButton1Click:Connect(function() Fruit = not Fruit setToggle(fruitBtn,fruitPill,fruitKnob,Fruit) end)
speedBtn.MouseButton1Click:Connect(function() speedOn = not speedOn setToggle(speedBtn,speedPill,speedKnob,speedOn) end)
waterBtn.MouseButton1Click:Connect(function() Water = not Water setToggle(waterBtn,waterPill,waterKnob,Water) end)
-- [BAGO] INF VIEW TOGGLE LANG - Walang ibang dinagdag
infBtn.MouseButton1Click:Connect(function()
    InfView = not InfView setToggle(infBtn,infPill,infKnob,InfView)
    if InfView then
        P.CameraMaxZoomDistance = 1000000 P.CameraMinZoomDistance = 0
        workspace.CurrentCamera.FogStart = 1000000 workspace.CurrentCamera.FogEnd = 1000000
        game:GetService("Lighting").FogStart = 1000000 game:GetService("Lighting").FogEnd = 1000000
        status.Text = "INF VIEW ON - Scroll mo palabas!"
    else
        P.CameraMaxZoomDistance = 40 P.CameraMinZoomDistance = 0
        workspace.CurrentCamera.FogStart = 0 workspace.CurrentCamera.FogEnd = 1000
        game:GetService("Lighting").FogStart = 0 game:GetService("Lighting").FogEnd = 1000
        status.Text = "INF VIEW OFF"
    end
end)
plantToggle.MouseButton1Click:Connect(function() AutoPlant = not AutoPlant setToggle(plantToggle,plantPill,plantKnob,AutoPlant) status.Text = AutoPlant and "PLANTING FAST: "..SelectedSeed.."!" or "READY! PLANT: "..SelectedSeed if not AutoPlant then pcall(function() P.Character:FindFirstChildOfClass("Humanoid"):UnequipTools() end) end end)
buyBtn.MouseButton1Click:Connect(function() BuyAll = not BuyAll setToggle(buyBtn,buyPill,buyKnob,BuyAll) end)
coinBtn.MouseButton1Click:Connect(function() Coin = not Coin setToggle(coinBtn,coinPill,coinKnob,Coin) end)
eventBtn.MouseButton1Click:Connect(function() Event = not Event setToggle(eventBtn,eventPill,eventKnob,Event) end)
local function showPage(page, activeBtn) pageHome.Visible = false pagePlant.Visible = false pageShop.Visible = false pageEvent.Visible = false page.Visible = true for _, b in pairs({homeBtn, plantBtnSide, shopBtnSide, eventBtnSide}) do b.BackgroundColor3 = Color3.fromRGB(35,35,50) end activeBtn.BackgroundColor3 = Color3.fromRGB(168,85,247) end
homeBtn.MouseButton1Click:Connect(function() showPage(pageHome, homeBtn) end) plantBtnSide.MouseButton1Click:Connect(function() showPage(pagePlant, plantBtnSide) end) shopBtnSide.MouseButton1Click:Connect(function() showPage(pageShop, shopBtnSide) end) eventBtnSide.MouseButton1Click:Connect(function() showPage(pageEvent, eventBtnSide) end) showPage(pageHome, homeBtn)
local seedList = {"Carrot Seed","Strawberry Seed","Daisy Rose Seed","Blueberry Seed","Tomato Seed","Corn Seed","Apple Seed","Emerald Oak Seed","Glowberry Seed","Pumpkin Seed","Watermelon Seed","Banana Seed","Bamboo Seed","Coconut Seed","Mango Seed","Dragon Fruit Seed","Pineapple Seed","Golden Apple Seed","Sunflower Seed","Phoenix Apple Seed","Sugar Apple Seed","Burning Bud Seed"}
local seedGui = Instance.new("Frame", holder) seedGui.Size = UDim2.new(0,200,0,260) seedGui.Position = UDim2.new(1,5,0,60) seedGui.BackgroundColor3 = Color3.fromRGB(18,18,28) seedGui.Visible = false seedGui.ClipsDescendants = true seedGui.ZIndex = 30 Instance.new("UICorner", seedGui).CornerRadius = UDim.new(0,16)
local seedTitle = Instance.new("TextLabel", seedGui) seedTitle.Size = UDim2.new(1,0,0,32) seedTitle.Text = "🌱 PILI KA NG SEED" seedTitle.TextColor3 = Color3.fromRGB(255,255,255) seedTitle.BackgroundColor3 = Color3.fromRGB(255,170,0) seedTitle.Font = Enum.Font.GothamBold seedTitle.TextSize = 11 seedTitle.ZIndex = 31 Instance.new("UICorner", seedTitle).CornerRadius = UDim.new(0,16)
local scroll = Instance.new("ScrollingFrame", seedGui) scroll.Size = UDim2.new(1,-10,1,-40) scroll.Position = UDim2.new(0,5,0,36) scroll.BackgroundTransparency = 1 scroll.ScrollBarThickness = 4 scroll.CanvasSize = UDim2.new(0,0,0,#seedList*32) scroll.ZIndex = 31
local layout = Instance.new("UIListLayout", scroll) layout.Padding = UDim.new(0,4)
for _, seedName in ipairs(seedList) do local b = Instance.new("TextButton", scroll) b.Size = UDim2.new(1,-4,0,28) b.BackgroundColor3 = (seedName == SelectedSeed) and Color3.fromRGB(34,197,94) or Color3.fromRGB(35,35,48) b.Text = (seedName == SelectedSeed and "✅ " or "") .. seedName b.TextColor3 = Color3.fromRGB(255,255,255) b.Font = Enum.Font.GothamBold b.TextSize = 10 b.ZIndex = 32 Instance.new("UICorner", b).CornerRadius = UDim.new(0,8) b.MouseButton1Click:Connect(function() SelectedSeed = seedName selectBtn.Text = "▼ SELECT SEED: " .. seedName status.Text = "READY! PLANT: " .. seedName for _, other in pairs(scroll:GetChildren()) do if other:IsA("TextButton") then local isSel = other.Text:find(seedName, 1, true) other.BackgroundColor3 = isSel and Color3.fromRGB(34,197,94) or Color3.fromRGB(35,35,48) if isSel then other.Text = "✅ " .. seedName else other.Text = other.Text:gsub("✅ ", "") end end end seedGui.Visible = false end) end
selectBtn.MouseButton1Click:Connect(function() seedGui.Visible = not seedGui.Visible end)
local menuBtn = Instance.new("TextButton", holder) menuBtn.Size = UDim2.new(0,42,0,42) menuBtn.Position = UDim2.new(1,-8,0,160) menuBtn.Text = "<" menuBtn.TextColor3 = Color3.fromRGB(255,255,255) menuBtn.BackgroundColor3 = Color3.fromRGB(236,72,153) menuBtn.Font = Enum.Font.GothamBlack menuBtn.TextSize = 20 menuBtn.BorderSizePixel = 0 menuBtn.ZIndex = 40 Instance.new("UICorner", menuBtn).CornerRadius = UDim.new(1,0)
local isMini = false local moved = 0 menuBtn.Activated:Connect(function() if moved < 10 then isMini = not isMini main.Visible = not isMini seedGui.Visible = false menuBtn.Text = isMini and ">" or "<" menuBtn.Position = isMini and UDim2.new(0,0,0,160) or UDim2.new(1,-8,0,160) end moved = 0 end)
local dragging = false local ds = nil local sp = nil
dragHandle.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = true ds = i.Position sp = holder.Position moved = 0 end end) dragHandle.InputEnded:Connect(function(i) dragging = false end)
UIS.InputChanged:Connect(function(i) if dragging and (i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseMovement) then local d = i.Position - ds moved = d.Magnitude holder.Position = UDim2.new(sp.X.Scale, sp.X.Offset + d.X, sp.Y.Scale, sp.Y.Offset + d.Y) end end)
menuBtn.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = true ds = i.Position sp = holder.Position moved = 0 end end) menuBtn.InputEnded:Connect(function() dragging = false end)

-- ===== [BAGO] INF VIEW LOCK - Para hindi bumalik sa normal =====
task.spawn(function()
    while true do
        task.wait(1)
        if InfView then
            P.CameraMaxZoomDistance = 1000000
            P.CameraMinZoomDistance = 0
            workspace.CurrentCamera.FogStart = 1000000
            workspace.CurrentCamera.FogEnd = 1000000
            game:GetService("Lighting").FogStart = 1000000
            game:GetService("Lighting").FogEnd = 1000000
        end
    end
end)

-- ===== AUTO PLANT - MABILIS NA =====
task.spawn(function()
    local cachedPositions = {}
    local lastScan = 0
    while true do
        task.wait(0.05)
        if AutoPlant then
            local char = P.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            local h = char and char:FindFirstChild("HumanoidRootPart")
            local backpack = P:FindFirstChild("Backpack")
            if not char or not hum or not h or not backpack then continue end
            local function isSeedTool(tool)
                if not tool or not tool:IsA("Tool") then return false end
                local n = tool.Name:lower()
                if not n:find("seed") then return false end
                local base = SelectedSeed:lower():gsub(" seed", "")
                if not n:find(base) then return false end
                return true
            end
            local held = char:FindFirstChildOfClass("Tool")
            if held and not isSeedTool(held) then hum:UnequipTools() task.wait(0.05) held = nil end
            if not held then
                local seedTool = backpack:FindFirstChild(SelectedSeed)
                if not seedTool or not isSeedTool(seedTool) then
                    for _, tool in pairs(backpack:GetChildren()) do if isSeedTool(tool) then seedTool = tool break end end
                end
                if not seedTool then status.Text = "WALANG SEED: " .. SelectedSeed task.wait(0.5) continue end
                hum:EquipTool(seedTool) task.wait(0.05)
            end
            if #cachedPositions == 0 or tick() - lastScan > 5 then
                cachedPositions = {}
                lastScan = tick()
                for _, obj in pairs(workspace:GetDescendants()) do
                    if obj.Name == "PlantSpots" then
                        local full = obj:GetFullName():lower()
                        if full:find("sky") or full:find(P.Name:lower()) or full:find(P.DisplayName:lower()) or full:find("garden") then
                            for _, child in pairs(obj:GetDescendants()) do
                                if child:IsA("BasePart") then
                                    table.insert(cachedPositions, child.Position + Vector3.new(0, 0.5, 0))
                                end
                            end
                        end
                    end
                end
                if #cachedPositions == 0 then
                    for _, obj in pairs(workspace:GetDescendants()) do
                        if obj:IsA("Model") or obj:IsA("Folder") then
                            local n = obj.Name:lower()
                            if (n:find("garden") or n:find("farm") or n:find("plot")) and (n:find("sky") or n:find(P.Name:lower()) or n:find(P.DisplayName:lower())) then
                                for _, child in pairs(obj:GetDescendants()) do
                                    if child:IsA("BasePart") and child.Size.X > 1 and child.Size.Z > 1 then table.insert(cachedPositions, child.Position + Vector3.new(0, 0.5, 0)) end
                                end
                            end
                        end
                    end
                end
                if #cachedPositions == 0 then
                    local cx, cz = h.Position.X, h.Position.Z local y = h.Position.Y - 2
                    for gx = -2, 2 do for gz = -2, 2 do table.insert(cachedPositions, Vector3.new(cx + gx * 3, y, cz + gz * 3)) end end
                end
            end
            for _, pos in pairs(cachedPositions) do
                if not AutoPlant then break end
                pcall(function() PlantSeed:FireServer(pos) end)
                status.Text = "PLANTING FAST: " .. SelectedSeed
                task.wait(0.03)
            end
            task.wait(0.2)
        else
            cachedPositions = {}
        end
    end
end)

-- FRUIT
task.spawn(function() while true do task.wait(1.5) if Fruit then local h = P.Character and P.Character:FindFirstChild("HumanoidRootPart") if h then for _, p in pairs(workspace:GetDescendants()) do if p:IsA("ProximityPrompt") and p.Enabled then local par = p.Parent if par then local n = par.Name:lower() local full = "" pcall(function() full = p:GetFullName():lower() end) local isFruit = n:find("fruit") or n:find("apple") or n:find("berry") or n:find("crop") or n:find("harvest") local bawal = full:find("shop") or full:find("gift") or full:find("present") or full:find("christmas") or full:find("coin") if isFruit and not bawal then local pos = nil pcall(function() if par:IsA("BasePart") then pos = par.Position else pos = par:GetPivot().Position end end) if pos and (h.Position - pos).Magnitude <= 25 then pcall(function() fireproximityprompt(p) end) end end end end end end end end end)
-- EVENT + COIN
task.spawn(function() local mode = "GIFT" local coinTime = 0 while true do task.wait(0.15) if not Event and not Coin then task.wait(0.5) continue end if AutoPlant then task.wait(0.5) continue end local char = P.Character local h = char and char:FindFirstChild("HumanoidRootPart") local hum = char and char:FindFirstChildOfClass("Humanoid") if h and hum then if not Event and Coin then mode = "COIN" end if not Coin and Event then mode = "GIFT" end if mode == "GIFT" then if speedOn then hum.WalkSpeed = 42 else hum.WalkSpeed = 16 end if not Event then task.wait(0.3) continue end local best = nil local bestPos = nil local bestDist = 9999 for _, v in pairs(workspace:GetDescendants()) do if v:IsA("ProximityPrompt") and v.Enabled then local par = v.Parent if par then local obj = (v.ObjectText or ""):lower() local act = (v.ActionText or ""):lower() local full = "" pcall(function() full = v:GetFullName():lower() end) local bawal = full:find("shop") or full:find("gear") or full:find("seed") or full:find("egg") or full:find("trade") or full:find("well") local isGift = obj:find("christmas gift") and act:find("open") if isGift and not bawal then local pos = nil pcall(function() if par:IsA("BasePart") then pos = par.Position else pos = par:GetPivot().Position end end) if pos then local d = (h.Position - pos).Magnitude if d < bestDist then bestDist = d best = v bestPos = pos end end end end end end if best and bestPos then if bestDist > 5 then status.Text = "GIFT • 42 SA GIFT "..math.floor(bestDist).."m" hum:MoveTo(bestPos) else status.Text = "GIFT • OPEN AGAD!" pcall(function() fireproximityprompt(best) end) task.wait(0.15) pcall(function() fireproximityprompt(best, 1) end) if Coin then mode = "COIN" coinTime = tick() task.wait(0.8) else task.wait(0.5) end end else status.Text = "HINTAY NG GIFT..." end else if speedOn then hum.WalkSpeed = 55 else hum.WalkSpeed = 16 end if not Coin then mode = "GIFT" continue end local best = nil local bestPos = nil local bestDist = 9999 for _, v in pairs(workspace:GetDescendants()) do if v:IsA("BasePart") then local n = v.Name:lower() if n:find("coin") then local d = (h.Position - v.Position).Magnitude if d < 60 and d < bestDist then bestDist = d best = v bestPos = v.Position end end end end if best and bestPos then coinTime = tick() status.Text = "COIN • 55 COLLECT! "..math.floor(bestDist).."m" hum:MoveTo(bestPos) else if tick() - coinTime > 1.5 then status.Text = "COIN • UBOS! BALIK GIFT!" mode = "GIFT" task.wait(0.2) end end end end end end)
-- BUY ALL
task.spawn(function() while true do task.wait(2) if BuyAll then local list = {} for _, v in pairs(P.PlayerGui:GetDescendants()) do if v:IsA("TextLabel") and v.Visible and v.Text and v.Text:find("BUY") then local full = "" pcall(function() full = v:GetFullName():lower() end) local isShop = full:find("seed") or full:find("gear") or full:find("egg") local isEvent = full:find("event") or full:find("santa") or full:find("christmas") or full:find("gift") or full:find("robux") or full:find("crate") or full:find("spin") or full:find("coin") local isTP = full:find("teleport") or full:find("goto") if isShop and not isEvent and not isTP then local btn = v.Parent if btn and (btn:IsA("ImageButton") or btn:IsA("TextButton") or btn:IsA("Frame")) then table.insert(list, btn) end end end end if #list > 0 then for _, btn in pairs(list) do if btn and btn.Parent then pcall(function() for _, c in pairs(getconnections(btn.MouseButton1Click)) do c:Fire() end end) pcall(function() for _, c in pairs(getconnections(btn.Activated)) do c:Fire() end end) task.wait(0.05) end end end end end end)
-- WATER
task.spawn(function() local last = 0 while true do task.wait(1) if Water and not AutoPlant then local char = P.Character local h = char and char:FindFirstChild("HumanoidRootPart") if h then local tool = char:FindFirstChildOfClass("Tool") if tool and tool.Name:lower():find("bucket") then for _, p in pairs(workspace:GetDescendants()) do if p:IsA("ProximityPrompt") and p.Enabled then local a = (p.ActionText or ""):lower() local pn = p.Parent and p.Parent.Name:lower() or "" if a:find("get water") or pn:find("well") then local pos = nil pcall(function() if p.Parent:IsA("BasePart") then pos = p.Parent.Position else pos = p.Parent:GetPivot().Position end end) if pos and (pos - h.Position).Magnitude <= 13 then local now = tick() if now - last > 1.2 then last = now for i = 1, 2 do pcall(function() fireproximityprompt(p) end) task.wait(0.15) end end end end end end end end end end end)
print("GAV MABILIS MAG-PLANT + INF VIEW DONE!")
