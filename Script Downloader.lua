local Object = (gethui and gethui() or game:GetService("CoreGui")):FindFirstChild("ScriptDownloader")
if Object then
	Object:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ScriptDownloader"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local Main = Instance.new("Frame", ScreenGui)
Main.Size = UDim2.new(0, 340, 0, 340)
Main.Position = UDim2.new(0.5, -170, 0.5, -170)
Main.BackgroundColor3 = Color3.fromRGB(22, 26, 35)
Main.ClipsDescendants = true
Main.Active = true
Main.Draggable = true
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 14)
Object = Instance.new("UIStroke", Main)
Object.Color = Color3.fromRGB(45, 55, 78)

local Header = Instance.new("Frame", Main)
Header.Size = UDim2.new(1, 0, 0, 52)
Header.BackgroundTransparency = 1

Object = Instance.new("Frame", Header)
Object.Size = UDim2.new(0, 28, 0, 28)
Object.Position = UDim2.new(0, 14, 0.5, -14)
Object.BackgroundColor3 = Color3.fromRGB(30, 200, 110)
Object.BackgroundTransparency = 0.75
Instance.new("UICorner", Object).CornerRadius = UDim.new(0, 7)
Object = Instance.new("Frame", Object)
Object.Size = UDim2.new(0, 10, 0, 10)
Object.Position = UDim2.new(0.5, -5, 0.5, -5)
Object.BackgroundColor3 = Color3.fromRGB(99, 220, 139)
Instance.new("UICorner", Object).CornerRadius = UDim.new(0, 3)

Object = Instance.new("TextLabel", Header)
Object.Size = UDim2.new(0, 200, 0, 22)
Object.Position = UDim2.new(0, 50, 0.5, -11)
Object.BackgroundTransparency = 1
Object.Text = "Script Downloader"
Object.Font = Enum.Font.GothamBold
Object.TextSize = 15
Object.TextColor3 = Color3.fromRGB(235, 240, 255)
Object.TextXAlignment = Enum.TextXAlignment.Left

local Close = Instance.new("TextButton", Header)
Close.Position = UDim2.new(1, -40, 0.5, -14)
Close.BackgroundColor3 = Color3.fromRGB(60, 35, 40)
Close.BackgroundTransparency = 0.3
Close.Text = "X"
Close.TextSize = 13
Close.TextColor3 = Color3.fromRGB(255, 110, 110)

local Minimize = Instance.new("TextButton", Header)
Minimize.Position = UDim2.new(1, -74, 0.5, -14)
Minimize.BackgroundColor3 = Color3.fromRGB(40, 50, 70)
Minimize.BackgroundTransparency = 0.2
Minimize.Text = "-"
Minimize.TextSize = 18
Minimize.TextColor3 = Color3.fromRGB(130, 145, 175)

for _, Button in ipairs({ Close, Minimize }) do
	Button.Size = UDim2.new(0, 28, 0, 28)
	Button.Font = Enum.Font.GothamBold
	Instance.new("UICorner", Button).CornerRadius = UDim.new(0, 8)
end

local Divider = Instance.new("Frame", Main)
Divider.Size = UDim2.new(1, -28, 0, 1)
Divider.Position = UDim2.new(0, 14, 0, 54)
Divider.BackgroundColor3 = Color3.fromRGB(45, 55, 78)
Divider.BorderSizePixel = 0

local Body = Instance.new("Frame", Main)
Body.Size = UDim2.new(1, 0, 1, -56)
Body.Position = UDim2.new(0, 0, 0, 56)
Body.BackgroundTransparency = 1

for Text, Offset in pairs({ TYPE = 14, DIRECTORY = 86 }) do
	Object = Instance.new("TextLabel", Body)
	Object.Size = UDim2.new(1, -28, 0, 16)
	Object.Position = UDim2.new(0, 14, 0, Offset)
	Object.BackgroundTransparency = 1
	Object.Text = Text
	Object.Font = Enum.Font.GothamBold
	Object.TextSize = 10
	Object.TextColor3 = Color3.fromRGB(99, 220, 139)
	Object.TextXAlignment = Enum.TextXAlignment.Left
