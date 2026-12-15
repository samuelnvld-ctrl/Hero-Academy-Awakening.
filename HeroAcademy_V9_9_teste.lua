-- Cole na Command Bar do Roblox Studio em modo Edit, em um projeto vazio.
local W=game:GetService('Workspace'); local R=game:GetService('ReplicatedStorage'); local S=game:GetService('ServerScriptService'); local G=game:GetService('StarterGui')
assert(not game:GetService('RunService'):IsRunning(),'Execute em modo Edit, nao durante Play')
for _,pair in ipairs({{W,'HeroAcademy'},{R,'HeroAcademyAction'},{R,'HeroAcademyState'},{S,'HeroAcademyServer'},{G,'HeroAcademyUI'},{R,'AcademySwordModels'},{R,'AcademyHeroModels'},{game:GetService('ReplicatedFirst'),'AcademyLoading'}}) do assert(not pair[1]:FindFirstChild(pair[2]),'Remova a instalacao anterior ou use um projeto vazio: '..pair[2]) end
local baseplate=W:FindFirstChild('Baseplate');if baseplate and baseplate:IsA('BasePart') then baseplate:Destroy() end;local map=Instance.new('Folder',W); map.Name='HeroAcademy'
local function part(n,p,s,c,parent) local a=Instance.new('Part'); a.Name=n;a.Anchored=true;a.Position=p;a.Size=s;a.Color=Color3.fromRGB(table.unpack(c));a.Parent=parent or map;return a end
part('Ground',Vector3.new(0,-1,0),Vector3.new(160,2,120),{65,105,80})
local path={Vector3.new(-70,1,-35),Vector3.new(-25,1,-35),Vector3.new(-25,1,20),Vector3.new(30,1,20),Vector3.new(30,1,-20),Vector3.new(70,1,-20)}
local nodes=Instance.new('Folder',map);nodes.Name='Nodes'
for i,p in ipairs(path) do local a=part(tostring(i),p,Vector3.new(1,1,1),{255,255,255},nodes);a.Transparency=1;a.CanCollide=false;a.CanTouch=false;a.CanQuery=false;if i>1 then local q=path[i-1];local road=part('Road',(p+q)/2-Vector3.new(0,.9,0),Vector3.new(10,.2,(p-q).Magnitude+10),{75,80,90});road.CFrame=CFrame.lookAt(road.Position,road.Position+(p-q)) end end
for i=1,10 do local x=-65+i*12;local h=12+(i%4)*6;part('AcademyBuilding',Vector3.new(x,h/2,48),Vector3.new(9,h,12),{170,185,205});for j=1,math.floor(h/4) do part('Window',Vector3.new(x,j*4,41.9),Vector3.new(6,2,.2),{75,180,240}) end end
local pads=Instance.new('Folder',map);pads.Name='Pads'
for i,p in ipairs({{-55,-23},{-40,-23},{-13,-15},{-37,5},{-10,32},{10,8},{20,32},{42,0},{48,-32},{62,-8}}) do part(tostring(i),Vector3.new(p[1],.4,p[2]),Vector3.new(8,.8,8),{70,170,230},pads) end
local spawn=Instance.new('SpawnLocation',map);spawn.Position=Vector3.new(0,1,-48);spawn.Size=Vector3.new(12,1,12);spawn.Anchored=true;spawn.Neutral=true
part('Gate',Vector3.new(70,4,-20),Vector3.new(3,8,12),{245,190,60})
-- Expanded campus scenery
local L=game:GetService('Lighting'); L.ClockTime=17; L.Brightness=2.5; L.Ambient=Color3.fromRGB(95,105,130)
local bloom=Instance.new('BloomEffect',L); bloom.Intensity=.35; bloom.Size=24
local function neon(n,pos,size,c) local a=part(n,pos,size,c);a.Material=Enum.Material.Neon;return a end
for _,x in ipairs({-72,-48,-24,0,24,48,72}) do
 for _,z in ipairs({-55,38}) do
  part('LampPost',Vector3.new(x,4,z),Vector3.new(.5,8,.5),{35,42,58});local a=neon('Lamp',Vector3.new(x,8,z),Vector3.new(2,.5,2),{180,225,255});local light=Instance.new('PointLight',a);light.Range=18;light.Brightness=1.2
 end
end
for _,x in ipairs({-60,-36,-12,12,36,60}) do
 local trunk=part('TreeTrunk',Vector3.new(x,2,-57),Vector3.new(1,4,1),{100,72,48});local crown=part('TreeCrown',Vector3.new(x,5,-57),Vector3.new(5,5,5),{45,145,85});crown.Shape=Enum.PartType.Ball
end
part('AcademyEntrance',Vector3.new(0,5,40),Vector3.new(18,10,3),{45,65,100})
local sign=neon('AcademySign',Vector3.new(0,11,38),Vector3.new(18,3,.5),{35,120,220});local sg=Instance.new('SurfaceGui',sign);sg.Face=Enum.NormalId.Front;local sl=Instance.new('TextLabel',sg);sl.Size=UDim2.fromScale(1,1);sl.BackgroundTransparency=1;sl.Text='HERO ACADEMY';sl.TextScaled=true;sl.TextColor3=Color3.new(1,1,1)
for _,pad in ipairs(pads:GetChildren()) do local ring=part('PadTrim',pad.Position-Vector3.new(0,.35,0),Vector3.new(9,.2,9),{25,50,80});pad.Material=Enum.Material.SmoothPlastic end
-- Lobby separado da arena
part('LobbyFloor',Vector3.new(0,-1,-105),Vector3.new(80,2,80),{32,42,65})
part('LobbyBridge',Vector3.new(0,-.5,-65),Vector3.new(14,1,20),{90,105,135})
spawn.Position=Vector3.new(0,1,-105)
local function station(name,x,z,color,action)
 local base=part(name,Vector3.new(x,.5,z),Vector3.new(16,1,16),{40,50,75})
 neon(name..'Trim',Vector3.new(x,1.1,z),Vector3.new(14,.2,14),color)
 local pillar=part(name..'Console',Vector3.new(x,3,z-5),Vector3.new(5,4,2),color)
 local prompt=Instance.new('ProximityPrompt',pillar);prompt.ActionText=action;prompt.ObjectText=name;prompt.HoldDuration=0;prompt.MaxActivationDistance=12
 local bb=Instance.new('BillboardGui',pillar);bb.Size=UDim2.fromOffset(220,50);bb.StudsOffset=Vector3.new(0,4,0);bb.AlwaysOnTop=true
 local t=Instance.new('TextLabel',bb);t.Size=UDim2.fromScale(1,1);t.BackgroundTransparency=1;t.Text=name;t.TextScaled=true;t.TextColor3=Color3.new(1,1,1)
end
station('INVOCACAO',-24,-115,{155,75,255},'Girar herois')
station('INVENTARIO',24,-115,{60,190,255},'Equipar herois')
station('BATALHA',0,-78,{255,145,45},'Entrar na arena')
-- Architectural pass: layered plaza, glass pavilion, luminous trim
local function deco(n,x,y,z,sx,sy,sz,c,mat)
 local a=part(n,Vector3.new(x,y,z),Vector3.new(sx,sy,sz),c);a.Material=mat or Enum.Material.SmoothPlastic;return a
end
for x=-35,35,10 do for z=-140,-80,10 do
 deco('PlazaTile',x,.05,z,9.8,.12,9.8,{43,51,70},Enum.Material.Slate)
end end
for _,x in ipairs({-39,39}) do
 deco('PavilionWall',x,6,-105,1,12,76,{24,30,48})
 for z=-135,-85,10 do
  deco('Column',x,7,z,2,14,2,{70,81,108})
  deco('LightStrip',x- math.sign(x)*1.1,7,z,.15,12,.35,{100,140,255},Enum.Material.Neon)
 end
end
for _,x in ipairs({-24,24}) do
 deco('StationCanopy',x,9,-115,20,1,20,{24,29,46})
 deco('CanopyLight',x,8.4,-115,18,.15,18,{100,85,220},Enum.Material.Neon)
 for _,dx in ipairs({-9,9}) do for _,dz in ipairs({-9,9}) do deco('Support',x+dx,4.5,-115+dz,1,9,1,{65,75,100}) end end
end
for _,x in ipairs({-9,9}) do deco('BattleArch',x,7,-78,2,14,3,{30,38,58});deco('ArchLight',x,7,-79.6,.6,12,.15,{255,175,70},Enum.Material.Neon) end
deco('ArchTop',0,14,-78,20,2,3,{30,38,58})
for _,x in ipairs({-32,32}) do for _,z in ipairs({-92,-133}) do
 deco('Planter',x,.7,z,7,1.4,7,{80,90,110});local a=deco('Foliage',x,3,z,5,5,5,{38,125,105});a.Shape=Enum.PartType.Ball
end end
for _,pad in ipairs(pads:GetChildren()) do pad.Color=Color3.fromRGB(37,53,75);local a=deco('PadMarker',pad.Position.X,.83,pad.Position.Z,7,.08,7,{65,140,230},Enum.Material.Neon);a.CanCollide=false;a.CanQuery=false end
local cc=Instance.new('ColorCorrectionEffect',L);cc.Name='AcademyGrade';cc.Contrast=.12;cc.Saturation=-.08;cc.TintColor=Color3.fromRGB(220,230,255)
-- Campus expansion: original architecture, no external asset dependencies.
local campus=Instance.new('Folder',map);campus.Name='CampusArchitecture'
local function arch(n,x,y,z,sx,sy,sz,c,mat)
 local a=part(n,Vector3.new(x,y,z),Vector3.new(sx,sy,sz),c,campus);a.Material=mat or Enum.Material.SmoothPlastic;return a
