local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local R = game:GetService("ReplicatedStorage")
local P = Players.LocalPlayer
local PlantSeed = R:WaitForChild("PlantSeed")
local EggPlace = R:WaitForChild("EggPlace")

local Fruit = false
local SelectedFruit = "All"
local FruitMinKg = 0
local FruitMaxKg = 999
local Coin = true
local Event = true
local BuyAll = true
local Water = true
local AutoPlant = false
local SelectedSeed = "Carrot Seed"
local speedOn = true
local InfView = false
local PlantRange = 100
local EggCommonOn = false
local EggUncommonOn = false
local EggHatchOn = false
local EggMax = 9

pcall(function() if P.PlayerGui:FindFirstChild("GAV") then P.PlayerGui.GAV:Destroy() end end)
task.wait(0.1)

local g = Instance.new("ScreenGui", P.PlayerGui)
g.Name = "GAV" g.ResetOnSpawn = false g.DisplayOrder = 9999 g.IgnoreGuiInset = true
local holder = Instance.new("Frame", g)
holder.Size = UDim2.new(0, 390, 0, 500) holder.Position = UDim2.new(0.02, 0, 0.28, 0) holder.BackgroundTransparency = 1 holder.Active = false
local main = Instance.new("Frame", holder)
main.Size = UDim2.new(1, 0, 1, 0) main.BackgroundColor3 = Color3.fromRGB(12,12,20) main.BackgroundTransparency = 0.08 main.ClipsDescendants = true main.BorderSizePixel = 0 main.Active = false
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 22)
local sidebar = Instance.new("Frame", main)
sidebar.Size = UDim2.new(0, 82, 1, 0) sidebar.BackgroundColor3 = Color3.fromRGB(18,18,28) sidebar.BorderSizePixel = 0 sidebar.Active = false
Instance.new("UICorner", sidebar).CornerRadius = UDim.new(0, 22)
local dragHandle = Instance.new("Frame", main)
dragHandle.Size = UDim2.new(1, -82, 0, 32) dragHandle.Position = UDim2.new(0, 82, 0, 0) dragHandle.BackgroundTransparency = 1 dragHandle.Active = true dragHandle.ZIndex = 5
local dragLabel = Instance.new("TextLabel", dragHandle) dragLabel.Size = UDim2.new(1, 0, 1, 0) dragLabel.Text = "⋮⋮ DRAG DITO LANG" dragLabel.TextColor3 = Color3.fromRGB(120,120,150) dragLabel.BackgroundTransparency = 1 dragLabel.Font = Enum.Font.GothamBold dragLabel.TextSize = 9 dragLabel.ZIndex = 5
local logo = Instance.new("TextLabel", sidebar) logo.Size = UDim2.new(1, 0, 0, 56) logo.Position = UDim2.new(0, 0, 0, 10) logo.Text = "🌱" logo.TextSize = 34 logo.BackgroundTransparency = 1 logo.ZIndex = 2
local logoTxt = Instance.new("TextLabel", sidebar) logoTxt.Size = UDim2.new(1, 0, 0, 16) logoTxt.Position = UDim2.new(0, 0, 0, 62) logoTxt.Text = "GAV" logoTxt.TextColor3 = Color3.fromRGB(255,255,255) logoTxt.Font = Enum.Font.GothamBlack logoTxt.TextSize = 12 logoTxt.BackgroundTransparency = 1 logoTxt.ZIndex = 2
local function mkSideBtn(emoji, label, y)
    local b = Instance.new("TextButton", sidebar) b.Size = UDim2.new(1, -16, 0, 60) b.Position = UDim2.new(0, 8, 0, y) b.BackgroundColor3 = Color3.fromRGB(35,35,50) b.Text = "" b.AutoButtonColor = false b.BorderSizePixel = 0 b.ZIndex = 2
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 16)
    local e = Instance.new("TextLabel", b) e.Size = UDim2.new(1, 0, 0, 28) e.Position = UDim2.new(0, 0, 0, 4) e.Text = emoji e.TextSize = 22 e.BackgroundTransparency = 1 e.ZIndex = 3
    local t = Instance.new("TextLabel", b) t.Size = UDim2.new(1, 0, 0, 14) t.Position = UDim2.new(0, 0, 0, 36) t.Text = label t.TextColor3 = Color3.fromRGB(200,200,220) t.Font = Enum.Font.GothamBold t.TextSize = 8 t.BackgroundTransparency = 1 t.ZIndex = 3
    return b
