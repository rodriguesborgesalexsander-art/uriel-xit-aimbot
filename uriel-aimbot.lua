-- URIEL XIT AIMBOT - GitHub Version
local Players,RIS,UIS=game:GetService("Players"),game:GetService("RunService"),game:GetService("UserInputService")
local LP=Players.LocalPlayer
local Cam=workspace.CurrentCamera
local Enabled,MaxDist,FOV,Smooth=false,300,150,0.2
local TeamCheck,ESP,ESPRGB,PanelVis=false,true,true,true
local hue,espHue,spd=0,0,0.5
local highlights={}
local scr=Instance.new("ScreenGui")
scr.Name="UrielXitAimbot"
scr.ResetOnSpawn=false
scr.IgnoreGuiInset=true
scr.Parent=LP:WaitForChild("PlayerGui")
local fov=Instance.new("Frame")
fov.Size=UDim2.new(0,FOV*2,0,FOV*2)
fov.AnchorPoint=Vector2.new(0.5,0.5)
fov.Position=UDim2.new(0.5,0,0.5,0)
fov.BackgroundTransparency=1
fov.Parent=scr
local fovSt=Instance.new("UIStroke")
fovSt.Thickness=2
fovSt.Color=Color3.fromHSV(hue,1,1)
fovSt.Transparency=0.5
fovSt.Parent=fov
Instance.new("UICorner",fov).CornerRadius=UDim.new(1,0)
local pnl=Instance.new("Frame")
pnl.Size=UDim2.new(0,300,0,270)
pnl.Position=UDim2.new(0,20,0,20)
pnl.BackgroundColor3=Color3.fromRGB(18,18,24)
pnl.Active=true
pnl.Draggable=true
pnl.Parent=scr
Instance.new("UICorner",pnl).CornerRadius=UDim.new(0,12)
local pnlSt=Instance.new("UIStroke",pnl)
pnlSt.Color=Color3.fromRGB(40,40,50)
local sh=Instance.new("ImageLabel",pnl)
sh.Size=UDim2.new(1,20,1,20)
sh.Position=UDim2.new(0,-10,0,-10)
sh.BackgroundTransparency=1
sh.Image="rbxassetid://1316045217"
sh.ImageColor3=Color3.fromRGB(0,0,0)
sh.ImageTransparency=0.8
local tit=Instance.new("TextLabel",pnl)
tit.Size=UDim2.new(1,0,0,32)
tit.BackgroundTransparency=1
tit.Text="URIEL XIT"
tit.TextColor3=Color3.fromRGB(255,215,0)
tit.Font=Enum.Font.GothamBlack
tit.TextSize=22
local div=Instance.new("Frame",pnl)
div.Size=UDim2.new(0.9,0,0,1)
div.Position=UDim2.new(0.05,0,0,30)
div.BackgroundColor3=Color3.fromRGB(255,215,0)
local mainBtn=Instance.new("TextButton",pnl)
mainBtn.Size=UDim2.new(0.9,0,0,36)
mainBtn.Position=UDim2.new(0.05,0,0,38)
mainBtn.BackgroundColor3=Color3.fromRGB(35,35,45)
mainBtn.Text="Aimbot: OFF (Segure RMB)"
mainBtn.TextColor3=Color3.fromRGB(220,220,220)
mainBtn.Font=Enum.Font.GothamMedium
mainBtn.TextSize=14
Instance.new("UICorner",mainBtn).CornerRadius=UDim.new(0,8)
local mainSt=Instance.new("UIStroke",mainBtn)
mainSt.Color=Color3.fromRGB(70,70,85)
local function mkInp(y,txt,val)
	local l=Instance.new("TextLabel",pnl)
	l.Size=UDim2.new(0.5,-10,0,24)
	l.Position=UDim2.new(0.05,0,0,y)
	l.BackgroundTransparency=1
	l.Text=txt
	l.TextColor3=Color3.fromRGB(200,200,210)
	l.Font=Enum.Font.Gotham
	l.TextSize=14
	l.TextXAlignment=Enum.TextXAlignment.Left
	local b=Instance.new("TextBox",pnl)
	b.Size=UDim2.new(0.4,0,0,24)
	b.Position=UDim2.new(0.55,0,0,y)
	b.Text=tostring(val)
	b.BackgroundColor3=Color3.fromRGB(25,25,35)
	b.TextColor3=Color3.fromRGB(220,220,230)
	b.Font=Enum.Font.Gotham
	b.TextSize=14
	Instance.new("UICorner",b).CornerRadius=UDim.new(0,6)
	local bs=Instance.new("UIStroke",b)
	bs.Color=Color3.fromRGB(60,60,75)
	return b
