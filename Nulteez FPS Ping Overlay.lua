-- Nulteez FPS & Ping Overlay (Uncapped FPS Counter)
-- Runs every RenderStepped without capping at 60 FPS

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Stats = game:GetService("Stats")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")

--------------------------------------------------
-- GUI CREATION
--------------------------------------------------

if PlayerGui:FindFirstChild("NulteezStatsGui") then
	PlayerGui.NulteezStatsGui:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "NulteezStatsGui"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.Parent = PlayerGui

local Frame = Instance.new("Frame")
Frame.Name = "StatsFrame"
Frame.Size = UDim2.fromOffset(175, 42)
Frame.Position = UDim2.new(0, 16, 0, 16) -- มุมซ้ายบน
Frame.BackgroundColor3 = Color3.fromRGB(18, 22, 30)
Frame.BackgroundTransparency = 0.25
Frame.BorderSizePixel = 0
Frame.Active = true
Frame.Draggable = true
Frame.Parent = ScreenGui

Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 8)

local Stroke = Instance.new("UIStroke")
Stroke.Thickness = 1.2
Stroke.Color = Color3.fromRGB(65, 155, 255)
Stroke.Transparency = 0.35
Stroke.Parent = Frame

local Label = Instance.new("TextLabel")
Label.Name = "StatsLabel"
Label.Size = UDim2.new(1, -12, 1, 0)
Label.Position = UDim2.fromOffset(6, 0)
Label.BackgroundTransparency = 1
Label.Text = "FPS: -- | Ping: -- ms"
Label.TextColor3 = Color3.fromRGB(240, 248, 255)
Label.Font = Enum.Font.GothamBold
Label.TextSize = 14
Label.TextXAlignment = Enum.TextXAlignment.Left
Label.Parent = Frame

--------------------------------------------------
-- PING HELPER
--------------------------------------------------

local function getPingMs(): number
	-- ลองดึงจาก DataPing ใน Stats ก่อน แม่นยำและอัปเดตสม่ำเสมอในหลายสถานการณ์
	local perfStats = Stats:FindFirstChild("PerformanceStats")
	if perfStats then
		local dataPing = perfStats:FindFirstChild("DataPing")
		if dataPing and dataPing:IsA("StatsItem") then
			return math.round(dataPing:GetValue())
		end
	end

	-- สำรองด้วย GetNetworkPing() (หน่วยเป็นวินาที -> แปลงเป็น ms)
	local ok, pingSec = pcall(function()
		return LocalPlayer:GetNetworkPing()
	end)
	if ok and type(pingSec) == "number" then
		return math.round(pingSec * 1000)
	end

	return 0
end

--------------------------------------------------
-- UNCAPPED FPS & PING LOOP
--------------------------------------------------

local frameCount = 0
local elapsed = 0
local updateInterval = 0.5 -- อัปเดตตัวเลขทุก 0.5 วินาที เพื่อให้อ่านง่ายไม่กระพริบรัวเกินไป

RunService.RenderStepped:Connect(function(deltaTime: number)
	frameCount += 1
	elapsed += deltaTime

	if elapsed >= updateInterval then
		local fps = math.round(frameCount / elapsed)
		local ping = getPingMs()

		-- เปลี่ยนสี FPS ตามระดับความลื่น
		if fps >= 120 then
			Label.TextColor3 = Color3.fromRGB(80, 245, 155) -- เขียวสด (ลื่นมาก 120+)
		elseif fps >= 60 then
			Label.TextColor3 = Color3.fromRGB(115, 200, 255) -- ฟ้า (มาตรฐานลื่น 60+)
		elseif fps >= 30 then
			Label.TextColor3 = Color3.fromRGB(255, 200, 80) -- เหลือง
		else
			Label.TextColor3 = Color3.fromRGB(255, 90, 105) -- แดง
		end

		Label.Text = string.format("FPS: %d  |  Ping: %d ms", fps, ping)

		frameCount = 0
		elapsed = 0
	end
end)