end
local homeBtn = mkSideBtn("🏠", "HOME", 92) local plantBtnSide = mkSideBtn("🌱", "PLANT", 158) local shopBtnSide = mkSideBtn("🛒", "SHOP", 224) local eventBtnSide = mkSideBtn("🎁", "EVENT", 290) local eggBtnSide = mkSideBtn("🥚", "EGG", 356)
local content = Instance.new("Frame", main) content.Size = UDim2.new(1, -94, 1, -52) content.Position = UDim2.new(0, 94, 0, 42) content.BackgroundTransparency = 1 content.Active = false
local title = Instance.new("TextLabel", content) title.Size = UDim2.new(1, 0, 0, 26) title.Text = "GROW A VILLE" title.TextColor3 = Color3.fromRGB(255,255,255) title.Font = Enum.Font.GothamBlack title.TextSize = 18 title.TextXAlignment = Enum.TextXAlignment.Left title.BackgroundTransparency = 1
local sub = Instance.new("TextLabel", content) sub.Size = UDim2.new(1, 0, 0, 16) sub.Position = UDim2.new(0, 0, 0, 28) sub.Text = "MABILIS MAG-PLANT • SEED ONLY • INF VIEW • EGG 9 MAX" sub.TextColor3 = Color3.fromRGB(180,180,200) sub.Font = Enum.Font.GothamBold sub.TextSize = 9 sub.TextXAlignment = Enum.TextXAlignment.Left sub.BackgroundTransparency = 1
local statusBg = Instance.new("Frame", content) statusBg.Size = UDim2.new(1, 0, 0, 30) statusBg.Position = UDim2.new(0, 0, 0, 52) statusBg.BackgroundColor3 = Color3.fromRGB(30,30,42) statusBg.BorderSizePixel = 0 Instance.new("UICorner", statusBg).CornerRadius = UDim.new(1, 0)
local dot = Instance.new("Frame", statusBg) dot.Size = UDim2.new(0, 10, 0, 10) dot.Position = UDim2.new(0, 12, 0.5, -5) dot.BackgroundColor3 = Color3.fromRGB(0,255,120) dot.BorderSizePixel = 0 Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
local status = Instance.new("TextLabel", statusBg) status.Size = UDim2.new(1, -32, 0, 30) status.Position = UDim2.new(0, 28, 0, 0) status.Text = "READY! PLANT: Carrot Seed" status.TextColor3 = Color3.fromRGB(255,255,255) status.BackgroundTransparency = 1 status.Font = Enum.Font.GothamBold status.TextSize = 10 status.TextXAlignment = Enum.TextXAlignment.Left
task.spawn(function() while statusBg.Parent do for i=1,10 do dot.BackgroundTransparency = i/20 task.wait(0.05) end for i=10,1,-1 do dot.BackgroundTransparency = i/20 task.wait(0.05) end end end)
local function mkPage() local p = Instance.new("Frame", content) p.Size = UDim2.new(1, 0, 1, -92) p.Position = UDim2.new(0, 0, 0, 92) p.BackgroundTransparency = 1 p.Visible = false return p end
local pageHome = mkPage() pageHome.Visible = true local pagePlant = mkPage() local pageShop = mkPage() local pageEvent = mkPage() local pageEgg = mkPage()
local function mkToggle(parent, emoji, txt, y, col, isOn)
    local btn = Instance.new("TextButton", parent) btn.Size = UDim2.new(1, 0, 0, 48) btn.Position = UDim2.new(0, 0, 0, y) btn.BackgroundColor3 = isOn and col or Color3.fromRGB(28,28,38) btn.Text = "" btn.AutoButtonColor = false btn.BorderSizePixel = 0 Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 16)
    local e = Instance.new("TextLabel", btn) e.Size = UDim2.new(0,34,0,34) e.Position = UDim2.new(0,10,0,7) e.Text = emoji e.TextSize = 20 e.BackgroundTransparency = 1
    local t = Instance.new("TextLabel", btn) t.Size = UDim2.new(1,-78,0,48) t.Position = UDim2.new(0,46,0,0) t.Text = txt t.TextColor3 = Color3.fromRGB(255,255,255) t.BackgroundTransparency = 1 t.Font = Enum.Font.GothamBold t.TextSize = 12 t.TextXAlignment = Enum.TextXAlignment.Left
    local pill = Instance.new("Frame", btn) pill.Size = UDim2.new(0,38,0,22) pill.Position = UDim2.new(1,-46,0.5,-11) pill.BackgroundColor3 = isOn and Color3.fromRGB(255,255,255) or Color3.fromRGB(60,60,75) pill.BorderSizePixel = 0 Instance.new("UICorner", pill).CornerRadius = UDim.new(1,0)
    local knob = Instance.new("Frame", pill) knob.Size = UDim2.new(0,18,0,18) knob.Position = isOn and UDim2.new(1,-20,0.5,-9) or UDim2.new(0,2,0.5,-9) knob.BackgroundColor3 = isOn and col or Color3.fromRGB(180,180,200) knob.BorderSizePixel = 0 Instance.new("UICorner", knob).CornerRadius = UDim.new(1,0)
    btn:SetAttribute("IsOn", isOn) btn:SetAttribute("Color", col) return btn, pill, knob
