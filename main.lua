-- [[ ANIME HUB TSB PREMIUM - FIXED SUB-BACKGROUND TRANSPARENCY ]]
local Players, TweenService, UserInputService, RunService, Stats = game:GetService("Players"), game:GetService("TweenService"), game:GetService("UserInputService"), game:GetService("RunService"), game:GetService("Stats")
local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

if PlayerGui:FindFirstChild("AnimeHubTSB") then PlayerGui.AnimeHubTSB:Destroy() end
local ScreenGui = Instance.new("ScreenGui", PlayerGui) ScreenGui.Name = "AnimeHubTSB" ScreenGui.ResetOnSpawn = false

-- 1. INTRO ANIME HUB TSB
local IntroText = Instance.new("TextLabel", ScreenGui) IntroText.Size, IntroText.Text, IntroText.TextColor3, IntroText.Font, IntroText.TextSize, IntroText.TextTransparency, IntroText.BackgroundTransparency, IntroText.ZIndex = UDim2.new(1, 0, 1, 0), "Anime Hub TSB", Color3.fromRGB(230, 40, 40), Enum.Font.FredokaOne, 10, 1, 1, 100
local SubText = Instance.new("TextLabel", IntroText) SubText.Size, SubText.Position, SubText.Text, SubText.TextColor3, SubText.Font, SubText.TextSize, SubText.TextTransparency, SubText.BackgroundTransparency, SubText.ZIndex = UDim2.new(1, 0, 0, 30), UDim2.new(0, 0, 0.5, 40), "Update 1.0", Color3.fromRGB(200, 200, 200), Enum.Font.FredokaOne, 10, 1, 1, 100
local IntroStroke = Instance.new("UIStroke", IntroText) IntroStroke.Color, IntroStroke.Thickness, IntroStroke.Transparency = Color3.fromRGB(0, 0, 0), 3, 1
TweenService:Create(IntroText, TweenInfo.new(0.8, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {TextSize = 55, TextTransparency = 0}):Play()
TweenService:Create(SubText, TweenInfo.new(0.8, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {TextSize = 20, TextTransparency = 0.4}):Play()
TweenService:Create(IntroStroke, TweenInfo.new(0.8), {Transparency = 0}):Play() task.wait(2.2)
TweenService:Create(IntroText, TweenInfo.new(0.5), {TextTransparency = 1}):Play() task.wait(0.5) IntroText:Destroy()

-- 2. MAIN IMAGE BACKGROUND
local MainImage = Instance.new("ImageLabel", ScreenGui) MainImage.Name, MainImage.Size, MainImage.Position, MainImage.Image, MainImage.ScaleType, MainImage.BackgroundTransparency, MainImage.Active, MainImage.Draggable, MainImage.ZIndex = "MainImage", UDim2.new(0, 480, 0, 340), UDim2.new(0.5, -240, 0.5, -170), "rbxassetid://111292397714901", Enum.ScaleType.Crop, 0, true, true, 1
Instance.new("UICorner", MainImage).CornerRadius = UDim.new(0, 12)
local MainStroke = Instance.new("UIStroke", MainImage) MainStroke.Color, MainStroke.Thickness = Color3.fromRGB(230, 40, 40), 2

local ToggleBtn = Instance.new("TextButton", ScreenGui) ToggleBtn.Size, ToggleBtn.Position, ToggleBtn.Text, ToggleBtn.BackgroundColor3, ToggleBtn.TextColor3, ToggleBtn.Font, ToggleBtn.TextSize, ToggleBtn.Visible, ToggleBtn.ZIndex = UDim2.new(0, 140, 0, 35), UDim2.new(0, 15, 0.5, -17), "💥 Open Anime Hub TSB", Color3.fromRGB(45, 15, 15), Color3.fromRGB(255, 255, 255), Enum.Font.FredokaOne, 10, false, 20
Instance.new("UICorner", ToggleBtn).CornerRadius = UDim.new(0, 8)
local TBtnStroke = Instance.new("UIStroke", ToggleBtn) TBtnStroke.Color, TBtnStroke.Thickness = Color3.fromRGB(255, 40, 40), 1.2

local MinBtn = Instance.new("TextButton", MainImage) MinBtn.Size, MinBtn.Position, MinBtn.Text, MinBtn.Font, MinBtn.TextSize, MinBtn.TextColor3, MinBtn.BackgroundTransparency, MinBtn.ZIndex = UDim2.new(0, 30, 0, 30), UDim2.new(1, -40, 0, 5), "—", Enum.Font.FredokaOne, 14, Color3.fromRGB(255, 255, 255), 1, 5
MinBtn.MouseButton1Click:Connect(function() MainImage.Visible, ToggleBtn.Visible = false, true end)
ToggleBtn.MouseButton1Click:Connect(function() MainImage.Visible, ToggleBtn.Visible = true, false end)

-- 3. PROFILE (GIỮ NỀN TRONG SUỐT)
local ProfileFrame = Instance.new("Frame", MainImage) ProfileFrame.Size, ProfileFrame.Position, ProfileFrame.BackgroundTransparency, ProfileFrame.ZIndex = UDim2.new(0, 110, 0, 45), UDim2.new(0, 10, 1, -55), 1, 3
local AvatarImage = Instance.new("ImageLabel", ProfileFrame) AvatarImage.Size, AvatarImage.Position, AvatarImage.BackgroundTransparency, AvatarImage.ZIndex = UDim2.new(0, 36, 0, 36), UDim2.new(0, 0, 0.5, -18), 1, 4
Instance.new("UICorner", AvatarImage).CornerRadius = UDim.new(1, 0)
local AvStroke = Instance.new("UIStroke", AvatarImage) AvStroke.Color = Color3.fromRGB(230, 40, 40)
AvatarImage.Image = Players:GetUserThumbnailAsync(Player.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size420x420)
local NameLabel = Instance.new("TextLabel", ProfileFrame) NameLabel.Size, NameLabel.Position, NameLabel.Text, NameLabel.TextColor3, NameLabel.Font, NameLabel.TextSize, NameLabel.TextXAlignment, NameLabel.TextTruncate, NameLabel.BackgroundTransparency, NameLabel.ZIndex = UDim2.new(1, -42, 1, 0), UDim2.new(0, 42, 0, 0), Player.DisplayName, Color3.fromRGB(255, 255, 255), Enum.Font.FredokaOne, 10, Enum.TextXAlignment.Left, Enum.TextTruncate.AtEnd, 1, 4
Instance.new("UIStroke", NameLabel).Color = Color3.fromRGB(0, 0, 0)

-- 4. HOLDER & CONTENT BOXES (KHUNG CHỨA TOÀN BỘ TRONG SUỐT)
local TabHolder = Instance.new("Frame", MainImage) TabHolder.Size, TabHolder.Position, TabHolder.BackgroundTransparency, TabHolder.ZIndex = UDim2.new(0, 110, 1, -115), UDim2.new(0, 10, 0, 45), 1, 2
local Content = Instance.new("Frame", MainImage) Content.Size, Content.Position, Content.BackgroundTransparency, Content.ZIndex = UDim2.new(1, -145, 1, -60), UDim2.new(0, 135, 0, 45), 1, 2
local tabs, f = {}, {}

local function createTab(name)
    -- Giữ nguyên màu nền nút Tab cũ
    local btn = Instance.new("TextButton", TabHolder) btn.Size, btn.Position, btn.Text, btn.BackgroundColor3, btn.TextColor3, btn.Font, btn.TextSize, btn.ZIndex = UDim2.new(1, 0, 0, 22), UDim2.new(0, 0, 0, (#tabs * 24)), name, Color3.fromRGB(30, 15, 15), Color3.fromRGB(240, 200, 200), Enum.Font.FredokaOne, 9, 3
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5) local s = Instance.new("UIStroke", btn) s.Color = Color3.fromRGB(230, 40, 40)
    -- Khung phụ cuộn trang (ScrollingFrame) được XÓA BỎ NỀN hoàn toàn (BackgroundTransparency = 1)
    local sf = Instance.new("ScrollingFrame", Content) sf.Name, sf.Size, sf.Visible, sf.BackgroundTransparency, sf.CanvasSize, sf.ScrollBarThickness, sf.ZIndex = name, UDim2.new(1, 0, 1, 0), false, 1, UDim2.new(0, 0, 2.2, 0), 2, 3
    table.insert(tabs, btn) f[name] = sf
    btn.MouseButton1Click:Connect(function()
        for _, oBtn in ipairs(tabs) do oBtn.BackgroundColor3, oBtn.TextColor3 = Color3.fromRGB(30, 15, 15), Color3.fromRGB(240, 200, 200) end
        for _, oFrame in pairs(f) do oFrame.Visible = false end btn.BackgroundColor3, btn.TextColor3, sf.Visible = Color3.fromRGB(95, 25, 25), Color3.new(1, 1, 1), true
    end)
end

local function createToggle(parent, name, yPos, default, callback)
    -- Nút bật/tắt chức năng vẫn giữ màu nền riêng biệt
    local btn = Instance.new("TextButton", parent) btn.Size, btn.Position, btn.Text, btn.BackgroundColor3, btn.TextColor3, btn.Font, btn.TextSize, btn.ZIndex = UDim2.new(0.95, 0, 0, 32), UDim2.new(0.025, 0, 0, yPos), name .. (default and " [ON]" or " [OFF]"), default and Color3.fromRGB(95, 25, 25) or Color3.fromRGB(30, 15, 15), Color3.fromRGB(255, 255, 255), Enum.Font.FredokaOne, 10, 4
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6) local s = Instance.new("UIStroke", btn) s.Color = Color3.fromRGB(230, 40, 40)
    local enabled = default
    btn.MouseButton1Click:Connect(function() enabled = not enabled btn.BackgroundColor3 = enabled and Color3.fromRGB(95, 25, 25) or Color3.fromRGB(30, 15, 15) btn.Text = name .. (enabled and " [ON]" or " [OFF]") callback(enabled) end)
end

local function createSlider(parent, text, min, max, default, yPos, callback)
    -- Thanh kéo Slider vẫn giữ màu nền riêng biệt để phân biệt thanh kéo
    local sliderBg = Instance.new("Frame", parent) sliderBg.Size, sliderBg.Position, sliderBg.BackgroundColor3, sliderBg.ZIndex = UDim2.new(0.95, 0, 0, 42), UDim2.new(0.025, 0, 0, yPos), Color3.fromRGB(30, 15, 15), 4
    Instance.new("UICorner", sliderBg).CornerRadius = UDim.new(0, 6) local s = Instance.new("UIStroke", sliderBg) s.Color = Color3.fromRGB(230, 40, 40)
    local label = Instance.new("TextLabel", sliderBg) label.Size, label.Position, label.Text, label.TextColor3, label.Font, label.TextSize, label.TextXAlignment, label.BackgroundTransparency, label.ZIndex = UDim2.new(0.7, 0, 0.5, 0), UDim2.new(0, 10, 0, 2), text, Color3.fromRGB(255, 255, 255), Enum.Font.FredokaOne, 9, Enum.TextXAlignment.Left, 1, 5
    local valLabel = Instance.new("TextLabel", sliderBg) valLabel.Size, valLabel.Position, valLabel.Text, valLabel.TextColor3, valLabel.Font, valLabel.TextSize, valLabel.TextXAlignment, valLabel.BackgroundTransparency, valLabel.ZIndex = UDim2.new(0.25, 0, 0.5, 0), UDim2.new(0.7, -10, 0, 2), tostring(default), Color3.fromRGB(255, 60, 60), Enum.Font.FredokaOne, 9, Enum.TextXAlignment.Right, 1, 5
    local track = Instance.new("Frame", sliderBg) track.Size, track.Position, track.BackgroundColor3, track.BorderSizePixel, track.ZIndex = UDim2.new(1, -20, 0, 4), UDim2.new(0, 10, 0.7, -2), Color3.fromRGB(20, 5, 5), 0, 5
    local fill = Instance.new("Frame", track) fill.Size, fill.BackgroundColor3, fill.BorderSizePixel, fill.ZIndex = UDim2.new((default - min) / (max - min), 0, 1, 0), Color3.fromRGB(255, 40, 40), 0, 5
    local trigger = Instance.new("Frame", track) trigger.Size, trigger.Position, trigger.BackgroundColor3, trigger.ZIndex = UDim2.new(0, 10, 0, 10), UDim2.new((default - min) / (max - min), -5, 0.5, -5), Color3.fromRGB(255, 255, 255), 5
    Instance.new("UICorner", trigger).CornerRadius = UDim.new(1, 0) local dragging = false
    local function update(input)
        local pos = math.clamp((input.Position.X - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1) local value = math.floor(min + ((max - min) * pos))
        valLabel.Text = tostring(value) fill.Size = UDim2.new(pos, 0, 1, 0) trigger.Position = UDim2.new(pos, -5, 0.5, -5) callback(value)
    end
    trigger.InputBegan:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = true end end)
    UserInputService.InputEnded:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end end)
    UserInputService.InputChanged:Connect(function(input) if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then update(input) end end)
end

-- KHỞI TẠO CÁC TABS
createTab("Server") createTab("Fps") createTab("Player") createTab("Auto farm") createTab("Combat") createTab("Esp") createTab("Auto block") createTab("Settings")

-- 5. CHỨC NĂNG TỪNG TAB
-- SERVER (Khung nhỏ Server đã được XÓA BỎ NỀN - BackgroundTransparency = 1)
local SBox = Instance.new("Frame", f["Server"]) SBox.Size, SBox.Position, SBox.BackgroundTransparency, SBox.ZIndex = UDim2.new(0.95, 0, 0, 110), UDim2.new(0.025, 0, 0, 10), 1, 4
local ss = Instance.new("UIStroke", SBox) ss.Color = Color3.fromRGB(230, 40, 40)
local LatencyLabel = Instance.new("TextLabel", SBox) LatencyLabel.Size, LatencyLabel.Position, LatencyLabel.Text, LatencyLabel.TextColor3, LatencyLabel.Font, LatencyLabel.TextSize, LatencyLabel.BackgroundTransparency, LatencyLabel.ZIndex = UDim2.new(1, -20, 0, 25), UDim2.new(0, 10, 0, 10), "Đo Độ trễ: 0 ms", Color3.new(1,1,1), Enum.Font.FredokaOne, 10, 1, 5
Instance.new("UIStroke", LatencyLabel).Color = Color3.fromRGB(0,0,0)
local FpsLabel = Instance.new("TextLabel", SBox) FpsLabel.Size, FpsLabel.Position, FpsLabel.Text, FpsLabel.TextColor3, FpsLabel.Font, FpsLabel.TextSize, FpsLabel.BackgroundTransparency, FpsLabel.ZIndex = UDim2.new(1, -20, 0, 25), UDim2.new(0, 10, 0, 35), "Đo fps: 0", Color3.new(1,1,1), Enum.Font.FredokaOne, 10, 1, 5
Instance.new("UIStroke", FpsLabel).Color = Color3.fromRGB(0,0,0)
local PingLabel = Instance.new("TextLabel", SBox) PingLabel.Size, PingLabel.Position, PingLabel.Text, PingLabel.TextColor3, PingLabel.Font, PingLabel.TextSize, PingLabel.BackgroundTransparency, PingLabel.ZIndex = UDim2.new(1, -20, 0, 25), UDim2.new(0, 10, 0, 60), "Đo ping: 0 ms", Color3.new(1,1,1), Enum.Font.FredokaOne, 10, 1, 5
Instance.new("UIStroke", PingLabel).Color = Color3.fromRGB(0,0,0)
task.spawn(function() local lastTime = os.clock() RunService.RenderStepped:Connect(function() local currentTime = os.clock() FpsLabel.Text = "Đo fps: " .. tostring(math.floor(1 / (currentTime - lastTime))) lastTime = currentTime PingLabel.Text = "Đo ping: " .. tostring(math.floor(Stats.Network.ServerStatsItem["Data Ping"]:GetValue())) .. " ms" LatencyLabel.Text = "Đo Độ trễ: " .. tostring(math.floor(Stats.Network.ServerStatsItem["Internal Delay"]:GetValue())) .. " ms" end) end)

-- FPS
createToggle(f["Fps"], "🚀 Tăng Fps (Tối ưu hóa Map)", 10, false, function(v) if v then pcall(function() for _, x in ipairs(workspace:GetDescendants()) do if x:IsA("BasePart") then x.Material = Enum.Material.SmoothPlastic if x:IsA("MeshPart") then x.TextureID = "" end elseif x:IsA("Decal") or x:IsA("Texture") then x:Destroy() end end end) end end)

-- PLAYER
createSlider(f["Player"], "Tốc độ (Speed)", 16, 150, 16, 10, function(v) if Player.Character and Player.Character:FindFirstChild("Humanoid") then Player.Character.Humanoid.WalkSpeed = v end end)
createSlider(f["Player"], "Nhảy cao (Jump Power)", 50, 300, 50, 57, function(v) if Player.Character and Player.Character:FindFirstChild("Humanoid") then Player.Character.Humanoid.UseJumpPower, Player.Character.Humanoid.JumpPower = true, v end end)

-- AUTO FARM
local TargetName, FarmSpeed, AutoFarmActive = "", 100, false
local InputBox = Instance.new("TextBox", f["Auto farm"]) InputBox.Size, InputBox.Position, InputBox.PlaceholderText, InputBox.Text, InputBox.BackgroundColor3, InputBox.TextColor3, InputBox.Font, InputBox.TextSize, InputBox.ZIndex = UDim2.new(0.95, 0, 0, 32), UDim2.new(0.025, 0, 0, 10), "Ghi tên người chơi...", "", Color3.fromRGB(30, 15, 15), Color3.new(1,1,1), Enum.Font.FredokaOne, 10, 4
Instance.new("UICorner", InputBox) local InpStroke = Instance.new("UIStroke", InputBox) InpStroke.Color = Color3.fromRGB(230, 40, 40)
InputBox:GetPropertyChangedSignal("Text"):Connect(function() TargetName = InputBox.Text end)
createSlider(f["Auto farm"], "Tốc độ xoay (1-1000)", 1, 1000, 100, 50, function(v) FarmSpeed = v end)
createToggle(f["Auto farm"], "Auto Farm Start/Stop", 100, false, function(v)
    AutoFarmActive = v
    if AutoFarmActive then task.spawn(function() local angle = 0 while AutoFarmActive do local tPlayer = nil for _, p in ipairs(Players:GetPlayers()) do if p.Name:lower():sub(1, #TargetName) == TargetName:lower() and TargetName ~= "" then tPlayer = p break end end if tPlayer and tPlayer.Character and tPlayer.Character:FindFirstChild("HumanoidRootPart") and Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") then local tHRP, myHRP = tPlayer.Character.HumanoidRootPart, Player.Character.HumanoidRootPart angle = angle + math.rad(FarmSpeed * 0.05) local offset = Vector3.new(math.cos(angle) * 5, 2, math.sin(angle) * 5) myHRP.CFrame = CFrame.new(tHRP.Position + offset, tHRP.Position) end task.wait() end end) end
end)

-- COMBAT
local BlueComboActive = false
createToggle(f["Combat"], "Combo The Strongest Hero 1.0", 10, false, function(v) BlueComboActive = v end)
Player.CharacterAdded:Connect(function(char) local tool = char:WaitForChild("Tool", 5) or char:FindFirstChildOfClass("Tool") if tool then tool.Activated:Connect(function() if BlueComboActive then local target = nil for _, p in ipairs(Players:GetPlayers()) do if p ~= Player and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then if (Player.Character.HumanoidRootPart.Position - p.Character.HumanoidRootPart.Position).Magnitude < 15 then target = p break end end end if target then Player.Character.HumanoidRootPart.CFrame = target.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3) * CFrame.Angles(0, math.pi, 0) task.spawn(function() for i = 1, 4 do game:GetService("VirtualInputManager"):SendKeyEvent(true, tostring(i), false, game) task.wait(0.1) end end) end end end) end end)

-- ESP
local EspActive = false
createToggle(f["Esp"], "Esp Player", 10, false, function(v) EspActive = v for _, p in pairs(Players:GetPlayers()) do if p ~= Player and p.Character then local hl = p.Character:FindFirstChild("TSBEsp") if hl then hl:Destroy() end if EspActive then hl = Instance.new("Highlight", p.Character) hl.Name = "TSBEsp" hl.FillColor = Color3.fromRGB(230, 40, 40) end end end end)

-- AUTO BLOCK
local AutoBlockActive = false
createToggle(f["Auto block"], "Auto Block", 10, false, function(v)
    AutoBlockActive = v
    if AutoBlockActive then task.spawn(function() while AutoBlockActive do local danger = false for _, p in ipairs(Players:GetPlayers()) do if p ~= Player and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then if (Player.Character.HumanoidRootPart.Position - p.Character.HumanoidRootPart.Position).Magnitude < 12 and (p.Character:FindFirstChild("Attacking") or p.Character.Humanoid.FloorMaterial == Enum.Material.Air) then danger = true break end end end if danger then game:GetService("VirtualInputManager"):SendKeyEvent(true, "F", false, game) else game:GetService("VirtualInputManager"):SendKeyEvent(false, "F", false, game) end task.wait(0.05) end end) end
end)

-- SETTINGS
local ColorIndex, Colors = 1, {Color3.fromRGB(230, 40, 40), Color3.fromRGB(255, 105, 180), Color3.fromRGB(255, 255, 255), Color3.fromRGB(150, 85, 255)}
local ColorBtn = Instance.new("TextButton", f["Settings"]) ColorBtn.Size, ColorBtn.Position, ColorBtn.Text, ColorBtn.BackgroundColor3, ColorBtn.TextColor3, ColorBtn.Font, ColorBtn.TextSize, ColorBtn.ZIndex = UDim2.new(0.95, 0, 0, 32), UDim2.new(0.025, 0, 0, 10), "🎨 Chỉnh màu viền GUI", Color3.fromRGB(30, 15, 15), Color3.new(1,1,1), Enum.Font.FredokaOne, 10, 4
Instance.new("UICorner", ColorBtn) local ColStroke = Instance.new("UIStroke", ColorBtn) ColStroke.Color = Color3.new(1,1,1)
ColorBtn.MouseButton1Click:Connect(function() ColorIndex = ColorIndex % #Colors + 1 MainStroke.Color = Colors[ColorIndex] end)
createSlider(f["Settings"], "Kích thước GUI (%)", 50, 150, 100, 50, function(v) MainImage.Size = UDim2.new(0, 480 * (v/100), 0, 340 * (v/100)) end)

-- DEFAULT SELECTION
f["Server"].Visible = true tabs[1].BackgroundColor3, tabs[1].TextColor3 = Color3.fromRGB(95, 25, 25), Color3.new(1, 1, 1)
