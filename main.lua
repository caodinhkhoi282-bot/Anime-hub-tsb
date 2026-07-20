local p,ts,uis,rs,st,vim=game:GetService("Players"),game:GetService("TweenService"),game:GetService("UserInputService"),game:GetService("RunService"),game:GetService("Stats"),game:GetService("VirtualInputManager")
local lp=p.LocalPlayer local pg=lp:WaitForChild("PlayerGui")
if pg:FindFirstChild("AnimeHubTSB") then pg.AnimeHubTSB:Destroy() end
local mt=getrawmetatable(game) local nc=mt.__namecall setreadonly(mt,false) mt.__namecall=newcclosure(function(o,...) local m=getnamecallmethod() if o==lp and (m=="Kick" or m=="kick") then return nil end return nc(o,...) end) setreadonly(mt,true)
local sg=Instance.new("ScreenGui",pg) sg.Name,sg.ResetOnSpawn="AnimeHubTSB",false
local it=Instance.new("TextLabel",sg) it.Size,it.Text,it.TextColor3,it.Font,it.TextSize,it.TextTransparency,it.BackgroundTransparency,it.ZIndex=UDim2.new(1,0,1,0),"AnimeHubTSB",Color3.fromRGB(230,40,40),Enum.Font.FredokaOne,10,1,1,100
local stx=Instance.new("TextLabel",it) stx.Size,stx.Position,stx.Text,stx.TextColor3,stx.Font,stx.TextSize,stx.TextTransparency,stx.BackgroundTransparency,stx.ZIndex=UDim2.new(1,0,0,50),UDim2.new(0,0,0.5,40),"Creator: DINH_KHOI28215\nUpdate: 2.1 Fixed Mod",Color3.fromRGB(200,200,200),Enum.Font.FredokaOne,10,1,1,100
local is=Instance.new("UIStroke",it) is.Color,is.Thickness,is.Transparency=Color3.new(0,0,0),3,1
ts:Create(it,TweenInfo.new(0.8,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{TextSize=55,TextTransparency=0}):Play()
ts:Create(stx,TweenInfo.new(0.8,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{TextSize=18,Position=UDim2.new(0,0,0.5,50),TextTransparency=0}):Play()
ts:Create(is,TweenInfo.new(0.8),{Transparency=0}):Play() task.wait(2.5)
ts:Create(it,TweenInfo.new(0.5),{TextTransparency=1}):Play() ts:Create(stx,TweenInfo.new(0.5),{TextTransparency=1}):Play() ts:Create(is,TweenInfo.new(0.5),{Transparency=1}):Play() task.wait(0.5) it:Destroy()

local csp,anf=16,false task.spawn(function() while task.wait() do pcall(function() if lp.Character and lp.Character:FindFirstChild("Humanoid") then lp.Character.Humanoid.WalkSpeed=csp end if anf and lp.Character and lp.Character:FindFirstChild("HumanoidRootPart") then local r=lp.Character.HumanoidRootPart r.RotVelocity=Vector3.new(0,0,0) r.Velocity=Vector3.new(r.Velocity.X,math.clamp(r.Velocity.Y,-100,100),r.Velocity.Z) end end) end end)
local defaultBg,altBg="rbxassetid://111292397714901","rbxassetid://115830626233149"
local mi=Instance.new("ImageLabel",sg) mi.Name,mi.Size,mi.Position,mi.Image,mi.ScaleType,mi.Active,mi.Draggable,mi.ZIndex="MainImage",UDim2.new(0,480,0,340),UDim2.new(0.5,-240,0.5,-170),defaultBg,Enum.ScaleType.Crop,true,true,1
Instance.new("UICorner",mi).CornerRadius=UDim.new(0,12) local ms=Instance.new("UIStroke",mi) ms.Color,ms.Thickness=Color3.fromRGB(230,40,40),2
local tb=Instance.new("TextButton",sg) tb.Size,tb.Position,tb.Text,tb.BackgroundColor3,tb.TextColor3,tb.Font,tb.TextSize,tb.Visible,tb.ZIndex=UDim2.new(0,140,0,35),UDim2.new(0,15,0.5,-17),"💥 Open Anime Hub TSB",Color3.fromRGB(45,15,15),Color3.new(1,1,1),Enum.Font.FredokaOne,10,false,20
Instance.new("UICorner",tb).CornerRadius=UDim.new(0,8) Instance.new("UIStroke",tb).Color=Color3.fromRGB(255,40,40)
local mb=Instance.new("TextButton",mi) mb.Size,mb.Position,mb.Text,mb.Font,mb.TextSize,mb.TextColor3,mb.BackgroundTransparency,mb.ZIndex=UDim2.new(0,30,0,30),UDim2.new(1,-40,0,5),"—",Enum.Font.FredokaOne,14,Color3.new(1,1,1),1,5
mb.MouseButton1Click:Connect(function() mi.Visible,tb.Visible=false,true end) tb.MouseButton1Click:Connect(function() mi.Visible,tb.Visible=true,false end)
local pf=Instance.new("Frame",mi) pf.Size,pf.Position,pf.BackgroundTransparency,pf.ZIndex=UDim2.new(0,110,0,45),UDim2.new(0,10,1,-55),1,3
local ai=Instance.new("ImageLabel",pf) ai.Size,ai.Position,ai.BackgroundTransparency,ai.ZIndex=UDim2.new(0,36,0,36),UDim2.new(0,0,0.5,-18),1,4 Instance.new("UICorner",ai).CornerRadius=UDim.new(1,0) Instance.new("UIStroke",ai).Color=Color3.fromRGB(230,40,40) ai.Image=p:GetUserThumbnailAsync(lp.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size420x420)
local nl=Instance.new("TextLabel",pf) nl.Size,nl.Position,nl.Text,nl.TextColor3,nl.Font,nl.TextSize,nl.TextXAlignment,nl.TextTruncate,nl.BackgroundTransparency,nl.ZIndex=UDim2.new(1,-42,1,0),UDim2.new(0,42,0,0),lp.DisplayName,Color3.new(1,1,1),Enum.Font.FredokaOne,10,Enum.TextXAlignment.Left,Enum.TextTruncate.AtEnd,1,4 Instance.new("UIStroke",nl).Color=Color3.new(0,0,0)
local th=Instance.new("Frame",mi) th.Size,th.Position,th.BackgroundTransparency,th.ZIndex=UDim2.new(0,110,1,-115),UDim2.new(0,10,0,45),1,2
local ct=Instance.new("Frame",mi) ct.Size,ct.Position,ct.BackgroundTransparency,ct.ZIndex=UDim2.new(1,-145,1,-60),UDim2.new(0,135,0,45),1,2
local tabs,f={},{}
local function createTab(n)
    local b=Instance.new("TextButton",th) b.Size,b.Position,b.Text,b.BackgroundColor3,b.TextColor3,b.Font,b.TextSize,b.ZIndex=UDim2.new(1,0,0,22),UDim2.new(0,0,0,(#tabs*24)),n,Color3.fromRGB(30,15,15),Color3.fromRGB(240,200,200),Enum.Font.FredokaOne,9,3 Instance.new("UICorner",b).CornerRadius=UDim.new(0,5) Instance.new("UIStroke",b).Color=Color3.fromRGB(230,40,40)
    local sf=Instance.new("ScrollingFrame",ct) sf.Name,sf.Size,sf.Visible,sf.BackgroundTransparency,sf.CanvasSize,sf.ScrollBarThickness,sf.ZIndex=n,UDim2.new(1,0,1,0),false,1,UDim2.new(0,0,2.5,0),2,3 table.insert(tabs,b) f[n]=sf
    b.MouseButton1Click:Connect(function() for _,ot in ipairs(tabs) do ot.BackgroundColor3,ot.TextColor3=Color3.fromRGB(30,15,15),Color3.fromRGB(240,200,200) end for _,of in pairs(f) do of.Visible=false end b.BackgroundColor3,b.TextColor3,sf.Visible=Color3.fromRGB(95,25,25),Color3.new(1,1,1),true end)
end
local function createToggle(par,n,y,d,cb)
    local b=Instance.new("TextButton",par) b.Size,b.Position,b.Text=UDim2.new(0.95,0,0,32),UDim2.new(0.025,0,0,y),n..(d and " [ON]" or " [OFF]") b.BackgroundColor3=d and Color3.fromRGB(95,25,25) or Color3.fromRGB(30,15,15) b.TextColor3,b.Font,b.TextSize,b.ZIndex=Color3.new(1,1,1),Enum.Font.FredokaOne,10,4 Instance.new("UICorner",b).CornerRadius=UDim.new(0,6) Instance.new("UIStroke",b).Color=Color3.fromRGB(230,40,40) local en=d
    b.MouseButton1Click:Connect(function() en=not en b.BackgroundColor3=en and Color3.fromRGB(95,25,25) or Color3.fromRGB(30,15,15) b.Text=n..(en and " [ON]" or " [OFF]") cb(en) end)
end
local function createSlider(par,t,mn,mx,d,y,cb)
    local sb=Instance.new("Frame",par) sb.Size,sb.Position,sb.BackgroundColor3,sb.ZIndex=UDim2.new(0.95,0,0,42),UDim2.new(0.025,0,0,y),Color3.fromRGB(30,15,15),4 Instance.new("UICorner",sb).CornerRadius=UDim.new(0,6) Instance.new("UIStroke",sb).Color=Color3.fromRGB(230,40,40)
    local l=Instance.new("TextLabel",sb) l.Size,l.Position,l.Text,l.TextColor3,l.Font,l.TextSize,l.TextXAlignment,l.BackgroundTransparency,l.ZIndex=UDim2.new(0.7,0,0.5,0),UDim2.new(0,10,0,2),t,Color3.new(1,1,1),Enum.Font.FredokaOne,9,Enum.TextXAlignment.Left,1,5
    local vl=Instance.new("TextLabel",sb) vl.Size,vl.Position,vl.Text,vl.TextColor3,vl.Font,vl.TextSize,vl.TextXAlignment,vl.BackgroundTransparency,vl.ZIndex=UDim2.new(0.25,0,0.5,0),UDim2.new(0.7,-10,0,2),tostring(d),Color3.fromRGB(255,60,60),Enum.Font.FredokaOne,9,Enum.TextXAlignment.Right,1,5
    local tk=Instance.new("Frame",sb) tk.Size,tk.Position,tk.BackgroundColor3,tk.BorderSizePixel,tk.ZIndex=UDim2.new(1,-20,0,4),UDim2.new(0,10,0.7,-2),Color3.fromRGB(20,5,5),0,5
    local fl=Instance.new("Frame",tk) fl.Size,fl.BackgroundColor3,fl.BorderSizePixel,fl.ZIndex=UDim2.new((d-mn)/(mx-mn),0,1,0),Color3.fromRGB(255,40,40),0,5
    local tg=Instance.new("Frame",tk) tg.Size,tg.Position,tg.BackgroundColor3,tg.ZIndex=UDim2.new(0,10,0,10),UDim2.new((d-mn)/(mx-mn),-5,0.5,-5),Color3.new(1,1,1),5 Instance.new("UICorner",tg).CornerRadius=UDim.new(1,0)
    local function upd(i) local pos=math.clamp((i.Position.X-tk.AbsolutePosition.X)/tk.AbsoluteSize.X,0,1) local val=math.floor(mn+((mx-mn)*pos)) vl.Text=tostring(val) fl.Size=UDim2.new(pos,0,1,0) tg.Position=UDim2.new(pos,-5,0.5,-5) cb(val) end
    local drag=false sb.InputBegan:Connect(function(i) if (i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch) then drag=true if par:IsA("ScrollingFrame") then par.ScrollingEnabled=false end upd(i) end end)
    uis.InputChanged:Connect(function(i) if drag and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then upd(i) end end)
    uis.InputEnded:Connect(function(i) if (i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch) then if drag then drag=false if par:IsA("ScrollingFrame") then par.ScrollingEnabled=true end end end end)
end

createTab("Server") createTab("Fps") createTab("Player") createTab("Auto farm") createTab("Fling") createTab("Esp") createTab("Auto block") createTab("Settings")

-- SERVER
local sbx=Instance.new("Frame",f["Server"]) sbx.Size,sbx.Position,sbx.BackgroundTransparency,sbx.ZIndex=UDim2.new(0.95,0,0,110),UDim2.new(0.025,0,0,10),1,4 Instance.new("UIStroke",sbx).Color=Color3.fromRGB(230,40,40)
local lbl,fbl,pbl=Instance.new("TextLabel",sbx),Instance.new("TextLabel",sbx),Instance.new("TextLabel",sbx)
lbl.Size,lbl.Position,lbl.Text,lbl.TextColor3,lbl.Font,lbl.TextSize,lbl.BackgroundTransparency,lbl.ZIndex=UDim2.new(1,-20,0,25),UDim2.new(0,10,0,10),"Đo Độ trễ: 0 ms",Color3.new(1,1,1),Enum.Font.FredokaOne,10,1,5 Instance.new("UIStroke",lbl).Color=Color3.new(0,0,0)
fbl.Size,fbl.Position,fbl.Text,fbl.TextColor3,fbl.Font,fbl.TextSize,fbl.BackgroundTransparency,fbl.ZIndex=UDim2.new(1,-20,0,25),UDim2.new(0,10,0,35),"Đo fps: 0",Color3.new(1,1,1),Enum.Font.FredokaOne,10,1,5 Instance.new("UIStroke",fbl).Color=Color3.new(0,0,0)
pbl.Size,pbl.Position,pbl.Text,pbl.TextColor3,pbl.Font,pbl.TextSize,fbl.BackgroundTransparency,pbl.ZIndex=UDim2.new(1,-20,0,25),UDim2.new(0,10,0,60),"Đo ping: 0 ms",Color3.new(1,1,1),Enum.Font.FredokaOne,10,1,5 Instance.new("UIStroke",pbl).Color=Color3.new(0,0,0)
rs.RenderStepped:Connect(function() local lt=os.clock() task.wait() local ct=os.clock() fbl.Text="Đo fps: "..tostring(math.floor(1/(ct-lt))) pbl.Text="Đo ping: "..tostring(math.floor(st.Network.ServerStatsItem["Data Ping"]:GetValue())).." ms" lbl.Text="Đo Độ trễ: "..tostring(math.floor(st.Network.ServerStatsItem["Internal Delay"]:GetValue())).." ms" end)

-- FPS
createToggle(f["Fps"],"🚀 Tăng Fps (Tối ưu Map)",10,false,function(v) if v then pcall(function() for _,x in ipairs(workspace:GetDescendants()) do if x:IsA("BasePart") then x.Material=Enum.Material.SmoothPlastic if x:IsA("MeshPart") then x.TextureID="" end elseif x:IsA("Decal") or x:IsA("Texture") then x:Destroy() end end end) end end)

-- PLAYER (TÀNG HÌNH ĐỘC QUYỀN - KHÔNG THỂ BỊ KHÓA TARGET)
local invActive = false
local myClone = nil
createSlider(f["Player"],"Tốc độ (Speed)",16,150,16,10,function(v) csp=v end)
createToggle(f["Player"],"🛡️ Anti Ban / Anti Kick",57,true,function() end)
createToggle(f["Player"],"🌀 Anti Fling (Chống văng)",94,false,function(v) anf=v end)
createToggle(f["Player"],"👥 Semi-Invisible (Tàng hình Đánh được)",131,false,function(v)
    invActive = v
    pcall(function()
        local char = lp.Character
        if invActive and char and char:FindFirstChild("LowerTorso") then
            -- Tạo xác ảo hiển thị bán trong suốt trên máy mình để dễ điều khiển
            char.Archivable = true
            myClone = char:Clone()
            myClone.Parent = workspace
            for _, cPart in ipairs(myClone:GetDescendants()) do
                if cPart:IsA("BasePart") or cPart:IsA("Decal") then
                    cPart.CanCollide = false
                    if cPart:IsA("BasePart") then cPart.Transparency = 0.5 end
                end
            end
            
            -- Đồng bộ vị trí xác ảo theo nhân vật thật ẩn dưới đất
            task.spawn(function()
                while invActive and char and char:FindFirstChild("HumanoidRootPart") and myClone do
                    local hrp = char.HumanoidRootPart
                    myClone:SetPrimaryPartCFrame(hrp.CFrame * CFrame.new(0, 15, 0))
                    hrp.CFrame = hrp.CFrame * CFrame.new(0, -15, 0) -- Giấu cơ thể thật dưới đất sâu 15 đơn vị
                    task.wait()
                end
            end)
        else
            -- Tắt hack: Phục hồi lại trạng thái bình thường
            if myClone then myClone:Destroy() myClone = nil end
            if char and char:FindFirstChild("HumanoidRootPart") then
                char.HumanoidRootPart.CFrame = char.HumanoidRootPart.CFrame * CFrame.new(0, 15, 0)
            end
        end
    end)
end)

-- AUTO FARM
local tn,fsp,fd,afa="",100,5,false local ib=Instance.new("TextBox",f["Auto farm"]) ib.Size,ib.Position,ib.PlaceholderText=UDim2.new(0.95,0,0,32),UDim2.new(0.025,0,0,10),"Ghi tên người chơi..." ib.BackgroundColor3,ib.TextColor3,ib.Font,ib.TextSize,ib.ZIndex=Color3.fromRGB(30,15,15),Color3.new(1,1,1),Enum.Font.FredokaOne,10,4 Instance.new("UICorner",ib) Instance.new("UIStroke",ib).Color=Color3.fromRGB(230,40,40) ib:GetPropertyChangedSignal("Text"):Connect(function() tn=ib.Text end)
createSlider(f["Auto farm"],"Tốc độ xoay (1-10000)",1,10000,100,50,function(v) fsp=v end) createSlider(f["Auto farm"],"Khoảng cách (1-100)",1,100,5,97,function(v) fd=v end)
createToggle(f["Auto farm"],"Auto Farm Start/Stop",144,false,function(v) afa=v if afa then task.spawn(function() local a=0 while afa do local tp=nil for _,pl in ipairs(p:GetPlayers()) do if pl.Name:lower():sub(1,#tn)==tn:lower() and tn~="" then tp=pl break end end if tp and tp.Character and tp.Character:FindFirstChild("HumanoidRootPart") and lp.Character and lp.Character:FindFirstChild("HumanoidRootPart") then local th,mh=tp.Character.HumanoidRootPart,lp.Character.HumanoidRootPart a=a+math.rad(fsp*0.05) local o=Vector3.new(math.cos(a)*fd,2,math.sin(a)*fd) mh.CFrame=CFrame.new(th.Position+o,th.Position) end task.wait() end end) end end)

-- FLING
local fltn,fla="",false local fib=Instance.new("TextBox",f["Fling"]) fib.Size,fib.Position,fib.PlaceholderText=UDim2.new(0.95,0,0,32),UDim2.new(0.025,0,0,10),"Nhập tên để fling..." fib.BackgroundColor3,fib.TextColor3,fib.Font,fib.TextSize,fib.ZIndex=Color3.fromRGB(30,15,15),Color3.new(1,1,1),Enum.Font.FredokaOne,10,4 Instance.new("UICorner",fib) Instance.new("UIStroke",fib).Color=Color3.fromRGB(230,40,40) fib:GetPropertyChangedSignal("Text"):Connect(function() fltn=fib.Text end)
createToggle(f["Fling"],"Start / Stop Fling",50,false,function(v) fla=v if fla then task.spawn(function() local bcf=nil if lp.Character and lp.Character:FindFirstChild("HumanoidRootPart") then bcf=lp.Character.HumanoidRootPart.CFrame end while fla do pcall(function() local target=nil for _,pl in ipairs(p:GetPlayers()) do if pl.Name:lower():sub(1,#fltn)==fltn:lower() and fltn~="" then target=pl break end end if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") and lp.Character and lp.Character:FindFirstChild("HumanoidRootPart") and lp.Character:FindFirstChild("Humanoid") then local th,mh,hd=target.Character.HumanoidRootPart,lp.Character.HumanoidRootPart,lp.Character.Humanoid hd.PlatformStand=true mh.RotVelocity=Vector3.new(0,10000,0) mh.Velocity=Vector3.new(0,10000,0) mh.CFrame=th.CFrame*CFrame.new(math.random(-1,1),0,math.random(-1,1)) else if bcf and lp.Character and lp.Character:FindFirstChild("HumanoidRootPart") then lp.Character.HumanoidRootPart.CFrame=bcf end end end) task.wait(0.01) end pcall(function() if lp.Character and lp.Character:FindFirstChild("Humanoid") then lp.Character.Humanoid.PlatformStand=false end if bcf and lp.Character and lp.Character:FindFirstChild("HumanoidRootPart") then lp.Character.HumanoidRootPart.CFrame=bcf lp.Character.HumanoidRootPart.Velocity=Vector3.new(0,0,0) lp.Character.HumanoidRootPart.RotVelocity=Vector3.new(0,0,0) end end) end) end end)

-- ESP
local epa=false createToggle(f["Esp"],"Esp Player",10,false,function(v) epa=v for _,pl in pairs(p:GetPlayers()) do if pl~=lp and pl.Character then local hl=pl.Character:FindFirstChild("TSBEsp") if hl then hl:Destroy() end if epa then hl=Instance.new("Highlight",pl.Character) hl.Name,hl.FillColor="TSBEsp",Color3.fromRGB(230,40,40) end end end end)

-- AUTO BLOCK
local aba=false createToggle(f["Auto block"],"Auto Block (Chống Đòn)",10,false,function(v) aba=v end)
task.spawn(function() local blk=false while task.wait(0.01) do if aba then pcall(function() local mh=lp.Character and lp.Character:FindFirstChild("HumanoidRootPart") local nblk=false if mh then for _,pl in ipairs(p:GetPlayers()) do if pl~=lp and pl.Character and pl.Character:FindFirstChild("HumanoidRootPart") then local th=pl.Character.HumanoidRootPart local mag=(mh.Position-th.Position).Magnitude if mag<=14 then if th.Velocity.Magnitude>15 or pl.Character:FindFirstChild("Attacking") or (pl.Character:FindFirstChild("Humanoid") and pl.Character.Humanoid.FloorMaterial==Enum.Material.Air) then nblk=true break end end end end end if nblk~=blk then blk=nblk vim:SendKeyEvent(nblk,"F",false,game) end end) else if blk then blk=false vim:SendKeyEvent(false,"F",false,game) end end end end)

-- SETTINGS
local ci,cl=1,{Color3.fromRGB(230,40,40),Color3.fromRGB(255,105,180),Color3.fromRGB(255,255,255),Color3.fromRGB(150,85,255)}
local clb=Instance.new("TextButton",f["Settings"]) clb.Size,clb.Position,clb.Text=UDim2.new(0.95,0,0,32),UDim2.new(0.025,0,0,10),"🎨 Chỉnh màu viền GUI" clb.BackgroundColor3,clb.TextColor3,clb.Font,clb.TextSize,clb.ZIndex=Color3.fromRGB(30,15,15),Color3.new(1,1,1),Enum.Font.FredokaOne,10,4 Instance.new("UICorner",clb) local cls=Instance.new("UIStroke",clb) cls.Color=Color3.new(1,1,1) clb.MouseButton1Click:Connect(function() ci=ci%#cl+1 ms.Color=cl[ci] end)
createSlider(f["Settings"],"Kích thước GUI (%)",50,150,100,47,function(v) mi.Size=UDim2.new(0,480*(v/100),0,340*(v/100)) end)
local bgt=Instance.new("TextButton",f["Settings"]) bgt.Size,bgt.Position,bgt.Text=UDim2.new(0.95,0,0,32),UDim2.new(0.025,0,0,94),"🖼️ Đổi ảnh nền GUI" bgt.BackgroundColor3,bgt.TextColor3,bgt.Font,bgt.TextSize,bgt.ZIndex=Color3.fromRGB(30,15,15),Color3.new(1,1,1),Enum.Font.FredokaOne,10,4 Instance.new("UICorner",bgt) Instance.new("UIStroke",bgt).Color=Color3.fromRGB(230,40,40)
bgt.MouseButton1Click:Connect(function() mi.Image = (mi.Image == defaultBg) and altBg or defaultBg end)
local dcb=Instance.new("TextButton",f["Settings"]) dcb.Size,dcb.Position,dcb.Text=UDim2.new(0.95,0,0,32),UDim2.new(0.025,0,0,136),"🔗 Copy the Discord link" dcb.BackgroundColor3,dcb.TextColor3,dcb.Font,dcb.TextSize,dcb.ZIndex=Color3.fromRGB(45,20,20),Color3.new(1,1,1),Enum.Font.FredokaOne,10,4 Instance.new("UICorner",dcb) local dcs=Instance.new("UIStroke",dcb) dcs.Color=Color3.fromRGB(230,40,40)
dcb.MouseButton1Click:Connect(function() setclipboard("https://discord.gg/QNp6dqzP4") dcb.Text="✓ Copied Link!" task.wait(2) dcb.Text="🔗 Copy the Discord link" end)

f["Server"].Visible,tabs[1].BackgroundColor3,tabs[1].TextColor3=true,Color3.fromRGB(95,25,25),Color3.new(1,1,1)