end
local function setToggle(btn, pill, knob, isOn) local col = btn:GetAttribute("Color") btn:SetAttribute("IsOn", isOn) btn.BackgroundColor3 = isOn and col or Color3.fromRGB(28,28,38) pill.BackgroundColor3 = isOn and Color3.fromRGB(255,255,255) or Color3.fromRGB(60,60,75) knob.BackgroundColor3 = isOn and col or Color3.fromRGB(180,180,200) knob.Position = isOn and UDim2.new(1,-20,0.5,-9) or UDim2.new(0,2,0.5,-9) end
local fruitBtn, fruitPill, fruitKnob = mkToggle(pageHome, "🍎", "FRUIT", 0, Color3.fromRGB(34,197,94), false)
local speedBtn, speedPill, speedKnob = mkToggle(pageHome, "⚡", "SPEED FAST", 56, Color3.fromRGB(236,72,153), true)
local waterBtn, waterPill, waterKnob = mkToggle(pageHome, "💧", "WATER", 112, Color3.fromRGB(6,182,212), true)
local infBtn, infPill, infKnob = mkToggle(pageHome, "👁️", "INF VIEW", 168, Color3.fromRGB(0,200,255), false)
local fruitSelectBtn = Instance.new("TextButton", pageHome) fruitSelectBtn.Size = UDim2.new(1,0,0,44) fruitSelectBtn.Position = UDim2.new(0,0,0,224) fruitSelectBtn.BackgroundColor3 = Color3.fromRGB(255,170,0) fruitSelectBtn.Text = "▼ FRUIT: All" fruitSelectBtn.TextColor3 = Color3.fromRGB(0,0,0) fruitSelectBtn.Font = Enum.Font.GothamBold fruitSelectBtn.TextSize = 11 fruitSelectBtn.BorderSizePixel = 0 Instance.new("UICorner", fruitSelectBtn).CornerRadius = UDim.new(0,14)
-- ===== BAGO! BELOW KG / HIGH KG! =====
local kgLabel = Instance.new("TextLabel", pageHome) kgLabel.Size = UDim2.new(1,0,0,18) kgLabel.Position = UDim2.new(0,0,0,272) kgLabel.Text = "⚖️ FRUIT KG FILTER:" kgLabel.TextColor3 = Color3.fromRGB(255,255,255) kgLabel.Font = Enum.Font.GothamBold kgLabel.TextSize = 11 kgLabel.TextXAlignment = Enum.TextXAlignment.Left kgLabel.BackgroundTransparency = 1
local kgMinBox = Instance.new("TextBox", pageHome) kgMinBox.Size = UDim2.new(0.5,-4,0,36) kgMinBox.Position = UDim2.new(0,0,0,294) kgMinBox.BackgroundColor3 = Color3.fromRGB(30,30,42) kgMinBox.Text = "0" kgMinBox.PlaceholderText = "Min KG" kgMinBox.PlaceholderColor3 = Color3.fromRGB(150,150,170) kgMinBox.TextColor3 = Color3.fromRGB(255,255,255) kgMinBox.Font = Enum.Font.GothamBold kgMinBox.TextSize = 12 kgMinBox.BorderSizePixel = 0 Instance.new("UICorner", kgMinBox).CornerRadius = UDim.new(0,10)
local kgMaxBox = Instance.new("TextBox", pageHome) kgMaxBox.Size = UDim2.new(0.5,-4,0,36) kgMaxBox.Position = UDim2.new(0.5,4,0,294) kgMaxBox.BackgroundColor3 = Color3.fromRGB(30,30,42) kgMaxBox.Text = "999" kgMaxBox.PlaceholderText = "Max KG" kgMaxBox.PlaceholderColor3 = Color3.fromRGB(150,150,170) kgMaxBox.TextColor3 = Color3.fromRGB(255,255,255) kgMaxBox.Font = Enum.Font.GothamBold kgMaxBox.TextSize = 12 kgMaxBox.BorderSizePixel = 0 Instance.new("UICorner", kgMaxBox).CornerRadius = UDim.new(0,10)
local kgBelowBtn = Instance.new("TextButton", pageHome) kgBelowBtn.Size = UDim2.new(0.5,-4,0,36) kgBelowBtn.Position = UDim2.new(0,0,0,334) kgBelowBtn.BackgroundColor3 = Color3.fromRGB(0,170,255) kgBelowBtn.Text = "⬇ BELOW KG" kgBelowBtn.TextColor3 = Color3.fromRGB(255,255,255) kgBelowBtn.Font = Enum.Font.GothamBold kgBelowBtn.TextSize = 11 kgBelowBtn.BorderSizePixel = 0 Instance.new("UICorner", kgBelowBtn).CornerRadius = UDim.new(0,10)
local kgHighBtn = Instance.new("TextButton", pageHome) kgHighBtn.Size = UDim2.new(0.5,-4,0,36) kgHighBtn.Position = UDim2.new(0.5,4,0,334) kgHighBtn.BackgroundColor3 = Color3.fromRGB(255,100,100) kgHighBtn.Text = "⬆ HIGH KG" kgHighBtn.TextColor3 = Color3.fromRGB(255,255,255) kgHighBtn.Font = Enum.Font.GothamBold kgHighBtn.TextSize = 11 kgHighBtn.BorderSizePixel = 0 Instance.new("UICorner", kgHighBtn).CornerRadius = UDim.new(0,10)
local kgInfo = Instance.new("TextLabel", pageHome) kgInfo.Size = UDim2.new(1,0,0,18) kgInfo.Position = UDim2.new(0,0,0,374) kgInfo.Text = "Ex: Min 0 Max 5 = Maliit lang. Min 10 Max 999 = Malaki lang!" kgInfo.TextColor3 = Color3.fromRGB(160,160,180) kgInfo.BackgroundTransparency = 1 kgInfo.Font = Enum.Font.GothamBold kgInfo.TextSize = 9 kgInfo.TextWrapped = true kgInfo.TextXAlignment = Enum.TextXAlignment.Left
local plantToggle, plantPill, plantKnob = mkToggle(pagePlant, "🌱", "AUTO PLANT", 0, Color3.fromRGB(34,197,94), false)
local selectBtn = Instance.new("TextButton", pagePlant) selectBtn.Size = UDim2.new(1,0,0,44) selectBtn.Position = UDim2.new(0,0,0,56) selectBtn.BackgroundColor3 = Color3.fromRGB(255,170,0) selectBtn.Text = "▼ SELECT SEED: Carrot Seed" selectBtn.TextColor3 = Color3.fromRGB(0,0,0) selectBtn.Font = Enum.Font.GothamBold selectBtn.TextSize = 11 selectBtn.BorderSizePixel = 0 Instance.new("UICorner", selectBtn).CornerRadius = UDim.new(0,14)
local rangeLabel = Instance.new("TextLabel", pagePlant) rangeLabel.Size = UDim2.new(1,0,0,20) rangeLabel.Position = UDim2.new(0,0,0,108) rangeLabel.Text = "📏 PLANT RANGE: 100 (Lahat)" rangeLabel.TextColor3 = Color3.fromRGB(255,255,255) rangeLabel.Font = Enum.Font.GothamBold rangeLabel.TextSize = 11 rangeLabel.TextXAlignment = Enum.TextXAlignment.Left rangeLabel.BackgroundTransparency = 1
local rangeMinus = Instance.new("TextButton", pagePlant) rangeMinus.Size = UDim2.new(0,44,0,38) rangeMinus.Position = UDim2.new(0,0,0,132) rangeMinus.BackgroundColor3 = Color3.fromRGB(255,50,50) rangeMinus.Text = "-" rangeMinus.TextColor3 = Color3.fromRGB(255,255,255) rangeMinus.Font = Enum.Font.GothamBlack rangeMinus.TextSize = 18 rangeMinus.BorderSizePixel = 0 Instance.new("UICorner", rangeMinus).CornerRadius = UDim.new(0,12)
local rangeBox = Instance.new("TextBox", pagePlant) rangeBox.Size = UDim2.new(1,-96,0,38) rangeBox.Position = UDim2.new(0,48,0,132) rangeBox.BackgroundColor3 = Color3.fromRGB(30,30,42) rangeBox.Text = "100" rangeBox.PlaceholderText = "Type Range... ex: 30" rangeBox.PlaceholderColor3 = Color3.fromRGB(150,150,170) rangeBox.TextColor3 = Color3.fromRGB(255,255,255) rangeBox.Font = Enum.Font.GothamBold rangeBox.TextSize = 13 rangeBox.BorderSizePixel = 0 Instance.new("UICorner", rangeBox).CornerRadius = UDim.new(0,12)
local rangePlus = Instance.new("TextButton", pagePlant) rangePlus.Size = UDim2.new(0,44,0,38) rangePlus.Position = UDim2.new(1,-44,0,132) rangePlus.BackgroundColor3 = Color3.fromRGB(34,197,94) rangePlus.Text = "+" rangePlus.TextColor3 = Color3.fromRGB(255,255,255) rangePlus.Font = Enum.Font.GothamBlack rangePlus.TextSize = 18 rangePlus.BorderSizePixel = 0 Instance.new("UICorner", rangePlus).CornerRadius = UDim.new(0,12)
local rangeInfo = Instance.new("TextLabel", pagePlant) rangeInfo.Size = UDim2.new(1,0,0,40) rangeInfo.Position = UDim2.new(0,0,0,178) rangeInfo.Text = "Range 100 = Lahat tataniman\nRange 30 = Yung malapit lang sa'yo (mas mabilis)\nRange 15 = Sobrang lapit lang, pinaka-mabilis" rangeInfo.TextColor3 = Color3.fromRGB(160,160,180) rangeInfo.BackgroundTransparency = 1 rangeInfo.Font = Enum.Font.GothamBold rangeInfo.TextSize = 10 rangeInfo.TextWrapped = true rangeInfo.TextXAlignment = Enum.TextXAlignment.Left
local plantInfo = Instance.new("TextLabel", pagePlant) plantInfo.Size = UDim2.new(1,0,0,40) plantInfo.Position = UDim2.new(0,0,0,224) plantInfo.Text = "Mabilis na mag-plant. Seed lang hahawakan." plantInfo.TextColor3 = Color3.fromRGB(160,160,180) plantInfo.BackgroundTransparency = 1 plantInfo.Font = Enum.Font.GothamBold plantInfo.TextSize = 11 plantInfo.TextWrapped = true
local buyBtn, buyPill, buyKnob = mkToggle(pageShop, "🛒", "BUY ALL", 0, Color3.fromRGB(59,130,246), true)
local coinBtn, coinPill, coinKnob = mkToggle(pageEvent, "🪙", "COIN", 0, Color3.fromRGB(250,204,21), true)
local eventBtn, eventPill, eventKnob = mkToggle(pageEvent, "🎁", "EVENT GIFT", 56, Color3.fromRGB(168,85,247), true)
local eggCommonBtn, eggCommonPill, eggCommonKnob = mkToggle(pageEgg, "🥚", "PLACE COMMON", 0, Color3.fromRGB(0,200,100), false)
local eggUncommonBtn, eggUncommonPill, eggUncommonKnob = mkToggle(pageEgg, "🥚", "PLACE UNCOMMON", 56, Color3.fromRGB(0,170,255), false)
local eggHatchBtn, eggHatchPill, eggHatchKnob = mkToggle(pageEgg, "🐣", "AUTO HATCH", 112, Color3.fromRGB(255,100,100), false)
local eggBothBtn = Instance.new("TextButton", pageEgg) eggBothBtn.Size = UDim2.new(1,0,0,44) eggBothBtn.Position = UDim2.new(0,0,0,168) eggBothBtn.BackgroundColor3 = Color3.fromRGB(255,170,0) eggBothBtn.Text = "PLACE BOTH: OFF" eggBothBtn.TextColor3 = Color3.fromRGB(0,0,0) eggBothBtn.Font = Enum.Font.GothamBold eggBothBtn.TextSize = 11 eggBothBtn.BorderSizePixel = 0 Instance.new("UICorner", eggBothBtn).CornerRadius = UDim.new(0,14)
local eggCountLabel = Instance.new("TextLabel", pageEgg) eggCountLabel.Size = UDim2.new(1,0,0,20) eggCountLabel.Position = UDim2.new(0,0,0,220) eggCountLabel.Text = "🥚 NAKA-LAPAG: 0 / 9" eggCountLabel.TextColor3 = Color3.fromRGB(255,255,255) eggCountLabel.Font = Enum.Font.GothamBold eggCountLabel.TextSize = 11 eggCountLabel.TextXAlignment = Enum.TextXAlignment.Left eggCountLabel.BackgroundTransparency = 1
local eggInfo = Instance.new("TextLabel", pageEgg) eggInfo.Size = UDim2.new(1,0,0,40) eggInfo.Position = UDim2.new(0,0,0,242) eggInfo.Text = "Pag 9/9 na, hinto muna mag-place.\nPag na-hatch na, saka ulit magpa-place." eggInfo.TextColor3 = Color3.fromRGB(160,160,180) eggInfo.BackgroundTransparency = 1 eggInfo.Font = Enum.Font.GothamBold eggInfo.TextSize = 10 eggInfo.TextWrapped = true eggInfo.TextXAlignment = Enum.TextXAlignment.Left
fruitBtn.MouseButton1Click:Connect(function() Fruit = not Fruit setToggle(fruitBtn,fruitPill,fruitKnob,Fruit) end)
speedBtn.MouseButton1Click:Connect(function() speedOn = not speedOn setToggle(speedBtn,speedPill,speedKnob,speedOn) end)
waterBtn.MouseButton1Click:Connect(function() Water = not Water setToggle(waterBtn,waterPill,waterKnob,Water) end)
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
local function updateKg()
    local mn = tonumber(kgMinBox.Text) local mx = tonumber(kgMaxBox.Text)
    if mn then FruitMinKg = mn end
    if mx then FruitMaxKg = mx end
    kgInfo.Text = "KG: " .. FruitMinKg .. " - " .. FruitMaxKg .. " KG lang kukunin!"
    status.Text = "KG SET: " .. FruitMinKg .. " - " .. FruitMaxKg
