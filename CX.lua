local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Mouse = game:GetService("Players").LocalPlayer:GetMouse()
local HttpService = game:GetService("HttpService")

-- 1. НАСТРОЙКИ ТЕМЫ (По умолчанию)
local Theme = {
	Background = Color3.fromRGB(18, 18, 18),
	Sidebar = Color3.fromRGB(10, 10, 10),
	SidebarActive = Color3.fromRGB(0, 85, 255),
	ElementParam = Color3.fromRGB(28, 28, 28),
	Accent = Color3.fromRGB(0, 85, 255),
	Text = Color3.fromRGB(240, 240, 240),
	TextDark = Color3.fromRGB(120, 120, 120),
	Error = Color3.fromRGB(255, 60, 60)
}

-- Пресеты тем
local ThemePresets = {
	["Blue (Default)"] = {
		Background = Color3.fromRGB(18, 18, 18),
		Sidebar = Color3.fromRGB(10, 10, 10),
		SidebarActive = Color3.fromRGB(0, 85, 255),
		ElementParam = Color3.fromRGB(28, 28, 28),
		Accent = Color3.fromRGB(0, 85, 255)
	},
	["Red Night"] = {
		Background = Color3.fromRGB(20, 15, 15),
		Sidebar = Color3.fromRGB(15, 10, 10),
		SidebarActive = Color3.fromRGB(200, 40, 40),
		ElementParam = Color3.fromRGB(30, 20, 20),
		Accent = Color3.fromRGB(220, 60, 60)
	},
	["Purple Haze"] = {
		Background = Color3.fromRGB(18, 15, 20),
		Sidebar = Color3.fromRGB(12, 10, 15),
		SidebarActive = Color3.fromRGB(140, 60, 220),
		ElementParam = Color3.fromRGB(25, 22, 30),
		Accent = Color3.fromRGB(160, 80, 240)
	},
	["Emerald Green"] = {
		Background = Color3.fromRGB(15, 20, 15),
		Sidebar = Color3.fromRGB(10, 15, 10),
		SidebarActive = Color3.fromRGB(40, 180, 80),
		ElementParam = Color3.fromRGB(20, 30, 20),
		Accent = Color3.fromRGB(50, 200, 100)
	}
}

-- Данные для входа
local Credentials = {
	["KerasinXD"] = "dantalant",
	["Xwerpz"] = "1488",
	["User"] = "1337"
}

-- 2. СОЗДАНИЕ GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "KerasinMenuFixed"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true

local success, err = pcall(function()
	ScreenGui.Parent = game:GetService("CoreGui")
end)
if not success then
	ScreenGui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
end

-- --- ЛОГИН СИСТЕМА ---
local LoginFrame = Instance.new("Frame")
LoginFrame.Name = "LoginFrame"
LoginFrame.Size = UDim2.new(0, 300, 0, 350)
LoginFrame.Position = UDim2.new(0.5, -150, 0.5, -175)
LoginFrame.BackgroundColor3 = Theme.Background
LoginFrame.BorderSizePixel = 0
LoginFrame.Parent = ScreenGui

local LoginCorner = Instance.new("UICorner")
LoginCorner.CornerRadius = UDim.new(0, 10)
LoginCorner.Parent = LoginFrame

local LoginTitle = Instance.new("TextLabel")
LoginTitle.Text = "AUTHENTICATION"
LoginTitle.Size = UDim2.new(1, 0, 0, 60)
LoginTitle.BackgroundTransparency = 1
LoginTitle.TextColor3 = Theme.Accent
LoginTitle.Font = Enum.Font.GothamBlack
LoginTitle.TextSize = 24
LoginTitle.Parent = LoginFrame

-- Поле ввода
function createInput(parent, placeholder, hidden)
	local Frame = Instance.new("Frame")
	Frame.Size = UDim2.new(0.8, 0, 0, 40)
	Frame.BackgroundColor3 = Theme.ElementParam
	Frame.Parent = parent
	Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 6)
	
	local Box = Instance.new("TextBox")
	Box.Size = UDim2.new(1, -20, 1, 0)
	Box.Position = UDim2.new(0, 10, 0, 0)
	Box.BackgroundTransparency = 1
	Box.TextColor3 = Theme.Text
	Box.PlaceholderText = placeholder
	Box.PlaceholderColor3 = Theme.TextDark
	Box.Font = Enum.Font.GothamBold
	Box.TextSize = 14
	Box.Text = ""
	if hidden then 
		Box.Text = ""
	end
	Box.Parent = Frame
	return Box, Frame
end

local UserBox, UserFrame = createInput(LoginFrame, "Username", false)
UserFrame.Position = UDim2.new(0.1, 0, 0, 100)

local PassBox, PassFrame = createInput(LoginFrame, "Password", true)
PassFrame.Position = UDim2.new(0.1, 0, 0, 160)

-- Кнопка входа
local LoginBtn = Instance.new("TextButton")
LoginBtn.Size = UDim2.new(0.8, 0, 0, 45)
LoginBtn.Position = UDim2.new(0.1, 0, 1, -70)
LoginBtn.BackgroundColor3 = Theme.Accent
LoginBtn.Text = "LOGIN"
LoginBtn.TextColor3 = Color3.new(1,1,1)
LoginBtn.Font = Enum.Font.GothamBold
LoginBtn.TextSize = 16
LoginBtn.Parent = LoginFrame
Instance.new("UICorner", LoginBtn).CornerRadius = UDim.new(0, 6)

-- Логика входа
local function AttemptLogin()
	local user = UserBox.Text
	local pass = PassBox.Text
	
	if Credentials[user] and Credentials[user] == pass then
		-- Успешный вход
		LoginBtn.Text = "SUCCESS"
		LoginBtn.BackgroundColor3 = Color3.fromRGB(80, 200, 80)
		wait(0.5)
		
		-- Анимация скрытия логина
		local info = TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.In)
		TweenService:Create(LoginFrame, info, {Size = UDim2.new(0,0,0,0), Transparency = 1}):Play()
		wait(0.5)
		LoginFrame:Destroy()
		
		-- Запуск интро
		local IntroLabel = Instance.new("TextLabel")
		IntroLabel.Size = UDim2.new(1, 0, 1, 0)
		IntroLabel.BackgroundTransparency = 1
		IntroLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
		IntroLabel.Text = "KerasinXD by Xwerpz"
		IntroLabel.TextColor3 = Theme.Accent
		IntroLabel.Font = Enum.Font.GothamBlack
		IntroLabel.TextSize = 60
		IntroLabel.TextTransparency = 0
		IntroLabel.Parent = ScreenGui
		IntroLabel.ZIndex = 100

		local tweenInfo = TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		local fade = TweenService:Create(IntroLabel, tweenInfo, {TextTransparency = 1})
		fade:Play()
		fade.Completed:Wait()
		IntroLabel:Destroy()
		
		-- Показать основное меню
		OpenMainMenu()
	else
		-- Ошибка
		local originalColor = LoginBtn.BackgroundColor3
		LoginBtn.Text = "INVALID CREDENTIALS"
		LoginBtn.BackgroundColor3 = Theme.Error
		wait(1)
		LoginBtn.Text = "LOGIN"
		LoginBtn.BackgroundColor3 = originalColor
	end
end

LoginBtn.MouseButton1Click:Connect(AttemptLogin)

-- --- ОСНОВНОЕ ОКНО ---
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 750, 0, 480)
MainFrame.Position = UDim2.new(0.5, -375, 0.5, -240)
MainFrame.BackgroundColor3 = Theme.Background
MainFrame.BorderSizePixel = 0
MainFrame.Visible = false -- Скрыто изначально
MainFrame.ClipsDescendants = true
MainFrame.Parent = ScreenGui

-- Центр экрана для анимации
MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 8)
MainCorner.Parent = MainFrame

-- Переменные для анимации меню
local menuOpen = true -- Состояние меню (после логина откроется)
local isAnimating = false

function OpenMainMenu()
	MainFrame.Visible = true
	MainFrame.Size = UDim2.new(0, 0, 0, 0) -- Начинаем с нуля
	local tween = TweenService:Create(MainFrame, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
		Size = UDim2.new(0, 750, 0, 480)
	})
	tween:Play()
end

function ToggleMenu()
	if isAnimating then return end
	isAnimating = true
	
	if menuOpen then
		-- Закрытие
		local tween = TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
			Size = UDim2.new(0, 0, 0, 0)
		})
		tween:Play()
		tween.Completed:Connect(function()
			MainFrame.Visible = false
			isAnimating = false
			menuOpen = false
		end)
	else
		-- Открытие
		MainFrame.Visible = true
		local tween = TweenService:Create(MainFrame, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
			Size = UDim2.new(0, 750, 0, 480)
		})
		tween:Play()
		tween.Completed:Connect(function()
			isAnimating = false
			menuOpen = true
		end)
	end
