-- ===== Auto Update System =====
local CURRENT_VERSION = "0.006"

local VERSION_URL = "https://raw.githubusercontent.com/KID-HUB-THAI/KID-HUB-ROGUE-PIECE-UPDATE-0.006/main/version.txt"
local MAIN_URL = "https://raw.githubusercontent.com/KID-HUB-THAI/KID-HUB-ROGUE-PIECE-UPDATE-0.006/main/main.lua"

local success, latestVersion = pcall(function()
	return game:HttpGet(VERSION_URL)
end)

if success then
	latestVersion = tostring(latestVersion):gsub("%s+", "")

	if latestVersion ~= CURRENT_VERSION then
		warn("KID HUB | Updating to v" .. latestVersion)
		loadstring(game:HttpGet(MAIN_URL))()
		return
	end
end
-- ===== End Auto Update =====

-- ⬇️ โค้ดเดิมของคุณเริ่มตรงนี้
local Luna = loadstring(game:HttpGet(
	"https://raw.githubusercontent.com/Nebula-Softworks/Luna-Interface-Suite/refs/heads/master/source.lua",
	true
))()

-- CreateWindow ...

if getgenv().KID_HUB_LOADED then return end
getgenv().KID_HUB_LOADED = true

local Luna = loadstring(game:HttpGet("https://raw.githubusercontent.com/Nebula-Softworks/Luna-Interface-Suite/refs/heads/master/source.lua", true))()
local Window = Luna:CreateWindow({
	Name = "KID HUB", -- This Is Title Of Your Window
	Subtitle = nil, -- A Gray Subtitle next To the main title.
	LogoID = "82795327169782", -- The Asset ID of your logo. Set to nil if you do not have a logo for Luna to use.
	LoadingEnabled = true, -- Whether to enable the loading animation. Set to false if you do not want the loading screen or have your own custom one.
	LoadingTitle = "THANKS FOR USE", -- Header for loading screen
	LoadingSubtitle = "by Nebula Softworks", -- Subtitle for loading screen

	ConfigSettings = {
		RootFolder = nil, -- The Root Folder Is Only If You Have A Hub With Multiple Game Scripts and u may remove it. DO NOT ADD A SLASH
		ConfigFolder = "Big Hub" -- The Name Of The Folder Where Luna Will Store Configs For This Script. DO NOT ADD A SLASH
	},

	KeySystem = false, -- As Of Beta 6, Luna Has officially Implemented A Key System!
	KeySettings = {
		Title = "IS NOT KEYLESS LOL",
		Subtitle = "KEY ",
		Note = "Best Key System Ever! Also, Please Use A HWID Keysystem like Pelican, Luarmor etc. that provide key strings based on your HWID since putting a simple string is very easy to bypass",
		SaveInRoot = false, -- Enabling will save the key in your RootFolder (YOU MUST HAVE ONE BEFORE ENABLING THIS OPTION)
		SaveKey = false, -- The user's key will be saved, but if you change the key, they will be unable to use your script
		Key = {"Roplox7005XD"}, -- List of keys that will be accepted by the system, please use a system like Pelican or Luarmor that provide key strings based on your HWID since putting a simple string is very easy to bypass
		SecondAction = {
			Enabled = true, -- Set to false if you do not want a second action,
			Type = "Link", -- Link / Discord.
			Parameter = "" -- If Type is Discord, then put your invite link (DO NOT PUT DISCORD.GG/). Else, put the full link of your key system here.
		}
	}
})
local Tab = Window:CreateTab({
	Name = "Tab Example",
	Icon = "view_in_ar",
	ImageSource = "Material",
	ShowTitle = true -- This will determine whether the big header text in the tab will show
})

-- ===== Toggle Vars =====
getgenv().ObservationToggle = false
getgenv().MetalBatToggle = false
getgenv().YutaM1Toggle = false

-- ===== Observation =====
Tab:CreateButton({
	Name = "Observation Toggle",
	Callback = function()
		getgenv().ObservationToggle = not getgenv().ObservationToggle

		if getgenv().ObservationToggle then
			task.spawn(function()
				while getgenv().ObservationToggle do
					game.ReplicatedStorage.Remotes.Serverside:FireServer(
						"Server","Misc","Observation",1
					)
					task.wait(1)
				end
			end)
		end
	end
})

-- ===== Metal Bat Toggle =====
getgenv().MetalBatToggle = false
getgenv().MetalBatRunning = false

Tab:CreateButton({
	Name = "Metal Bat Auto (Swing + M1)",
	Description = "ทำงานเฉพาะตอนถือ Metal Bat",
	Callback = function()
		getgenv().MetalBatToggle = not getgenv().MetalBatToggle

		if getgenv().MetalBatToggle and not getgenv().MetalBatRunning then
			print("Metal Bat : ON")
			getgenv().MetalBatRunning = true

			task.spawn(function()
				local player = game.Players.LocalPlayer

				while getgenv().MetalBatToggle do
					local char = player.Character
					if not char then
						task.wait(0.1)
						continue
					end

					-- เช็ก Tool ที่ถืออยู่
					local tool = char:FindFirstChildOfClass("Tool")

					if tool and tool.Name == "Metal Bat" then
						-- ===== Swing =====
						game.ReplicatedStorage.Remotes.Serverside:FireServer(
							"Server",
							"Sword",
							"Swing",
							"Metal Bat"
						)

						task.wait(0.1)

						-- ===== M1 =====
						game.ReplicatedStorage.Remotes.Serverside:FireServer(
							"Server",
							"Sword",
							"M1s",
							"Metal Bat",
							3
						)
					end

					task.wait(0.1) -- ความเร็วรวม
				end

				getgenv().MetalBatRunning = false
				print("Metal Bat : OFF")
			end)
		end
	end
})

-- ===== Yuta =====
Tab:CreateButton({
	Name = "Yuta M1 Toggle",
	Callback = function()
		getgenv().YutaM1Toggle = not getgenv().YutaM1Toggle

		if getgenv().YutaM1Toggle then
			task.spawn(function()
				while getgenv().YutaM1Toggle do
					game.ReplicatedStorage.Remotes.Serverside:FireServer(
						"Server","Sword","M1s","Yuta's Katana",1
					)
					task.wait(0.15)
				end
			end)
		end
	end
})