end
kgMinBox.FocusLost:Connect(updateKg)
kgMaxBox.FocusLost:Connect(updateKg)
kgBelowBtn.MouseButton1Click:Connect(function() FruitMinKg = 0 FruitMaxKg = 5 kgMinBox.Text = "0" kgMaxBox.Text = "5" kgInfo.Text = "BELOW KG: 0 - 5 KG lang!" status.Text = "FRUIT: BELOW 5 KG LANG!" end)
kgHighBtn.MouseButton1Click:Connect(function() FruitMinKg = 10 FruitMaxKg = 999 kgMinBox.Text = "10" kgMaxBox.Text = "999" kgInfo.Text = "HIGH KG: 10+ KG lang!" status.Text = "FRUIT: HIGH 10+ KG LANG!" end)
local function updateRange()
    local v = tonumber(rangeBox.Text)
    if v then PlantRange = math.clamp(v, 5, 500) rangeBox.Text = tostring(PlantRange) end
    if PlantRange >= 100 then rangeLabel.Text = "📏 PLANT RANGE: " .. PlantRange .. " (Lahat)"
    else rangeLabel.Text = "📏 PLANT RANGE: " .. PlantRange .. " (Malapit lang)"
    end
    status.Text = "RANGE SET: " .. PlantRange
end
rangeBox.FocusLost:Connect(updateRange)
rangeMinus.MouseButton1Click:Connect(function() PlantRange = math.max(5, PlantRange - 10) rangeBox.Text = tostring(PlantRange) updateRange() end)
rangePlus.MouseButton1Click:Connect(function() PlantRange = math.min(500, PlantRange + 10) rangeBox.Text = tostring(PlantRange) updateRange() end)
plantToggle.MouseButton1Click:Connect(function() AutoPlant = not AutoPlant setToggle(plantToggle,plantPill,plantKnob,AutoPlant) status.Text = AutoPlant and "PLANTING FAST: "..SelectedSeed.."! Range "..PlantRange or "READY! PLANT: "..SelectedSeed if not AutoPlant then pcall(function() P.Character:FindFirstChildOfClass("Humanoid"):UnequipTools() end) end end)
buyBtn.MouseButton1Click:Connect(function() BuyAll = not BuyAll setToggle(buyBtn,buyPill,buyKnob,BuyAll) end)
coinBtn.MouseButton1Click:Connect(function() Coin = not Coin setToggle(coinBtn,coinPill,coinKnob,Coin) end)
eventBtn.MouseButton1Click:Connect(function() Event = not Event setToggle(eventBtn,eventPill,eventKnob,Event) end)
eggCommonBtn.MouseButton1Click:Connect(function() EggCommonOn = not EggCommonOn setToggle(eggCommonBtn,eggCommonPill,eggCommonKnob,EggCommonOn) status.Text = EggCommonOn and "EGG: Common ON" or "EGG: Common OFF" end)
eggUncommonBtn.MouseButton1Click:Connect(function() EggUncommonOn = not EggUncommonOn setToggle(eggUncommonBtn,eggUncommonPill,eggUncommonKnob,EggUncommonOn) status.Text = EggUncommonOn and "EGG: Uncommon ON" or "EGG: Uncommon OFF" end)
eggHatchBtn.MouseButton1Click:Connect(function() EggHatchOn = not EggHatchOn setToggle(eggHatchBtn,eggHatchPill,eggHatchKnob,EggHatchOn) status.Text = EggHatchOn and "EGG: Hatch ON" or "EGG: Hatch OFF" end)
eggBothBtn.MouseButton1Click:Connect(function()
    local newVal = not (EggCommonOn and EggUncommonOn)
    EggCommonOn = newVal EggUncommonOn = newVal
    setToggle(eggCommonBtn,eggCommonPill,eggCommonKnob,EggCommonOn) setToggle(eggUncommonBtn,eggUncommonPill,eggUncommonKnob,EggUncommonOn)
    eggBothBtn.Text = newVal and "PLACE BOTH: ON" or "PLACE BOTH: OFF"
    eggBothBtn.BackgroundColor3 = newVal and Color3.fromRGB(0,200,100) or Color3.fromRGB(255,170,0)
    status.Text = newVal and "EGG: BOTH ON" or "EGG: BOTH OFF"
end)
local function showPage(page, activeBtn) pageHome.Visible = false pagePlant.Visible = false pageShop.Visible = false pageEvent.Visible = false pageEgg.Visible = false page.Visible = true for _, b in pairs({homeBtn, plantBtnSide, shopBtnSide, eventBtnSide, eggBtnSide}) do b.BackgroundColor3 = Color3.fromRGB(35,35,50) end activeBtn.BackgroundColor3 = Color3.fromRGB(168,85,247) end
homeBtn.MouseButton1Click:Connect(function() showPage(pageHome, homeBtn) end) plantBtnSide.MouseButton1Click:Connect(function() showPage(pagePlant, plantBtnSide) end) shopBtnSide.MouseButton1Click:Connect(function() showPage(pageShop, shopBtnSide) end) eventBtnSide.MouseButton1Click:Connect(function() showPage(pageEvent, eventBtnSide) end) eggBtnSide.MouseButton1Click:Connect(function() showPage(pageEgg, eggBtnSide) end) showPage(pageHome, homeBtn)
local seedList = {"Carrot Seed","Strawberry Seed","Daisy Rose Seed","Blueberry Seed","Tomato Seed","Corn Seed","Apple Seed","Emerald Oak Seed","Glowberry Seed","Pumpkin Seed","Watermelon Seed","Banana Seed","Bamboo Seed","Coconut Seed","Mango Seed","Dragon Fruit Seed","Pineapple Seed","Golden Apple Seed","Sunflower Seed","Phoenix Apple Seed","Sugar Apple Seed","Burning Bud Seed"}
local seedGui = Instance.new("Frame", holder) seedGui.Size = UDim2.new(0,230,0,300) seedGui.Position = UDim2.new(1,5,0,60) seedGui.BackgroundColor3 = Color3.fromRGB(18,18,28) seedGui.Visible = false seedGui.ClipsDescendants = true seedGui.ZIndex = 30 Instance.new("UICorner", seedGui).CornerRadius = UDim.new(0,18)
local seedTitle = Instance.new("TextLabel", seedGui) seedTitle.Size = UDim2.new(1,0,0,36) seedTitle.Text = "🌱 PILI KA NG SEED" seedTitle.TextColor3 = Color3.fromRGB(255,255,255) seedTitle.BackgroundColor3 = Color3.fromRGB(255,170,0) seedTitle.Font = Enum.Font.GothamBold seedTitle.TextSize = 13 seedTitle.ZIndex = 31 Instance.new("UICorner", seedTitle).CornerRadius = UDim.new(0,18)
local scroll = Instance.new("ScrollingFrame", seedGui) scroll.Size = UDim2.new(1,-10,1,-44) scroll.Position = UDim2.new(0,5,0,40) scroll.BackgroundTransparency = 1 scroll.ScrollBarThickness = 5 scroll.CanvasSize = UDim2.new(0,0,0,#seedList*36) scroll.ZIndex = 31
local layout = Instance.new("UIListLayout", scroll) layout.Padding = UDim.new(0,4)
for _, seedName in ipairs(seedList) do local b = Instance.new("TextButton", scroll) b.Size = UDim2.new(1,-4,0,32) b.BackgroundColor3 = (seedName == SelectedSeed) and Color3.fromRGB(34,197,94) or Color3.fromRGB(35,35,48) b.Text = (seedName == SelectedSeed and "✅ " or "") .. seedName b.TextColor3 = Color3.fromRGB(255,255,255) b.Font = Enum.Font.GothamBold b.TextSize = 12 b.ZIndex = 32 Instance.new("UICorner", b).CornerRadius = UDim.new(0,10) b.MouseButton1Click:Connect(function() SelectedSeed = seedName selectBtn.Text = "▼ SELECT SEED: " .. seedName status.Text = "READY! PLANT: " .. seedName for _, other in pairs(scroll:GetChildren()) do if other:IsA("TextButton") then local isSel = other.Text:find(seedName, 1, true) other.BackgroundColor3 = isSel and Color3.fromRGB(34,197,94) or Color3.fromRGB(35,35,48) if isSel then other.Text = "✅ " .. seedName else other.Text = other.Text:gsub("✅ ", "") end end end seedGui.Visible = false end) end
selectBtn.MouseButton1Click:Connect(function() seedGui.Visible = not seedGui.Visible end)
local fruitList = {"All","Carrot","Strawberry","Blueberry","Tomato","Corn","Apple","Pumpkin","Watermelon","Banana","Bamboo","Coconut","Mango","Dragon Fruit","Pineapple","Golden Apple","Sunflower","Daisy Rose"}
local fruitGui = Instance.new("Frame", holder) fruitGui.Size = UDim2.new(0,230,0,300) fruitGui.Position = UDim2.new(1,5,0,60) fruitGui.BackgroundColor3 = Color3.fromRGB(18,18,28) fruitGui.Visible = false fruitGui.ClipsDescendants = true fruitGui.ZIndex = 30 Instance.new("UICorner", fruitGui).CornerRadius = UDim.new(0,18)
local fruitTitle = Instance.new("TextLabel", fruitGui) fruitTitle.Size = UDim2.new(1,0,0,36) fruitTitle.Text = "🍎 PILI KA NG FRUIT" fruitTitle.TextColor3 = Color3.fromRGB(255,255,255) fruitTitle.BackgroundColor3 = Color3.fromRGB(255,170,0) fruitTitle.Font = Enum.Font.GothamBold fruitTitle.TextSize = 13 fruitTitle.ZIndex = 31 Instance.new("UICorner", fruitTitle).CornerRadius = UDim.new(0,18)
local fruitScroll = Instance.new("ScrollingFrame", fruitGui) fruitScroll.Size = UDim2.new(1,-10,1,-44) fruitScroll.Position = UDim2.new(0,5,0,40) fruitScroll.BackgroundTransparency = 1 fruitScroll.ScrollBarThickness = 5 fruitScroll.CanvasSize = UDim2.new(0,0,0,#fruitList*36) fruitScroll.ZIndex = 31
local fruitLayout = Instance.new("UIListLayout", fruitScroll) fruitLayout.Padding = UDim.new(0,4)
for _, fruitName in ipairs(fruitList) do local b = Instance.new("TextButton", fruitScroll) b.Size = UDim2.new(1,-4,0,32) b.BackgroundColor3 = (fruitName == SelectedFruit) and Color3.fromRGB(34,197,94) or Color3.fromRGB(35,35,48) b.Text = (fruitName == SelectedFruit and "✅ " or "") .. fruitName b.TextColor3 = Color3.fromRGB(255,255,255) b.Font = Enum.Font.GothamBold b.TextSize = 12 b.ZIndex = 32 Instance.new("UICorner", b).CornerRadius = UDim.new(0,10) b.MouseButton1Click:Connect(function() SelectedFruit = fruitName fruitSelectBtn.Text = "▼ FRUIT: " .. fruitName status.Text = "FRUIT SELECT: " .. fruitName for _, other in pairs(fruitScroll:GetChildren()) do if other:IsA("TextButton") then local isSel = other.Text:find(fruitName, 1, true) other.BackgroundColor3 = isSel and Color3.fromRGB(34,197,94) or Color3.fromRGB(35,35,48) if isSel then other.Text = "✅ " .. fruitName else other.Text = other.Text:gsub("✅ ", "") end end end fruitGui.Visible = false end) end
fruitSelectBtn.MouseButton1Click:Connect(function() fruitGui.Visible = not fruitGui.Visible seedGui.Visible = false end)
local menuBtn = Instance.new("TextButton", holder) menuBtn.Size = UDim2.new(0,48,0,48) menuBtn.Position = UDim2.new(1,-8,0,180) menuBtn.Text = "<" menuBtn.TextColor3 = Color3.fromRGB(255,255,255) menuBtn.BackgroundColor3 = Color3.fromRGB(236,72,153) menuBtn.Font = Enum.Font.GothamBlack menuBtn.TextSize = 22 menuBtn.BorderSizePixel = 0 menuBtn.ZIndex = 40 Instance.new("UICorner", menuBtn).CornerRadius = UDim.new(1,0)
local isMini = false local moved = 0 menuBtn.Activated:Connect(function() if moved < 10 then isMini = not isMini main.Visible = not isMini seedGui.Visible = false fruitGui.Visible = false menuBtn.Text = isMini and ">" or "<" menuBtn.Position = isMini and UDim2.new(0,0,0,180) or UDim2.new(1,-8,0,180) end moved = 0 end)
local dragging = false local ds = nil local sp = nil
dragHandle.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = true ds = i.Position sp = holder.Position moved = 0 end end) dragHandle.InputEnded:Connect(function(i) dragging = false end)
UIS.InputChanged:Connect(function(i) if dragging and (i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseMovement) then local d = i.Position - ds moved = d.Magnitude holder.Position = UDim2.new(sp.X.Scale, sp.X.Offset + d.X, sp.Y.Scale, sp.Y.Offset + d.Y) end end)
menuBtn.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = true ds = i.Position sp = holder.Position moved = 0 end end) menuBtn.InputEnded:Connect(function() dragging = false end)
local function countEggs()
    local char = P.Character local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return 0 end
    local seen = {}
    local count = 0
    for _, v in pairs(workspace:GetDescendants()) do
        if v:IsA("Model") and v.Name:lower():find("egg") then
            local full = v:GetFullName():lower()
            if full:find("shop") then continue end
            local ok, pos = pcall(function() return v:GetPivot().Position end)
            if ok and (pos - hrp.Position).Magnitude <= 80 then
                local key = math.floor(pos.X) .. "," .. math.floor(pos.Z)
                if not seen[key] then seen[key] = true count = count + 1 end
            end
        end
    end
    return count
