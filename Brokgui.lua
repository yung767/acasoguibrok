--[[ ===== ACASOXY00 — INVASÃO BROOKHAVEN (arquivo único) =====
	 DECAL_ID = ID do decal quadrado do teu rosto (opcional, mas
	 sem ele a partícula cai numa textura de brilho nativa)
=========================================================== ]]

local CONFIG = {
	USER_ID  = 2882929746,
	NOME     = "acasoxy00",
	DECAL_ID = "",
}

local Players, RS, Lighting = game:GetService("Players"), game:GetService("ReplicatedStorage"), game:GetService("Lighting")
local UIS, RunService = game:GetService("UserInputService"), game:GetService("RunService")
local plr = Players.LocalPlayer
pcall(function() setthreadidentity(8) end)

local TEX = (CONFIG.DECAL_ID ~= "" and ("rbxassetid://" .. CONFIG.DECAL_ID)) or "rbxasset://textures/particles/sparkles_main.dds"
local RETRATO = (CONFIG.DECAL_ID ~= "" and ("rbxassetid://" .. CONFIG.DECAL_ID)) or ("rbxthumb://type=AvatarHeadShot&id=" .. CONFIG.USER_ID .. "&w=420&h=420")

local st = { ceu = false, aura = false, som = false, sky = false, terror = false, voo = false, noclip = false }
local conns, ceuParts = {}, {}

local function novo(c, p, pai)
	local i = Instance.new(c)
	for k, v in pairs(p or {}) do i[k] = v end
	if pai then i.Parent = pai end
	return i
end
local function ch() return plr.Character end
local function hrp() local c = ch(); return c and c:FindFirstChild("HumanoidRootPart") end

--------------------------------------------------------------------
-- INTERFACE
--------------------------------------------------------------------
local gui = novo("ScreenGui", { ResetOnSpawn = false, DisplayOrder = 999 }, plr:WaitForChild("PlayerGui"))

local bolt = novo("TextButton", { Size = UDim2.fromOffset(58, 58), Position = UDim2.new(1, -72, 0.42, 0), BackgroundColor3 = Color3.fromRGB(20, 20, 20), BorderSizePixel = 0, Text = "", Parent = gui })
novo("UICorner", { CornerRadius = UDim.new(1, 0) }, bolt)
novo("UIStroke", { Color = Color3.fromRGB(225, 30, 30), Thickness = 2 }, bolt)
novo("ImageLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Image = RETRATO, ScaleType = Enum.ScaleType.Crop, Parent = bolt })

local win = novo("Frame", { Size = UDim2.fromOffset(252, 392), Position = UDim2.new(0.05, 0, 0.1, 0), BackgroundColor3 = Color3.fromRGB(17, 17, 19), BorderSizePixel = 0, Visible = false, ClipsDescendants = true, Parent = gui })
novo("UICorner", { CornerRadius = UDim.new(0, 14) }, win)
novo("UIStroke", { Color = Color3.fromRGB(58, 58, 63), Thickness = 1 }, win)
novo("UIGradient", { Rotation = 90, Color = ColorSequence.new(Color3.fromRGB(34, 16, 16), Color3.fromRGB(14, 14, 16)) }, win)

local head = novo("Frame", { Size = UDim2.new(1, 0, 0, 58), BackgroundTransparency = 1 }, win)
local av = novo("ImageLabel", { Size = UDim2.fromOffset(36, 36), Position = UDim2.fromOffset(12, 11), Image = RETRATO, BackgroundColor3 = Color3.fromRGB(40, 40, 40), ScaleType = Enum.ScaleType.Crop, Parent = head })
novo("UICorner", { CornerRadius = UDim.new(1, 0) }, av)
novo("UIStroke", { Color = Color3.fromRGB(215, 25, 25), Thickness = 1.5 }, av)
novo("TextLabel", { Size = UDim2.new(1, -60, 0, 16), Position = UDim2.fromOffset(56, 12), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = Color3.new(1, 1, 1), Text = CONFIG.NOME, Parent = head })
novo("TextLabel", { Size = UDim2.new(1, -60, 0, 13), Position = UDim2.fromOffset(56, 30), BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = Color3.fromRGB(145, 145, 150), Text = CONFIG.DECAL_ID == "" and "sem decal: partícula nativa" or "sistema conectado", Parent = head })

local fechar = novo("TextButton", { Size = UDim2.fromOffset(26, 26), Position = UDim2.new(1, -34, 0, 10), BackgroundColor3 = Color3.fromRGB(30, 30, 33), Text = "×", Font = Enum.Font.GothamBold, TextSize = 18, TextColor3 = Color3.fromRGB(200, 200, 200), BorderSizePixel = 0, Parent = head })
novo("UICorner", { CornerRadius = UDim.new(1, 0) }, fechar)
fechar.MouseButton1Click:Connect(function() win.Visible = false end)
bolt.MouseButton1Click:Connect(function() win.Visible = not win.Visible end)

do
	local arrastando, off = false, nil
	head.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			arrastando = true
			off = i.Position - win.AbsolutePosition
		end
	end)
	UIS.InputChanged:Connect(function(i)
		if arrastando and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
			win.Position = UDim2.fromOffset(i.Position.X - off.X, i.Position.Y - off.Y)
		end
	end)
	UIS.InputEnded:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then arrastando = false end
	end)