end

UserInputService.InputBegan:Connect(function(input)
	if input.KeyCode == Enum.KeyCode.Insert and not LoginFrame.Parent then -- Работает только если нет логина
		ToggleMenu()
	end
end)

-- --- САЙДБАР ---
local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 60, 1, 0)
Sidebar.BackgroundColor3 = Theme.Sidebar
Sidebar.BorderSizePixel = 0
Sidebar.Parent = MainFrame

local Logo = Instance.new("TextLabel")
Logo.Text = "KX"
Logo.Size = UDim2.new(1, 0, 0, 60)
Logo.BackgroundTransparency = 1
Logo.TextColor3 = Theme.Accent
Logo.Font = Enum.Font.GothamBlack
Logo.TextSize = 30
Logo.Parent = Sidebar

local NavContainer = Instance.new("Frame")
NavContainer.Size = UDim2.new(1, 0, 1, -120)
NavContainer.Position = UDim2.new(0, 0, 0, 60)
NavContainer.BackgroundTransparency = 1
NavContainer.Parent = Sidebar

local NavList = Instance.new("UIListLayout")
NavList.HorizontalAlignment = Enum.HorizontalAlignment.Center
NavList.Padding = UDim.new(0, 10)
NavList.Parent = NavContainer

local ContentArea = Instance.new("Frame")
ContentArea.Size = UDim2.new(1, -60, 1, 0)
ContentArea.Position = UDim2.new(0, 60, 0, 0)
ContentArea.BackgroundTransparency = 1
ContentArea.Parent = MainFrame

function clearContent()
	for _, child in pairs(ContentArea:GetChildren()) do
		child:Destroy()
	end
end

-- --- ФУНКЦИЯ ПРИМЕНЕНИЯ ТЕМЫ ---
local activeSidebarBtn = nil
local currentLoader = nil

function applyTheme(presetName)
	local data = ThemePresets[presetName]
	if data then
		Theme.Background = data.Background
		Theme.Sidebar = data.Sidebar
		Theme.SidebarActive = data.SidebarActive
		Theme.ElementParam = data.ElementParam
		Theme.Accent = data.Accent
		
		MainFrame.BackgroundColor3 = Theme.Background
		Sidebar.BackgroundColor3 = Theme.Sidebar
		Logo.TextColor3 = Theme.Accent
		LoginTitle.TextColor3 = Theme.Accent
		
		for _, btn in pairs(NavContainer:GetChildren()) do
			if btn:IsA("TextButton") then
				btn.BackgroundColor3 = Theme.SidebarActive
			end
		end
		
		if currentLoader then
			currentLoader()
		end
	end
end

-- --- КОМПОНЕНТЫ ---

function createToggle(parent, text, defaultState, callback)
	local Frame = Instance.new("Frame")
	Frame.Size = UDim2.new(1, 0, 0, 40)
	Frame.BackgroundColor3 = Theme.ElementParam
	Frame.Parent = parent
	Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 6)
	
	local Label = Instance.new("TextLabel")
	Label.Text = string.upper(text)
	Label.Size = UDim2.new(0.7, 0, 1, 0)
	Label.Position = UDim2.new(0, 15, 0, 0)
	Label.BackgroundTransparency = 1
	Label.TextColor3 = Theme.Text
	Label.Font = Enum.Font.GothamBold
	Label.TextSize = 12
	Label.TextXAlignment = Enum.TextXAlignment.Left
	Label.Parent = Frame
	
	local SwitchBg = Instance.new("Frame")
	SwitchBg.Size = UDim2.new(0, 40, 0, 20)
	SwitchBg.Position = UDim2.new(1, -50, 0.5, -10)
	SwitchBg.BackgroundColor3 = defaultState and Theme.Accent or Color3.fromRGB(40,40,40)
	SwitchBg.Parent = Frame
	Instance.new("UICorner", SwitchBg).CornerRadius = UDim.new(1, 0)
	
	local Circle = Instance.new("Frame")
	Circle.Size = UDim2.new(0, 16, 0, 16)
	Circle.Position = defaultState and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
	Circle.BackgroundColor3 = Color3.fromRGB(255,255,255)
	Circle.Parent = SwitchBg
	Instance.new("UICorner", Circle).CornerRadius = UDim.new(1, 0)
	
	local Btn = Instance.new("TextButton")
	Btn.Size = UDim2.new(1,0,1,0)
	Btn.BackgroundTransparency = 1
	Btn.Text = ""
	Btn.Parent = Frame
	
	local state = defaultState
	Btn.MouseButton1Click:Connect(function()
		state = not state
		local targetColor = state and Theme.Accent or Color3.fromRGB(40,40,40)
		local targetPos = state and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
		
		TweenService:Create(SwitchBg, TweenInfo.new(0.2), {BackgroundColor3 = targetColor}):Play()
		TweenService:Create(Circle, TweenInfo.new(0.2), {Position = targetPos}):Play()
		
		if callback then callback(state) end
	end)
	return Frame
end

function createSlider(parent, text, min, max, default, callback)
	local Frame = Instance.new("Frame")
	Frame.Name = "SliderFrame"
	Frame.Size = UDim2.new(1, 0, 0, 50)
	Frame.BackgroundColor3 = Theme.ElementParam
	Frame.Parent = parent
	Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 6)

	local Label = Instance.new("TextLabel")
	Label.Text = text
	Label.Size = UDim2.new(0.5, 0, 0, 20)
	Label.Position = UDim2.new(0, 10, 0, 5)
	Label.BackgroundTransparency = 1
	Label.TextColor3 = Theme.Text
	Label.Font = Enum.Font.GothamBold
	Label.TextSize = 12
	Label.TextXAlignment = Enum.TextXAlignment.Left
	Label.Parent = Frame

	local ValueLabel = Instance.new("TextLabel")
	ValueLabel.Text = tostring(default)
	ValueLabel.Size = UDim2.new(0.5, -20, 0, 20)
	ValueLabel.Position = UDim2.new(0.5, 10, 0, 5)
	ValueLabel.BackgroundTransparency = 1
	ValueLabel.TextColor3 = Theme.Accent
	ValueLabel.Font = Enum.Font.GothamBold
	ValueLabel.TextSize = 12
	ValueLabel.TextXAlignment = Enum.TextXAlignment.Right
	ValueLabel.Parent = Frame

	local SliderBg = Instance.new("Frame")
	SliderBg.Size = UDim2.new(1, -20, 0, 6)
	SliderBg.Position = UDim2.new(0, 10, 0, 30)
	SliderBg.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
	SliderBg.Parent = Frame
	Instance.new("UICorner", SliderBg).CornerRadius = UDim.new(1, 0)

	local SliderFill = Instance.new("Frame")
	SliderFill.Size = UDim2.new(0, 0, 1, 0)
	SliderFill.BackgroundColor3 = Theme.Accent
	SliderFill.Parent = SliderBg
	Instance.new("UICorner", SliderFill).CornerRadius = UDim.new(1, 0)
	
	local TriggerBtn = Instance.new("TextButton")
	TriggerBtn.Size = UDim2.new(1, 0, 1, 0)
	TriggerBtn.BackgroundTransparency = 1
	TriggerBtn.Text = ""
	TriggerBtn.Parent = SliderBg

	local function updateSlider(input)
		local sizeX = SliderBg.AbsoluteSize.X
		local posX = SliderBg.AbsolutePosition.X
		if sizeX == 0 then return end
		local rawPercent = (input.Position.X - posX) / sizeX
		local percent = math.clamp(rawPercent, 0, 1)
		local value = math.floor(min + (max - min) * percent)
		SliderFill.Size = UDim2.new(percent, 0, 1, 0)
		ValueLabel.Text = tostring(value)
		if callback then callback(value) end
	end
	
	local startPercent = (default - min) / (max - min)
	SliderFill.Size = UDim2.new(startPercent, 0, 1, 0)
	
	local dragging = false
	TriggerBtn.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			updateSlider(input)
		end
	end)
	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = false
		end
	end)
	UserInputService.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			updateSlider(input)
		end
	end)
end

