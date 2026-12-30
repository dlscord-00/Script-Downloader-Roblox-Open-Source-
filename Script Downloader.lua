local Object = (gethui and gethui() or game:GetService("CoreGui")):FindFirstChild("ScriptDownloader")
if Object then
	Object:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ScriptDownloader"
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local Main = Instance.new("Frame", ScreenGui)
Main.Size = UDim2.new(0, 340, 0, 430)
Main.BackgroundColor3 = Color3.fromRGB(22, 26, 35)
Main.ClipsDescendants = true
Main.Active = true
Main.Draggable = true
Object = Instance.new("UIScale", Main)
Object.Scale = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize.Y > 1 and math.min(1, (workspace.CurrentCamera.ViewportSize.Y - 60) / 430) or 1
Main.Position = UDim2.new(0.5, -170 * Object.Scale, 0.5, -215 * Object.Scale)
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
DirectoryCard.Size = UDim2.new(1, -28, 0, 134)
DirectoryCard.Position = UDim2.new(0, 14, 0, 104)

local StatusBackground = Instance.new("Frame", Body)
StatusBackground.Size = UDim2.new(1, -28, 0, 36)
StatusBackground.Position = UDim2.new(0, 14, 0, 263)

for _, Card in ipairs({ TypeCard, DirectoryCard, StatusBackground }) do
	Card.BackgroundColor3 = Color3.fromRGB(30, 35, 48)
	Instance.new("UICorner", Card).CornerRadius = UDim.new(0, 8)
	Object = Instance.new("UIStroke", Card)
	Object.Color = Color3.fromRGB(45, 55, 78)
end

Object = Instance.new("Frame", Body)
Object.Size = UDim2.new(1, -28, 0, 5)
Object.Position = UDim2.new(0, 14, 0, 250)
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
	Button.Position = UDim2.new(0, 14, 0, 311)
	Button.Font = Enum.Font.GothamBold
	Button.TextSize = 14
	Button.TextColor3 = Color3.fromRGB(14, 16, 21)
	Instance.new("UICorner", Button).CornerRadius = UDim.new(0, 8)
end

for _, Group in ipairs({
	{ TypeCard, UDim2.new(0, 146, 0, 32), 12, { "LocalScript", "ModuleScript" } },
	{ DirectoryCard, UDim2.new(0, 95, 0, 26), 9, { "Workspace", "LocalPlayer", "ReplicatedStorage", "ReplicatedFirst", "StarterGui", "StarterPack", "StarterPlayer", "Lighting", "Nil", "Others" } }
}) do
	Object = Instance.new("UIGridLayout", Group[1])
	Object.CellSize = Group[2]
	Object.CellPadding = UDim2.new(0, 6, 0, 6)
	Object.SortOrder = Enum.SortOrder.LayoutOrder
	Object = Instance.new("UIPadding", Group[1])
	Object.PaddingTop = UDim.new(0, 6)
	Object.PaddingLeft = UDim.new(0, 6)
	Object.PaddingRight = UDim.new(0, 6)
	for Order, Name in ipairs(Group[4]) do
		local Button = Instance.new("TextButton", Group[1])
		Button.Name = Name
		Button.LayoutOrder = Order
		Button.BackgroundColor3 = Color3.fromRGB(99, 220, 139)
		Button.Text = Name
		Button.Font = Enum.Font.GothamBold
		Button.TextSize = Group[3]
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
end

ScreenGui.Parent = gethui and gethui() or game:GetService("CoreGui")

Minimize.MouseButton1Click:Connect(function()
	Body.Visible = not Body.Visible
	Divider.Visible = Body.Visible
	Minimize.Text = Body.Visible and "-" or "+"
	game:GetService("TweenService"):Create(Main, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Size = UDim2.new(0, 340, 0, Body.Visible and 430 or 52) }):Play()
end)

Close.MouseButton1Click:Connect(function()
	ScreenGui:Destroy()
end)