end
local function mkBtn(y,txt,on,esp,rgb)
	local b=Instance.new("TextButton",pnl)
	b.Size=UDim2.new(0.9,0,0,28)
	b.Position=UDim2.new(0.05,0,0,y)
	b.BackgroundColor3=on and (rgb and Color3.fromRGB(100,0,100) or Color3.fromRGB(0,80,0)) or Color3.fromRGB(35,35,45)
	b.Text=txt..(on and ": ON" or ": OFF")
	b.TextColor3=esp and Color3.fromRGB(255,255,200) or Color3.fromRGB(220,220,220)
	b.Font=Enum.Font.Gotham
	b.TextSize=14
	Instance.new("UICorner",b).CornerRadius=UDim.new(0,6)
	local bs=Instance.new("UIStroke",b)
	bs.Color=on and (rgb and Color3.fromRGB(255,0,255) or Color3.fromRGB(0,180,0)) or Color3.fromRGB(70,70,85)
	b.MouseEnter:Connect(function()b.BackgroundColor3=Color3.fromRGB(45,45,55)end)
	b.MouseLeave:Connect(function()b.BackgroundColor3=on and (rgb and Color3.fromRGB(100,0,100) or Color3.fromRGB(0,80,0)) or Color3.fromRGB(35,35,45)end)
	return b,bs
end
local fovInp=mkInp(85,"FOV:",FOV)
local distInp=mkInp(115,"Distância:",MaxDist)
local teamBtn,teamSt=mkBtn(150,"Team Check",TeamCheck,false,false)
local espBtn,espSt=mkBtn(185,"ESP Branco",ESP,true,false)
local rgbBtn,rgbSt=mkBtn(220,"ESP RGB",ESPRGB,true,true)
local function getHead(ch)
	if not ch then return end
	return ch:FindFirstChild("Head")or ch:FindFirstChild("UpperTorso")or ch:FindFirstChild("HumanoidRootPart")
end
local function validTarget(pl)
	if not pl or pl==LP then return false end
	local ch=pl.Character
	if not ch then return false end
	local hm=ch:FindFirstChildOfClass("Humanoid")
	if not hm or hm.Health<=0 then return false end
	local hd=getHead(ch)
	if not hd then return false end
	if not Cam then return false end
	if(hd.Position-Cam.CFrame.Position).Magnitude>MaxDist then return false end
	if TeamCheck and LP.Team and pl.Team and LP.Team==pl.Team then return false end
	return true
end
local function getTarget()
	if not Cam then return end
	local cen=Vector2.new(Cam.ViewportSize.X/2,Cam.ViewportSize.Y/2)
	local best,bestMag=nil,math.huge
	for _,pl in pairs(Players:GetPlayers())do
		if validTarget(pl)then
			local hd=getHead(pl.Character)
			if hd then
				local pos,vis=Cam:WorldToViewportPoint(hd.Position)
				if vis then
					local mag=(Vector2.new(pos.X,pos.Y)-cen).Magnitude
					if mag<bestMag and mag<=FOV then
						best,bestMag=pl,mag
					end
				end
			end
		end
	end
	return best