function createKeybind(parent, text, defaultKey, callback)
	local Frame = Instance.new("Frame")
	Frame.Size = UDim2.new(1, 0, 0, 40)
	Frame.BackgroundColor3 = Theme.ElementParam
	Frame.Parent = parent
	Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 6)
	
	local Label = Instance.new("TextLabel")
	Label.Text = string.upper(text)
	Label.Size = UDim2.new(0.6, 0, 1, 0)
	Label.Position = UDim2.new(0, 15, 0, 0)
	Label.BackgroundTransparency = 1
	Label.TextColor3 = Theme.Text
	Label.Font = Enum.Font.GothamBold
	Label.TextSize = 12
	Label.TextXAlignment = Enum.TextXAlignment.Left
	Label.Parent = Frame
	
	local BindBtn = Instance.new("TextButton")
	BindBtn.Size = UDim2.new(0, 80, 0, 24)
	BindBtn.Position = UDim2.new(1, -90, 0.5, -12)
	BindBtn.BackgroundColor3 = Color3.fromRGB(40,40,40)
	BindBtn.Text = defaultKey.Name
	BindBtn.TextColor3 = Theme.Text
	BindBtn.Font = Enum.Font.GothamBold
	BindBtn.TextSize = 12
	BindBtn.Parent = Frame
	Instance.new("UICorner", BindBtn).CornerRadius = UDim.new(0, 4)
	
	local listening = false
	
	BindBtn.MouseButton1Click:Connect(function()
		listening = true
		BindBtn.Text = "..."
		BindBtn.TextColor3 = Theme.Accent
		
		local connection
		connection = UserInputService.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.Keyboard then
				BindBtn.Text = input.KeyCode.Name
				BindBtn.TextColor3 = Theme.Text
				listening = false
				connection:Disconnect()
				if callback then callback(input.KeyCode) end
			end
		end)
	end)
end

-- Функция для создания цветового пикера
function createColorPicker(parent, text, defaultColor, callback)
	local Frame = Instance.new("Frame")
	Frame.Size = UDim2.new(1, 0, 0, 40)
	Frame.BackgroundColor3 = Theme.ElementParam
	Frame.Parent = parent
	Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 6)
	
	local Label = Instance.new("TextLabel")
	Label.Text = string.upper(text)
	Label.Size = UDim2.new(0.6, 0, 1, 0)
	Label.Position = UDim2.new(0, 15, 0, 0)
	Label.BackgroundTransparency = 1
	Label.TextColor3 = Theme.Text
	Label.Font = Enum.Font.GothamBold
	Label.TextSize = 12
	Label.TextXAlignment = Enum.TextXAlignment.Left
	Label.Parent = Frame
	
	local ColorBtn = Instance.new("TextButton")
	ColorBtn.Size = UDim2.new(0, 60, 0, 24)
	ColorBtn.Position = UDim2.new(1, -70, 0.5, -12)
	ColorBtn.BackgroundColor3 = defaultColor
	ColorBtn.Text = ""
	ColorBtn.Parent = Frame
	Instance.new("UICorner", ColorBtn).CornerRadius = UDim.new(0, 4)
	
	ColorBtn.MouseButton1Click:Connect(function()
		-- Простой выбор цвета через RGB значения
		local r = math.random(0, 255)
		local g = math.random(0, 255)
		local b = math.random(0, 255)
		local newColor = Color3.fromRGB(r, g, b)
		ColorBtn.BackgroundColor3 = newColor
		if callback then callback(newColor) end
	end)
	
	return Frame
end

-- --- РАБОЧИЕ ФУНКЦИИ ЧИТОВ ---

-- Аимбот переменные
local Aimlock = {
	Enabled = false,
	Target = nil,
	FOV = 100,
	Smoothness = 5,
	TeamCheck = true,
	WallCheck = true,
	Bind = Enum.KeyCode.Q,
	Hold = true
}

-- Авто-кликер переменные
local AutoClicker = {
	Enabled = false,
	CPS = 12,
	RightClick = false,
	SmartClick = true,
	Bind = Enum.KeyCode.V,
	Clicking = false,
	Hold = true
}

-- Триггер-бот переменные
local TriggerBot = {
	Enabled = false,
	BulletChance = 100,
	WallCheck = true,
	DelayShot = true,
	Bind = Enum.KeyCode.X,
	Hold = true
}

-- ESP переменные с цветами
local ESP = {
	Enabled = false,
	Chams = false,
	HealthBar = true,
	Box2D = true,
	Tracers = false,
	ESPObjects = {},
	Colors = {
		Chams = Color3.fromRGB(255, 0, 0),
		Box = Color3.fromRGB(0, 255, 0),
		Tracers = Color3.fromRGB(255, 255, 0),
		HealthBar = Color3.fromRGB(0, 255, 0)
	}
}

-- Игрок переменные
local PlayerHacks = {
	Fly = false,
	SpeedHack = false,
	NoClip = false,
	InfiniteJump = false,
	FlySpeed = 50,
	WalkSpeed = 50
}

-- Система конфигов
local ConfigSystem = {
	CurrentConfig = "default",
	Configs = {
		default = {
			Aimlock = {Enabled = false, FOV = 100, Smoothness = 5, TeamCheck = true, WallCheck = true, Bind = "Q", Hold = true},
			AutoClicker = {Enabled = false, CPS = 12, RightClick = false, SmartClick = true, Bind = "V", Hold = true},
			TriggerBot = {Enabled = false, BulletChance = 100, WallCheck = true, DelayShot = true, Bind = "X", Hold = true},
			ESP = {
				Enabled = false, 
				Chams = false, 
				HealthBar = true, 
				Box2D = true, 
				Tracers = false,
				Colors = {
					Chams = {255, 0, 0},
					Box = {0, 255, 0},
					Tracers = {255, 255, 0},
					HealthBar = {0, 255, 0}
				}
			},
			PlayerHacks = {Fly = false, SpeedHack = false, NoClip = false, InfiniteJump = false, FlySpeed = 50, WalkSpeed = 50}
		}
	}
}

-- Глобальные соединения для функций
local Connections = {
	Aimbot = nil,
	AutoClicker = nil,
	TriggerBot = nil,
	ESP = nil,
	Fly = nil,
	SpeedHack = nil,
	InfiniteJump = nil,
	NoClip = nil
}

-- Функции конфигов
local function SaveConfig(name)
	ConfigSystem.Configs[name] = {
		Aimlock = {
			Enabled = Aimlock.Enabled,
			FOV = Aimlock.FOV,
			Smoothness = Aimlock.Smoothness,
			TeamCheck = Aimlock.TeamCheck,
			WallCheck = Aimlock.WallCheck,
			Bind = Aimlock.Bind.Name,
			Hold = Aimlock.Hold
		},
		AutoClicker = {
			Enabled = AutoClicker.Enabled,
			CPS = AutoClicker.CPS,
			RightClick = AutoClicker.RightClick,
			SmartClick = AutoClicker.SmartClick,
			Bind = AutoClicker.Bind.Name,
			Hold = AutoClicker.Hold
		},
		TriggerBot = {
			Enabled = TriggerBot.Enabled,
			BulletChance = TriggerBot.BulletChance,
			WallCheck = TriggerBot.WallCheck,
			DelayShot = TriggerBot.DelayShot,
			Bind = TriggerBot.Bind.Name,
			Hold = TriggerBot.Hold
		},
		ESP = {
			Enabled = ESP.Enabled,
			Chams = ESP.Chams,
			HealthBar = ESP.HealthBar,
			Box2D = ESP.Box2D,
			Tracers = ESP.Tracers,
			Colors = {
				Chams = {math.floor(ESP.Colors.Chams.R * 255), math.floor(ESP.Colors.Chams.G * 255), math.floor(ESP.Colors.Chams.B * 255)},
				Box = {math.floor(ESP.Colors.Box.R * 255), math.floor(ESP.Colors.Box.G * 255), math.floor(ESP.Colors.Box.B * 255)},
				Tracers = {math.floor(ESP.Colors.Tracers.R * 255), math.floor(ESP.Colors.Tracers.G * 255), math.floor(ESP.Colors.Tracers.B * 255)},
				HealthBar = {math.floor(ESP.Colors.HealthBar.R * 255), math.floor(ESP.Colors.HealthBar.G * 255), math.floor(ESP.Colors.HealthBar.B * 255)}
			}
		},
		PlayerHacks = {
			Fly = PlayerHacks.Fly,
			SpeedHack = PlayerHacks.SpeedHack,
			NoClip = PlayerHacks.NoClip,
			InfiniteJump = PlayerHacks.InfiniteJump,
			FlySpeed = PlayerHacks.FlySpeed,
			WalkSpeed = PlayerHacks.WalkSpeed
		}
	}
	
	if writefile then
		pcall(function()
			writefile("kerasincfg_"..name..".json", HttpService:JSONEncode(ConfigSystem.Configs[name]))
		end)
	end
end