end
local ivory={218,226,229};local navy={30,47,65};local teal={34,139,125};local gold={255,204,75}
arch('CampusFoundation',0,-1,-105,100,2,92,navy,Enum.Material.Concrete)
arch('AcademyMainHall',0,12,-154,54,24,12,ivory)
arch('HallRoof',0,24.5,-154,58,1,15,navy)
for _,x in ipairs({-32,32}) do
 arch('AcademyWing',x,9,-154,15,18,14,ivory)
 arch('WingRoof',x,18.5,-154,17,1,16,teal)
end
for x=-24,24,8 do
 arch('FacadeColumn',x,12,-147.5,1.4,24,1.4,navy)
 for y=5,20,5 do local a=arch('FacadeGlass',x+3.5,y,-147.85,5,3.5,.3,{78,154,180},Enum.Material.Glass);a.Reflectance=.12 end
end
arch('EntranceFrame',0,5,-147,13,10,2,navy)
arch('EntranceGlass',0,4.5,-145.9,10,9,.25,{67,157,174},Enum.Material.Glass)
local plaque=arch('AcademyCrest',0,19,-146.8,24,4,.5,teal)
local sg2=Instance.new('SurfaceGui',plaque);sg2.Face=Enum.NormalId.Back
local tx=Instance.new('TextLabel',sg2);tx.Size=UDim2.fromScale(1,1);tx.BackgroundTransparency=1;tx.Text='HERO ACADEMY';tx.Font=Enum.Font.GothamBlack;tx.TextScaled=true;tx.TextColor3=Color3.fromRGB(255,230,150)
for _,x in ipairs({-15,15}) do
 for _,z in ipairs({-95,-125}) do
  arch('GardenBed',x,.35,z,7,.7,8,ivory,Enum.Material.Concrete)
  arch('GardenGrass',x,.75,z,6,.15,7,{49,113,77},Enum.Material.Grass)
  arch('TreeStem',x,2.6,z,.6,4,.6,{98,72,49},Enum.Material.Wood)
  for j=1,3 do local a=arch('TreeLeaves',x+(j-2)*1.1,4.8+j*.45,z,3.5,3.5,3.5,{42,112+j*12,83});a.Shape=Enum.PartType.Ball;a.CanCollide=false end
 end
end
for _,x in ipairs({-7,7}) do
 for z=-140,-85,5 do local a=arch('WalkwayAccent',x,.14,z,.22,.05,4.5,gold,Enum.Material.Neon);a.CanCollide=false end
end
for _,x in ipairs({-44,44}) do
 for z=-140,-80,15 do
  arch('CampusPillar',x,3,z,.8,6,.8,navy)
  local a=arch('CampusLantern',x,6.2,z,1.5,.5,1.5,gold,Enum.Material.Neon);local l=Instance.new('PointLight',a);l.Range=15;l.Brightness=.7
 end
end
L.ClockTime=16.2
local atmosphere=Instance.new('Atmosphere',L);atmosphere.Density=.23;atmosphere.Haze=.8;atmosphere.Color=Color3.fromRGB(220,235,255)

-- V9.6: quarantine district. Decorative geometry never intercepts combat raycasts.
do
 local district=Instance.new('Folder',map);district.Name='QuarantineDistrict'
 local rng=Random.new(906)
 local function detail(n,pos,size,color,material,rotation)
  local a=part(n,pos,size,color,district);a.Material=material;a.CanCollide=false;a.CanTouch=false;a.CanQuery=false;a.CastShadow=false
  if rotation then a.CFrame=CFrame.new(pos)*CFrame.Angles(0,rotation,0) end
  return a
 end
 local concrete=Enum.Material.Concrete;local metal=Enum.Material.Metal;local glow=Enum.Material.Neon
 map.Ground.Color=Color3.fromRGB(49,57,61);map.Ground.Material=Enum.Material.Concrete
 for _,a in ipairs(map:GetChildren()) do
  if a.Name=='AcademyBuilding' then a.Color=Color3.fromRGB(83,91,105);a.Material=concrete
  elseif a.Name=='Window' then a.Color=Color3.fromRGB(55,85,96) end
 end
 -- Northern skyline, outside the enemy path and placement pads.
 for i=1,8 do
  local x=-70+(i-1)*20;local h=rng:NextInteger(13,30)
  detail('RuinedTower',Vector3.new(x,h/2,65),Vector3.new(13,h,9),{48,53,66},concrete)
  for j=1,3 do
   detail('BrokenRoof',Vector3.new(x+(j-2)*4,h+rng:NextNumber(.5,2),65),Vector3.new(3,3,7),{68,72,82},concrete,rng:NextNumber(-.3,.3))
  end
  for y=4,h-2,5 do
   detail('DarkWindow',Vector3.new(x,y,60.4),Vector3.new(8,2,.15),{21,28,37},metal)
  end
 end
 -- Road markings follow existing nodes; no changes to the route.
 for i=2,#path do
  local p,q=path[i-1],path[i];local delta=q-p;local dir=delta.Unit
  for d=8,delta.Magnitude-8,8 do
   local pos=p+dir*d;local a=detail('EvacuationMark',Vector3.new(pos.X,.23,pos.Z),Vector3.new(.25,.035,3),{190,151,69},metal)
   a.CFrame=CFrame.lookAt(a.Position,a.Position+dir)
  end
 end
 for _,x in ipairs({-72,72}) do
  for _,z in ipairs({-48,8,38}) do
   detail('QuarantineBarrier',Vector3.new(x,1,z),Vector3.new(2,2,8),{78,82,89},concrete)
   detail('WarningStripe',Vector3.new(x,2.05,z),Vector3.new(1.8,.1,7),{255,155,45},glow)
  end
 end
 local board=detail('SectorSign',Vector3.new(-70,7,-43),Vector3.new(12,3,.4),{29,34,46},metal)
 local surface=Instance.new('SurfaceGui',board);surface.Face=Enum.NormalId.Back
 local label=Instance.new('TextLabel',surface);label.Size=UDim2.fromScale(1,1);label.BackgroundTransparency=1;label.Text='SETOR 01 / QUARENTENA';label.TextScaled=true;label.Font=Enum.Font.GothamBlack;label.TextColor3=Color3.fromRGB(255,184,75)
end

local remote=Instance.new('RemoteEvent',R);remote.Name='HeroAcademyAction'
local state=Instance.new('Folder',R);state.Name='HeroAcademyState';for _,n in ipairs({'Wave','Base','Status'}) do local v=Instance.new(n=='Status' and 'StringValue' or 'IntValue',state);v.Name=n end
local function swordModel(name,color,parent)
 local m=Instance.new('Model');m.Name=name
 local function piece(n,size,pos,mat,c,angle)
  local a=Instance.new('Part');a.Name=n;a.Size=size;a.CFrame=CFrame.new(pos)*CFrame.Angles(0,0,angle or 0);a.Material=mat;a.Color=c;a.Anchored=true;a.CanCollide=false;a.CanTouch=false;a.CanQuery=false;a.Massless=true;a.Parent=m;return a
 end
 local dark=Color3.fromRGB(25,29,42);local metal=Color3.fromRGB(170,185,205)
 local h=piece('Handle',Vector3.new(.3,1.15,.3),Vector3.zero,Enum.Material.Metal,dark)
 local function blade(x,y,length,width,angle,tint)
  piece('Blade',Vector3.new(width,length,.22),Vector3.new(x,y,0),Enum.Material.Metal,tint or metal,angle)
  piece('Core',Vector3.new(width*.25,length*.95,.25),Vector3.new(x,y,0),Enum.Material.Neon,color,angle)
 end
 piece('Pommel',Vector3.new(.48,.25,.48),Vector3.new(0,-.65,0),Enum.Material.Metal,color)
 for j=1,5 do piece('GripWrap',Vector3.new(.34,.08,.34),Vector3.new(0,-.5+j*.17,0),Enum.Material.Fabric,metal) end
 if name=='Reality Eater' or name=='Shadow Reaper' then
  piece('Shaft',Vector3.new(.28,4.8,.28),Vector3.new(0,2.5,0),Enum.Material.Metal,dark)
  for j=0,8 do local t=j*math.pi/12;blade(math.sin(t)*2,4.6+math.cos(t)*1.2,.85,.45,-t,color) end
 elseif name=='Abyss Breaker' then
  for j=1,5 do blade(math.sin(j)*.23,.9+j*.68,.57,1.05,-.12,dark) end
  local eye=piece('Eye',Vector3.new(.55,.55,.36),Vector3.new(0,1.1,0),Enum.Material.Neon,color);eye.Shape=Enum.PartType.Ball
 elseif name=='Twin Dragon God' then
  for _,x in ipairs({-.7,.7}) do
   piece('KatanaGrip',Vector3.new(.25,1.2,.25),Vector3.new(x,0,0),Enum.Material.Metal,dark)
   piece('Guard',Vector3.new(.75,.15,.5),Vector3.new(x,.7,0),Enum.Material.Metal,color)
   for j=1,7 do blade(x+j*j*.009,.7+j*.49,.55,.3,-j*.035,metal) end
  end
 else
  local width=(name=='Genesis' or name=='Dragon Slayer') and 1.25 or .55
  piece('Guard',Vector3.new(width+1,.22,.45),Vector3.new(0,.65,0),Enum.Material.Metal,color)
  blade(0,2.5,3.5,width,0,name=='Genesis' and dark or metal)
  for _,x in ipairs({-1,1}) do piece('Edge',Vector3.new(.12,3.4,.28),Vector3.new(x*width*.5,2.5,0),Enum.Material.Neon,color) end
  local tip=Instance.new('WedgePart');tip.Name='Tip';tip.Size=Vector3.new(width,.7,.22);tip.CFrame=CFrame.new(0,4.6,0)*CFrame.Angles(0,0,math.pi);tip.Color=color;tip.Material=Enum.Material.Metal;tip.Anchored=true;tip.CanCollide=false;tip.CanTouch=false;tip.Parent=m
 end
 m.PrimaryPart=h;m.Parent=parent;return m
