--⚡ PALDO Junkie Loader (Lite 1-Hour Key)
local scriptURL="https://pastebin.com/raw/MQyMuYZ7"
local cg=game:GetService("CoreGui")
local g=Instance.new("ScreenGui",cg)
g.Name="PALDO_KEY"
local f=Instance.new("Frame",g)
f.Size=UDim2.new(0,360,0,180)
f.Position=UDim2.new(0.5,-180,0.5,-90)
f.BackgroundColor3=Color3.fromRGB(20,20,20)
f.Active=true
f.Draggable=true
Instance.new("UICorner",f).CornerRadius=UDim.new(0,10)

local l=Instance.new("TextLabel",f)
l.Size=UDim2.new(1,0,0,30)
l.BackgroundTransparency=1
l.Text="🔑 PALDO Loader (1-Hour Key)"
l.TextColor3=Color3.fromRGB(0,255,120)
l.Font=Enum.Font.GothamBold
l.TextSize=16

local box=Instance.new("TextBox",f)
box.Size=UDim2.new(1,-30,0,35)
box.Position=UDim2.new(0,15,0,45)
box.BackgroundColor3=Color3.fromRGB(30,30,30)
box.TextColor3=Color3.fromRGB(255,255,255)
box.Font=Enum.Font.Code
box.TextSize=14
box.PlaceholderText="Your key will appear here"
Instance.new("UICorner",box).CornerRadius=UDim.new(0,6)

local gbtn=Instance.new("TextButton",f)
gbtn.Size=UDim2.new(0.45,-10,0,30)
gbtn.Position=UDim2.new(0,15,0,95)
gbtn.BackgroundColor3=Color3.fromRGB(0,140,255)
gbtn.Text="🌐 Get Key"
gbtn.TextColor3=Color3.fromRGB(255,255,255)
gbtn.Font=Enum.Font.GothamBold
gbtn.TextSize=13
Instance.new("UICorner",gbtn).CornerRadius=UDim.new(0,6)

local sbtn=Instance.new("TextButton",f)
sbtn.Size=UDim2.new(0.45,-10,0,30)
sbtn.Position=UDim2.new(0.55,0,0,95)
sbtn.BackgroundColor3=Color3.fromRGB(0,200,100)
sbtn.Text="✔ Submit"
sbtn.TextColor3=Color3.fromRGB(255,255,255)
sbtn.Font=Enum.Font.GothamBold
sbtn.TextSize=13
Instance.new("UICorner",sbtn).CornerRadius=UDim.new(0,6)

local msg=Instance.new("TextLabel",f)
msg.Size=UDim2.new(1,-30,0,24)
msg.Position=UDim2.new(0,15,0,140)
msg.BackgroundTransparency=1
msg.Text="Awaiting key..."
msg.TextColor3=Color3.fromRGB(200,200,200)
msg.Font=Enum.Font.Gotham
msg.TextSize=13
msg.TextXAlignment=Enum.TextXAlignment.Left

local function randKey(l)
	local c="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789"
	local t={}
	for i=1,l do
		local r=math.random(1,#c)
		t[i]=c:sub(r,r)
	end
	return table.concat(t)
end

local key,expire=nil,0
local function genKey()
	key="PALDO-"..randKey(6).."-"..math.random(1000,9999)
	expire=tick()+3600
	box.Text=key
	if setclipboard then pcall(setclipboard,key) end
	msg.Text="✅ Key valid for 1 hour (copied!)"
end

gbtn.MouseButton1Click:Connect(function()
	msg.Text="⏳ Generating..."
	task.wait(0.3)
	genKey()
end)

sbtn.MouseButton1Click:Connect(function()
	if box.Text==key and tick()<expire then
		msg.Text="✅ Correct! Loading..."
		task.wait(1)
		g:Destroy()
		loadstring(game:HttpGet(scriptURL))()
	else
		msg.Text="❌ Invalid or expired key."
	end
end)

genKey()