local function LoadConfig(name)
	local config = ConfigSystem.Configs[name]
	if config then
		-- Aimlock
		Aimlock.Enabled = config.Aimlock.Enabled
		Aimlock.FOV = config.Aimlock.FOV
		Aimlock.Smoothness = config.Aimlock.Smoothness
		Aimlock.TeamCheck = config.Aimlock.TeamCheck
		Aimlock.WallCheck = config.Aimlock.WallCheck
		Aimlock.Bind = Enum.KeyCode[config.Aimlock.Bind] or Enum.KeyCode.Q
		Aimlock.Hold = config.Aimlock.Hold
		
		-- AutoClicker
		AutoClicker.Enabled = config.AutoClicker.Enabled
		AutoClicker.CPS = config.AutoClicker.CPS
		AutoClicker.RightClick = config.AutoClicker.RightClick
		AutoClicker.SmartClick = config.AutoClicker.SmartClick
		AutoClicker.Bind = Enum.KeyCode[config.AutoClicker.Bind] or Enum.KeyCode.V
		AutoClicker.Hold = config.AutoClicker.Hold
		
		-- TriggerBot
		TriggerBot.Enabled = config.TriggerBot.Enabled
		TriggerBot.BulletChance = config.TriggerBot.BulletChance
		TriggerBot.WallCheck = config.TriggerBot.WallCheck
		TriggerBot.DelayShot = config.TriggerBot.DelayShot
		TriggerBot.Bind = Enum.KeyCode[config.TriggerBot.Bind] or Enum.KeyCode.X
		TriggerBot.Hold = config.TriggerBot.Hold
		
		-- ESP
		ESP.Enabled = config.ESP.Enabled
		ESP.Chams = config.ESP.Chams
		ESP.HealthBar = config.ESP.HealthBar
		ESP.Box2D = config.ESP.Box2D
		ESP.Tracers = config.ESP.Tracers
		
		-- ESP Colors
		if config.ESP.Colors then
			ESP.Colors.Chams = Color3.fromRGB(config.ESP.Colors.Chams[1], config.ESP.Colors.Chams[2], config.ESP.Colors.Chams[3])
			ESP.Colors.Box = Color3.fromRGB(config.ESP.Colors.Box[1], config.ESP.Colors.Box[2], config.ESP.Colors.Box[3])
			ESP.Colors.Tracers = Color3.fromRGB(config.ESP.Colors.Tracers[1], config.ESP.Colors.Tracers[2], config.ESP.Colors.Tracers[3])
			ESP.Colors.HealthBar = Color3.fromRGB(config.ESP.Colors.HealthBar[1], config.ESP.Colors.HealthBar[2], config.ESP.Colors.HealthBar[3])
		end
		
		-- PlayerHacks
		PlayerHacks.Fly = config.PlayerHacks.Fly
		PlayerHacks.SpeedHack = config.PlayerHacks.SpeedHack
		PlayerHacks.NoClip = config.PlayerHacks.NoClip
		PlayerHacks.InfiniteJump = config.PlayerHacks.InfiniteJump
		PlayerHacks.FlySpeed = config.PlayerHacks.FlySpeed
		PlayerHacks.WalkSpeed = config.PlayerHacks.WalkSpeed
		
		ConfigSystem.CurrentConfig = name
		
		-- Перезапускаем все функции с новыми настройками
		AimbotLoop()
		AutoClickerLoop()
		TriggerBotLoop()
		ESPLoop()
		FlyLoop()
		SpeedHackLoop()
		InfiniteJumpLoop()
		NoClipLoop()
		
		return true
	end
	return false
end

-- Функция для загрузки всех конфигов
local function LoadAllConfigs()
	if listfiles then
		pcall(function()
			local files = listfiles("")
			for _, file in pairs(files) do
				if string.find(file, "kerasincfg_") then
					local success, data = pcall(function()
						return HttpService:JSONDecode(readfile(file))
					end)
					if success and data then
						local configName = string.match(file, "kerasincfg_(.+)%.json")
						if configName then
							ConfigSystem.Configs[configName] = data
						end
					end
				end
			end
		end)
	end
end

-- Функция аимбота с биндом (ИСПРАВЛЕННАЯ)
local function AimbotLoop()
	if Connections.Aimbot then
		Connections.Aimbot:Disconnect()
	end
	
	Connections.Aimbot = RunService.RenderStepped:Connect(function()
		local shouldAim = Aimlock.Enabled
		if Aimlock.Hold then
			shouldAim = UserInputService:IsKeyDown(Aimlock.Bind)
		end
		
		if shouldAim and Players.LocalPlayer.Character and Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
			local closest = nil
			local closestDist = Aimlock.FOV
			local localPlayer = Players.LocalPlayer
			local camera = workspace.CurrentCamera
			
			for _, player in pairs(Players:GetPlayers()) do
				if player ~= localPlayer and player.Character and player.Character:FindFirstChild("Head") and player.Character:FindFirstChild("Humanoid") and player.Character.Humanoid.Health > 0 then
					if Aimlock.TeamCheck and player.Team == localPlayer.Team then
						continue
					end
					
					-- Получаем позицию головы в экранных координатах
					local headPos, onScreen = camera:WorldToViewportPoint(player.Character.Head.Position)
					
					if onScreen then
						local mousePos = Vector2.new(camera.ViewportSize.X / 2, camera.ViewportSize.Y / 2)
						local targetPos = Vector2.new(headPos.X, headPos.Y)
						local dist = (mousePos - targetPos).Magnitude
						
						if dist < closestDist then
							closestDist = dist
							closest = player.Character.Head
						end
					end
				end
			end
			
			if closest then
				local camera = workspace.CurrentCamera
				local smooth = math.max(1, Aimlock.Smoothness)
				
				-- Плавное наведение на голову
				local targetPos = closest.Position
				local currentPos = camera.CFrame.Position
				local direction = (targetPos - currentPos).Unit
				
				-- Плавное перемещение камеры
				local currentLook = camera.CFrame.LookVector
				local newLook = currentLook:Lerp(direction, 1/smooth)
				local newCF = CFrame.new(currentPos, currentPos + newLook)
				camera.CFrame = newCF
			end
		end
	end)
end

-- Функция авто-кликера с биндом
local function AutoClickerLoop()
	if Connections.AutoClicker then
		Connections.AutoClicker:Disconnect()
	end
	
	local lastClick = 0
	Connections.AutoClicker = RunService.Stepped:Connect(function()
		local shouldClick = AutoClicker.Enabled
		if AutoClicker.Hold then
			shouldClick = UserInputService:IsKeyDown(AutoClicker.Bind)
		else
			shouldClick = AutoClicker.Clicking
		end
		
		if shouldClick then
			local currentTime = tick()
			local delay = 1 / AutoClicker.CPS
			if currentTime - lastClick >= delay then
				if AutoClicker.RightClick then
					mouse2click()
				else
					mouse1click()
				end
				lastClick = currentTime
			end
		end
	end)
end

-- Бинд для авто-кликера (toggle)
UserInputService.InputBegan:Connect(function(input)
	if input.KeyCode == AutoClicker.Bind and not AutoClicker.Hold then
		AutoClicker.Clicking = not AutoClicker.Clicking
	end
end)

-- Функция триггер-бота с биндом
local function TriggerBotLoop()
	if Connections.TriggerBot then
		Connections.TriggerBot:Disconnect()
	end
	
	Connections.TriggerBot = RunService.Stepped:Connect(function()
		local shouldTrigger = TriggerBot.Enabled
		if TriggerBot.Hold then
			shouldTrigger = UserInputService:IsKeyDown(TriggerBot.Bind)
		end
		
		if shouldTrigger then
			-- Bullet chance check
			if math.random(1, 100) <= TriggerBot.BulletChance then
				local target = Mouse.Target
				if target and target.Parent:FindFirstChildOfClass("Humanoid") then
					if TriggerBot.DelayShot then
						wait(0.05)
					end
					mouse1click()
					wait(0.2)
				end
			end
		end
	end)
end