end

local swordSpecs={{'Volt Edge','Common',35,{65,220,255}},{'Inferno','Uncommon',65,{255,90,35}},{'Glacier','Rare',100,{140,210,255}},{'Void Reaper','Epic',165,{170,65,255}},{'Dragon Slayer','Legendary',220,{255,150,30}},{'Shadow Reaper','Mythic',300,{160,30,255}},{'Abyss Breaker','Secret',400,{255,25,60}},{'Twin Dragon God','Secret',400,{255,210,60}},{'Reality Eater','Secret',400,{90,30,220}},{'Genesis','Exclusive',180,{255,195,65}}}
local models=Instance.new('Folder',R);models.Name='AcademySwordModels'
for i,v in ipairs(swordSpecs) do
 local c=Color3.fromRGB(table.unpack(v[4]));local m=swordModel(v[1],c,models);m:SetAttribute('Level',1);m:SetAttribute('Damage',v[3]);m:SetAttribute('Rank',v[2]);m:SetAttribute('Index',i)
 local display=m:Clone();display.Parent=map;display:PivotTo(CFrame.new(-32+(i-1)*8,2,-133))
end
station('RAID',24,-85,{210,65,190},'Entrar na raid')
station('EVOLUTION',-24,-85,{70,220,180},'Evoluir herois')
local heroModels=Instance.new('Folder',R);heroModels.Name='AcademyHeroModels'
local function buildHero(name,color,parent,pos)
 local m=Instance.new('Model');m.Name=name
 local dark=Color3.fromRGB(25,32,50);local skin=Color3.fromRGB(240,205,165)
 local function limb(size,offset,color) local a=Instance.new('Part');a.Size=size;a.Position=pos+offset;a.Color=color;a.Anchored=true;a.CanCollide=false;a.CanTouch=false;a.CanQuery=false;a.Parent=m;return a end
 limb(Vector3.new(2,2.4,1.3),Vector3.zero,color)
 limb(Vector3.new(1.5,1.5,1.5),Vector3.new(0,1.95,0),skin)
 limb(Vector3.new(1.65,.55,1.6),Vector3.new(0,2.55,0),dark)
 limb(Vector3.new(1.55,.3,.15),Vector3.new(0,2,-.8),dark)
 for _,x in ipairs({-1,1}) do
  limb(Vector3.new(.75,2,.8),Vector3.new(x*1.45,0,0),color)
  limb(Vector3.new(.8,.6,.9),Vector3.new(x*1.45,-1,0),dark)
  limb(Vector3.new(.85,1.5,1),Vector3.new(x*.55,-1.7,0),dark)
  limb(Vector3.new(.9,.5,1.4),Vector3.new(x*.55,-2.2,-.2),color)
 end
 -- Original procedural survivor costume details
 for _,x in ipairs({-1,1}) do
  local strap=limb(Vector3.new(.18,2.1,.12),Vector3.new(x*.65,.05,-.72),dark);strap.CFrame*=CFrame.Angles(0,0,x*.18)
  limb(Vector3.new(.65,.65,.3),Vector3.new(x*.55,-1.55,-.55),Color3.fromRGB(90,98,110))
  limb(Vector3.new(.45,.38,.3),Vector3.new(x*.72,-.95,-.7),dark)
 end
 for j=1,5 do local hair=limb(Vector3.new(.32,.65,.55),Vector3.new(-.65+j*.22,2.55,-.42),dark);hair.CFrame*=CFrame.Angles(0,0,(j-3)*.19) end
 local emblem=limb(Vector3.new(.7,.7,.15),Vector3.new(0,.4,-.72),Color3.new(1,1,1));emblem.Material=Enum.Material.Neon
 local cape=limb(Vector3.new(2.2,2.8,.18),Vector3.new(0,-.3,.85),dark);cape.CFrame*=CFrame.Angles(math.rad(-12),0,0)
 local function accessory(size,offset,tint,angle,neon)
  local a=limb(size,offset,tint);a.CFrame*=CFrame.Angles(0,0,math.rad(angle or 0));a.Material=neon and Enum.Material.Neon or Enum.Material.Metal;return a
 end
 for _,x in ipairs({-1,1}) do
  accessory(Vector3.new(.38,.12,.08),Vector3.new(x*.38,1.98,-.79),color,0,true)
 end
 if name=='Pulse' then
  accessory(Vector3.new(.55,1.8,.9),Vector3.new(1.55,.1,0),color,0,true)
  accessory(Vector3.new(.12,.9,.12),Vector3.new(-.65,2.8,0),dark,-20)
 elseif name=='Blaze' then
  for i=1,4 do accessory(Vector3.new(.32,.85,.45),Vector3.new(-.6+i*.24,2.8,0),color,-35+i*12,true) end
  accessory(Vector3.new(1.1,.6,1.2),Vector3.new(-1.4,.8,0),dark,15)
 elseif name=='Frost' then
  for _,x in ipairs({-1,1}) do accessory(Vector3.new(.35,1.35,.5),Vector3.new(x*1.45,1.1,0),color,-x*25,true) end
  accessory(Vector3.new(1.6,.28,.2),Vector3.new(0,1.65,-.8),dark,0)
 elseif name=='Titan' then
  for _,x in ipairs({-1,1}) do accessory(Vector3.new(1.2,.8,1.4),Vector3.new(x*1.45,.95,0),dark,x*12);accessory(Vector3.new(.95,.85,1.1),Vector3.new(x*1.45,-.8,0),color,0) end
 elseif name=='Nova' then
  for i=1,6 do local angle=i*math.pi/3;accessory(Vector3.new(.25,.65,.25),Vector3.new(math.cos(angle)*1.2,2.1+math.sin(angle)*1.2,.65),color,math.deg(angle),true) end
 end
 m.Parent=parent;return m
end