end
local function aim(tg,inst)
	if not Cam or not tg or not tg.Character then return end
	local hd=getHead(tg.Character)
	if not hd then return end
	local look=CFrame.new(Cam.CFrame.Position,hd.Position)
	if inst then Cam.CFrame=look else Cam.CFrame=Cam.CFrame:Lerp(look,math.clamp(Smooth,0,1))end
end
local function mkHL(pl,ch)
	if not ch or not ESP then return end
	if highlights[pl]then pcall(function()highlights[pl]:Destroy()end)end
	local hl=Instance.new("Highlight")
	hl.Name="UrielHL"
	hl.Adornee=ch
	if ESPRGB then
		local clr=Color3.fromHSV(espHue,1,1)
		hl.FillColor,hl.OutlineColor=clr,clr
	else
		hl.FillColor,hl.OutlineColor=Color3.fromRGB(255,255,255),Color3.fromRGB(200,200,200)
	end
	hl.FillTransparency,hl.OutlineTransparency=0.7,0.4
	hl.Parent=ch
	highlights[pl]=hl
end
local function rmHL(pl)
	local h=highlights[pl]
	if h then pcall(function()h:Destroy()end)end
	highlights[pl]=nil
end
local function setupESP(pl)
	pl.CharacterAdded:Connect(function(ch)
		task.wait(0.1)
		if ESP then mkHL(pl,ch)end
	end)
end
for _,p in pairs(Players:GetPlayers())do
	if p~=LP then setupESP(p)end
end
Players.PlayerAdded:Connect(function(p)if p~=LP then setupESP(p)end end)
local function allESP(on)
	if on then
		for _,p in pairs(Players:GetPlayers())do
			if p~=LP and p.Character then mkHL(p,p.Character)end
		end
	else
		for pl,h in pairs(highlights)do
			if h then pcall(function()h:Destroy()end)end
		end
		highlights={}
	end
end
local function updESP()
	if ESP and ESPRGB then
		for pl,hl in pairs(highlights)do
			if hl and hl:IsDescendantOf(game)then
				local clr=Color3.fromHSV(espHue,1,1)
				hl.FillColor,hl.OutlineColor=clr,clr
			end
		end
	end