-- Улучшенная функция ESP с Box2D (квадрат на всё тело) и работающей полоской HP
local function ESPLoop()
	if Connections.ESP then
		Connections.ESP:Disconnect()
	end
	
	-- Очистка старых ESP объектов
	for _, obj in pairs(ESP.ESPObjects) do
		if obj then
			obj:Destroy()
		end
	end
	ESP.ESPObjects = {}
	
	Connections.ESP = RunService.Stepped:Connect(function()
		if not ESP.Enabled then
			-- Очистка при выключении
			for _, obj in pairs(ESP.ESPObjects) do
				if obj then
					obj:Destroy()
				end
			end
			ESP.ESPObjects = {}
			return
		end
		
		for _, player in pairs(Players:GetPlayers()) do
			if player ~= Players.LocalPlayer and player.Character and player.Character:FindFirstChild("Humanoid") and player.Character.Humanoid.Health > 0 then
				
				-- Chams
				if ESP.Chams then
					local highlight = player.Character:FindFirstChild("ESP_Highlight")
					if not highlight then
						highlight = Instance.new("Highlight")
						highlight.Name = "ESP_Highlight"
						highlight.FillColor = ESP.Colors.Chams
						highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
						highlight.Parent = player.Character
						table.insert(ESP.ESPObjects, highlight)
					else
						highlight.FillColor = ESP.Colors.Chams
					end
					highlight.Enabled = true
				else
					local highlight = player.Character:FindFirstChild("ESP_Highlight")
					if highlight then
						highlight.Enabled = false
					end
				end
				
				-- Box2D - квадрат на всё тело
				if ESP.Box2D and player.Character:FindFirstChild("HumanoidRootPart") then
					local box = player.Character:FindFirstChild("ESP_Box")
					if not box then
						box = Instance.new("BoxHandleAdornment")
						box.Name = "ESP_Box"
						box.Adornee = player.Character.HumanoidRootPart
						box.AlwaysOnTop = true
						box.ZIndex = 1
						box.Size = Vector3.new(4, 6, 4) -- Квадрат на всё тело
						box.Color3 = ESP.Colors.Box
						box.Transparency = 0.3
						box.Parent = player.Character.HumanoidRootPart
						table.insert(ESP.ESPObjects, box)
					else
						box.Color3 = ESP.Colors.Box
					end
					box.Visible = true
				else
					local box = player.Character:FindFirstChild("ESP_Box")
					if box then
						box.Visible = false
					end
				end
				
				-- Health Bar - РАБОТАЮЩАЯ полоска HP
				if ESP.HealthBar and player.Character:FindFirstChild("HumanoidRootPart") then
					local healthBar = player.Character:FindFirstChild("ESP_HealthBar")
					if not healthBar then
						healthBar = Instance.new("BillboardGui")
						healthBar.Name = "ESP_HealthBar"
						healthBar.Size = UDim2.new(4, 0, 0.3, 0)
						healthBar.StudsOffset = Vector3.new(0, 3.5, 0)
						healthBar.AlwaysOnTop = true
						healthBar.Adornee = player.Character.HumanoidRootPart
						healthBar.Parent = player.Character.HumanoidRootPart
						
						local background = Instance.new("Frame")
						background.Name = "Background"
						background.Size = UDim2.new(1, 0, 1, 0)
						background.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
						background.BorderSizePixel = 1
						background.Parent = healthBar
						
						local healthFill = Instance.new("Frame")
						healthFill.Name = "HealthFill"
						healthFill.Size = UDim2.new(1, 0, 1, 0)
						healthFill.BackgroundColor3 = ESP.Colors.HealthBar
						healthFill.BorderSizePixel = 0
						healthFill.Parent = healthBar
						
						table.insert(ESP.ESPObjects, healthBar)
					else
						local healthFill = healthBar:FindFirstChild("HealthFill")
						if healthFill then
							healthFill.BackgroundColor3 = ESP.Colors.HealthBar
						end
					end
					
					local healthPercent = player.Character.Humanoid.Health / player.Character.Humanoid.MaxHealth
					local healthBar = player.Character.HumanoidRootPart:FindFirstChild("ESP_HealthBar")
					if healthBar then
						local healthFill = healthBar:FindFirstChild("HealthFill")
						if healthFill then
							healthFill.Size = UDim2.new(healthPercent, 0, 1, 0)
							-- Меняем цвет в зависимости от здоровья
							if healthPercent > 0.7 then
								healthFill.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
							elseif healthPercent > 0.3 then
								healthFill.BackgroundColor3 = Color3.fromRGB(255, 255, 0)
							else
								healthFill.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
							end
						end
						healthBar.Enabled = true
					end
				else
					local healthBar = player.Character:FindFirstChild("ESP_HealthBar")
					if healthBar then
						healthBar.Enabled = false
					end
				end
				
				-- Tracers
				if ESP.Tracers and player.Character:FindFirstChild("HumanoidRootPart") then
					local tracer = player.Character:FindFirstChild("ESP_Tracer")
					if not tracer then
						tracer = Instance.new("Part")
						tracer.Name = "ESP_Tracer"
						tracer.Anchored = true
						tracer.CanCollide = false
						tracer.Material = Enum.Material.Neon
						tracer.BrickColor = BrickColor.new(ESP.Colors.Tracers)
						tracer.Size = Vector3.new(0.1, 0.1, 100)
						tracer.Parent = workspace
						table.insert(ESP.ESPObjects, tracer)
					else
						tracer.BrickColor = BrickColor.new(ESP.Colors.Tracers)
					end
					
					local localRoot = Players.LocalPlayer.Character and Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
					if localRoot then
						local direction = (player.Character.HumanoidRootPart.Position - localRoot.Position).Unit
						tracer.CFrame = CFrame.new(
							localRoot.Position,
							localRoot.Position + direction * 100
						) * CFrame.new(0, 0, -50)
						tracer.Visible = true
					end
				else
					local tracer = player.Character:FindFirstChild("ESP_Tracer")
					if tracer then
						tracer.Visible = false
					end
				end
				
			end
		end
	end)
end

-- Функция полета
local function FlyLoop()
	if Connections.Fly then
		Connections.Fly:Disconnect()
	end
	
	Connections.Fly = RunService.Stepped:Connect(function()
		if PlayerHacks.Fly and Players.LocalPlayer.Character and Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
			local bodyVelocity = Players.LocalPlayer.Character.HumanoidRootPart:FindFirstChild("FlyVelocity")
			if not bodyVelocity then
				bodyVelocity = Instance.new("BodyVelocity")
				bodyVelocity.Name = "FlyVelocity"
				bodyVelocity.Velocity = Vector3.new(0, 0, 0)
				bodyVelocity.MaxForce = Vector3.new(40000, 40000, 40000)
				bodyVelocity.Parent = Players.LocalPlayer.Character.HumanoidRootPart
			end
			
			local flySpeed = PlayerHacks.FlySpeed
			local velocity = Vector3.new(0, 0, 0)
			
			if UserInputService:IsKeyDown(Enum.KeyCode.W) then
				velocity = velocity + workspace.CurrentCamera.CFrame.LookVector * flySpeed
			end
			if UserInputService:IsKeyDown(Enum.KeyCode.S) then
				velocity = velocity - workspace.CurrentCamera.CFrame.LookVector * flySpeed
			end
			if UserInputService:IsKeyDown(Enum.KeyCode.A) then
				velocity = velocity - workspace.CurrentCamera.CFrame.RightVector * flySpeed
			end
			if UserInputService:IsKeyDown(Enum.KeyCode.D) then
				velocity = velocity + workspace.CurrentCamera.CFrame.RightVector * flySpeed
			end
			if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
				velocity = velocity + Vector3.new(0, flySpeed, 0)
			end
			if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
				velocity = velocity - Vector3.new(0, flySpeed, 0)
			end
			
			bodyVelocity.Velocity = velocity
		else
			-- Clean up fly when disabled
			if Players.LocalPlayer.Character and Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
				local bodyVelocity = Players.LocalPlayer.Character.HumanoidRootPart:FindFirstChild("FlyVelocity")
				if bodyVelocity then
					bodyVelocity:Destroy()
				end
			end
		end
	end)
end

-- Функция скорости
local function SpeedHackLoop()
	if Connections.SpeedHack then
		Connections.SpeedHack:Disconnect()
	end
	
	Connections.SpeedHack = RunService.Stepped:Connect(function()
		if PlayerHacks.SpeedHack and Players.LocalPlayer.Character and Players.LocalPlayer.Character:FindFirstChild("Humanoid") then
			Players.LocalPlayer.Character.Humanoid.WalkSpeed = PlayerHacks.WalkSpeed
		elseif Players.LocalPlayer.Character and Players.LocalPlayer.Character:FindFirstChild("Humanoid") then
			Players.LocalPlayer.Character.Humanoid.WalkSpeed = 16 -- Default speed
		end
	end)
end

-- Функция бесконечного прыжка
local function InfiniteJumpLoop()
	if Connections.InfiniteJump then
		Connections.InfiniteJump:Disconnect()
	end
	
	Connections.InfiniteJump = UserInputService.JumpRequest:Connect(function()
		if PlayerHacks.InfiniteJump and Players.LocalPlayer.Character and Players.LocalPlayer.Character:FindFirstChild("Humanoid") then
			Players.LocalPlayer.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
		end
	end)
end