end

local TypeCard = Instance.new("Frame", Body)
TypeCard.Size = UDim2.new(1, -28, 0, 44)
TypeCard.Position = UDim2.new(0, 14, 0, 32)

local DirectoryCard = Instance.new("Frame", Body)
DirectoryCard.Size = UDim2.new(1, -28, 0, 44)
DirectoryCard.Position = UDim2.new(0, 14, 0, 104)

local StatusBackground = Instance.new("Frame", Body)
StatusBackground.Size = UDim2.new(1, -28, 0, 36)
StatusBackground.Position = UDim2.new(0, 14, 0, 173)

for _, Card in ipairs({ TypeCard, DirectoryCard, StatusBackground }) do
	Card.BackgroundColor3 = Color3.fromRGB(30, 35, 48)
	Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 8)
	Object = Instance.new("UIStroke", Card)
	Object.Color = Color3.fromRGB(45, 55, 78)
end

local LocalScript = Instance.new("TextButton", TypeCard)
LocalScript.Size = UDim2.new(0.5, -9, 1, -12)
LocalScript.Position = UDim2.new(0, 6, 0, 6)
LocalScript.Text = "LocalScript"
LocalScript.TextSize = 12

local ModuleScript = Instance.new("TextButton", TypeCard)
ModuleScript.Size = UDim2.new(0.5, -9, 1, -12)
ModuleScript.Position = UDim2.new(0.5, 3, 0, 6)
ModuleScript.Text = "ModuleScript"
ModuleScript.TextSize = 12

local Workspace = Instance.new("TextButton", DirectoryCard)
Workspace.Size = UDim2.new(0.333, -8, 1, -12)
Workspace.Position = UDim2.new(0, 6, 0, 6)
Workspace.Text = "Workspace"
Workspace.TextSize = 11

local LocalPlayer = Instance.new("TextButton", DirectoryCard)
LocalPlayer.Size = UDim2.new(0.333, -8, 1, -12)
LocalPlayer.Position = UDim2.new(0.333, 4, 0, 6)
LocalPlayer.Text = "LocalPlayer"
LocalPlayer.TextSize = 11

local ReplicatedStorage = Instance.new("TextButton", DirectoryCard)
ReplicatedStorage.Size = UDim2.new(0.333, -8, 1, -12)
ReplicatedStorage.Position = UDim2.new(0.666, 2, 0, 6)
ReplicatedStorage.Text = "ReplicatedStorage"
ReplicatedStorage.TextSize = 9

Object = Instance.new("Frame", Body)
Object.Size = UDim2.new(1, -28, 0, 5)
Object.Position = UDim2.new(0, 14, 0, 160)
Object.BackgroundColor3 = Color3.fromRGB(30, 35, 48)
Instance.new("UICorner", Object).CornerRadius = UDim.new(0, 3)

local Progress = Instance.new("Frame", Object)
Progress.Size = UDim2.new(0, 0, 1, 0)
Progress.BackgroundColor3 = Color3.fromRGB(99, 220, 139)
Instance.new("UICorner", Progress).CornerRadius = UDim.new(0, 3)

local StatusIcon = Instance.new("TextLabel", StatusBackground)
StatusIcon.Size = UDim2.new(0, 20, 1, 0)
StatusIcon.Position = UDim2.new(0, 8, 0, 0)
StatusIcon.BackgroundTransparency = 1
StatusIcon.Text = "O"
StatusIcon.Font = Enum.Font.GothamMedium
StatusIcon.TextSize = 11
StatusIcon.TextColor3 = Color3.fromRGB(130, 145, 175)

local Status = Instance.new("TextLabel", StatusBackground)
Status.Size = UDim2.new(1, -36, 1, 0)
Status.Position = UDim2.new(0, 30, 0, 0)
Status.BackgroundTransparency = 1
Status.Text = "Ready"
Status.Font = Enum.Font.Gotham
Status.TextSize = 11
Status.TextColor3 = Color3.fromRGB(130, 145, 175)
Status.TextXAlignment = Enum.TextXAlignment.Left
Status.TextTruncate = Enum.TextTruncate.AtEnd