end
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
task.spawn(function()
    local cachedPositions = {}
    local lastScan = 0
    while true do
        task.wait(0.02)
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
            if held and not isSeedTool(held) then hum:UnequipTools() task.wait(0.02) held = nil end
            if not held then
                local seedTool = backpack:FindFirstChild(SelectedSeed)
                if not seedTool or not isSeedTool(seedTool) then
                    for _, tool in pairs(backpack:GetChildren()) do if isSeedTool(tool) then seedTool = tool break end end
                end
                if not seedTool then status.Text = "WALANG SEED: " .. SelectedSeed task.wait(0.5) continue end
                hum:EquipTool(seedTool) task.wait(0.02)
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
            local toPlant = {}
            for _, pos in pairs(cachedPositions) do
                if (pos - h.Position).Magnitude <= PlantRange then table.insert(toPlant, pos) end
            end
            if #toPlant == 0 then toPlant = cachedPositions end
            for _, pos in pairs(toPlant) do
                if not AutoPlant then break end
                pcall(function() PlantSeed:FireServer(pos) end)
                status.Text = "PLANTING SUPER FAST: " .. SelectedSeed .. " | Range " .. PlantRange
                task.wait(0.01)
            end
            task.wait(0.1)
        else
            cachedPositions = {}
        end
    end
end)
task.spawn(function()
    while true do
        task.wait(0.5)
        if Fruit then
            local h = P.Character and P.Character:FindFirstChild("HumanoidRootPart")
            if h then
                for _, p in pairs(workspace:GetDescendants()) do
                    if p:IsA("ProximityPrompt") and p.Enabled then
                        local par = p.Parent
                        if par then
                            local obj = (p.ObjectText or ""):lower()
                            local act = (p.ActionText or ""):lower()
                            local full = "" pcall(function() full = p:GetFullName():lower() end)
                            local isFruit = obj:find("fruit") or obj:find("apple") or obj:find("berry") or obj:find("crop") or obj:find("harvest") or obj:find("collect") or obj:find("pick") or act:find("harvest") or act:find("collect") or act:find("pick") or act:find("fruit") or full:find("fruit") or full:find("crop") or full:find("plant")
                            local bawal = full:find("shop") or full:find("gift") or full:find("present") or full:find("christmas") or full:find("coin") or full:find("egg") or full:find("seed")
                            if SelectedFruit ~= "All" then
                                local want = SelectedFruit:lower()
                                local match = obj:find(want, 1, true) or act:find(want, 1, true) or full:find(want, 1, true)
                                if not match then isFruit = false end
                            end
                            if isFruit and not bawal then
                                local kgText = obj .. " " .. act .. " " .. full
                                local kgNum = kgText:match("(%d+%.?%d*)%s*kg")
                                local kg = kgNum and tonumber(kgNum) or nil
                                if kg then
                                    if kg < FruitMinKg or kg > FruitMaxKg then isFruit = false end
                                end
                                if isFruit then
                                    local pos = nil pcall(function() if par:IsA("BasePart") then pos = par.Position else pos = par:GetPivot().Position end end)
                                    if pos and (h.Position - pos).Magnitude <= 60 then
                                        pcall(function() fireproximityprompt(p) end)
                                        status.Text = "FRUIT: " .. SelectedFruit .. " " .. FruitMinKg .. "-" .. FruitMaxKg .. "KG!"
                                        task.wait(0.1)
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end
end)
task.spawn(function() local mode = "GIFT" local coinTime = 0 while true do task.wait(0.15) if not Event and not Coin then task.wait(0.5) continue end if AutoPlant then task.wait(0.5) continue end local char = P.Character local h = char and char:FindFirstChild("HumanoidRootPart") local hum = char and char:FindFirstChildOfClass("Humanoid") if h and hum then if not Event and Coin then mode = "COIN" end if not Coin and Event then mode = "GIFT" end if mode == "GIFT" then if speedOn then hum.WalkSpeed = 42 else hum.WalkSpeed = 16 end if not Event then task.wait(0.3) continue end local best = nil local bestPos = nil local bestDist = 9999 for _, v in pairs(workspace:GetDescendants()) do if v:IsA("ProximityPrompt") and v.Enabled then local par = v.Parent if par then local obj = (v.ObjectText or ""):lower() local act = (v.ActionText or ""):lower() local full = "" pcall(function() full = v:GetFullName():lower() end) local bawal = full:find("shop") or full:find("gear") or full:find("seed") or full:find("egg") or full:find("trade") or full:find("well") local isGift = obj:find("christmas gift") and act:find("open") if isGift and not bawal then local pos = nil pcall(function() if par:IsA("BasePart") then pos = par.Position else pos = par:GetPivot().Position end end) if pos then local d = (h.Position - pos).Magnitude if d < bestDist then bestDist = d best = v bestPos = pos end end end end end end if best and bestPos then if bestDist > 5 then status.Text = "GIFT • 42 SA GIFT "..math.floor(bestDist).."m" hum:MoveTo(bestPos) else status.Text = "GIFT • OPEN AGAD!" pcall(function() fireproximityprompt(best) end) task.wait(0.15) pcall(function() fireproximityprompt(best, 1) end) if Coin then mode = "COIN" coinTime = tick() task.wait(0.8) else task.wait(0.5) end end else status.Text = "HINTAY NG GIFT..." end else if speedOn then hum.WalkSpeed = 55 else hum.WalkSpeed = 16 end if not Coin then mode = "GIFT" continue end local best = nil local bestPos = nil local bestDist = 9999 for _, v in pairs(workspace:GetDescendants()) do if v:IsA("BasePart") then local n = v.Name:lower() if n:find("coin") then local d = (h.Position - v.Position).Magnitude if d < 60 and d < bestDist then bestDist = d best = v bestPos = v.Position end end end end if best and bestPos then coinTime = tick() status.Text = "COIN • 55 COLLECT! "..math.floor(bestDist).."m" hum:MoveTo(bestPos) else if tick() - coinTime > 1.5 then status.Text = "COIN • UBOS! BALIK GIFT!" mode = "GIFT" task.wait(0.2) end end end end end end)
task.spawn(function() while true do task.wait(2) if BuyAll then local list = {} for _, v in pairs(P.PlayerGui:GetDescendants()) do if v:IsA("TextLabel") and v.Visible and v.Text and v.Text:find("BUY") then local full = "" pcall(function() full = v:GetFullName():lower() end) local isShop = full:find("seed") or full:find("gear") or full:find("egg") local isEvent = full:find("event") or full:find("santa") or full:find("christmas") or full:find("gift") or full:find("robux") or full:find("crate") or full:find("spin") or full:find("coin") local isTP = full:find("teleport") or full:find("goto") if isShop and not isEvent and not isTP then local btn = v.Parent if btn and (btn:IsA("ImageButton") or btn:IsA("TextButton") or btn:IsA("Frame")) then table.insert(list, btn) end end end end if #list > 0 then for _, btn in pairs(list) do if btn and btn.Parent then pcall(function() for _, c in pairs(getconnections(btn.MouseButton1Click)) do c:Fire() end end) pcall(function() for _, c in pairs(getconnections(btn.Activated)) do c:Fire() end end) task.wait(0.05) end end end end end end)
task.spawn(function() local last = 0 while true do task.wait(1) if Water and not AutoPlant then local char = P.Character local h = char and char:FindFirstChild("HumanoidRootPart") if h then local tool = char:FindFirstChildOfClass("Tool") if tool and tool.Name:lower():find("bucket") then for _, p in pairs(workspace:GetDescendants()) do if p:IsA("ProximityPrompt") and p.Enabled then local a = (p.ActionText or ""):lower() local pn = p.Parent and p.Parent.Name:lower() or "" if a:find("get water") or pn:find("well") then local pos = nil pcall(function() if p.Parent:IsA("BasePart") then pos = p.Parent.Position else pos = p.Parent:GetPivot().Position end end) if pos and (pos - h.Position).Magnitude <= 13 then local now = tick() if now - last > 1.2 then last = now for i = 1, 2 do pcall(function() fireproximityprompt(p) end) task.wait(0.15) end end end end end end end end end end end)
task.spawn(function()
    local eggIdx = 0
    while true do
        task.wait(0.6)
        if not EggCommonOn and not EggUncommonOn then continue end
        local current = countEggs()
        eggCountLabel.Text = "🥚 NAKA-LAPAG: " .. current .. " / 9"
        if current >= EggMax then
            status.Text = "EGG: 9/9 MAX - Hintay ma-hatch!"
            task.wait(1)
            continue
        end
        local char = P.Character local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if not char or not hrp then continue end
        eggIdx = eggIdx + 1
        if eggIdx > 9 then eggIdx = 1 end
        local gx = ((eggIdx - 1) % 3 - 1) * 6
        local gz = (math.floor((eggIdx - 1) / 3) % 3 - 1) * 6
        local nextPos = hrp.Position + Vector3.new(gx, 0, gz)
        if EggCommonOn then
            pcall(function() EggPlace:FireServer("egg:Common Egg", nextPos) end)
            task.wait(0.6)
            local newCount = countEggs()
            if newCount > current then
                status.Text = "EGG: Placed Common (" .. newCount .. "/9)"
                current = newCount
            else
                status.Text = "EGG: Try ulit... baka cooldown / walang egg!"
            end
        elseif EggUncommonOn then
            pcall(function() EggPlace:FireServer("egg:Uncommon Egg", nextPos) end)
            task.wait(0.6)
        end
    end
end)
task.spawn(function()
    while true do
        task.wait(0.5)
        if not EggHatchOn then continue end
        local char = P.Character local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if not char or not hrp then continue end
        for _, pr in pairs(workspace:GetDescendants()) do
            if pr:IsA("ProximityPrompt") and pr.Enabled then
                local act = (pr.ActionText or ""):lower() local obj = (pr.ObjectText or ""):lower() local full = "" pcall(function() full = pr:GetFullName():lower() end)
                local isHatch = act:find("hatch") or obj:find("hatch") or (obj:find("egg") and act:find("open"))
                local isEgg = full:find("egg")
                if (isHatch or isEgg) and not full:find("shop") then
                    local par = pr.Parent local pos = nil pcall(function() if par:IsA("BasePart") then pos = par.Position else pos = par:GetPivot().Position end end)
                    if pos and (pos - hrp.Position).Magnitude <= 25 then
                        status.Text = "EGG: Hatching..."
                        pcall(function() fireproximityprompt(pr) end)
                        task.wait(0.5)
                        eggCountLabel.Text = "🥚 NAKA-LAPAG: " .. countEggs() .. " / 9"
                        break
                    end
                end
            end
        end
    end
end)
print("GAV + EGG 9 MAX + FRUIT SELECT + KG DONE!")