-- Функция NoClip
local function NoClipLoop()
	if Connections.NoClip then
		Connections.NoClip:Disconnect()
	end
	
	Connections.NoClip = RunService.Stepped:Connect(function()
		if PlayerHacks.NoClip and Players.LocalPlayer.Character then
			for _, part in pairs(Players.LocalPlayer.Character:GetDescendants()) do
				if part:IsA("BasePart") then
					part.CanCollide = false
				end
			end
		end
	end)
end

-- Запуск всех лупов при старте
AimbotLoop()
AutoClickerLoop()
TriggerBotLoop()
ESPLoop()
FlyLoop()
SpeedHackLoop()
InfiniteJumpLoop()
NoClipLoop()
LoadAllConfigs()

-- --- СТРАНИЦЫ ---

-- Глобальные переменные для сохранения состояния UI
local UISettings = {
	Combat = {
		ActiveTab = "AIM",
		Toggles = {},
		Sliders = {},
		Keybinds = {}
	},
	Visuals = {
		Toggles = {},
		ColorPickers = {}
	},
	Player = {
		Toggles = {},
		Sliders = {}
	}
}

function loadCombatPage() 
	currentLoader = loadCombatPage
	clearContent()
	
	local TopBar = Instance.new("Frame")
	TopBar.Size = UDim2.new(1, 0, 0, 50)
	TopBar.BackgroundTransparency = 1
	TopBar.Parent = ContentArea
	
	local List = Instance.new("UIListLayout")
	List.FillDirection = Enum.FillDirection.Horizontal
	List.Padding = UDim.new(0, 20)
	List.VerticalAlignment = Enum.VerticalAlignment.Center
	List.Parent = TopBar
	
	local Pad = Instance.new("UIPadding"); Pad.PaddingLeft = UDim.new(0, 20); Pad.Parent = TopBar
	
	local Scroll = Instance.new("ScrollingFrame")
	Scroll.Size = UDim2.new(1, -40, 1, -60)
	Scroll.Position = UDim2.new(0, 20, 0, 60)
	Scroll.BackgroundTransparency = 1
	Scroll.BorderSizePixel = 0
	Scroll.ScrollBarThickness = 2
	Scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y 
	Scroll.CanvasSize = UDim2.new(0,0,0,0) 
	Scroll.Parent = ContentArea
	
	local SList = Instance.new("UIListLayout")
	SList.Padding = UDim.new(0, 10)
	SList.SortOrder = Enum.SortOrder.LayoutOrder
	SList.Parent = Scroll

	local function updateSettingsList(tabName)
		UISettings.Combat.ActiveTab = tabName
		
		for _, child in pairs(Scroll:GetChildren()) do
			if not child:IsA("UIListLayout") then child:Destroy() end
		end
		
		local Head = Instance.new("TextLabel")
		Head.Text = tabName .. " SETTINGS"
		Head.Font = Enum.Font.GothamBold; Head.TextColor3 = Theme.Accent; Head.TextSize = 14
		Head.Size = UDim2.new(1,0,0,30); Head.BackgroundTransparency = 1; Head.TextXAlignment = Enum.TextXAlignment.Left
		Head.Parent = Scroll
		
		if tabName == "AIM" then
			local SubMenu = Instance.new("Frame")
			SubMenu.Name = "SubMenu"
			SubMenu.Size = UDim2.new(1, 0, 0, 0)
			SubMenu.BackgroundTransparency = 1
			SubMenu.ClipsDescendants = true
			SubMenu.LayoutOrder = 2 
			
			local SubList = Instance.new("UIListLayout")
			SubList.Padding = UDim.new(0, 10)
			SubList.Parent = SubMenu
			
			local SubPad = Instance.new("UIPadding")
			SubPad.PaddingLeft = UDim.new(0, 20)
			SubPad.PaddingTop = UDim.new(0, 5)
			SubPad.Parent = SubMenu
			
			local MainToggle = createToggle(Scroll, "Aimbot Enabled", Aimlock.Enabled, function(state)
				Aimlock.Enabled = state
				AimbotLoop()
				if state then
					TweenService:Create(SubMenu, TweenInfo.new(0.4, Enum.EasingStyle.Quad), {Size = UDim2.new(1, 0, 0, 300)}):Play()
				else
					TweenService:Create(SubMenu, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {Size = UDim2.new(1, 0, 0, 0)}):Play()
				end
			end)
			MainToggle.LayoutOrder = 1
			SubMenu.Parent = Scroll
			
			createSlider(SubMenu, "FOV Radius", 10, 500, Aimlock.FOV, function(val) Aimlock.FOV = val end)
			createSlider(SubMenu, "Smoothness", 1, 20, Aimlock.Smoothness, function(val) Aimlock.Smoothness = val end)
			createToggle(SubMenu, "Wall Check", Aimlock.WallCheck, function(state) Aimlock.WallCheck = state end)
			createToggle(SubMenu, "Hold Mode", Aimlock.Hold, function(state) 
				Aimlock.Hold = state 
				AimbotLoop()
			end)
			createKeybind(SubMenu, "Aimbot Bind", Aimlock.Bind, function(key) 
				Aimlock.Bind = key 
				AimbotLoop()
			end)
			
			local CheckTeam = createToggle(Scroll, "Check Team", Aimlock.TeamCheck, function(state) Aimlock.TeamCheck = state end)
			CheckTeam.LayoutOrder = 3

		elseif tabName == "AUTO CLICKER" then
			createToggle(Scroll, "Clicker Enabled", AutoClicker.Enabled, function(state) 
				AutoClicker.Enabled = state 
				AutoClickerLoop()
			end)
			createSlider(Scroll, "CPS", 1, 25, AutoClicker.CPS, function(val) AutoClicker.CPS = val end)
			createToggle(Scroll, "Right Mouse Btn", AutoClicker.RightClick, function(state) AutoClicker.RightClick = state end)
			createToggle(Scroll, "Smart Click", AutoClicker.SmartClick, function(state) AutoClicker.SmartClick = state end)
			createToggle(Scroll, "Hold Mode", AutoClicker.Hold, function(state) 
				AutoClicker.Hold = state 
				AutoClickerLoop()
			end)
			createKeybind(Scroll, "Clicker Bind", AutoClicker.Bind, function(key) 
				AutoClicker.Bind = key 
				AutoClickerLoop()
			end)

		elseif tabName == "TRIGGER" then
			createToggle(Scroll, "Trigger Enabled", TriggerBot.Enabled, function(state) 
				TriggerBot.Enabled = state 
				TriggerBotLoop()
			end)
			createSlider(Scroll, "Bullet Chance", 0, 100, TriggerBot.BulletChance, function(val) TriggerBot.BulletChance = val end)
			createToggle(Scroll, "Wall Check", TriggerBot.WallCheck, function(state) TriggerBot.WallCheck = state end)
			createToggle(Scroll, "Delay Shot", TriggerBot.DelayShot, function(state) TriggerBot.DelayShot = state end)
			createToggle(Scroll, "Hold Mode", TriggerBot.Hold, function(state) 
				TriggerBot.Hold = state 
				TriggerBotLoop()
			end)
			createKeybind(Scroll, "Trigger Bind", TriggerBot.Bind, function(key) 
				TriggerBot.Bind = key 
				TriggerBotLoop()
			end)
		end
	end

	local tabs = {"AIM", "AUTO CLICKER", "TRIGGER"}
	for i, name in ipairs(tabs) do
		local Btn = Instance.new("TextButton")
		Btn.Text = name
		Btn.Font = Enum.Font.GothamBold
		Btn.TextSize = 13
		Btn.AutomaticSize = Enum.AutomaticSize.X
		Btn.Size = UDim2.new(0,0,1,0)
		Btn.BackgroundTransparency = 1
		Btn.Parent = TopBar
		
		if i == 1 or name == UISettings.Combat.ActiveTab then
			Btn.TextColor3 = Theme.Accent
			updateSettingsList(name)
		else
			Btn.TextColor3 = Theme.TextDark
		end
		
		Btn.MouseButton1Click:Connect(function()
			for _, c in pairs(TopBar:GetChildren()) do
				if c:IsA("TextButton") then c.TextColor3 = Theme.TextDark end
			end
			Btn.TextColor3 = Theme.Accent
			updateSettingsList(name)
		end)
	end
end