local Download = Instance.new("TextButton", Body)
Download.BackgroundColor3 = Color3.fromRGB(99, 220, 139)
Download.Text = "Download Scripts"

local Stop = Instance.new("TextButton", Body)
Stop.BackgroundColor3 = Color3.fromRGB(255, 90, 90)
Stop.Visible = false
Stop.Text = "Stop"

for _, Button in ipairs({ Download, Stop }) do
	Button.Size = UDim2.new(1, -28, 0, 48)
	Button.Position = UDim2.new(0, 14, 0, 221)
	Button.Font = Enum.Font.GothamBold
	Button.TextSize = 14
	Button.TextColor3 = Color3.fromRGB(14, 16, 21)
	Instance.new("UICorner", Button).CornerRadius = UDim.new(0, 8)
end

for _, Button in ipairs({ LocalScript, ModuleScript, Workspace, LocalPlayer, ReplicatedStorage }) do
	Button.BackgroundColor3 = Color3.fromRGB(99, 220, 139)
	Button.Font = Enum.Font.GothamBold
	Button.TextColor3 = Color3.fromRGB(14, 16, 21)
	Instance.new("UICorner", Button).CornerRadius = UDim.new(0, 5)
	Button.MouseButton1Click:Connect(function()
		if Stop.Visible then
			return
		end
		Button:SetAttribute("Off", not Button:GetAttribute("Off"))
		Button.BackgroundColor3 = Button:GetAttribute("Off") and Color3.fromRGB(38, 44, 60) or Color3.fromRGB(99, 220, 139)
		Button.TextColor3 = Button:GetAttribute("Off") and Color3.fromRGB(130, 145, 175) or Color3.fromRGB(14, 16, 21)
	end)
end

ScreenGui.Parent = gethui and gethui() or game:GetService("CoreGui")

Minimize.MouseButton1Click:Connect(function()
	Body.Visible = not Body.Visible
	Divider.Visible = Body.Visible
	Minimize.Text = Body.Visible and "-" or "+"
	game:GetService("TweenService"):Create(Main, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Size = UDim2.new(0, 340, 0, Body.Visible and 340 or 52) }):Play()
end)

Close.MouseButton1Click:Connect(function()
	Stop:SetAttribute("Stopped", true)
	ScreenGui:Destroy()
end)

Stop.MouseButton1Click:Connect(function()
	Stop:SetAttribute("Stopped", true)
	Status.Text = "Stopping..."
	Status.TextColor3 = Color3.fromRGB(255, 200, 80)
	StatusIcon.Text = "O"
	StatusIcon.TextColor3 = Color3.fromRGB(255, 200, 80)
end)

