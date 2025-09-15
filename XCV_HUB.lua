-- XCV Hub completo para Roblox
local player = game.Players.LocalPlayer
local PlayerGui = player:WaitForChild("PlayerGui")
local TeleportService = game:GetService("TeleportService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

-- Criar GUI principal
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = PlayerGui

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 300, 0, 350)
MainFrame.Position = UDim2.new(0.5, -150, 0.5, -175)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
MainFrame.Parent = ScreenGui

-- Cabeçalho
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 40)
Header.BackgroundColor3 = Color3.fromRGB(10,10,10)
Header.BorderSizePixel = 0
Header.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -40, 1, 0)
Title.Position = UDim2.new(0,10,0,0)
Title.BackgroundTransparency = 1
Title.Text = "XCV Hub"
Title.Font = Enum.Font.GothamBold
Title.TextSize = 20
Title.TextColor3 = Color3.fromRGB(0, 255, 255)
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

-- Botão fechar
local CloseButton = Instance.new("TextButton")
CloseButton.Size = UDim2.new(0, 30, 0, 30)
CloseButton.Position = UDim2.new(1, -35, 0, 5)
CloseButton.BackgroundColor3 = Color3.fromRGB(255,0,0)
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.fromRGB(255,255,255)
CloseButton.Font = Enum.Font.GothamBold
CloseButton.TextSize = 18
CloseButton.Parent = Header

-- Botão reabrir
local ReabrirBotao = Instance.new("TextButton")
ReabrirBotao.Size = UDim2.new(0, 60, 0, 30)
ReabrirBotao.Position = UDim2.new(0, 10, 0, 10)
ReabrirBotao.Text = "Abrir"
ReabrirBotao.BackgroundColor3 = Color3.fromRGB(0, 255, 255)
ReabrirBotao.TextColor3 = Color3.fromRGB(0,0,0)
ReabrirBotao.Font = Enum.Font.GothamBold
ReabrirBotao.TextSize = 16
ReabrirBotao.Visible = false
ReabrirBotao.Parent = ScreenGui

-- Função hover
local function addHoverEffect(button, normalColor, hoverColor)
	button.MouseEnter:Connect(function()
		TweenService:Create(button, TweenInfo.new(0.2), {BackgroundColor3 = hoverColor}):Play()
	end)
	button.MouseLeave:Connect(function()
		TweenService:Create(button, TweenInfo.new(0.2), {BackgroundColor3 = normalColor}):Play()
	end)
	button.MouseButton1Down:Connect(function()
		TweenService:Create(button, TweenInfo.new(0.1), {BackgroundColor3 = hoverColor:lerp(Color3.fromRGB(0,0,0),0.3)}):Play()
	end)
	button.MouseButton1Up:Connect(function()
		TweenService:Create(button, TweenInfo.new(0.1), {BackgroundColor3 = hoverColor}):Play()
	end)
end

-- Função criar botões
local function createButton(text, posY)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0, 260, 0, 30)
	btn.Position = UDim2.new(0, 20, 0, posY)
	btn.Text = text
	btn.BackgroundColor3 = Color3.fromRGB(0,255,255)
	btn.TextColor3 = Color3.fromRGB(0,0,0)
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 16
	btn.Parent = MainFrame
	addHoverEffect(btn, Color3.fromRGB(0,255,255), Color3.fromRGB(0,200,255))
	return btn
end

-- WalkSpeed
local VelocidadeBox = Instance.new("TextBox")
VelocidadeBox.Size = UDim2.new(0, 260, 0, 30)
VelocidadeBox.Position = UDim2.new(0, 20, 0, 60)
VelocidadeBox.PlaceholderText = "Digite a velocidade"
VelocidadeBox.BackgroundColor3 = Color3.fromRGB(30,30,40)
VelocidadeBox.TextColor3 = Color3.fromRGB(0,255,255)
VelocidadeBox.Font = Enum.Font.Gotham
VelocidadeBox.TextSize = 16
VelocidadeBox.ClearTextOnFocus = true
VelocidadeBox.Parent = MainFrame

-- TextBox para entrar nos jogos
local EntrarBox = Instance.new("TextBox")
EntrarBox.Size = UDim2.new(0, 260, 0, 30)
EntrarBox.Position = UDim2.new(0, 20, 0, 100)
EntrarBox.PlaceholderText = "Digite 1/TSB, 2/Base, 3/Brook"
EntrarBox.BackgroundColor3 = Color3.fromRGB(30,30,40)
EntrarBox.TextColor3 = Color3.fromRGB(0,255,255)
EntrarBox.Font = Enum.Font.Gotham
EntrarBox.TextSize = 16
EntrarBox.ClearTextOnFocus = true
EntrarBox.Parent = MainFrame

-- Botões
local EntrarBotao = createButton("Entrar", 140)
local TpBotao = createButton("Get TpTool", 180)
local IYBotao = createButton("Open Infinite Yield", 220)

-- Jogos mapeados
local jogos = {
	["1"] = 12345678, -- TSB PlaceId
	["TSB"] = 12345678,
	["2"] = 87654321, -- Base PlaceId (teste)
	["Base"] = 87654321,
	["3"] = 4924922222, -- Brookhaven PlaceId
	["Brook"] = 4924922222
}

EntrarBotao.MouseButton1Click:Connect(function()
	local input = EntrarBox.Text
	if input and jogos[input] then
		TeleportService:Teleport(jogos[input], player)
	else
		EntrarBox.Text = "Jogo não encontrado"
	end
end)

-- TpTool
TpBotao.MouseButton1Click:Connect(function()
	local tool = Instance.new("Tool")
	tool.RequiresHandle = false
	tool.Name = "TpTool"
	tool.Activated:Connect(function()
		local mouse = player:GetMouse()
		if mouse.Hit then
			player.Character:MoveTo(mouse.Hit.p + Vector3.new(0,3,0))
		end
	end)
	tool.Parent = player.Backpack
end)

-- Infinite Yield
IYBotao.MouseButton1Click:Connect(function()
	loadstring(game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"))()
end)

-- Fechar/Reabrir
CloseButton.MouseButton1Click:Connect(function()
	TweenService:Create(MainFrame, TweenInfo.new(0.3), {Position = UDim2.new(0.5,-150,0.5,-500)}):Play()
	wait(0.3)
	MainFrame.Visible = false
	ReabrirBotao.Visible = true
end)
ReabrirBotao.MouseButton1Click:Connect(function()
	MainFrame.Visible = true
	TweenService:Create(MainFrame, TweenInfo.new(0.3), {Position = UDim2.new(0.5,-150,0.5,-175)}):Play()
	ReabrirBotao.Visible = false
end)

-- Arrastar GUI
local dragging, dragInput, dragStart, startPos
local function update(input)
	local delta = input.Position - dragStart
	MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X,
		startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

Header.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
		dragStart = input.Position
		startPos = MainFrame.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)
Header.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement then
		dragInput = input
	end
end)
UserInputService.InputChanged:Connect(function(input)
	if input == dragInput and dragging then
		update(input)
	end
end)

-- WalkSpeed funcional
VelocidadeBox.FocusLost:Connect(function(enterPressed)
	if enterPressed then
		local numero = tonumber(VelocidadeBox.Text)
		if numero then
			local char = player.Character or player.CharacterAdded:Wait()
			if char:FindFirstChild("Humanoid") then
				char.Humanoid.WalkSpeed = numero
			end
		else
			VelocidadeBox.Text = "Número inválido"
		end
	end
end)