function loadVisualsPage() 
	currentLoader = loadVisualsPage
	clearContent()
	local Scroll = Instance.new("ScrollingFrame")
	Scroll.Size = UDim2.new(1, -40, 1, -40)
	Scroll.Position = UDim2.new(0, 20, 0, 20)
	Scroll.BackgroundTransparency = 1; Scroll.BorderSizePixel = 0; Scroll.Parent = ContentArea
	Scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
	Scroll.CanvasSize = UDim2.new(0,0,0,0)
	Instance.new("UIListLayout", Scroll).Padding = UDim.new(0, 10)
	
	local Head = Instance.new("TextLabel")
	Head.Text = "VISUALS"
	Head.Font = Enum.Font.GothamBold; Head.TextColor3 = Theme.Accent; Head.TextSize = 18
	Head.Size = UDim2.new(1,0,0,40); Head.BackgroundTransparency = 1; Head.TextXAlignment = Enum.TextXAlignment.Left
	Head.Parent = Scroll
	
	createToggle(Scroll, "ESP Enabled", ESP.Enabled, function(state) 
		ESP.Enabled = state 
		ESPLoop()
	end)
	createToggle(Scroll, "Chams", ESP.Chams, function(state) 
		ESP.Chams = state 
		ESPLoop()
	end)
	createToggle(Scroll, "Health Bar", ESP.HealthBar, function(state) 
		ESP.HealthBar = state 
		ESPLoop()
	end)
	createToggle(Scroll, "Box 2D", ESP.Box2D, function(state) 
		ESP.Box2D = state 
		ESPLoop()
	end)
	createToggle(Scroll, "Tracers", ESP.Tracers, function(state) 
		ESP.Tracers = state 
		ESPLoop()
	end)
	
	-- Цветовые пикеры для ESP
	local ColorsHeader = Instance.new("TextLabel")
	ColorsHeader.Text = "ESP COLORS"
	ColorsHeader.Font = Enum.Font.GothamBold; ColorsHeader.TextColor3 = Theme.Accent; ColorsHeader.TextSize = 14
	ColorsHeader.Size = UDim2.new(1,0,0,30); ColorsHeader.BackgroundTransparency = 1; ColorsHeader.TextXAlignment = Enum.TextXAlignment.Left
	ColorsHeader.Parent = Scroll
	
	createColorPicker(Scroll, "Chams Color", ESP.Colors.Chams, function(color)
		ESP.Colors.Chams = color
		ESPLoop()
	end)
	
	createColorPicker(Scroll, "Box Color", ESP.Colors.Box, function(color)
		ESP.Colors.Box = color
		ESPLoop()
	end)
	
	createColorPicker(Scroll, "Tracers Color", ESP.Colors.Tracers, function(color)
		ESP.Colors.Tracers = color
		ESPLoop()
	end)
	
	createColorPicker(Scroll, "HealthBar Color", ESP.Colors.HealthBar, function(color)
		ESP.Colors.HealthBar = color
		ESPLoop()
	end)
end

function loadPlayerPage() 
	currentLoader = loadPlayerPage
	clearContent()
	local Scroll = Instance.new("ScrollingFrame")
	Scroll.Size = UDim2.new(1, -40, 1, -40)
	Scroll.Position = UDim2.new(0, 20, 0, 20)
	Scroll.BackgroundTransparency = 1; Scroll.BorderSizePixel = 0; Scroll.Parent = ContentArea
	Scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
	Scroll.CanvasSize = UDim2.new(0,0,0,0)
	Instance.new("UIListLayout", Scroll).Padding = UDim.new(0, 10)
	
	local Head = Instance.new("TextLabel")
	Head.Text = "LOCAL PLAYER"
	Head.Font = Enum.Font.GothamBold; Head.TextColor3 = Theme.Accent; Head.TextSize = 18
	Head.Size = UDim2.new(1,0,0,40); Head.BackgroundTransparency = 1; Head.TextXAlignment = Enum.TextXAlignment.Left
	Head.Parent = Scroll
	
	createToggle(Scroll, "Fly", PlayerHacks.Fly, function(state) 
		PlayerHacks.Fly = state 
		FlyLoop()
	end)
	createSlider(Scroll, "Fly Speed", 10, 200, PlayerHacks.FlySpeed, function(val) PlayerHacks.FlySpeed = val end)
	createToggle(Scroll, "Speed Hack", PlayerHacks.SpeedHack, function(state) 
		PlayerHacks.SpeedHack = state 
		SpeedHackLoop()
	end)
	createSlider(Scroll, "Walk Speed", 16, 100, PlayerHacks.WalkSpeed, function(val) PlayerHacks.WalkSpeed = val end)
	createToggle(Scroll, "No Clip", PlayerHacks.NoClip, function(state) 
		PlayerHacks.NoClip = state 
		NoClipLoop()
	end)
	createToggle(Scroll, "Infinite Jump", PlayerHacks.InfiniteJump, function(state) 
		PlayerHacks.InfiniteJump = state 
		InfiniteJumpLoop()
	end)
end