Download.MouseButton1Click:Connect(function()
	Stop:SetAttribute("Stopped", false)
	Download.Visible = false
	Stop.Visible = true
	Status.Text = "Scanning..."
	Status.TextColor3 = Color3.fromRGB(235, 240, 255)
	StatusIcon.Text = "O"
	StatusIcon.TextColor3 = Color3.fromRGB(255, 200, 80)
	Progress.Size = UDim2.new(0, 0, 1, 0)
	task.wait(0.05)
	local Scripts = {}
	local Chunks = {}
	for _, Entry in ipairs({ { Workspace, workspace }, { LocalPlayer, game:GetService("Players").LocalPlayer }, { ReplicatedStorage, game:GetService("ReplicatedStorage") } }) do
		if Entry[2] and not Entry[1]:GetAttribute("Off") then
			for _, Descendant in ipairs(Entry[2]:GetDescendants()) do
				if (Descendant:IsA("LocalScript") and not LocalScript:GetAttribute("Off")) or (Descendant:IsA("ModuleScript") and not ModuleScript:GetAttribute("Off")) then
					Scripts[#Scripts + 1] = Descendant
				end
			end
		end
	end
	for Index, Target in ipairs(Scripts) do
		if Stop:GetAttribute("Stopped") or not ScreenGui.Parent then
			break
		end
		Status.Text = ("[%d/%d] %s"):format(Index, #Scripts, Target.Name)
		local Source
		local Dumped, Bytecode = pcall(getscriptbytecode, Target)
		if Dumped and type(Bytecode) == "string" and Bytecode ~= "" and ((syn and syn.request) or (http and http.request) or http_request or request) then
			local Sent, Response = pcall(function()
				return ((syn and syn.request) or (http and http.request) or http_request or request)({
					Url = "https://decompiler.bytefall.dev/decompile",
					Method = "POST",
					Headers = { ["Content-Type"] = "application/json" },
					Body = game:GetService("HttpService"):JSONEncode({
						script = (base64_encode or (crypt and crypt.base64encode) or (crypt and crypt.base64 and crypt.base64.encode) or function(Data)
							local Output = {}
							for Start = 1, #Data, 3 do
								local First, Second, Third = string.byte(Data, Start, Start + 2)
								for Position = 1, 4 do
									local Digit = math.floor((First * 65536 + (Second or 0) * 256 + (Third or 0)) / 64 ^ (4 - Position)) % 64 + 1
									Output[#Output + 1] = ((Position == 3 and not Second) or (Position == 4 and not Third)) and "=" or string.sub("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/", Digit, Digit)
								end
							end
							return table.concat(Output)
						end)(Bytecode)
					})
				})
			end)
			if Sent and type(Response) == "table" and (Response.StatusCode or Response.Status) == 200 and type(Response.Body) == "string" and Response.Body ~= "" then
				Source = Response.Body
			else
				warn("ByteFall failed:", Target:GetFullName(), Sent and type(Response) == "table" and (Response.StatusCode or Response.Status) or Response)
			end
		end
		if not Source and not Stop:GetAttribute("Stopped") and ScreenGui.Parent then
			local Decompiled, Result = pcall(decompile, Target)
			if Decompiled and type(Result) == "string" and Result ~= "" and Result ~= "-- decompilation panicked" then
				Source = Result
			end
		end
		if not Source then
			local Read, Property = pcall(function()
				return Target.Source
			end)
			if Read and type(Property) == "string" and Property ~= "" then
				Source = Property
			end
		end
		if Source then
			Chunks[#Chunks + 1] = ("-- Path: %s\n-- Class: %s\n%s\n\n%s\n\n"):format((Target:GetFullName():gsub("[\r\n]", " ")), Target.ClassName, string.rep("-", 72), Source)
		end
		if Index % 100 == 0 and #Chunks > 0 then
			pcall(writefile, game.PlaceId .. "_partial.lua", table.concat(Chunks))
		end
		Progress.Size = UDim2.new(Index / #Scripts, 0, 1, 0)
		task.wait()
	end
	if Stop:GetAttribute("Stopped") or not ScreenGui.Parent then
		Status.Text = #Chunks > 0 and pcall(writefile, game.PlaceId .. "_partial.lua", table.concat(Chunks)) and ("Stopped (%d in partial file)"):format(#Chunks) or "Stopped"
		Progress.Size = UDim2.new(0, 0, 1, 0)
	elseif #Chunks == 0 or not pcall(writefile, game.PlaceId .. (ModuleScript:GetAttribute("Off") and "_LocalScripts" or LocalScript:GetAttribute("Off") and "_ModuleScripts" or "") .. ".lua", table.concat(Chunks)) then
		Status.Text = #Scripts == 0 and "No scripts found" or #Chunks == 0 and "Failed to extract scripts" or "Failed to write file"
		Status.TextColor3 = Color3.fromRGB(255, 90, 90)
		StatusIcon.Text = "X"
		StatusIcon.TextColor3 = Color3.fromRGB(255, 90, 90)
		Progress.Size = UDim2.new(0, 0, 1, 0)
	else
		Status.Text = ("%d script%s saved"):format(#Chunks, #Chunks == 1 and "" or "s") .. (#Scripts > #Chunks and (" (%d failed)"):format(#Scripts - #Chunks) or "")
		Status.TextColor3 = Color3.fromRGB(99, 220, 139)
		StatusIcon.Text = "Y"
		StatusIcon.TextColor3 = Color3.fromRGB(99, 220, 139)
	end
	Download.Visible = true
	Stop.Visible = false
end)