end

local abas = novo("Frame", { Size = UDim2.new(1, -20, 0, 28), Position = UDim2.fromOffset(10, 58), BackgroundTransparency = 1 }, win)
novo("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 5) }, abas)
local paginas = novo("Frame", { Size = UDim2.new(1, 0, 1, -134), Position = UDim2.fromOffset(0, 92), BackgroundTransparency = 1 }, win)

local function pagina()
	local f = novo("ScrollingFrame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ScrollBarThickness = 2, CanvasSize = UDim2.new(0, 0, 0, 400), Visible = false, Parent = paginas })
	novo("UIListLayout", { Padding = UDim.new(0, 5) }, f)
	novo("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }, f)
	return f
end
local pGeral, pInv, pLocal = pagina(), pagina(), pagina()
local botoesAba = {}

local function aba(txt, pag)
	local b = novo("TextButton", { Size = UDim2.fromOffset(70, 26), BackgroundColor3 = Color3.fromRGB(30, 30, 33), Text = txt, Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = Color3.fromRGB(150, 150, 155), BorderSizePixel = 0, Parent = abas })
	novo("UICorner", { CornerRadius = UDim.new(0, 8) }, b)
	table.insert(botoesAba, b)
	b.MouseButton1Click:Connect(function()
		for _, p in ipairs({ pGeral, pInv, pLocal }) do p.Visible = false end
		for _, o in ipairs(botoesAba) do
			o.BackgroundColor3 = Color3.fromRGB(30, 30, 33)
			o.TextColor3 = Color3.fromRGB(150, 150, 155)
		end
		pag.Visible = true
		b.BackgroundColor3 = Color3.fromRGB(190, 20, 20)
		b.TextColor3 = Color3.new(1, 1, 1)
	end)
	return b
end

aba("GERAL", pGeral)
aba("INVASÃO", pInv)
aba("LOCAL", pLocal)
pGeral.Visible = true
botoesAba[1].BackgroundColor3 = Color3.fromRGB(190, 20, 20)
botoesAba[1].TextColor3 = Color3.new(1, 1, 1)

local function toggle(pai, rotulo, cb)
	local linha = novo("TextButton", { Size = UDim2.new(1, 0, 0, 34), BackgroundColor3 = Color3.fromRGB(24, 24, 27), Text = "", BorderSizePixel = 0, Parent = pai })
	novo("UICorner", { CornerRadius = UDim.new(0, 9) }, linha)
	novo("TextLabel", { Size = UDim2.new(1, -54, 1, 0), Position = UDim2.fromOffset(11, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = Color3.fromRGB(225, 225, 228), Text = rotulo, Parent = linha })
	local trilho = novo("Frame", { Size = UDim2.fromOffset(34, 18), Position = UDim2.new(1, -44, 0.5, -9), BackgroundColor3 = Color3.fromRGB(45, 45, 50), BorderSizePixel = 0, Parent = linha })
	novo("UICorner", { CornerRadius = UDim.new(1, 0) }, trilho)
	local bola = novo("Frame", { Size = UDim2.fromOffset(14, 14), Position = UDim2.fromOffset(2, 2), BackgroundColor3 = Color3.fromRGB(130, 130, 135), BorderSizePixel = 0, Parent = trilho })
	novo("UICorner", { CornerRadius = UDim.new(1, 0) }, bola)
	local on = false
	linha.MouseButton1Click:Connect(function()
		on = not on
		trilho.BackgroundColor3 = on and Color3.fromRGB(200, 25, 25) or Color3.fromRGB(45, 45, 50)
		bola.Position = on and UDim2.fromOffset(18, 2) or UDim2.fromOffset(2, 2)
		bola.BackgroundColor3 = on and Color3.new(1, 1, 1) or Color3.fromRGB(130, 130, 135)
		pcall(cb, on)
	end)
end

local function botao(pai, rotulo, cor)
	local b = novo("TextButton", { Size = UDim2.new(1, 0, 0, 32), BackgroundColor3 = cor or Color3.fromRGB(24, 24, 27), Text = rotulo, Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = Color3.fromRGB(230, 230, 233), BorderSizePixel = 0, Parent = pai })
	novo("UICorner", { CornerRadius = UDim.new(0, 9) }, b)
	return b
end

local rodape = novo("Frame", { Size = UDim2.new(1, -20, 0, 32), Position = UDim2.new(0, 10, 1, -40), BackgroundTransparency = 1 }, win)
novo("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6) }, rodape)

--------------------------------------------------------------------
-- GERAL
--------------------------------------------------------------------
local function ceu(on)
	st.ceu = on
	local c = ch()
	if not c then return end
	if on then
		local h = c:WaitForChild("HumanoidRootPart", 6)
		if h then
			local bb = novo("BillboardGui", { Name = "acaso_ceu", Adornee = h, Size = UDim2.fromOffset(2600, 2600), AlwaysOnTop = true, LightInfluence = 0, MaxDistance = 100000, Parent = h })
			novo("ImageLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Image = RETRATO, ImageTransparency = 0.22, ScaleType = Enum.ScaleType.Crop, Parent = bb })
		end
	else
		for _, d in ipairs(c:GetDescendants()) do if d.Name == "acaso_ceu" then d:Destroy() end end
	end
end

local function emissor(c)
	local h = c:WaitForChild("HumanoidRootPart", 6)
	if not h or h:FindFirstChild("acaso_p") then return end
	novo("ParticleEmitter", {
		Name = "acaso_p", Texture = TEX, Rate = 45, Lifetime = NumberRange.new(0.7, 1.5),
		Speed = NumberRange.new(3, 9), SpreadAngle = Vector3.new(180, 180, 0),
		Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 2.1), NumberSequenceKeypoint.new(1, 0) }),
		Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(1, 1) }),
		Rotation = NumberRange.new(0, 360), RotSpeed = NumberRange.new(-160, 160), LightEmission = 1, Parent = h,
	})
	novo("Decal", { Name = "acaso_d", Texture = TEX, Face = Enum.NormalId.Front, Parent = h })
end

local function aura(on)
	st.aura = on
	for _, p in ipairs(Players:GetPlayers()) do
		if on then
			if p.Character then pcall(emissor, p.Character) end
			table.insert(conns, p.CharacterAdded:Connect(function(c) if st.aura then pcall(emissor, c) end end))
		elseif p.Character then
			for _, d in ipairs(p.Character:GetDescendants()) do
				if d.Name == "acaso_p" or d.Name == "acaso_d" then d:Destroy() end
			end
		end
	end
	if on then
		table.insert(conns, Players.PlayerAdded:Connect(function(p)
			p.CharacterAdded:Connect(function(c) if st.aura then pcall(emissor, c) end end)
		end))
	end
end

local SONS = { "rbxasset://sounds/uuhhh.mp3", "rbxasset://sounds/bass.wav", "rbxasset://sounds/impact_water.mp3", "rbxasset://sounds/snap.mp3" }
local function som(on)
	st.som = on
	if not on then return end
	task.spawn(function()
		while st.som do
			local h = hrp()
			if h then
				local s = novo("Sound", { SoundId = SONS[math.random(#SONS)], Volume = 2, PlaybackSpeed = math.random(80, 130) / 100, RollOffMode = Enum.RollOffMode.InverseTapered, RollOffMinDistance = 20000, RollOffMaxDistance = 100000, Parent = h })
				s:Play()
				task.delay(8, function() if s then s:Destroy() end end)
			end
			task.wait(1.2)
		end
	end)
end

--------------------------------------------------------------------
-- INVASÃO
--------------------------------------------------------------------
local function remotes()
	local RE = RS:FindFirstChild("RemoteEvents")
	if not RE then return {} end
	local out, pri = {}, RE:FindFirstChild("P1layerTriggerEvent54444")
	if pri then table.insert(out, pri) end
	for _, o in ipairs(RE:GetChildren()) do
		if o:IsA("RemoteEvent") and o ~= pri and #out < 5 then
			local n = o.Name:lower()
			if n:find("trigger") or n:find("player") then table.insert(out, o) end
		end
	end
	return out
end

local function acao(nome, valor)
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= plr and p.Character then
			local h = p.Character:FindFirstChild("HumanoidRootPart")
			for _, r in ipairs(remotes()) do
				for _, forma in ipairs({ { p.Character, nome }, { p, nome }, { h, nome }, { p.Character, nome, valor } }) do
					pcall(function() r:FireServer(unpack(forma)) end)
					task.wait(0.012)
				end
			end
		end
	end
end

local function matar()
	if firetouchinterest then
		local alvo
		local c = ch()
		if c then for _, t in ipairs(c:GetChildren()) do if t:IsA("Tool") and t:FindFirstChild("Handle") then alvo = t.Handle end end end
		if not alvo then
			local bp = plr:FindFirstChild("Backpack")
			if bp then for _, t in ipairs(bp:GetChildren()) do if t:IsA("Tool") and t:FindFirstChild("Handle") then alvo = t.Handle end end end
		end
		if alvo then
			for _, p in ipairs(Players:GetPlayers()) do
				if p ~= plr and p.Character then
					local h = p.Character:FindFirstChild("HumanoidRootPart")
					if h then
						pcall(function()
							alvo.CFrame = h.CFrame
							firetouchinterest(alvo, h, 0)
							task.wait(0.03)
							firetouchinterest(alvo, h, 1)
						end)
					end
				end
			end
		end
	end
	acao("Kill", 99999)
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= plr and p.Character then
			local h = p.Character:FindFirstChildOfClass("Humanoid")
			if h then pcall(function() h.Health = 0 end) end
		end
	end
end

local function levitar()
	for _, p in ipairs(Players:GetPlayers()) do
		local h = p.Character and p.Character:FindFirstChild("HumanoidRootPart")
		if h then
			pcall(function()
				local bv = novo("BodyVelocity", { MaxForce = Vector3.new(0, 1e5, 0), Velocity = Vector3.new(0, 26, 0), Parent = h })
				task.delay(3, function() if bv then bv:Destroy() end end)
			end)
		end
	end
end

--------------------------------------------------------------------
-- LOCAL
--------------------------------------------------------------------
local DIRS = { Vector3.new(0,0,-1), Vector3.new(0,0,1), Vector3.new(-1,0,0), Vector3.new(1,0,0), Vector3.new(0,1,0), Vector3.new(0,-1,0) }
local fog = Lighting.FogEnd

local function sky(on)
	st.sky = on
	if on then
		Lighting.FogEnd = 100000
		for _, d in ipairs(DIRS) do
			local parte = novo("Part", { Size = Vector3.new(3000,3000,3000), Anchored = true, CanCollide = false, CanQuery = false, CastShadow = false, Material = Enum.Material.Neon, Parent = workspace })
			for _, f in ipairs(Enum.NormalId:GetEnumItems()) do novo("Decal", { Texture = RETRATO, Face = f, Parent = parte }) end
			table.insert(ceuParts, parte)
		end
		table.insert(conns, RunService.RenderStepped:Connect(function()
			local cam = workspace.CurrentCamera
			if not cam or #ceuParts < 6 then return end
			for i, p in ipairs(ceuParts) do p.CFrame = CFrame.lookAt(cam.CFrame.Position + DIRS[i] * 1600, cam.CFrame.Position, Vector3.yAxis) end
		end))
	else
		Lighting.FogEnd = fog
		for _, p in ipairs(ceuParts) do pcall(function() p:Destroy() end) end
		ceuParts = {}
	end
end

local function terror(on)
	st.terror = on
	if on then
		novo("ColorCorrectionEffect", { Name = "acaso_cc", Saturation = -0.45, Contrast = 0.75, TintColor = Color3.fromRGB(255, 110, 110), Parent = Lighting })
		novo("BloomEffect", { Name = "acaso_bl", Intensity = 2.2, Size = 55, Threshold = 0.35, Parent = Lighting })
		novo("Atmosphere", { Name = "acaso_at", Density = 0.6, Haze = 4, Color = Color3.fromRGB(110, 15, 15), Parent = Lighting })
		Lighting.ClockTime = 0
	else
		for _, o in ipairs(Lighting:GetChildren()) do if o.Name:match("^acaso_") then o:Destroy() end end
	end
end

local function vandalizar()
	local n = 0
	for _, d in ipairs(workspace:GetDescendants()) do
		if n >= 80 then break end
		if d:IsA("BasePart") then
			pcall(function() novo("Decal", { Texture = TEX, Face = Enum.NormalId.Front, Transparency = math.random(0, 45) / 100, Parent = d }) end)
			n += 1
		end
	end
end

local flyConn
local function voo(on)
	st.voo = on
	local h = hrp()
	if not h then return end
	if on then
		local bv = novo("BodyVelocity", { MaxForce = Vector3.new(1e5,1e5,1e5), Parent = h })
		local bg = novo("BodyGyro", { MaxTorque = Vector3.new(1e5,1e5,1e5), P = 2500, Parent = h })
		flyConn = RunService.RenderStepped:Connect(function()
			local cam = workspace.CurrentCamera
			local d = Vector3.zero
			if UIS:IsKeyDown(Enum.KeyCode.W) then d += cam.CFrame.LookVector end
			if UIS:IsKeyDown(Enum.KeyCode.S) then d -= cam.CFrame.LookVector end
			if UIS:IsKeyDown(Enum.KeyCode.A) then d -= cam.CFrame.RightVector end
			if UIS:IsKeyDown(Enum.KeyCode.D) then d += cam.CFrame.RightVector end
			if UIS:IsKeyDown(Enum.KeyCode.Space) then d += Vector3.yAxis end
			if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then d -= Vector3.yAxis end
			bv.Velocity = d.Magnitude > 0 and d.Unit * 75 or Vector3.zero
			bg.CFrame = cam.CFrame
		end)
	else
		if flyConn then flyConn:Disconnect() end
		if h:FindFirstChildOfClass("BodyVelocity") then h:FindFirstChildOfClass("BodyVelocity"):Destroy() end
		if h:FindFirstChildOfClass("BodyGyro") then h:FindFirstChildOfClass("BodyGyro"):Destroy() end
	end
end

RunService.Stepped:Connect(function()
	if not st.noclip then return end
	local c = ch()
	if c then for _, p in ipairs(c:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide = false end end end
end)

--------------------------------------------------------------------
-- LIGAÇÕES
--------------------------------------------------------------------
toggle(pGeral, "Céu com meu rosto", ceu)
toggle(pGeral, "Partículas em todos", aura)
toggle(pGeral, "Sons assustadores", som)

botao(pInv, "MATAR TODOS", Color3.fromRGB(195, 20, 20)).MouseButton1Click:Connect(matar)
botao(pInv, "Congelar todos").MouseButton1Click:Connect(function() acao("Freeze") end)
botao(pInv, "Trazer todos").MouseButton1Click:Connect(function() acao("Bring") end)
botao(pInv, "Ragdoll geral").MouseButton1Click:Connect(function() acao("Ragdoll") end)
botao(pInv, "Levitar servidor").MouseButton1Click:Connect(levitar)
botao(pInv, "Escanear remotes (F9)").MouseButton1Click:Connect(function()
	local RE = RS:FindFirstChild("RemoteEvents")
	if not RE then return end
	for _, o in ipairs(RE:GetChildren()) do if o:IsA("RemoteEvent") then print("[acaso]", o.Name) end end
end)

toggle(pLocal, "Skybox", sky)
toggle(pLocal, "Modo terror", terror)
botao(pLocal, "Vandalizar mapa").MouseButton1Click:Connect(vandalizar)
toggle(pLocal, "Voo", voo)
toggle(pLocal, "Noclip", function(on) st.noclip = on end)
toggle(pLocal, "Speed 120", function(on)
	local h = ch() and ch():FindFirstChildOfClass("Humanoid")
	if h then h.WalkSpeed = on and 120 or 16 end
end)

local btnDestruir = novo("TextButton", { Size = UDim2.new(0.58, 0, 1, 0), BackgroundColor3 = Color3.fromRGB(210, 22, 22), Text = "DESTRUIR", Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Parent = rodape })
novo("UICorner", { CornerRadius = UDim.new(0, 9) }, btnDestruir)
btnDestruir.MouseButton1Click:Connect(function()
	ceu(true); aura(true); som(true); sky(true); terror(true); vandalizar()
	task.wait(0.4); matar()
end)

local btnReset = novo("TextButton", { Size = UDim2.new(0.42, -6, 1, 0), BackgroundColor3 = Color3.fromRGB(32, 32, 35), Text = "Restaurar", Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = Color3.fromRGB(210, 210, 215), BorderSizePixel = 0, Parent = rodape })
novo("UICorner", { CornerRadius = UDim.new(0, 9) }, btnReset)
btnReset.MouseButton1Click:Connect(function()
	ceu(false); aura(false); som(false); sky(false); terror(false)
	for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
	conns = {}
end)