function loadSettingsPage()
	currentLoader = loadSettingsPage
	clearContent()
	local Scroll = Instance.new("ScrollingFrame")
	Scroll.Size = UDim2.new(1, -40, 1, -40)
	Scroll.Position = UDim2.new(0, 20, 0, 20)
	Scroll.BackgroundTransparency = 1; Scroll.BorderSizePixel = 0; Scroll.Parent = ContentArea
	Scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
	Scroll.CanvasSize = UDim2.new(0,0,0,0)
	Instance.new("UIListLayout", Scroll).Padding = UDim.new(0, 15)
	
	-- 1. Окно CFG
	local CfgContainer = Instance.new("Frame")
	CfgContainer.Size = UDim2.new(1, 0, 0, 250)
	CfgContainer.BackgroundColor3 = Theme.ElementParam
	CfgContainer.Parent = Scroll
	Instance.new("UICorner", CfgContainer).CornerRadius = UDim.new(0, 8)
	
	local CfgHeader = Instance.new("TextLabel")
	CfgHeader.Text = "CONFIG SYSTEM"
	CfgHeader.Size = UDim2.new(1, -20, 0, 30)
	CfgHeader.Position = UDim2.new(0, 10, 0, 5)
	CfgHeader.BackgroundTransparency = 1
	CfgHeader.TextColor3 = Theme.Accent
	CfgHeader.Font = Enum.Font.GothamBlack
	CfgHeader.TextSize = 20
	CfgHeader.TextXAlignment = Enum.TextXAlignment.Left
	CfgHeader.Parent = CfgContainer
	
	-- Поле ввода имени конфига
	local ConfigNameBox = Instance.new("TextBox")
	ConfigNameBox.Size = UDim2.new(1, -20, 0, 30)
	ConfigNameBox.Position = UDim2.new(0, 10, 0, 40)
	ConfigNameBox.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
	ConfigNameBox.TextColor3 = Theme.Text
	ConfigNameBox.PlaceholderText = "Config name"
	ConfigNameBox.Text = ""
	ConfigNameBox.Font = Enum.Font.GothamBold
	ConfigNameBox.TextSize = 14
	ConfigNameBox.Parent = CfgContainer
	Instance.new("UICorner", ConfigNameBox).CornerRadius = UDim.new(0, 6)
	
	-- Список существующих конфигов
	local ConfigList = Instance.new("ScrollingFrame")
	ConfigList.Size = UDim2.new(1, -20, 0, 80)
	ConfigList.Position = UDim2.new(0, 10, 0, 80)
	ConfigList.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
	ConfigList.BorderSizePixel = 0
	ConfigList.ScrollBarThickness = 4
	ConfigList.AutomaticCanvasSize = Enum.AutomaticSize.Y
	ConfigList.Parent = CfgContainer
	Instance.new("UICorner", ConfigList).CornerRadius = UDim.new(0, 6)
	
	local ConfigListLayout = Instance.new("UIListLayout")
	ConfigListLayout.Padding = UDim.new(0, 2)
	ConfigListLayout.Parent = ConfigList
	
	-- Функция для обновления списка конфигов
	local function updateConfigList()
		for _, child in pairs(ConfigList:GetChildren()) do
			if not child:IsA("UIListLayout") then
				child:Destroy()
			end
		end
		
		for configName, _ in pairs(ConfigSystem.Configs) do
			local ConfigBtn = Instance.new("TextButton")
			ConfigBtn.Size = UDim2.new(1, -10, 0, 25)
			ConfigBtn.Position = UDim2.new(0, 5, 0, 0)
			ConfigBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
			ConfigBtn.Text = configName
			ConfigBtn.TextColor3 = Theme.Text
			ConfigBtn.Font = Enum.Font.GothamBold
			ConfigBtn.TextSize = 12
			ConfigBtn.Parent = ConfigList
			Instance.new("UICorner", ConfigBtn).CornerRadius = UDim.new(0, 4)
			
			ConfigBtn.MouseButton1Click:Connect(function()
				ConfigNameBox.Text = configName
			end)
		end
	end
	
	updateConfigList()
	
	-- Кнопки Save / Load / Delete
	local BtnContainer = Instance.new("Frame")
	BtnContainer.Size = UDim2.new(1, -20, 0, 40)
	BtnContainer.Position = UDim2.new(0, 10, 0, 170)
	BtnContainer.BackgroundTransparency = 1
	BtnContainer.Parent = CfgContainer
	
	local SaveBtn = Instance.new("TextButton")
	SaveBtn.Size = UDim2.new(0.32, 0, 1, 0)
	SaveBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
	SaveBtn.Text = "Save"
	SaveBtn.TextColor3 = Theme.Text
	SaveBtn.Font = Enum.Font.GothamBold
	SaveBtn.TextSize = 14
	SaveBtn.Parent = BtnContainer
	Instance.new("UICorner", SaveBtn).CornerRadius = UDim.new(0, 6)
	
	local LoadBtn = Instance.new("TextButton")
	LoadBtn.Size = UDim2.new(0.32, 0, 1, 0)
	LoadBtn.Position = UDim2.new(0.34, 0, 0, 0)
	LoadBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
	LoadBtn.Text = "Load"
	LoadBtn.TextColor3 = Theme.Text
	LoadBtn.Font = Enum.Font.GothamBold
	LoadBtn.TextSize = 14
	LoadBtn.Parent = BtnContainer
	Instance.new("UICorner", LoadBtn).CornerRadius = UDim.new(0, 6)
	
	local DeleteBtn = Instance.new("TextButton")
	DeleteBtn.Size = UDim2.new(0.32, 0, 1, 0)
	DeleteBtn.Position = UDim2.new(0.68, 0, 0, 0)
	DeleteBtn.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
	DeleteBtn.Text = "Delete"
	DeleteBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
	DeleteBtn.Font = Enum.Font.GothamBold
	DeleteBtn.TextSize = 14
	DeleteBtn.Parent = BtnContainer
	Instance.new("UICorner", DeleteBtn).CornerRadius = UDim.new(0, 6)

	SaveBtn.MouseButton1Click:Connect(function()
		local configName = ConfigNameBox.Text
		if configName ~= "" then
			SaveConfig(configName)
			SaveBtn.Text = "Saved!"
			SaveBtn.TextColor3 = Theme.Accent
			updateConfigList()
			wait(1)
			SaveBtn.Text = "Save"
			SaveBtn.TextColor3 = Theme.Text
		end
	end)
	
	LoadBtn.MouseButton1Click:Connect(function()
		local configName = ConfigNameBox.Text
		if configName ~= "" then
			local success = LoadConfig(configName)
			if success then
				LoadBtn.Text = "Loaded!"
				LoadBtn.TextColor3 = Theme.Accent
				-- Обновляем интерфейс
				if currentLoader then
					currentLoader()
				end
			else
				LoadBtn.Text = "Error!"
				LoadBtn.TextColor3 = Theme.Error
			end
			wait(1)
			LoadBtn.Text = "Load"
			LoadBtn.TextColor3 = Theme.Text
		end
	end)
	
	DeleteBtn.MouseButton1Click:Connect(function()
		local configName = ConfigNameBox.Text
		if configName ~= "" and configName ~= "default" then
			ConfigSystem.Configs[configName] = nil
			if delfile then
				pcall(function()
					delfile("kerasincfg_"..configName..".json")
				end)
			end
			DeleteBtn.Text = "Deleted!"
			updateConfigList()
			wait(1)
			DeleteBtn.Text = "Delete"
		end
	end)

	-- 2. Theme Changer
	local ThemeHeader = Instance.new("TextLabel")
	ThemeHeader.Text = "THEME CHANGER"
	ThemeHeader.Font = Enum.Font.GothamBold; ThemeHeader.TextColor3 = Theme.Accent; ThemeHeader.TextSize = 14
	ThemeHeader.Size = UDim2.new(1,0,0,30); ThemeHeader.BackgroundTransparency = 1; ThemeHeader.TextXAlignment = Enum.TextXAlignment.Left
	ThemeHeader.Parent = Scroll
	
	local ThemeGrid = Instance.new("Frame")
	ThemeGrid.Size = UDim2.new(1, 0, 0, 0)
	ThemeGrid.AutomaticSize = Enum.AutomaticSize.Y
	ThemeGrid.BackgroundTransparency = 1
	ThemeGrid.Parent = Scroll
	
	local Grid = Instance.new("UIGridLayout")
	Grid.CellSize = UDim2.new(0.48, 0, 0, 40)
	Grid.CellPadding = UDim2.new(0.04, 0, 0, 10)
	Grid.Parent = ThemeGrid
	
	for name, data in pairs(ThemePresets) do
		local TBtn = Instance.new("TextButton")
		TBtn.BackgroundColor3 = data.ElementParam
		TBtn.Text = name
		TBtn.TextColor3 = data.Accent
		TBtn.Font = Enum.Font.GothamBold
		TBtn.TextSize = 12
		TBtn.Parent = ThemeGrid
		Instance.new("UICorner", TBtn).CornerRadius = UDim.new(0, 6)
		
		local ColorInd = Instance.new("Frame")
		ColorInd.Size = UDim2.new(0, 4, 1, 0)
		ColorInd.BackgroundColor3 = data.Accent
		ColorInd.BorderSizePixel = 0
		ColorInd.Parent = TBtn
		Instance.new("UICorner", ColorInd).CornerRadius = UDim.new(0, 2)
		
		TBtn.MouseButton1Click:Connect(function()
			applyTheme(name)
		end)
	end
	
	-- Меню кнопки (Bind для открытия GUI)
	local BindHeader = Instance.new("TextLabel")
	BindHeader.Text = "MENU KEYBIND"
	BindHeader.Font = Enum.Font.GothamBold; BindHeader.TextColor3 = Theme.Accent; BindHeader.TextSize = 14
	BindHeader.Size = UDim2.new(1,0,0,30); BindHeader.BackgroundTransparency = 1; BindHeader.TextXAlignment = Enum.TextXAlignment.Left
	BindHeader.Parent = Scroll
	
	createKeybind(Scroll, "Toggle Menu", Enum.KeyCode.Insert, function(key) 
		-- Логику смены бинда для открытия меню можно добавить сюда
	end)
end

-- --- ЛОГИКА САЙДБАРА ---

function createSidebarBtn(icon, callback)
	local Btn = Instance.new("TextButton")
	Btn.Size = UDim2.new(0, 40, 0, 40)
	Btn.BackgroundColor3 = Theme.SidebarActive
	Btn.BackgroundTransparency = 1
	Btn.Text = ""
	Btn.AutoButtonColor = false
	Btn.Parent = NavContainer
	Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 8)
	
	local Ico = Instance.new("TextLabel")
	Ico.Text = icon
	Ico.Size = UDim2.new(1,0,1,0)
	Ico.BackgroundTransparency = 1
	Ico.TextSize = 20
	Ico.TextColor3 = Theme.Text
	Ico.Parent = Btn
	
	Btn.MouseButton1Click:Connect(function()
		if activeSidebarBtn then
			TweenService:Create(activeSidebarBtn, TweenInfo.new(0.2), {BackgroundTransparency = 1}):Play()
		end
		activeSidebarBtn = Btn
		TweenService:Create(Btn, TweenInfo.new(0.2), {BackgroundTransparency = 0, BackgroundColor3 = Theme.SidebarActive}):Play()
		callback()
	end)
	return Btn
end

local btnCombat = createSidebarBtn("👤", loadCombatPage)
createSidebarBtn("👁️", loadVisualsPage)
createSidebarBtn("🧍", loadPlayerPage)

local SettingsBtn = Instance.new("TextButton")
SettingsBtn.Size = UDim2.new(0, 40, 0, 40)
SettingsBtn.Position = UDim2.new(0, 10, 1, -50)
SettingsBtn.BackgroundTransparency = 1
SettingsBtn.Text = "⚙️"
SettingsBtn.TextColor3 = Theme.TextDark
SettingsBtn.TextSize = 24
SettingsBtn.Parent = Sidebar
SettingsBtn.MouseButton1Click:Connect(function()
	if activeSidebarBtn then TweenService:Create(activeSidebarBtn, TweenInfo.new(0.2), {BackgroundTransparency = 1}):Play() end
	activeSidebarBtn = nil
	loadSettingsPage()
end)

loadCombatPage()
activeSidebarBtn = btnCombat
btnCombat.BackgroundTransparency = 0

-- 4. DRAG SYSTEM
local dragging, dragInput, dragStart, startPos

local function update(input)
	local delta = input.Position - dragStart
	MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

MainFrame.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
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

MainFrame.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
		dragInput = input
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if input == dragInput and dragging then
		update(input)
	end
end)