for _,spec in ipairs({{'Pulse',70,210,255},{'Blaze',255,100,45},{'Frost',150,220,255},{'Titan',255,190,65},{'Nova',195,90,255}}) do buildHero(spec[1],Color3.fromRGB(spec[2],spec[3],spec[4]),heroModels,Vector3.zero) end
local server=Instance.new('Script',S);server.Name='HeroAcademyServer';server.Source=[==[
local P=game:GetService('Players');local R=game:GetService('ReplicatedStorage');local DS=game:GetService('DataStoreService'):GetDataStore('HeroAcademyV1');local M=game:GetService('MarketplaceService');local run=game:GetService('RunService');local map=workspace.HeroAcademy;local event=R.HeroAcademyAction;local state=R.HeroAcademyState
local PASS_ID=0 -- substitua pelo ID do passe de bonus de gemas na vitoria
local units={Pulse={cost=100,damage=18,range=24,delay=.8,color=Color3.fromRGB(70,210,255)},Blaze={cost=250,damage=45,range=28,delay=1,color=Color3.fromRGB(255,100,45)},Frost={cost=400,damage=70,range=35,delay=1.2,color=Color3.fromRGB(150,220,255)}}
units.Titan={cost=500,damage=95,range=30,delay=1.1,color=Color3.fromRGB(255,190,65)}
units.Nova={cost=650,damage=120,range=40,delay=1.1,color=Color3.fromRGB(195,90,255)}
local order={'Pulse','Blaze','Frost','Titan','Nova'}
local data, towers,enemies,last={}, {}, {}, {};local active=false;local finishing=false;local raid=false;local difficulty=1;local queued={};local saving={};local nodes={};for i=1,6 do nodes[i]=map.Nodes[tostring(i)].Position end
local function sync(p) local d=data[p];if d then for k,v in pairs({Level=d.level,Resets=d.resets,MaxLevel=100*(1+d.resets),Fragments=d.fragments,Founder=d.founder==true,Mastery=d.mastery[d.sword] or 0,XP=d.xp,Sword=d.sword,Cash=d.cash,Gems=d.gems,Blaze=d.Blaze,Frost=d.Frost}) do p:SetAttribute(k,v) end;for _,m in ipairs(R.AcademySwordModels:GetChildren()) do p:SetAttribute("Sword_"..m.Name,d.weapons[m.Name]==true) end;for _,n in ipairs(order) do p:SetAttribute("HeroLevel_"..n,d.heroLevels[n] or 1);p:SetAttribute("Evolution_"..n,d.evolution[n] or 0);p:SetAttribute("Own_"..n,d.owned[n]==true);p:SetAttribute("Equip_"..n,table.find(d.equipped,n)~=nil) end end end
local function save(p) local d=data[p];if not d or not d.loaded then return end;if saving[p] then d.saveAgain=true;return end;saving[p]=true;local snapshot={codes=table.clone(d.codes),heroLevels=table.clone(d.heroLevels),evolution=table.clone(d.evolution),fragments=d.fragments,founder=d.founder,resets=d.resets,weapons=table.clone(d.weapons),mastery=table.clone(d.mastery),level=d.level,xp=d.xp,sword=d.sword,gems=d.gems,Blaze=d.Blaze,Frost=d.Frost,owned=table.clone(d.owned),equipped=table.clone(d.equipped)};local ok,err;for attempt=1,3 do ok,err=pcall(function() DS:UpdateAsync(tostring(p.UserId),function() return snapshot end) end);if ok then break end;if attempt<3 then task.wait(attempt) end end;saving[p]=nil;if not ok then warn('HeroAcademy save:',err) end;if d.saveAgain and not d.leaving then d.saveAgain=nil;task.defer(save,p) end end
task.spawn(function() while task.wait(60) do for p,d in pairs(data) do if not d.leaving then task.spawn(save,p) end end end end)
local function safeInt(value,default,lo,hi)
 local n=tonumber(value)
 if not n or n~=n or math.abs(n)==math.huge then return default end
 return math.clamp(math.floor(n),lo,hi)
end
local function join(p) local ok,v=pcall(function() return DS:GetAsync(tostring(p.UserId)) end);if not ok and not run:IsStudio() then if p.Parent==P then p:Kick('Nao foi possivel carregar seu progresso. Tente novamente.') end;return end;v=type(v)=='table' and v or {};if p.Parent~=P or data[p] then return end;data[p]={level=safeInt(v.level,1,1,100*(1+safeInt(v.resets,0,0,100))),resets=safeInt(v.resets,0,0,100),weapons=type(v.weapons)=="table" and v.weapons or {["Volt Edge"]=true},mastery=type(v.mastery)=="table" and v.mastery or {},xp=safeInt(v.xp,0,0,9007199254740991),sword=type(v.sword)=="string" and v.sword or "Volt Edge",cash=350,gems=safeInt(v.gems,100,0,9007199254740991),Blaze=v.Blaze==true,Frost=v.Frost==true,loaded=ok,owned={Pulse=true},equipped={}};local d=data[p];d.weapons["Volt Edge"]=true;if d.weapons[d.sword]~=true or not R.AcademySwordModels:FindFirstChild(d.sword) then d.sword="Volt Edge" end;d.codes=type(v.codes)=="table" and v.codes or {};d.heroLevels=type(v.heroLevels)=="table" and v.heroLevels or {};d.evolution=type(v.evolution)=="table" and v.evolution or {};d.fragments=safeInt(v.fragments,0,0,9007199254740991);d.founder=v.founder==true;for _,n in ipairs(order) do d.heroLevels[n]=safeInt(d.heroLevels[n],1,1,100*(1+d.resets));d.evolution[n]=safeInt(d.evolution[n],0,0,5) end;for _,m in ipairs(R.AcademySwordModels:GetChildren()) do d.mastery[m.Name]=safeInt(d.mastery[m.Name],0,0,9007199254740991) end;for _,n in ipairs(order) do if v[n]==true or (type(v.owned)=='table' and v.owned[n]==true) then d.owned[n]=true end end; if type(v.equipped)=='table' then for _,n in ipairs(v.equipped) do if type(n)=='string' and units[n] and d.owned[n]==true and not table.find(d.equipped,n) and #d.equipped<5 then table.insert(d.equipped,n) end end end;if #d.equipped==0 then d.equipped={'Pulse'} end;sync(p);p:SetAttribute('AcademyDataReady',true) end
P.PlayerAdded:Connect(join);for _,p in ipairs(P:GetPlayers()) do task.spawn(join,p) end
P.PlayerRemoving:Connect(function(p) local d=data[p];if d then d.leaving=true end;for pad,t in pairs(towers) do if t.owner==p then t.model:Destroy();towers[pad]=nil end end;while saving[p] do task.wait(.1) end;save(p);data[p]=nil;last[p]=nil;queued[p]=nil end)
game:BindToClose(function() local pending=0;for p in pairs(data) do pending+=1;task.spawn(function() while saving[p] do task.wait(.1) end;save(p);pending-=1 end) end;local deadline=os.clock()+25;while pending>0 and os.clock()<deadline do task.wait(.1) end end)
local function block(parent,size,pos,color) local a=Instance.new('Part');a.Anchored=true;a.CanCollide=false;a.CanTouch=false;a.Size=size;a.Position=pos;a.Color=color;a.Parent=parent;return a end
local function hero(pad,u,name)
 local m=R.AcademyHeroModels[name]:Clone();m.Name='Hero';m:PivotTo(CFrame.new(pad.Position+Vector3.new(0,2.5,0)));m.Parent=map;return m
end
local Tween=game:GetService('TweenService');local Debris=game:GetService('Debris')
local function burst(pos,color,radius)
 local a=block(map,Vector3.new(1,1,1),pos,color);a.Shape=Enum.PartType.Ball;a.Material=Enum.Material.Neon;a.Transparency=.35;a.CanQuery=false
 Tween:Create(a,TweenInfo.new(.4),{Size=Vector3.one*radius,Transparency=1}):Play();Debris:AddItem(a,.45)
end
local function notice(p,s) event:FireClient(p,s) end
local function reward(p,n) local d=data[p];if d then d.cash+=n;sync(p) end end
local swordModels=R:WaitForChild('AcademySwordModels')
local combatLast={}
local function xp(p,amount) local d=data[p];if not d then return end;d.xp+=amount;while d.level<100*(1+d.resets) and d.xp>=d.level*100 do d.xp-=d.level*100;d.level+=1 end;sync(p) end
local function kill(p,a,e)
 if not enemies[a] then return end
 enemies[a]=nil;local boss=a.Name=='Boss';a:Destroy();reward(p,boss and 150 or 25);xp(p,boss and 250 or 25)
 if boss and raid then
  for player in pairs(queued) do local d=data[player];if d then
   local r=math.random(1000);local i=r<=1 and math.random(7,9) or r<=20 and 6 or r<=60 and 5 or r<=150 and 4 or r<=300 and 3 or r<=550 and 2 or 1
   local name=({'Volt Edge','Inferno','Glacier','Void Reaper','Dragon Slayer','Shadow Reaper','Abyss Breaker','Twin Dragon God','Reality Eater'})[i];d.weapons[name]=true;d.fragments+=1;sync(player);notice(player,'DROP RAID: '..name)
  end end
 end
end
local function equipSword(p,name)
 local d=data[p];local template=swordModels:FindFirstChild(name);if not d or not template or d.weapons[name]~=true or d.level<template:GetAttribute('Level') then return end
 local char=p.Character;local bag=p:FindFirstChildOfClass('Backpack');if not char or not bag then return end
 for _,container in ipairs({char,bag}) do for _,a in ipairs(container:GetChildren()) do if a:IsA('Tool') and a:GetAttribute('AcademySword') then a:Destroy() end end end
 local tool=Instance.new('Tool');tool.Name=name;tool.CanBeDropped=false;tool:SetAttribute('AcademySword',true);local m=template:Clone();local h=m.PrimaryPart
 for _,a in ipairs(m:GetChildren()) do if a:IsA('BasePart') then a.Anchored=false;a.CanCollide=false;a.Massless=true;if a~=h then local weld=Instance.new('WeldConstraint',a);weld.Part0=h;weld.Part1=a end end end
 for _,a in ipairs(m:GetChildren()) do a.Parent=tool end;m:Destroy();tool.Grip=CFrame.Angles(0,0,math.rad(-15));tool.Parent=bag;d.sword=name;sync(p)
 local hum=char:FindFirstChildOfClass('Humanoid');if hum then hum:EquipTool(tool) end
end
local function combat(p,action,name)
 local d=data[p];local char=p.Character;local root=char and char:FindFirstChild('HumanoidRootPart');local hum=char and char:FindFirstChildOfClass('Humanoid');if not d or not root or not hum or hum.Health<=0 then return end
 if action=='sword' then if type(name)=='string' then equipSword(p,name) end;return end
 if not active or not queued[p] or root.Position.Z < -65 then return end
 local tool=char:FindFirstChildOfClass('Tool');local model=tool and tool:GetAttribute('AcademySword') and swordModels:FindFirstChild(tool.Name);if not model or d.level<model:GetAttribute('Level') then return end
 if tool.Name~=d.sword or d.weapons[tool.Name]~=true then return end;local now=os.clock();combatLast[p]=combatLast[p] or {};local times=combatLast[p];local cd=action=='slash' and .65 or action=='ultimate' and 20 or 3;if now-(times[action] or -100)<cd then return end;times[action]=now
 if action=='dash' then local dir=root.CFrame.LookVector;local params=RaycastParams.new();params.FilterType=Enum.RaycastFilterType.Exclude;params.FilterDescendantsInstances={char};local hit=workspace:Raycast(root.Position,dir*12,params);local distance=hit and math.max(0,hit.Distance-2) or 12;root.CFrame+=dir*distance;burst(root.Position,Color3.fromRGB(100,200,255),5);return end
 local index=model:GetAttribute('Index');local mastery=d.mastery[tool.Name] or 0
 if action=='ultimate' and mastery<5 then return notice(p,'Precisa de 5 de maestria') end
 local radius=action=='ultimate' and (15+index) or 9;local damage=(model:GetAttribute('Damage')+d.level*3)*(1+d.resets*.1);if action=='ultimate' then damage*=({1,1.25,1.6,2,2.8,4,6,6,6,3})[index];p:SetAttribute('SkillReady',workspace:GetServerTimeNow()+20);for j=1,12 do local angle=j*math.pi/6;burst(root.Position+Vector3.new(math.cos(angle)*radius*.7,1,math.sin(angle)*radius*.7),model.PrimaryPart.Color,5+index) end end
 d.mastery[tool.Name]=mastery+1;sync(p)
 burst(root.Position,model.PrimaryPart.Color,radius*2)
 for a,e in pairs(enemies) do if (a.Position-root.Position).Magnitude<=radius then e.hp-=damage;if e.hp<=0 then kill(p,a,e) else e.label.Text=tostring(math.ceil(e.hp)) end end end
end
P.PlayerRemoving:Connect(function(p) combatLast[p]=nil end)

event.OnServerEvent:Connect(function(p,action,a,b) local d=data[p];if not d or d.leaving or type(action)~='string' or #action>16 or os.clock()-(last[p] or 0)<.2 then return end;last[p]=os.clock();if action=='code' then
 local codes={['LANÇAMENTO!🚀']=500,['BOM JOGO!🥳']=1000,['FUNDADORES!👑']=0}
 if type(a)~='string' or #a>80 or codes[a]==nil then return notice(p,'Codigo invalido') end
 if d.codes[a] then return notice(p,'Codigo ja resgatado') end
 d.codes[a]=true;d.gems+=codes[a];if a=='FUNDADORES!👑' then d.weapons.Genesis=true end;sync(p);task.spawn(save,p);return notice(p,'Codigo resgatado!')
 elseif action=='evolve' then
 if queued[p] or type(a)~='string' or not units[a] or not d.owned[a] then return end
 local stage=d.evolution[a] or 0;local required=({50,100,250,500,1000})[stage+1];if not required then return notice(p,'Evolucao maxima') end
 local cost=1000*(stage+1);local fragments=10*(stage+1)
 if (d.heroLevels[a] or 1)<required or d.gems<cost or d.fragments<fragments then return notice(p,'Requisitos insuficientes') end
 d.gems-=cost;d.fragments-=fragments;d.evolution[a]=stage+1;sync(p);task.spawn(save,p);return notice(p,'Heroi evoluido!')
 elseif action=='sword'  or action=='slash' or action=='dash' or action=='ultimate' then combat(p,action,a);return end;if action=='reset' then if queued[p] or d.level<100*(1+d.resets) or d.resets>=100 then return notice(p,'Reset indisponivel') end;d.resets+=1;d.level=1;d.xp=0;d.gems=0;d.mastery={};sync(p);task.spawn(save,p);return elseif action=='battle' or action=='raid' then
 local root=p.Character and p.Character:FindFirstChild('HumanoidRootPart');if not root or (root.Position-(action=='raid' and map.RAIDConsole or map.BATALHAConsole).Position).Magnitude>18 then return notice(p,'Entre pelo portal de batalha') end
 if active or finishing then return notice(p,'Partida em andamento; aguarde a proxima') end
 if next(queued) and raid~=(action=='raid') then return notice(p,'Outro modo na fila') end;raid=action=='raid';if raid and not next(queued) then difficulty=math.clamp(math.floor((d.level-1)/20)+1,1,6) end;queued[p]=true;p:SetAttribute('AcademyInBattle',true);root.CFrame=CFrame.new(0,4,-48);notice(p,'Pronto para batalha');return
 elseif action=='lobby' then queued[p]=nil;p:SetAttribute('AcademyInBattle',false);for pad,t in pairs(towers) do if t.owner==p then t.model:Destroy();towers[pad]=nil end end;local root=p.Character and p.Character:FindFirstChild('HumanoidRootPart');if root then root.CFrame=CFrame.new(0,4,-105) end;return
 elseif action=='equip' then if queued[p] then return end;if type(a)~='string' or not units[a] or not d.owned[a] then return end;local i=table.find(d.equipped,a);if i then if #d.equipped>1 then table.remove(d.equipped,i) end elseif #d.equipped<5 then table.insert(d.equipped,a) end;sync(p);return elseif action=='summon' then if queued[p] then return end;local root=p.Character and p.Character:FindFirstChild('HumanoidRootPart');if not root or (root.Position-map.INVOCACAOConsole.Position).Magnitude>18 then return notice(p,'Va ate a area de invocacao') end;if a~=1 and a~=10 then return end;local count=a;local price=count==10 and 400 or 20;if d.gems<price then return notice(p,'Gemas insuficientes') end;d.gems-=price;local results={};for i=1,count do local roll=math.random(1000);local name=roll<=10 and 'Nova' or roll<=60 and 'Titan' or roll<=210 and 'Frost' or roll<=510 and 'Blaze' or 'Pulse';if d.owned[name] then d.gems+=10 else d.owned[name]=true end;table.insert(results,name) end;sync(p);notice(p,'Invocacao: '..table.concat(results,', '));return elseif action=='pass' then if PASS_ID>0 then M:PromptGamePassPurchase(p,PASS_ID) else notice(p,'Passe ainda nao configurado') end;return end
if not active or not queued[p] or type(a)~='string' or #a>2 then return end;local pad=map.Pads:FindFirstChild(a);if not pad or not pad:IsA('BasePart') then return end;local root=p.Character and p.Character:FindFirstChild('HumanoidRootPart');local hum=p.Character and p.Character:FindFirstChildOfClass('Humanoid');if not root or not hum or hum.Health<=0 or root.Position.Z < -65 then return end;local t=towers[pad];if action=='place' then if type(b)~='string' then return end;local u=units[b];if not u or t or not table.find(d.equipped,b) or d.cash<u.cost then return notice(p,'Local ocupado, heroi bloqueado ou moedas insuficientes') end;d.cash-=u.cost;towers[pad]={owner=p,model=hero(pad,u,b),unit=u,level=1,power=1+.025*((d.heroLevels[b] or 1)-1)+.35*(d.evolution[b] or 0),hp=100+5*(d.heroLevels[b] or 1),next=0,spent=u.cost};sync(p) elseif t and t.owner==p then if action=='skill' then if os.clock()<(t.skillReady or 0) then return notice(p,'Habilidade recarregando') end;t.skillReady=os.clock()+18;burst(pad.Position+Vector3.new(0,2,0),t.unit.color,24);for a,e in pairs(enemies) do if (a.Position-pad.Position).Magnitude<=t.unit.range then e.hp-=t.unit.damage*t.power*3*t.level;if e.hp<=0 then kill(p,a,e) else e.label.Text=tostring(math.ceil(e.hp));if t.unit==units.Frost then e.slowUntil=os.clock()+5 end end end end;notice(p,'Especial ativado!') elseif action=='upgrade' and t.level<5 then local cost=100*t.level;if d.cash>=cost then d.cash-=cost;t.spent+=cost;t.level+=1;t.model:ScaleTo(1+.12*(t.level-1));sync(p) end elseif action=='sell' then d.cash+=math.floor(t.spent*.6);t.model:Destroy();towers[pad]=nil;sync(p) end end end)
local function spawnEnemy(w,boss) local hp=(40+w*22)*(boss and 3 or 1)*(raid and (1.5+.5*difficulty) or 1);local a=block(map,Vector3.new(3,4,3),nodes[1]+Vector3.new(0,2,0),Color3.fromRGB(150,50,95));a.Name=boss and 'Boss' or 'Villain';if boss then a.Size=Vector3.new(4,5,4);a.Color=Color3.fromRGB(210,55,45) end;local gui=Instance.new('BillboardGui',a);gui.Size=UDim2.fromOffset(90,24);gui.StudsOffset=Vector3.new(0,3,0);gui.AlwaysOnTop=true;local label=Instance.new('TextLabel',gui);label.Size=UDim2.fromScale(1,1);label.BackgroundTransparency=1;label.TextColor3=Color3.new(1,1,1);label.TextScaled=true;label.Text=tostring(hp);enemies[a]={hp=hp,index=2,speed=6+w*.2,label=label} end
run.Heartbeat:Connect(function(dt) if not active or state.Base.Value<=0 then return end;for a,e in pairs(enemies) do if a.Name=='Boss' then
 local now=os.clock()
 if e.strikeAt and now>=e.strikeAt then
  local center=e.strikeCenter;local radius=e.strikeRadius
  e.strikeAt=nil;e.strikeCenter=nil
  if e.warning then e.warning:Destroy();e.warning=nil end
  burst(center,Color3.fromRGB(255,60,90),radius*2)
  for p in pairs(queued) do local char=p.Character;local root=char and char:FindFirstChild('HumanoidRootPart');local hum=char and char:FindFirstChildOfClass('Humanoid');if root and hum and (Vector3.new(root.Position.X,0,root.Position.Z)-Vector3.new(center.X,0,center.Z)).Magnitude<radius then hum:TakeDamage(20) end end
  for pad,t in pairs(towers) do if (Vector3.new(pad.Position.X,0,pad.Position.Z)-Vector3.new(center.X,0,center.Z)).Magnitude<radius then t.hp=(t.hp or 100)-35;if t.hp<=0 then t.model:Destroy();towers[pad]=nil end end end
 elseif not e.strikeAt and now>=(e.attackAt or 0) then
  e.attackAt=now+4;e.strikeAt=now+1.25;e.strikeCenter=a.Position;e.strikeRadius=raid and 14 or 12
  local warning=block(map,Vector3.new(.12,e.strikeRadius*2,e.strikeRadius*2),Vector3.new(a.Position.X,.22,a.Position.Z),Color3.fromRGB(255,65,75))
  warning.Name='BossWarning';warning.Shape=Enum.PartType.Cylinder;warning.CFrame=CFrame.new(warning.Position)*CFrame.Angles(0,0,math.pi/2);warning.Material=Enum.Material.Neon;warning.Transparency=.65;warning.CanQuery=false;warning.CastShadow=false;e.warning=warning;Debris:AddItem(warning,1.5)
 end
end;local target=nodes[e.index]+Vector3.new(0,2,0);local delta=target-a.Position;local step=e.speed*dt*((e.slowUntil or 0)>os.clock() and .5 or 1);if delta.Magnitude<=step then a.Position=target;e.index+=1;if e.index>#nodes then state.Base.Value=math.max(0,state.Base.Value-1);if e.warning then e.warning:Destroy() end;enemies[a]=nil;a:Destroy() end else a.Position+=delta.Unit*step end end;for pad,t in pairs(towers) do if os.clock()>=t.next then local best,dist;for a,e in pairs(enemies) do local d=(a.Position-pad.Position).Magnitude;if d<=t.unit.range and (not dist or d<dist) then best=a;dist=d end end;if not best then t.next=os.clock()+.15 end;if best then t.next=os.clock()+t.unit.delay;local e=enemies[best];e.hp-=t.unit.damage*t.power*(1+.5*(t.level-1));if t.unit==units.Frost then e.slowUntil=os.clock()+2 elseif t.unit==units.Blaze then burst(best.Position,t.unit.color,7);for other,oe in pairs(enemies) do if other~=best and (other.Position-best.Position).Magnitude<7 then oe.hp-=t.unit.damage*.4;if oe.hp<=0 then kill(t.owner,other,oe) else oe.label.Text=tostring(math.ceil(oe.hp)) end end end end;e.label.Text=tostring(math.max(0,math.ceil(e.hp)));local beam=block(map,Vector3.new(.25,.25,dist),pad.Position,t.unit.color);local origin=pad.Position+Vector3.new(0,3,0);beam.Material=Enum.Material.Neon;beam.CanQuery=false;beam.Size=Vector3.new(.25,.25,(best.Position-origin).Magnitude);beam.CFrame=CFrame.lookAt((origin+best.Position)/2,best.Position);game:GetService('Debris'):AddItem(beam,.12);if e.hp<=0 then kill(t.owner,best,e) end end end end end)
while true do active=false;state.Base.Value=20;state.Wave.Value=0;state.Status.Value='Aguardando jogadores';repeat task.wait(1) until next(queued);active=true;for p in pairs(queued) do local d=data[p];if d then d.cash=350;sync(p) end end;for w=1,20 do if state.Base.Value<=0 or not next(queued) then break end;state.Status.Value='Prepare seus herois';task.wait(12);state.Wave.Value=w;state.Status.Value='Defenda a academia';for i=1,5+w do if state.Base.Value<=0 or not next(queued) then break end;spawnEnemy(w,w%5==0 and i==5+w);task.wait(.9) end;repeat task.wait(.5) until not next(enemies) or state.Base.Value<=0 or not next(queued);if state.Base.Value>0 and next(queued) then for p,d in pairs(data) do if queued[p] then d.cash+=100;d.gems+=5;sync(p) end end end end;finishing=true;active=false;local won=state.Base.Value>0 and state.Wave.Value==20 and not next(enemies) and next(queued)~=nil;state.Status.Value=won and 'Vitoria!' or 'Derrota';if won then for p,d in pairs(data) do local bonus=50;if PASS_ID>0 then local ok,owns=pcall(function() return M:UserOwnsGamePassAsync(p.UserId,PASS_ID) end);if ok and owns then bonus=100 end end;if queued[p] then d.gems+=bonus;if raid then for _,n in ipairs(d.equipped) do d.heroLevels[n]=math.min(100*(1+d.resets),(d.heroLevels[n] or 1)+({1,3,5,10,15,25})[difficulty]) end end;if not raid and d.weapons.Genesis then d.founder=true end;sync(p);task.spawn(save,p) end end end;for a,e in pairs(enemies) do if e.warning then e.warning:Destroy() end;a:Destroy() end;table.clear(enemies);for _,t in pairs(towers) do t.model:Destroy() end;table.clear(towers);for p in pairs(queued) do p:SetAttribute('AcademyInBattle',false);local root=p.Character and p.Character:FindFirstChild('HumanoidRootPart');if root then root.CFrame=CFrame.new(0,4,-105) end end;table.clear(queued);task.wait(15);finishing=false end
]==]
local gui=Instance.new('ScreenGui',G);gui.Name='HeroAcademyUI';gui.ResetOnSpawn=false;gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
local client=Instance.new('LocalScript',gui);client.Source=[==[
local p=game.Players.LocalPlayer
local R=game.ReplicatedStorage;local event=R:WaitForChild('HeroAcademyAction');local state=R:WaitForChild('HeroAcademyState');local gui=script.Parent
local map=workspace:WaitForChild('HeroAcademy');local names={'Pulse','Blaze','Frost','Titan','Nova'};local costs={100,250,400,500,650};local rarity={'COMUM','RARO','EPICO','LENDARIO','MITICO'}
local colors={Color3.fromRGB(155,170,190),Color3.fromRGB(70,160,255),Color3.fromRGB(170,100,255),Color3.fromRGB(255,190,65),Color3.fromRGB(255,90,140)}
local dark=Color3.fromRGB(16,21,35);local panel=Color3.fromRGB(29,37,56);local white=Color3.fromRGB(235,241,255);local accent=Color3.fromRGB(89,100,235)
local function make(class,parent,props) local a=Instance.new(class);for k,v in pairs(props or {}) do a[k]=v end;a.Parent=parent;return a end
local function round(a,r) make('UICorner',a,{CornerRadius=UDim.new(0,r or 10)});return a end
local function frame(parent,size,pos,color) return round(make('Frame',parent,{Size=size,Position=pos,BackgroundColor3=color or dark,BorderSizePixel=0}),12) end
local function label(parent,s,size,pos,fs) return make('TextLabel',parent,{Size=size,Position=pos,BackgroundTransparency=1,Text=s,TextColor3=white,Font=Enum.Font.GothamBold,TextSize=fs or 15,TextWrapped=true}) end
local function button(parent,s,size,pos,fn,color) local a=round(make('TextButton',parent,{Size=size,Position=pos,BackgroundColor3=color or panel,Text=s,TextColor3=white,Font=Enum.Font.GothamBold,TextSize=14,TextWrapped=true,BorderSizePixel=0}),9);a.Activated:Connect(fn);return a end
local top=frame(gui,UDim2.new(.62,0,0,48),UDim2.fromScale(.19,.02));local stats=label(top,'',UDim2.fromScale(1,1),UDim2.fromScale(0,0),15)
local status=label(gui,'',UDim2.new(.7,0,0,32),UDim2.fromScale(.15,.09),14);status.TextStrokeTransparency=.5
local modal=frame(gui,UDim2.fromScale(.76,.72),UDim2.fromScale(.12,.14));modal.Visible=false;modal.ZIndex=5
local title=label(modal,'INVENTARIO',UDim2.new(.8,0,0,42),UDim2.fromScale(.03,0),20);title.ZIndex=6
local close=button(modal,'X',UDim2.fromOffset(38,34),UDim2.new(1,-45,0,5),function() modal.Visible=false end);close.ZIndex=6
local body=make('ScrollingFrame',modal,{Size=UDim2.new(1,-24,1,-56),Position=UDim2.fromOffset(12,48),BackgroundTransparency=1,BorderSizePixel=0,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=4,ZIndex=6})
make('UIListLayout',body,{Padding=UDim.new(0,8),SortOrder=Enum.SortOrder.LayoutOrder})
local cards={};local mode='inventory'
local function clear() for _,a in ipairs(body:GetChildren()) do if not a:IsA('UIListLayout') then a:Destroy() end end;table.clear(cards) end
local function open(which) mode=which;clear();modal.Visible=true;title.Text=which=='inventory' and 'COLECAO / EQUIPE' or 'PORTAL DE INVOCACAO'
 if which=='inventory' then
 local shell=frame(body,UDim2.new(1,-8,0,370),UDim2.new(),dark);shell.ZIndex=7
 local search=make('TextBox',shell,{Size=UDim2.fromScale(.58,.13),Position=UDim2.fromScale(.02,.02),Text='',PlaceholderText='Buscar heroi',ClearTextOnFocus=false,TextColor3=white,BackgroundColor3=panel,TextSize=14,ZIndex=8});round(search,6)
 local filter='TODOS';local selectedName='Pulse';local tiles={}
 local grid=make('ScrollingFrame',shell,{Position=UDim2.fromScale(.02,.18),Size=UDim2.fromScale(.58,.80),BackgroundTransparency=1,BorderSizePixel=0,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollBarThickness=4,ZIndex=8})
 make('UIGridLayout',grid,{CellSize=UDim2.new(.48,0,0,86),CellPadding=UDim2.fromOffset(4,4),SortOrder=Enum.SortOrder.LayoutOrder})
 local detail=frame(shell,UDim2.fromScale(.37,.80),UDim2.fromScale(.62,.18),panel);detail.ZIndex=8
 local preview=make('ViewportFrame',detail,{Size=UDim2.fromScale(.96,.35),Position=UDim2.fromScale(.02,.02),BackgroundTransparency=1,ZIndex=9,Ambient=Color3.fromRGB(160,160,180),LightColor=Color3.new(1,1,1),LightDirection=Vector3.new(-1,-1,-1)})
 local camera=Instance.new('Camera',preview);preview.CurrentCamera=camera
 local world=Instance.new('WorldModel',preview);local shown;local angle=0;local previewModel
 local function view()
  if shown==selectedName then return end;shown=selectedName;world:ClearAllChildren()
  local folder=R:FindFirstChild('AcademyHeroModels');local template=folder and folder:FindFirstChild(selectedName);if not template then shown=nil;previewModel=nil;return end
  previewModel=template:Clone();previewModel.Parent=world;previewModel:PivotTo(CFrame.new());angle=0
  local cf,size=previewModel:GetBoundingBox();camera.CFrame=CFrame.lookAt(cf.Position+Vector3.new(0,.4,-math.max(size.X,size.Y)*1.9),cf.Position)
 end
 local rotate=button(detail,'GIRAR',UDim2.fromScale(.5,.10),UDim2.fromScale(.25,.37),function() if previewModel then angle+=math.pi/4;previewModel:PivotTo(CFrame.Angles(0,angle,0)) end end);rotate.ZIndex=10
 local info=label(detail,'',UDim2.fromScale(.96,.21),UDim2.fromScale(.02,.48),12);info.ZIndex=9
 local evolution=button(detail,'EVOLUIR',UDim2.fromScale(.92,.13),UDim2.fromScale(.04,.85),function()
  if p:GetAttribute('AcademyInBattle') then return end
  local stage=p:GetAttribute('Evolution_'..selectedName) or 0
  local req=({50,100,250,500,1000})[stage+1]
  if req and p:GetAttribute('Own_'..selectedName) and (p:GetAttribute('HeroLevel_'..selectedName) or 1)>=req and (p:GetAttribute('Gems') or 0)>=1000*(stage+1) and (p:GetAttribute('Fragments') or 0)>=10*(stage+1) then event:FireServer('evolve',selectedName) end
 end,Color3.fromRGB(40,125,105));evolution.ZIndex=9
 local equip=button(detail,'EQUIPAR',UDim2.fromScale(.92,.13),UDim2.fromScale(.04,.71),function() if p:GetAttribute('Own_'..selectedName) then event:FireServer('equip',selectedName) end end,accent);equip.ZIndex=9
 local function refresh()
  view()
  local count=0
  for i,n in ipairs(names) do
   local owned=p:GetAttribute('Own_'..n)==true;local equipped=p:GetAttribute('Equip_'..n)==true
   if equipped then count+=1 end
   local tile=tiles[n];tile.Visible=(filter=='TODOS' or (filter=='MEUS' and owned) or (filter=='EQUIPE' and equipped)) and string.find(string.lower(n),string.lower(search.Text),1,true)~=nil
   tile.Text=n..'\n'..rarity[i]..'\n'..(equipped and 'EQUIPADO' or owned and 'NV '..(p:GetAttribute('HeroLevel_'..n) or 1) or 'BLOQUEADO');tile.BackgroundColor3=selectedName==n and accent or panel
  end
  local owned=p:GetAttribute('Own_'..selectedName)==true;local equipped=p:GetAttribute('Equip_'..selectedName)==true
  info.Text=selectedName..'\nNV '..(p:GetAttribute('HeroLevel_'..selectedName) or 1)..' | EVO '..(p:GetAttribute('Evolution_'..selectedName) or 0)..'\nCusto: $'..costs[table.find(names,selectedName)]..'\nEquipe: '..count..'/5'
  local stage=p:GetAttribute('Evolution_'..selectedName) or 0
  local req=({50,100,250,500,1000})[stage+1]
  local eligible=owned and req and (p:GetAttribute('HeroLevel_'..selectedName) or 1)>=req and (p:GetAttribute('Gems') or 0)>=1000*(stage+1) and (p:GetAttribute('Fragments') or 0)>=10*(stage+1) and not p:GetAttribute('AcademyInBattle')
  evolution.Text=not owned and 'BLOQUEADO' or not req and 'EVO MAX' or eligible and 'EVOLUIR' or ('NV '..req..' / '..1000*(stage+1)..'G / '..10*(stage+1)..'F')
  evolution.BackgroundColor3=eligible and Color3.fromRGB(40,125,105) or panel
  equip.Text=not owned and 'BLOQUEADO' or equipped and (count==1 and 'ULTIMO HEROI' or 'DESEQUIPAR') or count>=5 and 'EQUIPE CHEIA' or 'EQUIPAR'
 end
 local filterButton;filterButton=button(shell,filter,UDim2.fromScale(.37,.13),UDim2.fromScale(.62,.02),function() filter=filter=='TODOS' and 'MEUS' or filter=='MEUS' and 'EQUIPE' or 'TODOS';filterButton.Text=filter;refresh() end);filterButton.ZIndex=8
 for i,n in ipairs(names) do local tile=button(grid,n,UDim2.new(),UDim2.new(),function() selectedName=n;refresh() end);tile.ZIndex=9;tile.LayoutOrder=i;make('UIStroke',tile,{Color=colors[i],Thickness=2});tiles[n]=tile end
 search:GetPropertyChangedSignal('Text'):Connect(refresh)
 local pending=false;local destroyed=false
 local connection=p.AttributeChanged:Connect(function(key)
  if destroyed or pending then return end
  if key=='Gems' or key=='Fragments' or key=='AcademyInBattle' or string.match(key,'^Own_') or string.match(key,'^Equip_') or string.match(key,'^HeroLevel_') or string.match(key,'^Evolution_') then
   pending=true;task.defer(function() pending=false;if not destroyed then refresh() end end)
  end
 end)
 shell.Destroying:Connect(function() destroyed=true;connection:Disconnect() end)
 refresh()
 else
 local h=label(body,'Recrute herois com gemas conquistadas em batalha.\nDuplicatas devolvem 10 gemas.',UDim2.new(1,-8,0,64),UDim2.new(),15);h.ZIndex=7
 for i,n in ipairs(names) do local l=label(body,n..'  |  '..rarity[i]..'  |  '..({49,30,15,5,1})[i]..'%',UDim2.new(1,-8,0,30),UDim2.new(),14);l.TextColor3=colors[i];l.ZIndex=7 end
 for _,count in ipairs({1,10}) do local b=button(body,'INVOCAR '..count..'x  /  '..(count==10 and 400 or 20)..' GEMAS',UDim2.new(1,-8,0,46),UDim2.new(),function() event:FireServer('summon',count) end,accent);b.ZIndex=7 end
 end
end
local nav=frame(gui,UDim2.fromOffset(114,140),UDim2.fromScale(.015,.30));button(nav,'COLECAO',UDim2.new(1,-12,0,38),UDim2.fromOffset(6,6),function() open('inventory') end);button(nav,'INVOCAR',UDim2.new(1,-12,0,38),UDim2.fromOffset(6,50),function() open('summon') end);button(nav,'VIP',UDim2.new(1,-12,0,38),UDim2.fromOffset(6,94),function() event:FireServer('pass') end)
local selected='Pulse';local pad='1';local bar=frame(gui,UDim2.fromScale(.64,.14),UDim2.fromScale(.18,.83));local slots={}
for i,n in ipairs(names) do slots[n]=button(bar,n..'\n$'..costs[i],UDim2.fromScale(.19,.86),UDim2.fromScale(.005+(i-1)*.2,.07),function() if p:GetAttribute('Equip_'..n) then selected=n end end,colors[i]) end
local actions=frame(gui,UDim2.fromOffset(118,180),UDim2.new(1,-125,.35,0));local pick=label(actions,'Local 1',UDim2.new(1,0,0,28),UDim2.new(),13)
for i,a in ipairs({{'POSICIONAR','place'},{'EVOLUIR','upgrade'},{'ESPECIAL','skill'},{'VENDER','sell'}}) do button(actions,a[1],UDim2.new(1,-10,0,32),UDim2.fromOffset(5,28+(i-1)*36),function() event:FireServer(a[2],pad,selected) end) end
local mouse=p:GetMouse();mouse.Button1Down:Connect(function() local target=mouse.Target;if target and target.Parent==map.Pads then pad=target.Name end end)
for _,a in ipairs(map.Pads:GetChildren()) do local click=make('ClickDetector',a,{MaxActivationDistance=100});click.MouseClick:Connect(function() pad=a.Name end) end
map.INVOCACAOConsole.ProximityPrompt.Triggered:Connect(function() open('summon') end);map.INVENTARIOConsole.ProximityPrompt.Triggered:Connect(function() open('inventory') end);map.BATALHAConsole.ProximityPrompt.Triggered:Connect(function() modal.Visible=false;event:FireServer('battle') end)
local back=button(gui,'LOBBY',UDim2.fromOffset(90,32),UDim2.new(1,-100,0,12),function() event:FireServer('lobby') end)
local toast=frame(gui,UDim2.fromScale(.65,.12),UDim2.fromScale(.175,.69),panel);toast.Visible=false;toast.ZIndex=10;local message=label(toast,'',UDim2.fromScale(1,1),UDim2.new(),14);message.ZIndex=11;local serial=0
event.OnClientEvent:Connect(function(s) serial+=1;local id=serial;message.Text=s;toast.Visible=true;task.delay(4,function() if serial==id then toast.Visible=false end end) end)
local combatBar=frame(gui,UDim2.fromOffset(210,76),UDim2.new(1,-220,1,-100));local swordIndex=1;local swordNames={'Volt Edge','Inferno','Glacier','Void Reaper','Dragon Slayer','Shadow Reaper','Abyss Breaker','Twin Dragon God','Reality Eater','Genesis'}
button(combatBar,'CORTE',UDim2.fromOffset(65,34),UDim2.fromOffset(3,3),function() event:FireServer('slash') end,accent)
button(combatBar,'DASH',UDim2.fromOffset(65,34),UDim2.fromOffset(72,3),function() event:FireServer('dash') end)
local ultButton=button(combatBar,'ULT',UDim2.fromOffset(65,34),UDim2.fromOffset(141,3),function() event:FireServer('ultimate') end)
local swordButton=button(combatBar,'ESPADA',UDim2.new(1,-6,0,30),UDim2.fromOffset(3,42),function() swordIndex=swordIndex%#swordNames+1;event:FireServer('sword',swordNames[swordIndex]) end)
local equipButton=button(nav,'ESPADA',UDim2.new(1,-12,0,38),UDim2.fromOffset(6,138),function() swordIndex=swordIndex%#swordNames+1;event:FireServer('sword',swordNames[swordIndex]) end);nav.Size=UDim2.fromOffset(114,182)
map.RAIDConsole.ProximityPrompt.Triggered:Connect(function() event:FireServer('raid') end)
nav.Size=UDim2.fromOffset(114,226)
button(nav,'RESET',UDim2.new(1,-12,0,38),UDim2.fromOffset(6,182),function() clear();modal.Visible=true;title.Text='CONFIRMAR RESET';local level=p:GetAttribute('Level') or 1;local cap=p:GetAttribute('MaxLevel') or 100;local resets=p:GetAttribute('Resets') or 0;local allowed=level>=cap and resets<100 and not p:GetAttribute('AcademyInBattle');label(body,'NV '..level..'/'..cap..' | RESETS '..resets..'/100\nPerde nivel, XP, gemas e maestria. Mantem armas e herois.',UDim2.new(1,-8,0,90),UDim2.new(),15);button(body,allowed and 'CONFIRMAR RESET' or 'RESET INDISPONIVEL',UDim2.new(1,-8,0,44),UDim2.new(),function() if allowed and not p:GetAttribute('AcademyInBattle') then event:FireServer('reset');modal.Visible=false end end) end)
local function openCodes()
 clear();modal.Visible=true;title.Text='RESGATAR CODIGO';local entry=make('TextBox',body,{Size=UDim2.new(1,-8,0,52),BackgroundColor3=panel,TextColor3=white,PlaceholderText='Digite o codigo',Text='',ClearTextOnFocus=false,TextSize=18,ZIndex=7});round(entry,8)
 local b=button(body,'RESGATAR',UDim2.new(1,-8,0,44),UDim2.new(),function() event:FireServer('code',entry.Text) end,accent);b.ZIndex=7
end
local function openEvolution()
 clear();modal.Visible=true;title.Text='EVOLUTION CHAMBER';local f=label(body,'Fragmentos: '..(p:GetAttribute('Fragments') or 0),UDim2.new(1,-8,0,32),UDim2.new(),16);f.ZIndex=7
 for _,n in ipairs(names) do if p:GetAttribute('Own_'..n) then
 local stage=p:GetAttribute('Evolution_'..n) or 0;local level=p:GetAttribute('HeroLevel_'..n) or 1;local req=({50,100,250,500,1000})[stage+1]
 local card=frame(body,UDim2.new(1,-8,0,100),UDim2.new(),panel);card.ZIndex=7
 local info=label(card,n..' | NV '..level..' | EVO '..stage..'\n'..(req and ('NV '..req..' / '..1000*(stage+1)..' gemas / '..10*(stage+1)..' fragmentos') or 'MAX'),UDim2.fromScale(1,.6),UDim2.new(),14);info.ZIndex=8
 local b=button(card,'EVOLUIR',UDim2.fromScale(.6,.32),UDim2.fromScale(.2,.64),function() event:FireServer('evolve',n) end,accent);b.ZIndex=8
 end end
end
nav.Size=UDim2.fromOffset(114,314);nav.Position=UDim2.fromScale(.015,.15)
button(nav,'CODIGOS',UDim2.new(1,-12,0,38),UDim2.fromOffset(6,226),openCodes)
button(nav,'EVOLUCAO',UDim2.new(1,-12,0,38),UDim2.fromOffset(6,270),openEvolution)
map.EVOLUTIONConsole.ProximityPrompt.Triggered:Connect(openEvolution)
local input=game:GetService('UserInputService');input.InputBegan:Connect(function(k,used) if used then return end;if k.KeyCode==Enum.KeyCode.Q then event:FireServer('dash') elseif k.KeyCode==Enum.KeyCode.Z then event:FireServer('ultimate') elseif k.KeyCode==Enum.KeyCode.F then event:FireServer('slash') end end)
local function bindChar(char) char.ChildAdded:Connect(function(a) if a:IsA('Tool') and a:GetAttribute('AcademySword') then a.Activated:Connect(function() event:FireServer('slash') end) end end) end
p.CharacterAdded:Connect(bindChar);if p.Character then bindChar(p.Character) end
while task.wait(.2) do
 local cd=math.max(0,math.ceil((p:GetAttribute("SkillReady") or 0)-workspace:GetServerTimeNow()));ultButton.Text=cd>0 and tostring(cd).."s" or "Z / SKILL"
 local root=p.Character and p.Character:FindFirstChild('HumanoidRootPart');local battle=p:GetAttribute('AcademyInBattle')==true;combatBar.Visible=battle==true;swordButton.Text=(p:GetAttribute("Sword") or "ESPADA").." | NV "..(p:GetAttribute("Level") or 1);equipButton.Text="ESPADA | NV "..(p:GetAttribute("Level") or 1);bar.Visible=battle==true;actions.Visible=battle==true;nav.Visible=not battle;back.Visible=battle==true
 for i,n in ipairs(names) do local equipped=p:GetAttribute('Equip_'..n)==true;slots[n].Visible=equipped;slots[n].BackgroundColor3=selected==n and accent or panel;if cards[n] then cards[n].Text=equipped and 'EQUIPADO' or p:GetAttribute('Own_'..n) and 'EQUIPAR' or 'BLOQUEADO' end end
 if not p:GetAttribute('Equip_'..selected) then for _,n in ipairs(names) do if p:GetAttribute('Equip_'..n) then selected=n;break end end end
 pick.Text='LOCAL '..pad;stats.Text='MOEDAS '..(p:GetAttribute('Cash') or 0)..'    |    GEMAS '..(p:GetAttribute('Gems') or 0);status.Text='NV '..(p:GetAttribute('Level') or 1)..'/'..(p:GetAttribute('MaxLevel') or 100)..' | R '..(p:GetAttribute('Resets') or 0)..' | M '..(p:GetAttribute('Mastery') or 0)..' | ONDA '..state.Wave.Value..'/20  |  BASE '..state.Base.Value..'  |  '..state.Status.Value
end
]==]
print('Hero Academy Awakening V9.9 teste incremental instalado. Pressione Play para testar.')

local RF=game:GetService('ReplicatedFirst')
assert(not RF:FindFirstChild('AcademyLoading'),'Loading ja instalado')
local loading=Instance.new('LocalScript',RF);loading.Name='AcademyLoading';loading.Source=[==[
local P=game:GetService('Players');local RF=game:GetService('ReplicatedFirst');local TS=game:GetService('TweenService');local CP=game:GetService('ContentProvider');local p=P.LocalPlayer;local pg=p:WaitForChild('PlayerGui')
local function make(c,parent,props) local o=Instance.new(c);for k,v in pairs(props) do o[k]=v end;o.Parent=parent;return o end
local gui=make('ScreenGui',pg,{Name='AcademyLoadingScreen',IgnoreGuiInset=true,DisplayOrder=1000,ResetOnSpawn=false})
local bg=make('Frame',gui,{Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.fromRGB(12,24,43),ClipsDescendants=true})
make('UIGradient',bg,{Color=ColorSequence.new(Color3.fromRGB(8,23,45),Color3.fromRGB(24,93,101)),Rotation=25})
for i=1,12 do make('Frame',bg,{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(i/10-.1,.48),Size=UDim2.fromScale(.035,2),Rotation=32,BorderSizePixel=0,BackgroundColor3=Color3.fromRGB(95,224,191),BackgroundTransparency=.94}) end
local function text(t,pos,size,color,font) return make('TextLabel',bg,{Text=t,Position=pos,Size=size,BackgroundTransparency=1,TextColor3=color,Font=font or Enum.Font.GothamBold,TextScaled=true}) end
local white=Color3.fromRGB(245,248,250);local gold=Color3.fromRGB(255,211,65)
text('ACADEMIA DE HERÓIS  /  01',UDim2.fromScale(.08,.12),UDim2.fromScale(.84,.045),gold)
text('HERO ACADEMY',UDim2.fromScale(.06,.24),UDim2.fromScale(.88,.19),white,Enum.Font.GothamBlack)
text('A W A K E N I N G',UDim2.fromScale(.12,.43),UDim2.fromScale(.76,.07),gold)
local status=text('Conectando à academia...',UDim2.fromScale(.12,.65),UDim2.fromScale(.76,.05),white)
local track=make('Frame',bg,{Position=UDim2.fromScale(.12,.73),Size=UDim2.fromScale(.76,.014),BackgroundColor3=Color3.fromRGB(53,73,88),BorderSizePixel=0})
local fill=make('Frame',track,{Size=UDim2.fromScale(0,1),BackgroundColor3=gold,BorderSizePixel=0})
local skip=make('TextButton',bg,{Position=UDim2.fromScale(.75,.83),Size=UDim2.fromScale(.21,.095),BackgroundColor3=Color3.fromRGB(45,62,76),Text='AGUARDE',TextColor3=white,TextScaled=true,Font=Enum.Font.GothamBold,AutoButtonColor=false,Selectable=true})
make('UICorner',skip,{CornerRadius=UDim.new(0,6)})
RF:RemoveDefaultLoadingScreen()
local ready=false;local closed=false;local finished=false
local function close() if not ready or closed then return end;closed=true;gui:Destroy() end
skip.Activated:Connect(close)
local started=os.clock()
repeat
 task.wait(.1)
 local elapsed=os.clock()-started
 if elapsed>15 then status.Text='Aguardando dados do servidor...' end
 if elapsed>45 then
  status.Text='Falha ao carregar. Reconecte ao jogo.'
  skip.Text='SAIR';skip.AutoButtonColor=true
  skip.Activated:Connect(function() p:Kick('Carregamento expirado. Entre novamente.') end)
  return
 end
until p:GetAttribute('AcademyDataReady')==true and game:IsLoaded()
ready=true;skip.Text='PULAR »';skip.BackgroundColor3=Color3.fromRGB(15,122,104);skip.AutoButtonColor=true
if game:GetService('UserInputService').GamepadEnabled then game:GetService('GuiService').SelectedObject=skip end
local assets={};local models=game.ReplicatedStorage:FindFirstChild('AcademySwordModels');if models then for _,a in ipairs(models:GetDescendants()) do if a:IsA('MeshPart') or a:IsA('SpecialMesh') or a:IsA('Decal') or a:IsA('Texture') then table.insert(assets,a) end end end
local done=0;status.Text='Preparando equipamentos...'
task.spawn(function() for _,a in ipairs(assets) do if closed then return end;pcall(function() CP:PreloadAsync({a}) end);done+=1;if not closed then fill.Size=UDim2.fromScale(done/math.max(1,#assets),1);status.Text=string.format('Equipamentos: %d%%',math.floor(done/math.max(1,#assets)*100)) end end;finished=true end)
local deadline=os.clock()+8
repeat task.wait(.1) until closed or finished or os.clock()>=deadline
if not closed then if finished then fill.Size=UDim2.fromScale(1,1);status.Text='Academia pronta!' else status.Text='Equipamentos restantes carregarao durante o jogo.' end;task.wait(.6);close() end
]==]
print('Tela de carregamento instalada.')
