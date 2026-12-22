--[[ ส่วนที่ 1: Script วางใน ServerScriptService ]]
local RS = game:GetService("ReplicatedStorage")
local remote = Instance.new("RemoteEvent")
remote.Name = "SpeedEvent"
remote.Parent = RS

local allowed = { [16] = true, [50] = true } -- 16 = ปกติ, 50 = วิ่งเร็ว

remote.OnServerEvent:Connect(function(player, speed)
	if not allowed[speed] then return end
	local char = player.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if hum then
		hum.WalkSpeed = speed
	end
end)

--[[ ส่วนที่ 2: LocalScript วางใน StarterPlayer > StarterPlayerScripts
     (ก๊อปจากบรรทัดล่างนี้ไปวางแยกอีกไฟล์) ]]
local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer
local remote = RS:WaitForChild("SpeedEvent")

local gui = Instance.new("ScreenGui")
gui.Name = "SpeedGui"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local button = Instance.new("TextButton")
button.Size = UDim2.fromOffset(160, 50)
button.Position = UDim2.new(0, 20, 0.5, -25)
button.BackgroundColor3 = Color3.fromRGB(200, 60, 60)
button.TextColor3 = Color3.new(1, 1, 1)
button.Font = Enum.Font.GothamBold
button.TextSize = 20
button.Text = "วิ่งเร็ว: ปิด"
button.Parent = gui
Instance.new("UICorner", button)

local on = false

local function update()
	button.Text = on and "วิ่งเร็ว: เปิด" or "วิ่งเร็ว: ปิด"
	button.BackgroundColor3 = on and Color3.fromRGB(50, 170, 80) or Color3.fromRGB(200, 60, 60)
	remote:FireServer(on and 50 or 16)
end

button.Activated:Connect(function()
	on = not on
	update()
end)

player.CharacterAdded:Connect(function(char)
	char:WaitForChild("Humanoid")
	on = false
	update()
end)
