-- NexusHub X | Fruit Phantom
-- Local visual demo only. No original game abilities or assets.
local P=game:GetService('Players').LocalPlayer
local UIS=game:GetService('UserInputService')
local Tween=game:GetService('TweenService')
local guiParent=P:WaitForChild('PlayerGui')
if _G.NexusFruitPhantomStop then pcall(_G.NexusFruitPhantomStop) end
local gui=Instance.new('ScreenGui');gui.Name='NexusFruitPhantom';gui.ResetOnSpawn=false;gui.Parent=guiParent
local live=true;local connections={};local objects={};local powers={};local held=nil;local equipped=nil;local unlocked=false
local entries={{'Ember Dragon','Dragon',Color3.fromRGB(255,80,20)},{'Eclipse Dragon','Dragon',Color3.fromRGB(100,30,170)},{'Frostbite Dragon','Dragon',Color3.fromRGB(90,210,255)},{'Galaxy Empyrean Kitsune','Kitsune',Color3.fromRGB(130,60,255)},{'Divine Portal','Portal',Color3.fromRGB(255,210,80)},{'Requiem Eagle','Eagle',Color3.fromRGB(140,55,180)},{'Dragon','Dragon',Color3.fromRGB(60,200,90)},{'Kitsune','Kitsune',Color3.fromRGB(60,150,255)},{'Dough','Dough',Color3.fromRGB(255,190,215)},{'Buddha','Buddha',Color3.fromRGB(255,220,40)},{'Venom','Venom',Color3.fromRGB(150,45,190)}}
local function connect(c) table.insert(connections,c) end
local function clear(t) for _,v in ipairs(t) do if v and v.Parent then v:Destroy() end end;table.clear(t) end
local function reset() clear(objects);clear(powers);held=nil;equipped=nil end
local function stop() if not live then return end;live=false;reset();for _,c in ipairs(connections) do c:Disconnect() end;gui:Destroy() end
_G.NexusFruitPhantomStop=stop
local function make(class,parent,props) local o=Instance.new(class);for k,v in pairs(props) do o[k]=v end;o.Parent=parent;return o end
local frame=make('Frame',gui,{Size=UDim2.fromOffset(310,455),Position=UDim2.new(.5,-155,.5,-227),BackgroundColor3=Color3.fromRGB(25,24,42),Active=true})
make('UICorner',frame,{CornerRadius=UDim.new(0,12)})
local function text(class,caption,y,height) local o=make(class,frame,{Size=UDim2.new(1,-24,0,height or 39),Position=UDim2.fromOffset(12,y),Text=caption,TextColor3=Color3.new(1,1,1),TextScaled=true,BackgroundColor3=Color3.fromRGB(85,58,175),Font=Enum.Font.GothamBold});make('UICorner',o,{CornerRadius=UDim.new(0,8)});return o end
local title=text('TextLabel','NEXUSHUB X | FRUIT PHANTOM',8)
local close=make('TextButton',frame,{Size=UDim2.fromOffset(28,28),Position=UDim2.new(1,-32,0,12),Text='X',TextColor3=Color3.new(1,1,1),BackgroundColor3=Color3.fromRGB(200,55,70)});connect(close.MouseButton1Click:Connect(stop))
local input=text('TextBox','',80,44);input.PlaceholderText='Enter key';input.ClearTextOnFocus=false
local get=text('TextButton','GET KEY',142);local verify=text('TextButton','VERIFY KEY',196)
local selected=1
local choice=text('TextLabel','',61);local prev=text('TextButton','< PREVIOUS',110);local nextB=text('TextButton','NEXT >',155);local spawn=text('TextButton','SPAWN VISUAL FRUIT',205);local eat=text('TextButton','EAT HELD FRUIT',255)
local moves={};for i,k in ipairs({'Z','X','C','V'}) do local b=make('TextButton',frame,{Size=UDim2.fromOffset(62,39),Position=UDim2.fromOffset(13+(i-1)*71,311),Text=k,TextColor3=Color3.new(1,1,1),BackgroundColor3=Color3.fromRGB(50,120,195)});moves[k]=b end
local status=text('TextLabel','Enter NexusHub key',394)
local controls={choice,prev,nextB,spawn,eat};for _,b in pairs(moves) do table.insert(controls,b) end
local function show(ok) input.Visible=not ok;get.Visible=not ok;verify.Visible=not ok;for _,o in ipairs(controls) do o.Visible=ok end end
show(false)
local function update() choice.Text=entries[selected][1] end;update()
connect(get.MouseButton1Click:Connect(function() local link='https://www.roblox.com/communities/495569042700/SheSaidBF';if type(setclipboard)=='function' then local ok=pcall(setclipboard,link);status.Text=ok and 'Link copied' or 'Copy failed' else status.Text='Clipboard unavailable' end end))
connect(verify.MouseButton1Click:Connect(function() if input.Text=='NexusHub' then unlocked=true;show(true);status.Text='Unlocked (visual demo)' else status.Text='Invalid key' end end))
connect(prev.MouseButton1Click:Connect(function() selected=(selected-2)%#entries+1;update() end))
connect(nextB.MouseButton1Click:Connect(function() selected=selected%#entries+1;update() end))
local function root() local c=P.Character;return c and c:FindFirstChild('HumanoidRootPart') end
connect(spawn.MouseButton1Click:Connect(function()
 if not unlocked then return end;local r=root();if not r then status.Text='Character not ready';return end
 local data=entries[selected];local f=make('Part',workspace,{Name=data[1]..' Visual Fruit',Shape=Enum.PartType.Ball,Size=Vector3.new(2,2,2),Color=data[3],Material=Enum.Material.Neon,Anchored=true,CanCollide=false,CanTouch=false,CFrame=r.CFrame*CFrame.new(0,0,-6)})
 table.insert(objects,f);make('PointLight',f,{Color=data[3],Brightness=2,Range=12})
 local prompt=make('ProximityPrompt',f,{ActionText='Pick Up',ObjectText=data[1]..' (Visual)',MaxActivationDistance=12,RequiresLineOfSight=false})
 connect(prompt.Triggered:Connect(function() if not live then return end;if held and held.part and held.part.Parent then held.part:Destroy() end;held={part=f,data=data};f.Transparency=1;prompt.Enabled=false;for _,v in ipairs(f:GetChildren()) do if v:IsA('PointLight') then v.Enabled=false end end;status.Text=data[1]..' picked up' end))
 status.Text=data[1]..' spawned locally'
end))
connect(eat.MouseButton1Click:Connect(function()
 if not held then status.Text='Pick up a fruit first';return end
 local r=root();if not r then return end
 clear(powers);equipped=held.data;if held.part.Parent then held.part:Destroy() end;held=nil
 local a=make('Attachment',r,{});table.insert(powers,a)
 make('ParticleEmitter',a,{Color=ColorSequence.new(equipped[3]),Rate=30,Lifetime=NumberRange.new(.4,1),Speed=NumberRange.new(2,5),LightEmission=1})
 status.Text=equipped[1]..' visual powers active'
end))
local cooldown={}
local function move(key)
 if not equipped then status.Text='Eat a visual fruit first';return end
 local r=root();if not r then return end
 if cooldown[key] and os.clock()-cooldown[key]<1.5 then return end;cooldown[key]=os.clock()
 local size=({Z=2,X=4,C=6,V=8})[key];local b=make('Part',workspace,{Name='Visual '..key,Shape=Enum.PartType.Ball,Size=Vector3.new(size,size,size),Material=Enum.Material.Neon,Color=equipped[3],Anchored=true,CanCollide=false,CanTouch=false,CFrame=r.CFrame*CFrame.new(0,0,-5)})
 table.insert(powers,b);local target=b.Position+r.CFrame.LookVector*(20+size*5)
 Tween:Create(b,TweenInfo.new(.7),{Position=target,Transparency=1}):Play();task.delay(.8,function() if b.Parent then b:Destroy() end end)
 status.Text=equipped[1]..' visual '..key
end
for k,b in pairs(moves) do connect(b.MouseButton1Click:Connect(function() move(k) end)) end
connect(UIS.InputBegan:Connect(function(i,processed) if not processed and moves[i.KeyCode.Name] then move(i.KeyCode.Name) end end))
local function onCharacter(c) reset();if status.Parent then status.Text='Powers cleared on reset' end;local h=c:WaitForChild('Humanoid',10);if h then connect(h.Died:Connect(reset)) end end
connect(P.CharacterAdded:Connect(onCharacter));if P.Character then task.spawn(onCharacter,P.Character) end
-- Drag via title
local dragging=false;local start,origin
connect(title.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dragging=true;start=i.Position;origin=frame.Position;connect(i.Changed:Connect(function() if i.UserInputState==Enum.UserInputState.End then dragging=false end end)) end end))
connect(UIS.InputChanged:Connect(function(i) if dragging and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then local d=i.Position-start;frame.Position=UDim2.new(origin.X.Scale,origin.X.Offset+d.X,origin.Y.Scale,origin.Y.Offset+d.Y) end end))
print('NexusHub X | Fruit Phantom loaded')