Stop.MouseButton1Click:Connect(function()
	Stop:SetAttribute("Stopped", true)
	Status.Text = "Stopping..."
	Status.TextColor3 = Color3.fromRGB(255, 200, 80)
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
	if not ScreenGui.Parent then
		return
	end
	local Scripts = {}
	local Chunks = {}
	local Paths = {}
	local Groups = {}
	local LastYield = os.clock()
	if game:GetService("Players").LocalPlayer then
		Groups[1] = { DirectoryCard.LocalPlayer, game:GetService("Players").LocalPlayer:GetDescendants() }
	end
	for _, Service in ipairs(game:GetChildren()) do
		pcall(function()
			if Service.ClassName ~= "CoreGui" and Service.ClassName ~= "CorePackages" then
				Groups[#Groups + 1] = { DirectoryCard:FindFirstChild(Service.ClassName) or DirectoryCard.Others, Service:GetDescendants() }
			end
		end)
	end
	local Listed, Orphans = pcall(getnilinstances)
	if Listed and type(Orphans) == "table" then
		Groups[#Groups + 1] = { DirectoryCard.Nil, Orphans }
		for _, Orphan in ipairs(Orphans) do
			if os.clock() - LastYield > 1 / 30 then
				task.wait()
				LastYield = os.clock()
			end
			if Stop:GetAttribute("Stopped") or not ScreenGui.Parent then
				break
			end
			pcall(function()
				Groups[#Groups + 1] = { DirectoryCard.Nil, Orphan:GetDescendants() }
			end)
		end
	end
	for _, Group in ipairs(Groups) do
		for _, Descendant in ipairs(Group[2]) do
			if os.clock() - LastYield > 1 / 30 then
				task.wait()
				LastYield = os.clock()
			end
			if Stop:GetAttribute("Stopped") or not ScreenGui.Parent then
				break
			end
			pcall(function()
				if not Paths[Descendant] and (Descendant:IsA("ModuleScript") or Descendant:IsA("LocalScript") or (Descendant:IsA("Script") and Descendant.RunContext == Enum.RunContext.Client)) then
					Paths[Descendant] = Descendant:GetFullName()
					if not Group[1]:GetAttribute("Off") and not (Descendant:IsA("ModuleScript") and TypeCard.ModuleScript or TypeCard.LocalScript):GetAttribute("Off") then
						Scripts[#Scripts + 1] = Descendant
					end
				end
			end)
		end
	end
	for Index, Target in ipairs(Scripts) do
		if Stop:GetAttribute("Stopped") or not ScreenGui.Parent then
			break
		end
		Status.Text = ("[%d/%d] %s"):format(Index, #Scripts, Target.Name)
		local Source
		local Decompiled, Result = pcall(decompile, Target)
		if Decompiled and type(Result) == "string" and Result ~= "" and Result ~= "-- decompilation panicked" then
			Source = Result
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
			Chunks[#Chunks + 1] = ("-- Path: %s\n-- Class: %s\n%s\n\n%s\n\n"):format((Paths[Target]:gsub("[\r\n]", " ")), Target.ClassName, string.rep("-", 72), Source)
		end
		Progress.Size = UDim2.new(Index / #Scripts, 0, 1, 0)
		if os.clock() - LastYield > 1 / 30 then
			task.wait()
			LastYield = os.clock()
		end
	end
	if not ScreenGui.Parent then
		return
	end
	local FileName = game.PlaceId .. (TypeCard.ModuleScript:GetAttribute("Off") and "_LocalScripts" or TypeCard.LocalScript:GetAttribute("Off") and "_ModuleScripts" or "")
	for _, Button in ipairs(DirectoryCard:GetChildren()) do
		if Button:GetAttribute("Off") then
			FileName = FileName .. "_No" .. Button.Name
		end
	end
	if Stop:GetAttribute("Stopped") then
		Status.Text = "Stopped"
	elseif #Chunks == 0 or not pcall(writefile, FileName .. ".lua", table.concat(Chunks)) then
		Status.Text = #Scripts == 0 and "No scripts found" or #Chunks == 0 and (decompile and "Failed to extract scripts" or "Executor has no decompile") or "Failed to write file"
		Status.TextColor3 = Color3.fromRGB(255, 90, 90)
		StatusIcon.Text = "X"
		StatusIcon.TextColor3 = Color3.fromRGB(255, 90, 90)
	else
		Status.Text = ("%d script%s saved"):format(#Chunks, #Chunks == 1 and "" or "s") .. (#Scripts > #Chunks and (" (%d failed)"):format(#Scripts - #Chunks) or "")
		Status.TextColor3 = Color3.fromRGB(99, 220, 139)
		StatusIcon.Text = "Y"
		StatusIcon.TextColor3 = Color3.fromRGB(99, 220, 139)
	end
	Progress.Size = UDim2.new(0, 0, 1, 0)
	Download.Visible = true
	Stop.Visible = false
end)