end
local rmb=false
UIS.InputBegan:Connect(function(inp,gp)
	if gp then return end
	if inp.UserInputType==Enum.UserInputType.MouseButton2 then rmb=true end
	if inp.KeyCode==Enum.KeyCode.F1 then
		PanelVis=not PanelVis
		pnl.Visible=PanelVis
		sh.Visible=PanelVis
	end
end)
UIS.InputEnded:Connect(function(inp,gp)
	if inp.UserInputType==Enum.UserInputType.MouseButton2 then rmb=false end
end)
mainBtn.MouseButton1Click:Connect(function()
	Enabled=not Enabled
	mainBtn.Text=Enabled and "Aimbot: ON (Segure RMB)" or "Aimbot: OFF (Segure RMB)"
	mainBtn.BackgroundColor3=Enabled and Color3.fromRGB(0,100,0)or Color3.fromRGB(35,35,45)
	mainSt.Color=Enabled and Color3.fromRGB(0,180,0)or Color3.fromRGB(70,70,85)
	mainBtn.BackgroundColor3=Color3.fromRGB(45,45,55)
	task.wait(0.1)
	mainBtn.BackgroundColor3=Enabled and Color3.fromRGB(0,100,0)or Color3.fromRGB(35,35,45)
end)
teamBtn.MouseButton1Click:Connect(function()
	TeamCheck=not TeamCheck
	teamBtn.Text="Team Check"..(TeamCheck and ": ON" or ": OFF")
	teamBtn.BackgroundColor3=TeamCheck and Color3.fromRGB(0,80,0)or Color3.fromRGB(35,35,45)
	teamSt.Color=TeamCheck and Color3.fromRGB(0,180,0)or Color3.fromRGB(70,70,85)
	teamBtn.BackgroundColor3=Color3.fromRGB(45,45,55)
	task.wait(0.1)
	teamBtn.BackgroundColor3=TeamCheck and Color3.fromRGB(0,80,0)or Color3.fromRGB(35,35,45)
end)
espBtn.MouseButton1Click:Connect(function()
	ESP=not ESP
	espBtn.Text="ESP Branco"..(ESP and ": ON" or ": OFF")
	espBtn.BackgroundColor3=ESP and Color3.fromRGB(0,80,0)or Color3.fromRGB(35,35,45)
	espSt.Color=ESP and Color3.fromRGB(0,180,0)or Color3.fromRGB(70,70,85)
	if ESP then
		allESP(true)
	else
		allESP(false)
		if ESPRGB then
			ESPRGB=false
			rgbBtn.Text="ESP RGB: OFF"
			rgbBtn.BackgroundColor3=Color3.fromRGB(35,35,45)
			rgbSt.Color=Color3.fromRGB(70,70,85)
		end
	end
	espBtn.BackgroundColor3=Color3.fromRGB(45,45,55)
	task.wait(0.1)
	espBtn.BackgroundColor3=ESP and Color3.fromRGB(0,80,0)or Color3.fromRGB(35,35,45)
end)
rgbBtn.MouseButton1Click:Connect(function()
	ESPRGB=not ESPRGB
	rgbBtn.Text="ESP RGB"..(ESPRGB and ": ON" or ": OFF")
	rgbBtn.BackgroundColor3=ESPRGB and Color3.fromRGB(100,0,100)or Color3.fromRGB(35,35,45)
	rgbSt.Color=ESPRGB and Color3.fromRGB(255,0,255)or Color3.fromRGB(70,70,85)
	if ESPRGB and not ESP then
		ESP=true
		espBtn.Text="ESP Branco: ON"
		espBtn.BackgroundColor3=Color3.fromRGB(0,80,0)
		espSt.Color=Color3.fromRGB(0,180,0)
		allESP(true)
	end
	if ESP then updESP()end
	rgbBtn.BackgroundColor3=Color3.fromRGB(45,45,55)
	task.wait(0.1)
	rgbBtn.BackgroundColor3=ESPRGB and Color3.fromRGB(100,0,100)or Color3.fromRGB(35,35,45)
end)
fovInp.FocusLost:Connect(function()
	local n=tonumber(fovInp.Text)
	if n and n>20 and n<2000 then
		FOV=n
		fov.Size=UDim2.new(0,FOV*2,0,FOV*2)
	else fovInp.Text=tostring(FOV)end
end)
distInp.FocusLost:Connect(function()
	local n=tonumber(distInp.Text)
	if n and n>50 and n<100000 then
		MaxDist=n
	else distInp.Text=tostring(MaxDist)end
end)
local inf=Instance.new("TextLabel",scr)
inf.Size=UDim2.new(1,0,0,20)
inf.Position=UDim2.new(0,0,0,5)
inf.BackgroundTransparency=1
inf.Text="Pressione F1 para mostrar/esconder o painel"
inf.TextColor3=Color3.fromRGB(150,150,150)
inf.Font=Enum.Font.Gotham
inf.TextSize=11
inf.Visible=false
task.spawn(function()
	inf.Visible=true
	task.wait(5)
	inf.Visible=false
end)
RIS.RenderStepped:Connect(function(dt)
	hue=(hue+spd*dt)%1
	fovSt.Color=Color3.fromHSV(hue,1,1)
	if ESPRGB then
		espHue=(espHue+spd*dt*0.8)%1
		updESP()
	end
	if not Cam then Cam=workspace.CurrentCamera end
	if not Enabled then fovSt.Transparency=0.7 return end
	if HoldToSnap and not rmb then fovSt.Transparency=0.7 return end
	local tg=getTarget()
	if tg then
		aim(tg,HoldToSnap and rmb)
		fovSt.Transparency=0.3
	else
		fovSt.Transparency=0.7
	end
end)
task.wait(1)
allESP(true)
