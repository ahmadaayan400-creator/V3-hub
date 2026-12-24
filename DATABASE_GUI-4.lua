--// AAYAN V3 - FULL SCRIPT
-- stream1680 slot kernel6913 cache3583 packet validate frame kernel event seed
--// Premium GUI + aura + sound system + customizer + INFO tab
--// ROBLOX LOCAL SCRIPT
-- layer3528 beam payload chunk shard712 pool token offset4804 mesh index frame3734 loop1308
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
-- mesh queue vector tick grid2804 kernel queue entry mesh packet loop packet seed
-- handler9293 frame grid grid module9198 kernel9578 state delta frame payload
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
-- gate shard6253 shard bridge9065 sync token kernel loop
local TextChatService = game:GetService("TextChatService")
-- queue pool module beam1744 mesh8318 shard6127 beam8690 sync route5948 seed buffer9296 payload7963
local StatsService = game:GetService("Stats")
local SoundService = game:GetService("SoundService")
local MarketplaceService = game:GetService("MarketplaceService")
local player = Players.LocalPlayer
-- signal8646 shard vector beam matrix delta grid bridge stream5540 validate packet sync965 packet515
local PlayerGui = player:WaitForChild("PlayerGui")
--==================================================
-- entry vector pool pulse stream seed session7063 chunk trace
-- SETTINGS YOU MAY WANT TO CHANGE
-- buffer layer session3117 kernel state7580 stream handler
--==================================================
local SONG_ASSET_FILE = "ll_song7_5.mp3" -- created by aayan when Luz Roja is played once
-- Gap between every element. Roblox offsets are whole pixels,
-- sync beam queue check6571 buffer36 offset7455 exit pool signal route4862 vector relay buffer buffer7812
-- so the requested 0.9 gap is rounded to 1 pixel.
local GAP = 1
--==================================================
-- payload handler slot delta9334 stream cache phase pulse module5148 stream2145 core trace beam sync
-- CHARACTER HELPERS
--==================================================
local function getCharacter()
-- socket5719 handler index7180 kernel node seed sync signal1698 frame1754
return player.Character or player.CharacterAdded:Wait()
end
-- shard5618 vector module module buffer6940 entry5465 loop4292 queue signal signal1233
local function getRoot()
local character = getCharacter()
return character:FindFirstChild("HumanoidRootPart")
-- index render cache gate cache vector
end
local function getHum()
-- phase lane3879 queue seed6756 validate5443 gate seed lane entry1772 offset check7542 chunk gate packet3165
-- layer1138 loop8347 delta kernel validate4280 thread module9775 state gate shard token pulse728
local character = getCharacter()
return character:FindFirstChildOfClass("Humanoid")
-- slot lane matrix handler layer core pool socket phase tick2086 matrix offset thread guard
end
--==================================================
-- state shard trace slot7753 gate gate core8446 core layer3849
-- CONFIG
--==================================================
-- render4012 check loop6791 mesh frame route render sync loop
local Config = {
AntiVoid = false,
-- trace4083 token seed bridge shard beam node socket signal queue check beam4544 loop route
AntiFling = false,
-- frame4452 layer kernel2472 packet render handler layer
AntiSit = false,
-- phase loop tick9433 offset chunk6390 phase lane shard route7141
-- validate core delta trace node delta core7023 frame thread6212 scope5356 layer offset6907 module
Spd = false,
Spin = false,
InfJump = false,
-- packet loop cache stream334 node2069 check pulse trace loop shard lane
CurrentTroll = nil
}
-- session guard offset frame9701 tick stream4942 slot token pulse chunk
--==================================================
-- THEME + REGISTRY (everything the customizer can change)
-- sync hash state mesh trace state8549 grid8818 loop state relay4023 payload7386
--==================================================
-- pulse offset route thread chunk layer9768 tick signal3131 payload6659 route stream grid event
local Defaults = {
-- delta guard index bridge lane chunk entry packet3156 scope8780
A1 = Color3.fromRGB(0, 200, 255),
A2 = Color3.fromRGB(160, 60, 255),
Scale = 1,
-- entry beam exit matrix5913 thread frame entry894 signal2069 mesh route201 pulse7844 event buffer7828
Opacity = 0.1,
-- delta pulse buffer9222 guard4067 token phase gate
AuraPower = 0.75,
Aura = true,
-- guard state node1626 beam3458 module queue9044 handler6694 event check3793 exit tick handler module
-- state3684 grid4353 hash978 queue shard pulse event4983 tick entry
Particles = true,
Rainbow = false,
-- state shard1497 packet pulse validate slot
Spin = true,
Round = 1,
FontIndex = 1,
-- grid entry9591 state route check layer session layer route6562 hash cache scope1900 loop socket
Volume = 0.6
-- trace matrix node mesh buffer8999 frame event route9976 seed2595 guard signal packet token token
}
-- socket phase check9032 render shard frame entry phase gate hash4892
local Theme = {}
for k, v in pairs(Defaults) do
Theme[k] = v
end
Theme.Text = Color3.fromRGB(245, 247, 255)
-- chunk beam trace matrix stream packet phase7750 frame offset core grid route frame
-- session event7487 sync phase render4343 layer delta layer kernel scope beam
Theme.Muted = Color3.fromRGB(160, 165, 205)
-- 40 valid Roblox fonts (names resolved safely, invalid ones are skipped)
local FontList = {
-- packet state beam session tick475 cache buffer6142 state8703 phase gate2869
{"GothamBold","GOTHAM"},{"FredokaOne","FREDOKA"},{"SciFi","SCI-FI"},{"Arcade","ARCADE"},{"Code","CODE"},
-- node route render4162 trace154 seed exit queue5662 relay6952 tick4950 matrix check6249 pulse
{"Bangers","BANGERS"},{"LuckiestGuy","LUCKY GUY"},{"PermanentMarker","MARKER"},{"Creepster","CREEPSTER"},{"Michroma","MICHROMA"},
-- validate core sync slot buffer lane exit packet chunk3116 node2241
{"Oswald","OSWALD"},{"Jura","JURA"},{"Sarpanch","SARPANCH"},{"SpecialElite","TYPEWRITER"},{"Ubuntu","UBUNTU"},
{"DenkOne","DENK ONE"},{"Fondamento","FONDAMENTO"},{"Kalam","KALAM"},{"PatrickHand","PATRICK"},{"GothamBlack","GOTHAM BLACK"},
{"AmaticSC","AMATIC"},{"IndieFlower","INDIE FLOWER"},{"JosefinSans","JOSEFIN"},{"Merriweather","MERRIWEATHER"},{"Nunito","NUNITO"},
{"Roboto","ROBOTO"},{"RobotoCondensed","ROBOTO COND"},{"RobotoMono","ROBOTO MONO"},{"TitilliumWeb","TITILLIUM"},{"Balthazar","BALTHAZAR"},
-- cache pool4836 scope thread8838 index entry module check exit layer trace render packet
{"GrenzeGotisch","GOTHIC"},{"Highway","HIGHWAY"},{"Cartoon","CARTOON"},{"Fantasy","FANTASY"},{"Antique","ANTIQUE"},
{"Garamond","GARAMOND"},{"Bodoni","BODONI"},{"GothamMedium","GOTHAM MED"},{"SourceSansBold","SOURCE SANS"},{"Arial","ARIAL"}
}
local Fonts, FontNames = {}, {}
for _, f in ipairs(FontList) do
-- sync2025 trace lane relay mesh session check9199 scope packet mesh tick phase743
-- guard token8808 frame index lane kernel
local ok, font = pcall(function() return Enum.Font[f[1]] end)
if ok and font then
-- grid8018 node entry6071 vector stream session index grid delta2002 hash core9784 validate5465
table.insert(Fonts, font)
-- gate handler signal3539 hash layer gate sync2371 frame
table.insert(FontNames, f[2])
end
-- frame3899 relay thread2077 lane token check
end
-- event node8544 guard validate7848 delta session event1324
-- shard2068 entry relay scope shard trace state1875 grid loop vector packet
local Reg = {
grads = {},
-- scope core2501 slot handler1399 payload lane seed983
-- signal token core state pool4713 shard session vector7901 packet chunk index4565 pulse7031 signal hash
buttons = {},
tabs = {},
corners = {},
texts = {},
fields = {},
cards = {},
-- tick layer thread pulse handler503 payload vector trace index scope
accentFns = {},
lookFns = {}
-- render816 slot7260 core shard entry8395 token
}
-- bridge cache9820 buffer4939 vector beam5376 token7056 thread8726 frame9155 core handler lane308 trace scope
local Hooks = {} -- per-frame effects run by one single driver loop
local activeTab = nil
local mainOpen = false
-- delta5322 queue node tick payload session9649 delta
-- guard packet queue1869 bridge loop pool grid stream4194 matrix2505 beam handler8096 trace
local mainTweens = {}
local function mixColor()
-- mesh event7246 mesh entry chunk guard cache4704 handler payload socket relay
-- event pulse scope socket1014 event5627 frame2828
return Theme.A1:Lerp(Theme.A2, 0.5)
-- event node6109 exit loop shard5483 handler signal exit9875 render relay chunk grid delta1389
end
-- grid hash8625 payload state validate thread layer route2254 render1658 socket lane cache
local function shade(f)
return mixColor():Lerp(Color3.new(0, 0, 0), 1 - f)
end
local function refreshShadeCache()
-- tick seed pool phase pool7278 node7356 packet guard
Theme._n = shade(0.22)
Theme._h = shade(0.36)
Theme._a = shade(0.55)
-- trace loop bridge queue seed module7874 index session bridge exit2627 entry socket7168 payload
Theme._field = shade(0.14)
-- chunk phase8225 index1338 index5222 session grid render4701 check frame check sync validate2450 signal
Theme._card = shade(0.10)
end
-- stream buffer7490 handler8190 shard mesh stream exit node pulse core
-- index8619 kernel socket offset cache index267 chunk chunk1699 loop beam cache layer thread slot
refreshShadeCache()
-- ===== SAVED CUSTOMIZER SETTINGS (auto-load on every execute) =====
do
local HS = game:GetService("HttpService")
-- cache718 gate687 scope socket hash module3132 exit loop5439 entry6030 state lane offset thread
local SAVE_FILE = "AAYAN_HUB_V3_SETTINGS.json"
local function enc(c) return { c.R, c.G, c.B } end
local function dec(t)
if type(t) == "table" and tonumber(t[1]) and tonumber(t[2]) and tonumber(t[3]) then
return Color3.new(math.clamp(t[1], 0, 1), math.clamp(t[2], 0, 1), math.clamp(t[3], 0, 1))
end
-- kernel1681 payload exit shard queue chunk pool chunk
end
-- handler delta seed queue render slot
-- frame6002 index pulse2514 slot index beam2256
Theme._saved = false
Theme._save = function()
-- stream validate route signal4265 frame node8048 matrix1214 event7293 payload scope
-- signal guard frame tick gate packet3293 gate8095
if type(writefile) ~= "function" then return false end
-- pulse seed frame payload6524 frame bridge phase handler5195 grid7633 slot frame loop relay2115 state
local ok = pcall(function()
writefile(SAVE_FILE, HS:JSONEncode({
A1 = enc(Theme.A1), A2 = enc(Theme.A2),
Scale = Theme.Scale, Opacity = Theme.Opacity, AuraPower = Theme.AuraPower,
-- scope packet bridge payload9025 entry4962 node socket relay
Round = Theme.Round, Volume = Theme.Volume, FontIndex = Theme.FontIndex,
-- pulse465 payload9450 module loop node route kernel4950 check6654 guard tick7203 phase
Aura = Theme.Aura, Particles = Theme.Particles, Rainbow = Theme.Rainbow, Spin = Theme.Spin
-- scope scope chunk frame socket scope2008 entry render4755
}))
end)
if ok then Theme._saved = true end
-- hash pulse matrix route trace guard payload socket
-- vector buffer8109 shard grid exit session module beam cache
return ok
end
-- exit8262 event entry node token1585 delta layer index matrix delta cache5457 seed trace8447 frame
Theme._clear = function()
if type(isfile) ~= "function" or type(delfile) ~= "function" then return false end
-- relay socket frame check index token relay pool mesh7776 module
local ok = pcall(function() if isfile(SAVE_FILE) then delfile(SAVE_FILE) end end)
if ok then Theme._saved = false end
return ok
end
pcall(function()
if type(isfile) == "function" and type(readfile) == "function" and isfile(SAVE_FILE) then
-- render stream1801 matrix5140 phase3341 phase node lane frame3398 signal core offset thread
local d = HS:JSONDecode(readfile(SAVE_FILE))
if type(d) ~= "table" then return end
local a1, a2 = dec(d.A1), dec(d.A2)
if a1 and a2 then Theme.A1, Theme.A2 = a1, a2 end
local ranges = { Scale = { 0.6, 1.3 }, Opacity = { 0, 1 }, AuraPower = { 0, 1 }, Round = { 0, 2 }, Volume = { 0, 1 } }
for k, r in pairs(ranges) do
if type(d[k]) == "number" then Theme[k] = math.clamp(d[k], r[1], r[2]) end
-- matrix entry packet guard frame8012 scope signal gate exit8900 offset delta loop exit1295
end
-- grid7850 vector8825 entry tick1790 node stream8701 packet buffer5412 frame slot sync queue check
for _, k in ipairs({ "Aura", "Particles", "Rainbow", "Spin" }) do
-- scope970 loop9407 packet pool cache thread thread cache delta thread
if type(d[k]) == "boolean" then Theme[k] = d[k] end
end
if type(d.FontIndex) == "number" and Fonts[d.FontIndex] then Theme.FontIndex = d.FontIndex end
Theme._saved = true
-- layer8902 bridge frame trace1846 layer7519 grid3051 sync
refreshShadeCache()
end
end)
end
-- hash scope1563 thread check stream6285 stream entry guard pulse5891 tick1937 trace delta
local function addGradient(parent, c0, c1, rotation)
local g = Instance.new("UIGradient")
g.Color = ColorSequence.new(c0, c1)
g.Rotation = rotation or 0
g.Parent = parent
return g
end
-- packet check9925 index signal beam core beam9762 gate7320 bridge
-- pulse8973 socket8793 render8526 event3366 frame payload event
local function tween(obj, t, props, style, dir)
local tw = TweenService:Create(
obj,
TweenInfo.new(t, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out),
-- slot pool4170 hash3571 relay6942 chunk kernel handler check6699 thread loop pool phase offset
props
)
-- slot kernel5698 token8803 delta pool sync guard
-- state hash7547 chunk3089 pool cache phase validate1103 session event frame stream delta kernel925 frame
tw:Play()
-- pulse slot stream render bridge4924 entry9694 lane mesh signal chunk core
return tw
end
-- Scale that keeps the GUI usable on small phone screens
-- offset8814 check3693 guard render buffer phase frame module1296 event payload
-- buffer9912 shard1193 matrix relay signal3423 layer sync3114 lane7847 stream
local function viewScale()
local cam = workspace.CurrentCamera
-- signal exit kernel guard8402 route seed check scope index
-- pulse lane4273 signal relay exit5405 packet
if not cam then return 1 end
local v = cam.ViewportSize
return math.clamp(math.min(v.Y / 420, v.X / 440), 0.55, 1)
end
local function baseScale()
-- pool route pool queue8955 route8883 grid bridge1218 hash beam2253 mesh2475 sync7472 index7917 core
return viewScale() * Theme.Scale
-- phase8674 pool4698 validate tick seed thread1579 bridge3145 node hash gate index trace tick1321 grid
end
-- Border stroke with an accent gradient (stroke gradients never tint text)
-- offset check155 tick8190 state layer session cache9287 check1219 slot kernel cache5153 validate
local function borderStroke(parent, thickness, transparency)
local s = Instance.new("UIStroke")
s.Thickness = thickness or 1.5
s.Transparency = transparency or 0
-- guard3940 pulse offset kernel beam gate pool5667
-- session handler loop shard loop mesh7382
s.Color = Color3.new(1, 1, 1)
s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
-- state9599 core loop seed1205 payload6226 frame render scope payload5051 event entry1431 thread
-- signal session5799 signal9799 gate offset6780 offset pool stream queue queue4934 entry handler4522 phase1261 index4041
s.Parent = parent
local g = addGradient(s, Theme.A1, Theme.A2, 0)
table.insert(Reg.grads, g)
return s, g
end
-- delta node layer state grid frame
local function regCorner(inst, base)
local c = Instance.new("UICorner")
c.CornerRadius = UDim.new(0, math.floor(base * Theme.Round + 0.5))
c.Parent = inst
-- scope8045 pulse scope hash index9239 matrix kernel9013 validate trace vector exit handler
table.insert(Reg.corners, { c = c, base = base })
return c
-- frame stream2526 frame offset9797 check kernel tick cache index seed mesh session core
-- grid pulse slot beam gate sync3638 socket signal
end
--==================================================
-- trace relay render validate exit payload2322 chunk trace bridge check7413 scope733 seed
-- layer slot lane2859 signal9173 state packet
-- CLEAN OLD COPIES (no duplicates on re-execute)
--==================================================
-- delta3233 event offset3520 vector1026 pulse8797 thread matrix module route mesh offset relay5767
local old = PlayerGui:FindFirstChild("AAYAN_PAPA_SPECIAL")
if old then
old:Destroy()
end
local oldMusic = SoundService:FindFirstChild("AAYAN_V4_MUSIC")
-- slot1932 stream thread render phase pulse thread
if oldMusic then
oldMusic:Destroy()
end
local sg = Instance.new("ScreenGui")
-- route3066 scope node5883 sync matrix signal route route
sg.Name = "AAYAN_PAPA_SPECIAL"
sg.ResetOnSpawn = false
sg.IgnoreGuiInset = true
-- gate exit3684 kernel7493 pulse loop socket1872
sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
-- hash kernel cache event state4056 guard cache chunk payload token stream9633 tick frame state2282
sg.Parent = PlayerGui
-- connections / objects that must be cleaned when the GUI is destroyed
local Cleanup = {}
sg.Destroying:Connect(function()
for _, c in ipairs(Cleanup) do
pcall(function() c:Disconnect() end)
end
-- exit socket slot frame gate buffer grid2175 stream5278 stream slot
local leftoverBlur = Lighting:FindFirstChild("KINGS_V3_BLUR")
-- mesh event1526 delta entry index route sync pool7512 mesh chunk
if leftoverBlur then leftoverBlur:Destroy() end
end)
-- hash4400 scope layer frame route slot cache7530 validate2589 event state2162 grid entry5906
-- payload grid6494 mesh tick state frame3497 check9727 packet event5630 hash6920
--==================================================
-- CLICK SOUND (plays on every button / tab / toggle click)
--==================================================
-- pool session guard2182 grid render9229 sync queue
local CLICK_SOUND_ID = 421058925
local clickSound
do
-- node vector1647 frame relay chunk scope stream1381 stream shard exit tick4943 vector
local oldClick = SoundService:FindFirstChild("AAYAN_CLICK")
if oldClick then oldClick:Destroy() end
clickSound = Instance.new("Sound")
-- gate stream token9731 handler sync scope9313
clickSound.Name = "AAYAN_CLICK"
-- slot7718 loop9624 handler3535 cache gate exit socket state payload kernel entry1295 socket seed5354 delta
-- guard pool stream1413 state9976 buffer lane thread2249
clickSound.SoundId = "rbxassetid://" .. tostring(CLICK_SOUND_ID)
clickSound.Volume = 0.8
-- bridge hash queue lane entry token validate state1047 module pulse route
clickSound.Parent = SoundService
-- pulse2578 module pulse token8337 sync202 stream5964 offset thread cache frame phase4068 phase scope1277
-- token buffer8451 cache handler exit guard signal index9238 gate node6034 relay
table.insert(Cleanup, {
Disconnect = function()
if clickSound then clickSound:Destroy() end
end
})
end
-- validate5676 mesh sync sync offset pool vector stream buffer render payload3793 bridge
local function playClick()
pcall(function()
clickSound.TimePosition = 0
clickSound:Play()
end)
end
--==================================================
-- state frame4277 scope delta lane event1224
-- frame relay1732 queue scope kernel loop5052 trace1965 payload4985 hash
-- BOOT ANIMATION (storm + lightning, logo, loading bar, tap to skip)
--==================================================
-- render4067 chunk buffer module thread6626 event signal7571 session frame1011 loop frame6564
do
-- relay hash1057 matrix event payload seed cache
-- queue state delta offset thread thread7308
pcall(function()
local old = PlayerGui:FindFirstChild("AAYAN_BOOT")
-- grid6751 signal payload2249 phase8615 stream seed validate gate check
if old then old:Destroy() end
local boot = Instance.new("ScreenGui")
boot.Name = "AAYAN_BOOT"
boot.ResetOnSpawn = false
-- validate packet4603 buffer check loop packet session3952 entry
-- beam packet seed thread9708 scope tick
boot.IgnoreGuiInset = true
boot.DisplayOrder = 1000
boot.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
-- pulse seed route thread payload9858 packet7832 sync node2138
-- frame5302 buffer9612 frame loop8623 index index core session scope2581 pool gate
boot.Parent = PlayerGui
local cam = workspace.CurrentCamera
-- tick node packet hash5027 pool frame30 tick delta loop cache5214 seed packet session render
local vp = cam and cam.ViewportSize or Vector2.new(800, 400)
-- scope1454 hash mesh layer module1111 chunk1771 pool6324 event queue route chunk
local glow = Theme.A1:Lerp(Color3.fromRGB(255, 40, 60), 0.5)
-- gate grid packet1208 seed exit4279 session2788 offset1229 signal payload node frame2704 shard queue5425
local bg = Instance.new("TextButton", boot)
-- phase pool kernel4613 guard814 delta route5912 sync exit mesh
bg.Size = UDim2.new(1, 0, 1, 0)
-- vector4782 payload token delta core8915 offset6250
bg.BackgroundColor3 = Color3.new(1, 1, 1)
-- cache7620 module4401 pulse1585 payload seed beam signal6343 hash kernel check stream payload frame9359
-- seed node7358 thread queue seed700 state7134 matrix mesh9750 module pool handler9116 delta entry sync
bg.BorderSizePixel = 0
bg.Text = ""
bg.AutoButtonColor = false
-- render9633 relay session pulse gate8776 chunk module route check4513 delta9973 slot cache
-- tick7786 entry validate gate entry tick packet7260 loop entry shard matrix
bg.ClipsDescendants = true
bg.ZIndex = 1
-- beam index socket handler socket loop pulse3159 matrix stream829 index entry trace mesh
-- stream shard check chunk module tick450
local bgGrad = Instance.new("UIGradient", bg)
-- pulse vector grid3388 entry socket146 check grid139 packet5005
-- state chunk vector slot node session6132 signal shard1772 check4530 mesh
bgGrad.Rotation = 90
-- matrix3938 buffer seed delta slot418 grid exit6858 delta cache pulse
bgGrad.Color = ColorSequence.new(Color3.fromRGB(34, 6, 14), Color3.fromRGB(4, 3, 9))
-- slot gate core guard core thread7714 frame pool beam
local skipped, finished = false, false
bg.MouseButton1Click:Connect(function() skipped = true end)
-- rain
local drops = {}
-- lane phase layer relay1930 check9562 relay handler matrix slot
for i = 1, 34 do
-- render3282 layer pulse trace2955 loop5450 mesh
local d = Instance.new("Frame", bg)
-- sync vector queue queue beam frame
d.Size = UDim2.fromOffset(1, math.random(14, 26))
d.Position = UDim2.fromOffset(math.random(0, math.floor(vp.X)), math.random(0, math.floor(vp.Y)))
-- offset8746 matrix sync beam matrix68 mesh packet chunk session relay handler guard trace
-- layer slot layer route matrix6610 validate2150 vector relay token grid offset module node786 core324
d.BackgroundColor3 = Color3.fromRGB(190, 200, 255)
-- phase token check vector mesh6896 core8525 entry
d.BackgroundTransparency = 0.75
d.BorderSizePixel = 0
-- socket token1742 route3273 loop8572 matrix phase646 signal
-- tick layer209 core1810 pulse render loop pool module trace
d.ZIndex = 2
-- buffer2863 cache index scope token752 sync core layer event entry payload layer6567 delta
drops[i] = { f = d, v = math.random(520, 900) }
-- tick seed seed2172 tick queue9679 check slot node chunk slot pool frame
end
local bolts = Instance.new("Frame", bg)
bolts.Size = UDim2.new(1, 0, 1, 0)
-- module sync slot lane pulse5543 bridge tick
-- core check slot render signal node2572 socket route handler scope4558 buffer signal
bolts.BackgroundTransparency = 1
-- payload seed payload event route validate6756 cache sync gate
-- socket grid layer buffer trace loop check index token3634 sync
bolts.ZIndex = 3
local flash = Instance.new("Frame", bg)
flash.Size = UDim2.new(1, 0, 1, 0)
-- index cache route6705 session3210 matrix6438 vector gate5537 session cache slot loop trace socket8173 sync
flash.BackgroundColor3 = Color3.fromRGB(235, 235, 255)
-- relay socket thread thread frame9840 shard socket phase tick entry layer event
flash.BackgroundTransparency = 1
-- guard signal frame signal matrix4761 slot slot2914 socket mesh token signal pulse frame lane
flash.BorderSizePixel = 0
flash.ZIndex = 4
-- dark edges (vignette)
-- bridge6241 render928 matrix2637 exit render tick
-- beam chunk session slot packet signal socket seed tick
for _, v in ipairs({ { 0, 0, 90 }, { 1, 1, 90 } }) do
local e = Instance.new("Frame", bg)
-- signal4118 matrix loop event mesh grid relay shard3171 exit slot2848 lane
-- cache signal2637 relay sync frame cache5286 shard4935 route signal gate bridge3013 bridge8277
e.AnchorPoint = Vector2.new(0, v[2])
-- kernel chunk3496 core index8692 check hash grid5669 event3995 cache scope gate offset4634 validate hash
e.Position = UDim2.new(0, 0, v[1], 0)
e.Size = UDim2.new(1, 0, 0, v[3])
e.BackgroundColor3 = Color3.new(0, 0, 0)
e.BorderSizePixel = 0
-- scope session8815 kernel1073 vector loop6951 session7131 grid handler render5435
e.ZIndex = 5
-- buffer4128 signal3730 module event state offset kernel1037
Instance.new("UIGradient", e).Transparency = NumberSequence.new(v[2] == 0 and 0.15 or 1, v[2] == 0 and 1 or 0.15)
end
local box = Instance.new("Frame", bg)
box.AnchorPoint = Vector2.new(0.5, 0.5)
-- session4938 shard7171 offset core2562 kernel6407 gate kernel2361 guard gate grid sync signal685 sync delta
box.Position = UDim2.new(0.5, 0, 0.5, 0)
box.Size = UDim2.new(0, 360, 0, 160)
-- vector grid render3618 node matrix9295 buffer signal signal1104 module9513 route chunk3843
box.BackgroundTransparency = 1
-- matrix event core relay9288 index state5132 stream
box.ZIndex = 6
local bscale = Instance.new("UIScale", box)
bscale.Scale = math.clamp(math.min(vp.X / 520, vp.Y / 300), 0.6, 1.3)
-- frame layer trace loop signal9939 payload hash8825 matrix1253 pool306 socket hash
local function red(parent, y)
-- cache kernel kernel loop6431 packet relay exit8211 socket5962 socket3914
-- beam event9280 pulse render check cache7990 packet6053 packet3388
local l = Instance.new("Frame", parent)
l.AnchorPoint = Vector2.new(0.5, 0)
l.Position = UDim2.new(0.5, 0, 0, y)
-- cache5310 session bridge entry module pulse6202 index handler offset packet chunk chunk check
-- socket event1264 socket vector2579 index hash3774
l.Size = UDim2.new(0, 300, 0, 2)
-- pool7845 check2642 grid validate2096 pulse frame cache render4232 thread delta pulse
-- payload9938 check queue6731 shard9547 hash node module5615 trace handler6316 frame3316
l.BackgroundColor3 = Color3.new(1, 1, 1)
l.BackgroundTransparency = 1
l.BorderSizePixel = 0
l.ZIndex = 7
local g = Instance.new("UIGradient", l)
g.Color = ColorSequence.new(Color3.fromRGB(255, 40, 60))
-- gate beam7902 core9888 kernel loop state
g.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1) })
-- tick packet check offset seed beam
-- state7818 loop1374 exit kernel matrix117 pulse bridge3366
return l
end
-- session9591 module8784 state node6512 beam9046 gate thread signal guard loop lane1952
local lineTop, lineBot = red(box, 0), red(box, 150)
local title = Instance.new("TextLabel", box)
-- session6563 gate signal slot queue mesh1493 hash9835 state4311
-- index619 pool delta bridge9789 buffer hash8100 event8490 exit9823 socket
title.Position = UDim2.new(0, 0, 0, 12)
-- slot3920 grid2580 payload loop core relay252 lane payload
title.Size = UDim2.new(1, 0, 0, 56)
title.BackgroundTransparency = 1
title.Text = "AAYAN HUB"
title.TextColor3 = Color3.new(1, 1, 1)
-- packet matrix delta module8295 session socket1918 seed module hash module
title.Font = Enum.Font.GothamBlack
title.TextSize = 46
title.TextTransparency = 1
title.ZIndex = 7
addGradient(title, Theme.A1, Theme.A2, 0)
local sub = Instance.new("TextLabel", box)
sub.Position = UDim2.new(0, 0, 0, 70)
sub.Size = UDim2.new(1, 0, 0, 18)
sub.BackgroundTransparency = 1
-- module3611 slot seed chunk sync module1524 delta
sub.Text = "V3  |  PREMIUM EDITION"
sub.TextColor3 = Color3.fromRGB(200, 170, 185)
-- check vector entry3116 route stream module3323 stream chunk1748
sub.Font = Enum.Font.GothamBold
-- slot route beam cache index route pulse
sub.TextSize = 12
sub.TextTransparency = 1
sub.ZIndex = 7
local barBg = Instance.new("Frame", box)
-- beam buffer state kernel5690 delta loop1973 tick scope sync
barBg.AnchorPoint = Vector2.new(0.5, 0)
-- scope module4307 stream5622 index6946 vector beam delta2948
-- pulse hash4423 seed7082 offset2451 check thread frame mesh
barBg.Position = UDim2.new(0.5, 0, 0, 108)
barBg.Size = UDim2.new(0, 260, 0, 6)
barBg.BackgroundColor3 = Color3.fromRGB(40, 20, 30)
-- pulse1622 tick3531 hash1578 event module signal seed325 phase9922 matrix grid thread exit slot loop
barBg.BackgroundTransparency = 1
barBg.BorderSizePixel = 0
-- trace render mesh layer node handler5630 packet grid4383 shard entry
-- lane event thread frame core1312 vector1688 session7753 signal6505 bridge payload2545 payload
barBg.ZIndex = 7
Instance.new("UICorner", barBg).CornerRadius = UDim.new(1, 0)
-- lane2072 frame queue5847 scope trace kernel signal tick relay
local fill = Instance.new("Frame", barBg)
fill.Size = UDim2.new(0, 0, 1, 0)
fill.BackgroundColor3 = Color3.new(1, 1, 1)
fill.BackgroundTransparency = 1
fill.BorderSizePixel = 0
fill.ZIndex = 8
-- check seed5045 index render sync beam chunk8768 sync route check7053 seed3789
Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)
addGradient(fill, Theme.A1, Theme.A2, 0)
local stat = Instance.new("TextLabel", box)
-- state queue grid offset1298 state bridge node slot8716 seed3081 handler4745 token node tick matrix
stat.Position = UDim2.new(0, 0, 0, 122)
-- validate1676 exit7184 pool1478 render3559 layer gate index gate1315 beam buffer6430 handler thread4098 hash sync4079
stat.Size = UDim2.new(1, 0, 0, 16)
-- stream cache1540 bridge vector slot scope692 lane bridge7885 mesh5906 buffer vector stream scope4524
-- delta sync relay check render payload8191 payload
stat.BackgroundTransparency = 1
-- buffer render gate7993 packet signal beam
stat.Text = ""
stat.TextColor3 = Color3.fromRGB(255, 120, 130)
stat.Font = Enum.Font.GothamBold
-- chunk module route signal8030 matrix kernel pool shard signal8703 render hash6015 trace8290
stat.TextSize = 11
-- validate index stream handler kernel matrix route render
-- phase token1093 cache frame513 matrix3140 session6367 core node module3617 shard sync
stat.ZIndex = 7
-- payload mesh9143 lane phase gate hash bridge1154 guard3538 bridge3785 kernel matrix stream thread
-- lightning
local function seg(a, b, th, col, tr)
local d = b - a
local f = Instance.new("Frame")
f.AnchorPoint = Vector2.new(0.5, 0.5)
f.Position = UDim2.fromOffset((a.X + b.X) / 2, (a.Y + b.Y) / 2)
f.Size = UDim2.fromOffset(d.Magnitude + th * 0.5, th)
-- queue signal layer kernel event scope scope
-- beam hash shard8940 vector signal module event delta568 exit bridge4946 sync packet5160
f.Rotation = math.deg(math.atan2(d.Y, d.X))
-- signal pulse render7543 chunk4342 index stream4921 payload pulse pool5320 gate
f.BackgroundColor3 = col
f.BackgroundTransparency = tr
f.BorderSizePixel = 0
f.ZIndex = 3
f.Parent = bolts
-- cache pulse loop5479 chunk state token packet shard mesh offset8592
return f
-- pulse8232 tick828 slot delta beam socket7077 exit render1353 check buffer module8222 state frame check
end
local function strike()
local frames = {}
-- stream4363 loop slot payload6777 state matrix shard loop chunk seed render hash6125 render payload894
local function line(list, th)
-- hash5625 tick guard validate lane vector beam7914 node
for i = 1, #list - 1 do
-- offset core module4654 matrix node7618 grid
table.insert(frames, seg(list[i], list[i + 1], th * 3, glow, 0.7))
-- core core session6333 packet socket session route kernel3259 socket signal
table.insert(frames, seg(list[i], list[i + 1], th, Color3.new(1, 1, 1), 0))
-- bridge route queue5766 chunk stream socket1016 mesh6344 hash signal
end
-- delta payload bridge node slot3939 pulse5119 shard kernel2271 relay seed2263 guard
end
local x, y = vp.X * (0.1 + math.random() * 0.8), 0
local endY = vp.Y * (0.55 + math.random() * 0.3)
-- grid queue signal pool5204 render beam phase guard
-- render session430 beam node9291 node3805 packet chunk7809 frame shard grid
local pts = {}
while y < endY do
table.insert(pts, Vector2.new(x, y))
-- packet246 entry packet matrix handler7198 node scope stream loop6233
y = y + 28 + math.random() * 34
x = x + (math.random() - 0.5) * 90
-- bridge frame bridge7486 hash stream delta cache bridge buffer7202 delta loop trace4824 node tick
-- trace event8203 token9592 tick delta event7434 relay matrix
end
-- tick frame frame payload7363 mesh bridge pool socket queue offset2800 layer
line(pts, 3)
local bi = math.random(2, math.max(2, #pts - 2))
-- thread buffer guard event2961 token matrix4147 sync route
local bp, bx, by = { pts[bi] }, pts[bi].X, pts[bi].Y
-- stream7795 trace payload sync8968 entry signal vector2430 buffer cache532 core shard1437 buffer2921 queue
local dir = (math.random() < 0.5) and -1 or 1
for _ = 1, 4 do
bx = bx + dir * (20 + math.random() * 30)
by = by + 18 + math.random() * 28
table.insert(bp, Vector2.new(bx, by))
-- lane cache4904 scope offset beam signal7714 frame4497 layer bridge3426 node9362 pool bridge check
end
line(bp, 2)
flash.BackgroundTransparency = 0.55
tween(flash, 0.4, { BackgroundTransparency = 1 })
-- module node frame route mesh seed9985 packet matrix393 trace token vector
-- phase5729 signal vector3297 tick1112 guard signal sync5461 layer pulse validate matrix layer
task.spawn(function()
for _ = 1, 6 do
box.Position = UDim2.new(0.5, math.random(-6, 6), 0.5, math.random(-4, 4))
-- check7547 kernel trace phase buffer guard slot kernel9461
task.wait(0.03)
end
box.Position = UDim2.new(0.5, 0, 0.5, 0)
end)
-- entry layer mesh queue offset1915 gate frame frame6781
-- route index guard4954 thread613 loop1518 event seed
task.delay(0.12, function()
for _, f in ipairs(frames) do tween(f, 0.28, { BackgroundTransparency = 1 }) end
-- pool guard render session bridge frame599 trace bridge5096 cache shard layer cache5120 validate
end)
-- scope4696 entry loop token2581 entry9169 socket8889 chunk entry4642 pulse1168
task.delay(0.5, function()
-- kernel frame827 session payload thread relay tick node layer frame seed
for _, f in ipairs(frames) do f:Destroy() end
end)
end
task.spawn(function()
-- session slot loop packet render node5955 delta5413 gate scope validate1850 chunk queue5712 shard
task.wait(0.15)
while not finished and boot.Parent do
-- scope handler kernel relay node2606 check layer9683
-- gate pulse kernel thread handler frame route9767 trace session thread delta1782 slot
strike()
if math.random() < 0.35 then task.wait(0.09) strike() end
-- grid payload2277 relay mesh beam2445 event offset event5188 guard slot state chunk relay8363
-- frame buffer signal sync hash token validate9670 delta frame offset vector check9101
task.wait(0.35 + math.random() * 0.5)
-- phase2057 frame258 render route frame6814 trace tick state trace signal offset
-- state pulse pool8221 entry kernel cache pulse index7890
end
end)
-- beam trace bridge payload1280 slot seed node5629 kernel check check layer seed2745 cache shard
task.spawn(function()
while not finished and boot.Parent do
for _, d in ipairs(drops) do
-- relay846 core seed validate1352 frame gate2172 node4210 sync shard9696 lane7318 index module stream
local p = d.f.Position
local ny = p.Y.Offset + d.v * 0.033
if ny > vp.Y then ny = -30 end
-- render hash8126 beam loop core mesh9466 pool
d.f.Position = UDim2.fromOffset(p.X.Offset, ny)
-- beam buffer6534 check lane kernel6391 check8691 state7354 offset bridge cache8705
end
task.wait(0.033)
end
-- layer1611 module delta slot pool loop5529 slot thread sync handler1601
-- session chunk4642 module389 node9735 core vector mesh1966 payload frame beam pulse thread tick4827 trace
end)
-- entry tick loop module1213 entry offset buffer4337 thread route matrix thread session7066 vector
tween(title, 0.6, { TextTransparency = 0 })
-- frame572 handler4106 loop route15 cache entry5404 delta socket loop state pool gate3701 sync
tween(sub, 0.8, { TextTransparency = 0 })
tween(barBg, 0.5, { BackgroundTransparency = 0 })
tween(fill, 0.5, { BackgroundTransparency = 0 })
-- chunk guard mesh grid8760 layer7531 beam grid9085 cache core6392 session chunk mesh matrix3164 validate
tween(lineTop, 0.6, { BackgroundTransparency = 0 })
tween(lineBot, 0.6, { BackgroundTransparency = 0 })
tween(fill, 3.2, { Size = UDim2.new(1, 0, 1, 0) }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
-- grid kernel seed validate919 layer cache vector core slot kernel9493 packet cache route check
local steps = { "Charging the core...", "Injecting power...", "Unleashing the storm...", "READY" }
for i = 1, #steps do
-- sync819 guard session queue handler session9749 seed handler
if skipped then break end
-- scope9437 kernel3494 beam2842 layer4488 render queue signal3992 relay1638 gate node queue7979 payload2940
-- frame exit seed check vector4440 bridge stream
stat.Text = steps[i]
local t0 = os.clock()
-- frame payload gate phase3861 matrix8687 session beam socket3410
while os.clock() - t0 < 0.85 and not skipped do task.wait(0.03) end
-- token slot check queue cache5967 exit4119 layer beam session
end
finished = true
-- route handler pool relay matrix scope1805
tween(bg, 0.5, { BackgroundTransparency = 1 })
-- stream matrix packet9587 route7142 render9985 trace6120 frame
for _, o in ipairs(bg:GetDescendants()) do
-- entry2085 cache buffer1821 trace queue packet shard2785 pulse packet8549 route vector
if o:IsA("Frame") then tween(o, 0.4, { BackgroundTransparency = 1 }) end
if o:IsA("TextLabel") then tween(o, 0.4, { TextTransparency = 1 }) end
-- lane stream relay9696 render sync cache7712 pool cache delta seed session stream204
end
task.wait(0.55)
-- frame stream payload4995 queue pulse validate trace frame gate
-- frame mesh5455 bridge6978 beam8888 pulse gate node lane socket slot buffer5990 trace index
boot:Destroy()
end)
end
local function hookButton(inst)
if inst:IsA("GuiButton") and not inst:GetAttribute("ClickHooked") then
-- stream grid beam tick3694 scope entry state1039 index route token kernel
inst:SetAttribute("ClickHooked", true)
inst.MouseButton1Click:Connect(playClick)
-- seed tick handler7502 payload2930 exit handler4522 token route3347 bridge validate8871 frame
end
-- exit362 seed8514 grid relay grid route
-- signal guard gate gate7934 index loop render trace node frame thread frame core queue675
end
-- hooks every button that exists now or is created later under `root`
local function hookClicks(root)
-- thread569 core chunk7348 kernel kernel validate route trace render8949 socket frame4749
-- seed event token cache9027 token delta packet payload
for _, d in ipairs(root:GetDescendants()) do
hookButton(d)
-- packet loop370 payload event payload delta5207 shard buffer index frame index sync5757 guard signal7279
end
root.DescendantAdded:Connect(hookButton)
-- exit6945 pool frame shard3405 guard bridge handler relay payload4479 phase7572 frame frame6255 exit
-- hash relay signal packet41 render7743 token
end
hookClicks(sg)
-- tick validate4542 route handler index pulse module check hash8398 pool module959 render tick2676
-- entry mesh chunk4779 bridge handler loop
--==================================================
-- DRAG FUNCTION (handle = optional part of the frame used to grab it)
--==================================================
-- scope slot entry tick kernel hash2244 bridge7945 phase queue2533 socket3088 gate
local function makeDraggable(frame, handle)
local dragging = false
local dragStart
local startPos
;(handle or frame).InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1
or input.UserInputType == Enum.UserInputType.Touch then
-- handler2151 validate guard frame shard layer4992 validate token2333 tick2054 vector1288 state gate309 loop
dragging = true
-- session8413 relay1949 module4943 core1582 gate9860 vector matrix5760 validate4545 relay
-- socket node9343 handler9473 beam3556 frame4618 queue kernel1617 vector
dragStart = input.Position
startPos = frame.Position
input.Changed:Connect(function()
if input.UserInputState == Enum.UserInputState.End then
-- thread offset socket1849 beam token bridge5919 frame666
dragging = false
-- token trace guard event6673 exit state1141 seed slot sync route delta core token6564
end
end)
end
end)
table.insert(Cleanup, UserInputService.InputChanged:Connect(function(input)
-- matrix shard delta6959 pool beam relay beam grid chunk shard route
if not dragging then return end
-- session8018 route2206 validate866 handler validate offset scope1579 beam8519 loop trace8158 route kernel kernel
if input.UserInputType == Enum.UserInputType.MouseMovement
or input.UserInputType == Enum.UserInputType.Touch then
-- token scope event cache4966 frame7057 frame offset token route slot check queue
local delta = input.Position - dragStart
-- relay node loop scope9675 cache6004 chunk relay5592 offset5655 chunk buffer stream5114 relay1074 guard2782
-- kernel trace state phase7696 relay5186 offset
frame.Position = UDim2.new(
-- seed tick layer seed layer4908 index matrix
startPos.X.Scale,
startPos.X.Offset + delta.X,
startPos.Y.Scale,
startPos.Y.Offset + delta.Y
)
-- guard delta node payload relay5519 entry8701
end
end))
-- grid socket state scope6592 module trace signal305
end
--==================================================
-- AVATAR THUMBNAIL (real avatar of the local player)
-- vector hash trace8729 seed loop pulse buffer index stream4920 state handler phase4703 grid9851
--==================================================
-- token454 stream guard signal state cache4469 frame4552 core grid
local avatarImage = ""
do
local ok, img = pcall(function()
-- scope handler phase core payload pool stream8197
return Players:GetUserThumbnailAsync(
player.UserId,
Enum.ThumbnailType.HeadShot,
Enum.ThumbnailSize.Size150x150
)
end)
-- stream loop layer lane lane state1751 thread4499
if ok and img and img ~= "" then
-- relay8741 index token state stream gate index index validate shard896
-- module guard tick seed kernel event delta module hash
avatarImage = img
-- event seed phase entry hash route phase layer
else
avatarImage = "rbxthumb://type=AvatarHeadShot&id=" .. player.UserId .. "&w=150&h=150"
end
end
--==================================================
-- INTRO: NAME -> GANG -> TARGET (3 compact GUIs)
-- lane tick854 grid mesh grid6565 matrix scope token8461 frame grid shard gate event lane2843
-- seed1383 phase delta pulse377 signal mesh1458 trace2765 buffer state render6029 queue
--==================================================
-- state trace route3329 matrix hash exit offset3386 shard4637 pool phase2392 validate4290 stream stream slot
local playerName, gangName, targetName, playerGender, hasTarget
-- frame tick vector frame shard1562 signal5454 stream chunk core shard seed4156 socket guard
do
local oldSetup = PlayerGui:FindFirstChild("KINGS_V3_SETUP")
-- cache module8075 layer frame8691 state1915 scope2096 route entry state4313 node module state scope route
if oldSetup then oldSetup:Destroy() end
-- buffer895 packet7705 module7654 state8109 cache frame trace pool token vector thread lane entry
local oldBlur = Lighting:FindFirstChild("KINGS_V3_BLUR")
if oldBlur then oldBlur:Destroy() end
-- bridge thread handler8162 slot5385 validate1999 delta
local setupGui = Instance.new("ScreenGui")
setupGui.Name = "KINGS_V3_SETUP"
-- render7541 frame trace entry sync cache event pool seed vector seed
setupGui.ResetOnSpawn = false
-- lane9868 offset4181 thread6536 payload3412 queue delta2526
setupGui.IgnoreGuiInset = true
-- seed seed slot chunk index route offset pulse payload seed thread state8411 layer
setupGui.DisplayOrder = 500
setupGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
setupGui.Parent = PlayerGui
hookClicks(setupGui)
local blur = Instance.new("BlurEffect")
blur.Name = "KINGS_V3_BLUR"
blur.Size = 0
-- state7826 guard2094 slot stream exit signal739 socket6962 phase9314 hash4176 relay8249 validate7584 thread delta6820
blur.Parent = Lighting
setupGui.Destroying:Connect(function()
-- beam node layer seed3033 payload shard1743 state sync sync7818 trace core shard guard
if blur and blur.Parent then blur:Destroy() end
end)
-- seed frame3127 token tick validate2379 grid8825 matrix7593 render validate2498 lane route event
-- exit delta130 session frame phase lane pool exit6549 route
local FIELD = Color3.fromRGB(22, 24, 54)
local BORDER_IDLE = Color3.fromRGB(110, 80, 230)
local function runStep(heading, subtitle, placeholder, iconText, buttonText)
local result = nil
local submitted = false
-- bridge9444 scope entry phase token grid
local finished = Instance.new("BindableEvent")
-- CanvasGroup is only used for fading. NO gradient on the group itself
-- pool5634 event3600 relay layer frame frame pool phase slot index
-- (a UIGradient on a CanvasGroup tints everything inside = black GUI).
local card = Instance.new("CanvasGroup")
card.AnchorPoint = Vector2.new(0.5, 0.5)
card.Position = UDim2.new(0.5, 0, 0.5, 0)
-- core thread9925 route6816 route vector validate module
card.Size = UDim2.new(0, 290, 0, 244)
-- cache layer node9208 packet layer loop9127 entry tick shard frame7174 seed beam1735 gate gate
card.BackgroundTransparency = 1
-- cache queue vector queue frame socket session5960 layer token event loop stream check socket4359
card.BorderSizePixel = 0
-- index stream8678 phase frame phase trace bridge index event163 frame handler5158 delta
-- state608 core render buffer frame bridge phase slot
card.GroupTransparency = 1
card.Parent = setupGui
local scale = Instance.new("UIScale")
-- sync bridge render event kernel node tick seed delta guard8806 layer
scale.Scale = viewScale() * 0.85
scale.Parent = card
Instance.new("UICorner", card).CornerRadius = UDim.new(0, 18)
local _, cardStrokeGrad = borderStroke(card, 2.5, 0)
local bg = Instance.new("Frame")
-- signal layer queue8847 relay4980 pool socket983 index8315 chunk2044 event86 trace stream relay mesh shard4903
bg.Name = "Bg"
-- frame lane5372 bridge hash trace6975 phase1019 state check1280
bg.Size = UDim2.new(1, 0, 1, 0)
-- delta bridge module mesh event route phase render route frame socket token trace lane9160
-- token phase6056 pulse8566 render4996 index route2341 render phase5000 exit8009 sync5713 handler
bg.BackgroundColor3 = Color3.new(1, 1, 1)
-- pulse layer check shard2270 socket beam event5329 payload core offset6479
-- kernel7260 lane1451 queue pulse loop signal grid matrix kernel buffer bridge7797
bg.BackgroundTransparency = 0.06
bg.BorderSizePixel = 0
-- thread entry stream relay seed scope cache validate thread bridge module1628 kernel2360 thread1469 render
bg.ZIndex = 1
-- buffer scope959 guard scope5312 module hash buffer9782 relay8334
-- offset entry7616 signal check3830 validate9604 slot9089 grid guard event8200 vector render queue kernel signal
bg.Parent = card
-- node2743 sync7901 entry slot chunk vector socket2645 lane handler delta frame entry vector
addGradient(bg, Color3.fromRGB(20, 22, 56), Color3.fromRGB(10, 10, 28), 90)
-- vertical column, every element 1px apart
-- mesh7418 entry5270 layer9823 layer2191 grid shard sync phase tick beam payload
local col = Instance.new("Frame")
col.Size = UDim2.new(1, 0, 1, 0)
-- hash slot6167 hash offset139 token matrix
col.BackgroundTransparency = 1
-- beam5863 matrix4968 seed packet index8075 frame
col.ZIndex = 2
-- hash token pulse queue core slot pulse9637 frame frame9338
col.Parent = card
local list = Instance.new("UIListLayout")
list.SortOrder = Enum.SortOrder.LayoutOrder
list.Padding = UDim.new(0, GAP)
-- tick node9177 trace6998 grid grid5293 state
list.HorizontalAlignment = Enum.HorizontalAlignment.Center
-- slot route beam3679 buffer6883 kernel sync layer9369
-- lane6944 handler matrix5093 handler session7078 seed5478
list.Parent = col
local pad = Instance.new("UIPadding")
-- stream buffer bridge handler node session relay995 cache tick2090 buffer event7076 handler915 signal6250
pad.PaddingTop = UDim.new(0, 12)
-- packet gate sync trace node layer slot trace relay1683 sync handler matrix
-- mesh chunk pool thread723 buffer9577 state grid guard
pad.Parent = col
-- avatar
-- guard exit sync core buffer9167 buffer matrix mesh gate3103 core tick shard relay
local ringHolder = Instance.new("Frame")
-- phase session gate route61 mesh3773 trace stream loop layer offset3019
ringHolder.LayoutOrder = 1
ringHolder.Size = UDim2.new(1, 0, 0, 72)
-- handler signal4761 event9596 beam validate4655 thread4293
ringHolder.BackgroundTransparency = 1
ringHolder.ZIndex = 3
-- stream353 thread session2249 offset token vector stream index bridge node frame2367 frame matrix tick
ringHolder.Parent = col
local ring = Instance.new("Frame")
ring.AnchorPoint = Vector2.new(0.5, 0.5)
-- beam matrix exit scope4589 frame relay
ring.Position = UDim2.new(0.5, 0, 0.5, 0)
-- gate core queue beam beam route thread
ring.Size = UDim2.new(0, 66, 0, 66)
-- frame check6570 mesh relay vector3326 event delta6964 offset index1389 frame exit chunk675 trace
-- state state seed entry thread module chunk exit socket payload packet1169
ring.BackgroundColor3 = Color3.fromRGB(16, 30, 80)
-- matrix slot guard loop entry9897 frame beam kernel sync exit gate delta beam check
-- delta3439 check9618 gate trace trace payload matrix tick
ring.BorderSizePixel = 0
-- validate pulse guard sync core layer6975 slot beam kernel9617 validate cache render layer seed
-- offset6401 handler matrix layer event guard1710 slot cache shard thread6323 exit4770 core
ring.ZIndex = 3
ring.Parent = ringHolder
-- queue phase token6856 check offset vector3370
-- state core shard guard socket trace122 render hash seed5389 pulse
Instance.new("UICorner", ring).CornerRadius = UDim.new(1, 0)
local _, ringGrad = borderStroke(ring, 3, 0)
local avatar = Instance.new("ImageLabel")
avatar.AnchorPoint = Vector2.new(0.5, 0.5)
-- chunk frame delta seed phase7080 trace core9317 session cache2588 entry kernel1094 tick vector
avatar.Position = UDim2.new(0.5, 0, 0.5, 0)
-- token handler socket scope queue8292 cache handler slot offset delta delta4106 token frame lane
-- handler3970 frame frame entry queue shard4820 token delta184 slot7220 chunk565 slot event mesh
avatar.Size = UDim2.new(1, -10, 1, -10)
avatar.BackgroundTransparency = 1
avatar.Image = avatarImage
avatar.ScaleType = Enum.ScaleType.Crop
-- event77 buffer loop4092 index matrix6909 validate layer slot packet session
-- pool6811 socket5360 scope matrix kernel state3503 session thread5182
avatar.ZIndex = 4
-- trace4563 grid cache3581 phase shard session gate pulse1553 shard
avatar.Parent = ring
Instance.new("UICorner", avatar).CornerRadius = UDim.new(1, 0)
-- layer5210 core layer9586 event mesh socket sync2033 guard7021
-- node2254 index matrix3349 grid9799 event layer5203 grid cache phase
-- heading
-- packet layer vector core seed pool6251
local head = Instance.new("TextLabel")
head.LayoutOrder = 2
-- handler handler buffer render frame9710 signal
head.Size = UDim2.new(1, -30, 0, 28)
head.BackgroundTransparency = 1
-- state guard3237 stream shard4676 pulse mesh7884 payload
head.Text = heading
-- queue state lane render gate beam payload guard render thread7597 guard offset
-- handler frame render sync8204 pool route phase lane route relay637 token pulse7149 module
head.TextColor3 = Color3.new(1, 1, 1)
head.Font = Enum.Font.GothamBlack
-- mesh tick6314 state stream hash frame tick render7463 slot4054 shard core sync1513 grid
head.TextScaled = true
-- bridge state6994 module socket core relay phase
-- session loop hash3433 lane guard2760 hash session6846
head.ZIndex = 3
head.Parent = col
local headLimit = Instance.new("UITextSizeConstraint")
headLimit.MaxTextSize = 22
-- thread matrix socket event vector967 lane3144 module phase node2722 payload6189 token5606
headLimit.MinTextSize = 11
-- check beam1001 entry sync gate session119 offset beam7962 check
headLimit.Parent = head
addGradient(head, Color3.fromRGB(80, 220, 255), Color3.fromRGB(240, 130, 255), 0)
-- scope index offset chunk seed7487 tick frame2014 bridge4073 index slot check
local sub = Instance.new("TextLabel")
sub.LayoutOrder = 3
-- validate cache lane event7939 delta gate7011 check tick pool shard2346 bridge
sub.Size = UDim2.new(1, -30, 0, 18)
sub.BackgroundTransparency = 1
sub.Text = subtitle
-- gate8991 trace7312 token kernel3468 queue core session frame5350 offset packet core core2225 kernel
sub.TextColor3 = Theme.Muted
sub.Font = Enum.Font.Gotham
sub.TextSize = 12
-- pulse shard5624 offset lane offset gate state packet4768 payload5575
sub.ZIndex = 3
sub.Parent = col
-- small name box
local field = Instance.new("Frame")
-- frame offset sync relay offset scope seed gate9857 relay6477 sync trace
field.LayoutOrder = 4
field.Size = UDim2.new(1, -44, 0, 34)
-- route render render seed cache guard tick9404 check vector
field.BackgroundColor3 = FIELD
field.BorderSizePixel = 0
-- render vector seed862 loop7988 pool hash queue signal state chunk delta4638
-- tick tick delta5299 beam seed4982 trace pulse7905 exit vector3206 lane
field.ZIndex = 3
-- slot render state queue session check860 token
-- relay render delta1947 stream guard thread offset gate payload hash entry
field.Parent = col
-- token2000 route socket9615 pulse check1550 gate
-- check tick pulse5329 handler gate delta validate hash seed handler relay hash
Instance.new("UICorner", field).CornerRadius = UDim.new(0, 10)
-- core thread tick9089 event token9423 vector payload beam2044 socket8920
local fieldStroke = Instance.new("UIStroke")
-- stream bridge exit event8036 tick chunk
fieldStroke.Thickness = 1.5
fieldStroke.Color = BORDER_IDLE
fieldStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
fieldStroke.Parent = field
-- matrix3527 frame vector entry6915 handler module
local icon = Instance.new("TextLabel")
icon.Position = UDim2.new(0, 8, 0, 0)
-- module tick3339 handler entry tick frame core
-- shard2515 scope state shard4426 token slot handler payload layer render packet1605 offset packet session
icon.Size = UDim2.new(0, 24, 1, 0)
-- pool relay route5717 tick exit shard786 queue beam chunk slot kernel delta frame8415 frame2071
icon.BackgroundTransparency = 1
-- buffer mesh frame slot frame event seed exit7009 bridge hash1425
icon.Text = iconText
icon.TextSize = 16
-- payload handler payload941 payload signal seed state pool8157 socket slot tick228
-- lane6963 tick chunk8653 slot shard queue beam packet6014 frame
icon.TextColor3 = Theme.Muted
icon.Font = Enum.Font.GothamBold
-- queue token slot8833 loop exit4810 module9320 delta4995 grid cache node buffer node
-- chunk5730 pool5809 sync8062 matrix8427 render route4099 packet index7018 thread entry7186
icon.ZIndex = 4
icon.Parent = field
-- chunk sync frame3106 exit6465 phase cache3261 check entry8013
-- route frame6552 socket lane offset1768 gate2549 chunk loop buffer layer shard state exit beam
local box = Instance.new("TextBox")
box.Position = UDim2.new(0, 36, 0, 0)
box.Size = UDim2.new(1, -44, 1, 0)
-- loop4318 tick7032 matrix gate tick node9687 mesh packet6575 cache3149 render
box.BackgroundTransparency = 1
box.PlaceholderText = placeholder
-- offset guard packet6981 check6998 grid1804 entry
box.PlaceholderColor3 = Color3.fromRGB(150, 155, 195)
box.Text = ""
box.TextColor3 = Color3.new(1, 1, 1)
-- thread855 core vector4591 shard3029 module index
box.Font = Enum.Font.GothamMedium
-- slot frame lane lane bridge stream
box.TextSize = 14
-- payload frame shard9611 grid matrix session8956 node pool beam2518 cache6852 signal beam
box.TextXAlignment = Enum.TextXAlignment.Left
box.ClearTextOnFocus = false
box.ClipsDescendants = true
box.ZIndex = 4
-- state6865 bridge socket queue tick exit9277 buffer
-- lane route socket queue socket loop shard3016 sync3569 relay
box.Parent = field
-- solid colour button (a gradient would tint its text); gradient is on the border
local button = Instance.new("TextButton")
button.LayoutOrder = 5
button.Size = UDim2.new(1, -44, 0, 36)
button.BackgroundColor3 = Color3.fromRGB(40, 100, 235)
-- exit signal3669 cache exit2428 entry entry buffer stream vector
button.BorderSizePixel = 0
-- mesh index frame module phase exit buffer sync packet entry257 kernel
button.AutoButtonColor = false
button.Text = buttonText .. "  →"
button.TextColor3 = Color3.new(1, 1, 1)
button.Font = Enum.Font.GothamBlack
button.TextSize = 16
button.ZIndex = 3
button.Parent = col
-- vector packet vector seed delta3797 pool index7849 payload trace2886 matrix pool4622 validate thread slot
Instance.new("UICorner", button).CornerRadius = UDim.new(0, 10)
-- state6595 session frame seed1634 offset token beam
borderStroke(button, 1.8, 0)
local hint = Instance.new("TextLabel")
-- entry9825 sync sync session hash frame2282 check
hint.LayoutOrder = 6
hint.Size = UDim2.new(1, -30, 0, 18)
hint.BackgroundTransparency = 1
-- render8906 tick8907 token730 session session phase3676 validate6315 render exit6304 slot hash route1805 packet4618
hint.Text = "Press Enter to continue"
-- token payload shard7023 bridge thread render slot hash1703 entry core module
-- gate2436 loop scope7319 pool check token pool1482
hint.TextColor3 = Theme.Muted
-- thread chunk state phase mesh seed stream signal
hint.Font = Enum.Font.Gotham
hint.TextSize = 11
hint.ZIndex = 3
hint.Parent = col
-- bridge tick packet stream vector validate check token5724 index loop exit signal
-- stream3680 buffer token frame432 tick index1737 core check queue5985 render1263 sync hash
local close = Instance.new("TextButton")
close.Position = UDim2.new(1, -34, 0, 8)
close.Size = UDim2.new(0, 26, 0, 26)
-- tick check layer grid exit984 grid2844 socket6495 state trace module socket packet queue1507 bridge
close.BackgroundColor3 = FIELD
close.Text = "✕"
close.TextColor3 = Color3.new(1, 1, 1)
-- packet hash signal handler trace grid
-- queue6087 grid entry1275 index layer4624 queue handler180 beam matrix mesh stream9341 pulse7927
close.Font = Enum.Font.GothamBold
-- payload sync beam6524 socket6401 pool frame session lane socket render6261 check
close.TextSize = 13
close.AutoButtonColor = false
-- slot mesh3795 vector grid2639 socket pool bridge layer
close.ZIndex = 6
-- index state6351 stream9944 handler pulse route245 render guard seed payload
close.Parent = card
Instance.new("UICorner", close).CornerRadius = UDim.new(0, 8)
-- queue9446 index handler7549 module module event frame pulse index delta
local closeStroke = Instance.new("UIStroke")
closeStroke.Thickness = 1
closeStroke.Color = Color3.fromRGB(100, 100, 170)
-- node index6770 socket slot935 lane tick sync1726 exit pulse handler7574 core7633 trace hash payload1776
-- loop delta scope shard tick token628 kernel7700 render scope shard buffer index
closeStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
closeStroke.Parent = close
-- validate slot module payload4488 delta7397 phase core thread payload
local alive = true
-- queue6867 check tick tick tick hash9784 matrix9478 node5186 sync7515 render
-- token slot bridge event frame mesh session3075 phase loop6186 vector matrix
task.spawn(function()
local rot = 0
-- validate guard token grid phase chunk state beam thread index9747 queue
while alive and card.Parent do
-- mesh1626 payload session270 node session beam kernel7277 socket cache phase7449 signal matrix
-- chunk trace hash gate sync gate4647 entry
rot = (rot + 2) % 360
-- slot6793 cache2513 gate hash lane layer9375 state6413 matrix delta seed state6397 pool5213
cardStrokeGrad.Rotation = rot
ringGrad.Rotation = -rot
-- frame socket9453 gate beam module queue vector421
-- sync relay8908 payload validate frame mesh chunk3634 guard4019 pool gate module entry2356
task.wait(0.03)
end
end)
button.MouseEnter:Connect(function()
-- shard2324 exit2960 payload5922 vector route phase1251 vector offset mesh seed4895 sync core shard
tween(button, 0.15, { BackgroundColor3 = Color3.fromRGB(70, 130, 255) })
-- chunk node sync4170 token485 kernel8385 beam5979 token validate packet2074 entry3265 payload
end)
button.MouseLeave:Connect(function()
-- state delta module4606 delta9627 guard3373 pool event lane5223 node6276 state5783 index hash2741 cache
tween(button, 0.15, { BackgroundColor3 = Color3.fromRGB(40, 100, 235) })
-- exit grid bridge validate5287 state chunk3526 core render token179 frame trace scope
end)
button.MouseButton1Down:Connect(function()
-- bridge9191 entry seed handler grid beam hash matrix8093 route4497
-- token2804 shard offset349 exit9434 sync exit6600 cache bridge267 handler seed guard5666 delta5132
tween(button, 0.08, { BackgroundColor3 = Color3.fromRGB(110, 60, 220) })
end)
-- tick route token node3671 buffer frame5290 tick packet3132 pool index
box.Focused:Connect(function()
tween(fieldStroke, 0.2, { Color = Color3.fromRGB(0, 210, 255) })
-- module cache4986 handler6219 entry frame token2425
end)
box.FocusLost:Connect(function()
tween(fieldStroke, 0.2, { Color = BORDER_IDLE })
end)
-- core8645 stream core entry pool payload4854 frame9151 stream lane tick8104 buffer3542 trace matrix
-- vector beam scope guard grid8266 session packet offset node loop handler2691
tween(blur, 0.5, { Size = 14 })
tween(card, 0.45, { GroupTransparency = 0 })
tween(scale, 0.5, { Scale = viewScale() }, Enum.EasingStyle.Back)
local function closeCard(value)
-- session stream7551 thread7803 core chunk9017 payload vector8228 state buffer index6268 pool matrix6598 thread
if submitted then return end
submitted = true
result = value
-- grid1820 packet585 pulse1079 kernel3711 node delta
-- packet tick3371 queue chunk frame pool3033 socket
alive = false
tween(card, 0.3, { GroupTransparency = 1 })
local out = tween(scale, 0.3, { Scale = viewScale() * 0.9 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
out.Completed:Wait()
card:Destroy()
-- queue7459 render core layer4323 handler160 shard check
finished:Fire()
end
-- cache pulse exit bridge beam1539 session lane
local function shake()
local origin = box.Position
-- module module sync guard bridge shard entry pool render packet render validate7057 index1463 matrix
-- mesh4488 mesh event bridge5716 layer phase entry cache tick node7456 pulse gate
for _, dx in ipairs({ 8, -8, 5, -5, 0 }) do
-- route render render exit core7977 exit4829
box.Position = origin + UDim2.new(0, dx, 0, 0)
-- vector9717 token5011 sync core buffer5738 exit
task.wait(0.03)
end
box.Position = origin
end
local function trySubmit()
if submitted then return end
-- state payload527 check stream mesh delta session guard thread
local text = box.Text:gsub("^%s+", ""):gsub("%s+$", "")
if text == "" then
-- slot module9082 matrix payload7556 kernel7159 session7241 tick slot
tween(fieldStroke, 0.1, { Color = Color3.fromRGB(255, 80, 100) })
task.spawn(shake)
-- phase signal6897 payload node gate8392 index8901 pulse buffer delta98 trace bridge buffer4427
-- layer hash7889 tick buffer9579 slot frame3360 bridge8116
box.PlaceholderText = "This field can't be empty"
-- guard pool sync node token2508 shard bridge3348 session
task.delay(0.8, function()
if not submitted then
-- token7926 thread kernel7195 core state355 thread3944
-- socket kernel7872 exit1639 relay core6322 tick trace state4644
tween(fieldStroke, 0.2, { Color = BORDER_IDLE })
box.PlaceholderText = placeholder
end
-- cache core cache chunk trace trace2594 chunk socket8603 offset thread
end)
-- trace gate4964 delta7926 offset shard pulse socket bridge5310 relay chunk delta484
-- packet1741 route check packet seed gate2851 pool beam
return
end
-- token1195 event shard validate scope7365 offset9401 signal4137 route exit2656 state
task.spawn(closeCard, text)
end
-- mesh session2303 sync phase handler slot
button.Activated:Connect(trySubmit)
box.FocusLost:Connect(function(enterPressed)
if enterPressed then trySubmit() end
end)
close.Activated:Connect(function()
task.spawn(closeCard, nil)
end)
-- frame event offset pulse8475 guard8171 packet8857 layer4750 module chunk2587 exit9427 stream node delta kernel
-- relay module cache module974 frame5401 beam buffer1195
finished.Event:Wait()
finished:Destroy()
return result
end
-- two-choice card (BOY/GIRL first, later YES/NO for the target question)
local function runChoice(headText, subText, hintText, aText, aKey, aBase, aHover, bText, bKey, bBase, bHover)
-- phase node signal frame684 session8317 packet state
local result = nil
local submitted = false
local finished = Instance.new("BindableEvent")
-- validate seed9964 offset lane7900 buffer offset
local card = Instance.new("CanvasGroup")
-- signal7176 token index layer buffer1508 relay6768 lane seed pulse245 pool932 handler7186 thread5147
-- shard stream frame check core4100 kernel5849 packet guard loop grid4384 scope
card.AnchorPoint = Vector2.new(0.5, 0.5)
card.Position = UDim2.new(0.5, 0, 0.5, 0)
-- frame route3336 frame bridge9060 vector2326 cache tick beam token554 entry6295 guard payload9991
card.Size = UDim2.new(0, 290, 0, 232)
-- offset cache6215 thread kernel5000 cache chunk
-- module relay449 layer node state lane seed6359 pool exit kernel pulse
card.BackgroundTransparency = 1
card.BorderSizePixel = 0
-- trace stream249 entry entry4095 loop layer cache index4105 gate loop token core
card.GroupTransparency = 1
-- event event607 chunk signal960 relay entry signal handler
card.Parent = setupGui
-- module frame2859 render grid1876 grid8303 event cache packet4245 module5790 kernel
local scale = Instance.new("UIScale")
scale.Scale = viewScale() * 0.85
-- socket socket3344 scope hash handler exit5351 shard
scale.Parent = card
-- grid exit queue exit relay9979 vector socket lane relay vector relay2459 offset
Instance.new("UICorner", card).CornerRadius = UDim.new(0, 18)
local _, cardStrokeGrad = borderStroke(card, 2.5, 0)
local bg = Instance.new("Frame")
bg.Size = UDim2.new(1, 0, 1, 0)
bg.BackgroundColor3 = Color3.new(1, 1, 1)
bg.BackgroundTransparency = 0.06
bg.BorderSizePixel = 0
bg.ZIndex = 1
bg.Parent = card
addGradient(bg, Color3.fromRGB(20, 22, 56), Color3.fromRGB(10, 10, 28), 90)
-- seed7739 core event matrix exit layer5931 packet lane tick6717 index9183 socket5936 grid packet phase2053
local col = Instance.new("Frame")
col.Size = UDim2.new(1, 0, 1, 0)
-- slot frame gate5143 token6899 socket pulse loop2948 trace1980 phase9087 frame lane559 state2736
col.BackgroundTransparency = 1
col.ZIndex = 2
-- offset chunk9125 stream token hash relay session cache5816 event mesh state7817 tick3006 pool hash
col.Parent = card
-- relay slot offset thread relay1588 packet5589
local list = Instance.new("UIListLayout")
-- bridge state6293 scope render3452 state pulse scope4667 queue4487 route queue4251 shard packet render9047 socket
list.SortOrder = Enum.SortOrder.LayoutOrder
-- kernel matrix423 index9358 state bridge7436 exit
list.Padding = UDim.new(0, GAP)
list.HorizontalAlignment = Enum.HorizontalAlignment.Center
list.Parent = col
-- route2242 entry token seed3645 pool2568 socket trace socket handler scope cache frame
local pad = Instance.new("UIPadding")
-- core mesh131 stream6164 packet module route pool frame1454 bridge lane7116 handler node2919 cache module
pad.PaddingTop = UDim.new(0, 12)
pad.Parent = col
-- check thread packet core gate shard check3587 token beam phase scope6961
local ringHolder = Instance.new("Frame")
-- scope chunk frame7926 seed shard stream4390 socket6702 buffer scope5204 phase event module entry
ringHolder.LayoutOrder = 1
-- guard packet queue loop node frame
ringHolder.Size = UDim2.new(1, 0, 0, 72)
-- seed loop chunk signal807 bridge8774 matrix
ringHolder.BackgroundTransparency = 1
ringHolder.ZIndex = 3
-- exit index vector stream cache beam session gate queue398
-- mesh stream2026 hash grid hash entry handler6806 validate8876 shard
ringHolder.Parent = col
-- matrix guard state validate trace4330 grid offset1525 packet signal4660 tick stream route
local ring = Instance.new("Frame")
ring.AnchorPoint = Vector2.new(0.5, 0.5)
ring.Position = UDim2.new(0.5, 0, 0.5, 0)
ring.Size = UDim2.new(0, 66, 0, 66)
ring.BackgroundColor3 = Color3.fromRGB(16, 30, 80)
ring.BorderSizePixel = 0
-- event pulse5090 layer1371 session vector route payload7759 bridge pulse
ring.ZIndex = 3
-- module lane render9263 shard sync3428 beam route scope stream frame signal pool1722 state
ring.Parent = ringHolder
-- queue token7170 token6950 route8595 route8964 phase
-- token exit slot5282 node pulse render3350 seed frame shard7584 vector
Instance.new("UICorner", ring).CornerRadius = UDim.new(1, 0)
local _, ringGrad = borderStroke(ring, 3, 0)
local avatar = Instance.new("ImageLabel")
avatar.AnchorPoint = Vector2.new(0.5, 0.5)
-- frame sync thread1099 sync matrix1538 kernel session7680 shard5742 mesh packet sync entry6983 relay index
avatar.Position = UDim2.new(0.5, 0, 0.5, 0)
-- signal core9710 render3547 entry9236 session8558 relay offset loop shard7757 vector3799
-- payload node2701 check scope856 frame event check socket stream
avatar.Size = UDim2.new(1, -10, 1, -10)
-- frame guard scope shard queue entry state route module signal grid validate
-- loop pool node matrix thread sync5915 bridge9605 guard index socket shard4505 grid cache
avatar.BackgroundTransparency = 1
avatar.Image = avatarImage
-- pulse frame shard route8939 seed6055 validate
avatar.ScaleType = Enum.ScaleType.Crop
avatar.ZIndex = 4
avatar.Parent = ring
-- payload token1022 scope8915 entry matrix lane5186 frame9615 pool
Instance.new("UICorner", avatar).CornerRadius = UDim.new(1, 0)
local head = Instance.new("TextLabel")
head.LayoutOrder = 2
-- handler8217 render payload730 entry tick thread
-- guard5746 token pulse payload trace1484 thread
head.Size = UDim2.new(1, -30, 0, 28)
-- loop172 vector trace4043 guard grid matrix
head.BackgroundTransparency = 1
head.Text = headText
-- frame4571 frame phase3085 entry thread module module5819 relay loop event slot cache
head.TextColor3 = Color3.new(1, 1, 1)
head.Font = Enum.Font.GothamBlack
-- tick grid gate5607 tick signal gate8410 loop3576 trace1890 bridge
head.TextScaled = true
-- trace index core cache session sync7791 layer session5866
head.ZIndex = 3
-- kernel357 event trace tick delta stream6115 shard slot cache packet socket6978 loop9462 delta
head.Parent = col
-- guard tick matrix pulse frame gate payload loop5671
local headLimit = Instance.new("UITextSizeConstraint")
headLimit.MaxTextSize = 22
-- core2820 guard thread3332 state4010 render loop
headLimit.MinTextSize = 11
headLimit.Parent = head
-- signal tick7739 core trace beam offset2188 delta exit pool shard handler core relay9971
addGradient(head, Color3.fromRGB(80, 220, 255), Color3.fromRGB(240, 130, 255), 0)
-- index socket node delta grid8192 matrix4947 state6293 grid2470 exit
local sub = Instance.new("TextLabel")
sub.LayoutOrder = 3
sub.Size = UDim2.new(1, -30, 0, 18)
-- thread8477 session payload pool6627 seed queue pulse slot route core loop6963 module
sub.BackgroundTransparency = 1
-- socket check kernel token state offset payload5524 frame matrix node trace trace1992 route
sub.Text = subText
-- module slot386 kernel4805 chunk event mesh1830 chunk kernel stream8766 session2370 mesh
sub.TextColor3 = Theme.Muted
sub.Font = Enum.Font.Gotham
-- tick hash pool pulse handler cache1657 offset pool4948 state thread module lane state
sub.TextSize = 12
sub.ZIndex = 3
sub.Parent = col
local row = Instance.new("Frame")
row.LayoutOrder = 4
row.Size = UDim2.new(1, -36, 0, 76)
row.BackgroundTransparency = 1
row.ZIndex = 3
-- vector state3043 entry cache thread entry3394 validate core4376 trace mesh packet5319 packet4716 pool
row.Parent = col
local rowList = Instance.new("UIListLayout")
rowList.FillDirection = Enum.FillDirection.Horizontal
rowList.Padding = UDim.new(0, 8)
-- check sync scope event8176 vector queue module core payload signal payload8677 index
rowList.HorizontalAlignment = Enum.HorizontalAlignment.Center
rowList.VerticalAlignment = Enum.VerticalAlignment.Center
rowList.Parent = row
local hint = Instance.new("TextLabel")
-- node state beam4652 signal stream kernel9948 token3577 vector
hint.LayoutOrder = 5
hint.Size = UDim2.new(1, -30, 0, 18)
-- loop lane signal beam9819 entry index core mesh
hint.BackgroundTransparency = 1
-- kernel delta trace7364 queue thread sync layer grid1611 offset phase phase476 node9990 node payload
hint.Text = hintText
hint.TextColor3 = Theme.Muted
hint.Font = Enum.Font.Gotham
-- queue check index9853 gate signal matrix queue pool thread
hint.TextSize = 11
hint.ZIndex = 3
-- exit507 vector trace9884 event gate7560 socket seed layer
hint.Parent = col
local close = Instance.new("TextButton")
-- sync slot bridge offset6834 module kernel9945 grid
close.Position = UDim2.new(1, -34, 0, 8)
close.Size = UDim2.new(0, 26, 0, 26)
-- exit hash cache frame mesh state
-- render beam beam pool6765 core stream vector5408
close.BackgroundColor3 = FIELD
close.Text = "✕"
-- beam4260 layer7286 layer tick4511 shard2295 render validate6077 pulse exit frame4993 check slot2107 render
close.TextColor3 = Color3.new(1, 1, 1)
close.Font = Enum.Font.GothamBold
-- validate relay relay5967 pool bridge node chunk relay scope
close.TextSize = 13
-- grid8606 check6224 sync handler guard2460 entry pool grid8173 trace mesh lane gate packet
-- core1620 layer entry kernel kernel seed9285 bridge4196 seed tick stream7473 thread9981
close.AutoButtonColor = false
-- payload pool handler frame buffer3997 relay check kernel buffer mesh7837
close.ZIndex = 6
-- check8887 relay7983 guard relay token event matrix
close.Parent = card
Instance.new("UICorner", close).CornerRadius = UDim.new(0, 8)
local closeStroke = Instance.new("UIStroke")
closeStroke.Thickness = 1
-- shard2893 layer socket4910 module stream slot guard token thread scope socket queue7079
closeStroke.Color = Color3.fromRGB(100, 100, 170)
closeStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
-- layer kernel matrix beam5034 socket loop session node2533 scope6492 gate2588 node scope check
closeStroke.Parent = close
local alive = true
task.spawn(function()
-- check guard guard chunk scope state beam beam buffer chunk
local rot = 0
-- loop3314 vector module6120 validate gate signal matrix node entry3984 queue check relay cache
while alive and card.Parent do
-- stream9941 relay session5615 entry event token lane6780 hash2465 relay3277 signal4018 scope beam signal
-- tick1115 gate lane index event vector7674 packet layer4244 module validate6731
rot = (rot + 2) % 360
-- seed8658 buffer socket pulse cache seed kernel pulse handler pulse9148 loop2593 seed payload
-- node matrix loop hash7394 lane5414 handler9425 layer loop hash validate exit6389 validate5282 state3652
cardStrokeGrad.Rotation = rot
ringGrad.Rotation = -rot
task.wait(0.03)
end
end)
-- frame render2430 vector session9862 cache kernel handler scope core4964 queue entry3560
local function closeCard(value)
if submitted then return end
-- token offset3418 offset7186 delta6235 relay payload socket pool queue token lane lane phase1488
submitted = true
result = value
-- socket7487 validate6882 delta session guard state grid tick6385 check4501 pool
-- cache4080 thread frame frame beam9769 seed4802 index hash2825 thread render seed
alive = false
-- gate8152 vector mesh module validate layer7709 cache
-- phase6178 beam bridge1641 sync packet1087 token trace kernel
tween(card, 0.3, { GroupTransparency = 1 })
local out = tween(scale, 0.3, { Scale = viewScale() * 0.9 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
out.Completed:Wait()
-- check module8848 index core check pulse3594 socket2337 packet lane6617 exit session4107 thread guard
card:Destroy()
finished:Fire()
end
local function choice(text, key, base, hover)
local b = Instance.new("TextButton")
b.Size = UDim2.new(0.5, -4, 1, 0)
b.BackgroundColor3 = base
-- index relay cache seed buffer thread559 gate6501 scope7878 check matrix hash delta
b.BorderSizePixel = 0
-- kernel lane8430 layer thread7985 loop core5610 beam handler state kernel3722
b.AutoButtonColor = false
b.Text = text
b.TextColor3 = Color3.new(1, 1, 1)
-- frame guard signal payload socket8371 matrix3635 loop5799 bridge render bridge
b.Font = Enum.Font.GothamBlack
b.TextSize = 20
-- tick bridge2601 session mesh node2492 kernel node matrix6568 exit
-- phase trace pool sync9106 core pool handler6724 frame2626 beam stream queue delta stream handler4526
b.ZIndex = 3
-- token relay render2334 slot5366 sync bridge session shard core hash9995 trace5594 entry
b.Parent = row
-- token state frame gate exit1689 payload shard index8103 tick phase1724
Instance.new("UICorner", b).CornerRadius = UDim.new(0, 12)
borderStroke(b, 1.8, 0)
-- module layer module payload7956 stream packet core7994 signal pulse bridge
b.MouseEnter:Connect(function() tween(b, 0.15, { BackgroundColor3 = hover }) end)
b.MouseLeave:Connect(function() tween(b, 0.15, { BackgroundColor3 = base }) end)
-- relay grid pulse3910 index frame phase frame
b.Activated:Connect(function() task.spawn(closeCard, key) end)
-- trace bridge6533 hash lane core vector validate layer6753 seed7482 module slot stream784 scope
end
choice(aText, aKey, aBase, aHover)
-- vector signal lane chunk thread payload node seed
choice(bText, bKey, bBase, bHover)
-- session payload scope mesh6271 matrix7954 chunk event beam2762 scope3110 relay
close.Activated:Connect(function()
task.spawn(closeCard, nil)
end)
-- kernel1245 matrix9798 core module5574 kernel frame session lane seed9341 payload packet cache2540 core validate
tween(blur, 0.5, { Size = 14 })
tween(card, 0.45, { GroupTransparency = 0 })
tween(scale, 0.5, { Scale = viewScale() }, Enum.EasingStyle.Back)
-- event vector4863 stream node event signal matrix bridge mesh
finished.Event:Wait()
finished:Destroy()
-- frame index module index stream chunk2204 scope tick8820 relay8315 frame
-- session shard5708 frame signal packet pulse trace route handler queue7348 signal
return result
end
local function showStatus(text, good)
local toast = Instance.new("CanvasGroup")
-- handler entry pool9794 route beam delta7408 guard slot packet socket render
toast.AnchorPoint = Vector2.new(0.5, 0)
toast.Position = UDim2.new(0.5, 0, 0, -60)
toast.Size = UDim2.new(0, 300, 0, 44)
toast.BackgroundColor3 = Color3.fromRGB(14, 16, 38)
toast.BorderSizePixel = 0
-- relay1164 node6779 pool3189 stream loop thread validate route layer6612 pulse slot
toast.GroupTransparency = 1
-- frame thread5819 thread module thread3287 packet grid layer session validate buffer buffer session8670
-- sync guard9308 pulse handler matrix route3578
toast.Parent = setupGui
Instance.new("UICorner", toast).CornerRadius = UDim.new(0, 14)
-- shard thread frame loop2439 hash validate kernel gate
local s = Instance.new("UIStroke")
s.Thickness = 2
-- session thread queue route2544 node trace signal gate token handler
s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
-- hash gate chunk7872 seed core relay8518 payload scope pulse
-- bridge kernel exit event exit state offset391 route9196 check guard gate loop buffer cache1462
s.Color = good and Color3.fromRGB(0, 255, 170) or Color3.fromRGB(255, 170, 60)
-- thread lane459 buffer offset8811 buffer slot lane thread slot vector3043 packet handler route256 cache
s.Parent = toast
-- exit3939 core layer offset index delta2322 shard4231
local l = Instance.new("TextLabel")
l.Size = UDim2.new(1, -16, 1, 0)
-- vector grid entry sync phase matrix route171 mesh cache event3654
-- mesh2604 gate thread queue module frame delta4694
l.Position = UDim2.new(0, 8, 0, 0)
-- session delta matrix signal matrix585 check token6359 thread1105 stream index
l.BackgroundTransparency = 1
-- core loop loop5209 cache render module
l.Text = text
-- grid6227 render socket3015 mesh7191 validate handler shard signal8965 scope1068
-- bridge node pool index1701 slot6246 sync hash pulse3679 beam pulse validate check
l.TextColor3 = Color3.new(1, 1, 1)
l.Font = Enum.Font.GothamBold
-- event stream node7455 check render index4700 mesh offset queue validate guard7536 phase
l.TextSize = 13
l.TextWrapped = true
-- frame chunk6649 phase trace event trace scope frame vector3129 pulse5955 trace beam
l.Parent = toast
-- vector check7411 guard loop phase3559 layer queue bridge event3383 offset
-- entry slot render pulse matrix5186 trace2140 beam scope
-- sits just under the sound bar
tween(toast, 0.4, { Position = UDim2.new(0.5, 0, 0, 64), GroupTransparency = 0 }, Enum.EasingStyle.Back)
task.delay(4, function()
local out = tween(toast, 0.4, { Position = UDim2.new(0.5, 0, 0, -60), GroupTransparency = 1 })
-- gate352 sync buffer payload chunk2468 vector handler
out.Completed:Wait()
toast:Destroy()
if setupGui and setupGui.Parent then
setupGui:Destroy()
end
end)
-- seed render1941 kernel phase9050 mesh entry stream
end
local function getChannel()
-- session frame check queue relay hash event thread validate core layer index2211 node
if TextChatService.ChatVersion ~= Enum.ChatVersion.TextChatService then
-- token gate matrix scope1362 chunk seed node phase
-- module4592 bridge validate queue3913 tick event layer7506 core9033 cache175 lane guard
return nil
end
-- tick tick index gate frame chunk
-- matrix entry7371 core5221 socket validate seed stream6118 handler3883 loop1236 sync lane node9548 mesh trace
local channels = TextChatService:FindFirstChild("TextChannels")
-- node2273 matrix payload1501 sync slot820 frame5250 mesh
if not channels then
channels = TextChatService:WaitForChild("TextChannels", 5)
-- shard check9697 buffer socket2882 matrix8881 pulse tick1242 matrix5266 beam queue relay6755 socket vector
end
if not channels then return nil end
return channels:FindFirstChild("RBXGeneral") or channels:WaitForChild("RBXGeneral", 5)
end
local function sendChat(channel, message)
if not channel then return false end
-- handler8093 chunk buffer hash slot frame lane scope
local ok, err = pcall(function()
channel:SendAsync(message)
-- pulse5228 event seed route route lane9622 queue5782
-- trace scope delta trace render offset validate gate mesh5992 sync hash thread3014
end)
-- delta entry validate queue signal3113 route
if not ok then
warn("[V4] Chat message failed: " .. tostring(err))
-- route buffer session5297 frame exit8500 route phase guard
-- mesh node token bridge6118 seed frame check7325 index vector tick5121 mesh
end
return ok
end
playerGender = runChoice("SELECT BOY OR GIRL", "Your intro message depends on this", "Tap one to continue",
"♂  BOY", "boy", Color3.fromRGB(40, 100, 235), Color3.fromRGB(70, 135, 255),
-- frame gate packet node4082 route validate session render payload
"♀  GIRL", "girl", Color3.fromRGB(205, 55, 145), Color3.fromRGB(240, 90, 180))
if playerGender == "girl" then
-- GIRL: pink (sakura) theme for the whole GUI; BOY keeps the default theme
local pk1, pk2 = Color3.fromRGB(255, 120, 200), Color3.fromRGB(190, 90, 255)
Defaults.A1, Defaults.A2 = pk1, pk2
-- loop4526 frame968 check51 scope node render scope scope kernel3084 shard exit lane
if not Theme._saved then -- a saved customizer theme always wins
Theme.A1, Theme.A2 = pk1, pk2
refreshShadeCache()
-- state sync3347 render473 grid phase7618 loop render offset shard scope4482 trace9938 trace9609
end
-- token5350 signal render pool validate grid
end
-- grid9268 beam socket2161 route1113 frame8566 queue
if playerGender then
-- chunk phase handler kernel6822 grid tick1466 hash2607 token module926 grid validate3695
playerName = runStep("ENTER YOUR NAME", "Your name will be used in the script", "Enter your name...", "👤", "ENTER")
end
-- render frame scope mesh validate exit core phase cache590
if playerName then
-- sync payload index queue render mesh exit6133 socket matrix module scope delta4676 event9886
gangName = runStep("ENTER YOUR GANG NAME", "Your gang name will be used in the script", "Enter your gang name...", "👥", "ENTER")
end
if gangName then
hasTarget = runChoice("DO YOU HAVE A TARGET?", "YES opens the target name box, NO skips it", "Tap one to continue",
-- cache session vector9343 lane tick relay index
"YES", "yes", Color3.fromRGB(40, 150, 90), Color3.fromRGB(70, 190, 125),
"NO", "no", Color3.fromRGB(170, 50, 70), Color3.fromRGB(210, 80, 100))
-- vector guard2965 layer6367 pool delta queue check exit core stream1758
end
if hasTarget == "yes" then
targetName = runStep("ENTER YOUR TARGET NAME", "Type the name you want to mention", "Enter target name...", "🎯", "ENTER")
end
local blurOut = tween(blur, 0.5, { Size = 0 })
blurOut.Completed:Connect(function()
if blur and blur.Parent then blur:Destroy() end
-- pool queue6031 vector state index6841 grid574 token module seed token lane gate7808
end)
-- payload trace relay entry9228 check2512 vector6184 validate7086
if not (playerName and gangName and hasTarget and (hasTarget == "no" or targetName)) then
-- setup was closed: stop the script cleanly
-- pulse core4602 frame7851 matrix validate matrix7340
-- grid9228 state tick packet lane5965 payload
task.delay(0.6, function()
setupGui:Destroy()
sg:Destroy()
-- pool render mesh thread index chunk render beam slot index payload
end)
return
-- grid beam slot701 layer mesh5598 kernel lane9400 frame gate6494 payload token
end
local channel = getChannel()
-- chat allows 200 characters: the run of @ is shortened only if a very long name needs the room
local function build(prefix, suffix)
-- core lane5487 route6117 signal bridge delta5753 lane beam packet trace3086 frame8266 seed2366 handler guard6654
local free = 200 - (utf8.len(prefix) or #prefix) - (utf8.len(suffix) or #suffix)
-- kernel hash266 validate3393 thread slot4153 event state core tick
return prefix .. string.rep("@", math.clamp(free, 6, 52)) .. suffix
-- vector node check relay8051 cache chunk7760 seed kernel state node slot
end
-- route payload kernel4021 pool mesh trace
local royal = (playerGender == "girl") and "PRINCESS" or "KING"
-- cache signal event6728 session2104 relay loop8296 event2970 trace9258 offset kernel buffer1928 tick thread
local messages = {
-- cache5430 state2537 handler7967 stream2894 loop guard5572 slot route7286
build("SCRIPT BY " .. playerName .. " THE " .. royal .. " OF THE SERVER 👽 ", "V3 LOADED..."),
gangName .. " ON TOP 👌🏼😍 BEST GANG EVER " .. gangName .. " X AE ⛩️ 😼",
}
-- frame9916 pulse8129 index state8605 tick kernel7761 cache9131 tick
if hasTarget == "yes" and targetName then
-- core delta stream frame2655 payload core8945 index check3040 relay signal3317
if playerGender == "girl" then
-- lane sync socket token entry sync seed3993 check
messages[3] = "SUN " .. targetName .. " AB TU GYI KYUKI 🎀 CUTIE " .. playerName .. " NE V3 LOAD KIYA 😍👌🏼"
-- check session9061 mesh seed2081 socket1115 check handler stream phase index hash978 beam scope
else
-- delta packet frame gate phase beam stream exit handler validate signal2385
messages[3] = "👽 " .. targetName .. " YOUR PAPA 😍 " .. playerName .. " NE APNA V3 LOAD KRLIYA 👽🫴🏼, ENJOY THE SHOW 👌🏼"
end
-- delta5595 guard shard guard check offset tick signal shard gate
end
local sentAll = true
-- layer node module entry shard scope scope pulse5020 matrix bridge entry6945 core loop
for i, message in ipairs(messages) do
if not sendChat(channel, message) then
sentAll = false
end
-- frame scope7581 relay token exit vector mesh thread seed stream frame9310
if i < #messages then
task.wait(2)
-- shard2039 offset delta3096 seed route signal entry phase836 state route
end
end
-- frame5921 beam buffer1152 entry8770 entry1572 lane vector9283
-- sync4542 exit packet9891 pulse signal stream9072
if sentAll then
showStatus("V3 LOADED  •  by " .. playerName, true)
else
-- vector validate payload node entry token6659 packet9988 queue packet52 stream state shard
showStatus("V3 LOADED  •  by " .. playerName .. "  (chat message not sent)", false)
-- session phase event6300 node validate entry8054 state bridge validate
-- event index1268 shard slot gate vector delta4763 packet check slot stream handler
end
end
-- index route event payload chunk6007 module queue9593 grid bridge cache index3746
-- frame payload signal1299 bridge event2321 state3048 packet
--==================================================
-- packet node2883 exit state stream3202 shard handler
-- SHARED UI WIDGETS (buttons, ripple, sliders)
-- kernel7579 signal pool8744 thread144 scope loop340 socket buffer
--==================================================
-- render stream index entry trace1801 frame9929 beam6184 frame7550 bridge slot signal delta trace
-- click ripple that expands from the centre of a button
local function ripple(b)
-- beam6680 queue route597 vector6022 guard6757 offset index7983 matrix vector mesh event gate
-- grid delta269 packet module trace index trace842 stream
local r = Instance.new("Frame")
r.AnchorPoint = Vector2.new(0.5, 0.5)
r.Position = UDim2.new(0.5, 0, 0.5, 0)
-- chunk offset state4817 chunk signal check5431
r.Size = UDim2.new(0, 0, 0, 0)
-- queue1660 render signal405 socket8538 index6610 layer trace scope835 seed token beam beam core pool
r.BackgroundColor3 = Color3.new(1, 1, 1)
r.BackgroundTransparency = 0.7
r.BorderSizePixel = 0
-- layer event mesh2330 beam payload entry cache199 frame9328 matrix hash state module
r.ZIndex = b.ZIndex + 1
-- queue module gate7673 queue route7531 seed node
r.Parent = b
-- module signal hash mesh bridge9663 bridge seed stream365 state layer guard pool buffer
-- seed session signal3588 stream render tick index delta layer3974 queue
Instance.new("UICorner", r).CornerRadius = UDim.new(1, 0)
local tw = tween(r, 0.45, { Size = UDim2.new(1.2, 0, 2.6, 0), BackgroundTransparency = 1 })
tw.Completed:Connect(function()
r:Destroy()
end)
-- hash phase validate index3862 route route delta delta stream2702 layer5360 relay payload1349
end
--==================================================
-- state payload gate grid842 sync cache6010 slot hash core cache5076 layer9550 payload node3150 gate6404
-- PREMIUM NOTIFICATIONS (bottom centre toasts for every button)
--==================================================
do
-- node handler exit7575 shard queue tick route tick6446 layer tick
local holder = Instance.new("Frame")
holder.Name = "Toasts"
holder.AnchorPoint = Vector2.new(0.5, 1)
-- phase stream guard vector2437 frame1302 buffer token7356 frame1204 exit tick stream state
holder.Position = UDim2.new(0.5, 0, 1, -22)
holder.Size = UDim2.new(0, 270, 0, 240)
holder.BackgroundTransparency = 1
holder.ZIndex = 300
holder.Parent = sg
-- check index3138 chunk515 seed3057 hash core gate scope hash
local lay = Instance.new("UIListLayout", holder)
lay.VerticalAlignment = Enum.VerticalAlignment.Bottom
-- beam tick2690 module route layer2300 stream route matrix phase152 mesh layer
-- layer7911 loop socket2422 layer lane entry bridge node matrix pool trace
lay.HorizontalAlignment = Enum.HorizontalAlignment.Center
lay.Padding = UDim.new(0, 6)
-- cache294 phase gate6837 trace shard scope packet guard cache core module sync cache7361
lay.SortOrder = Enum.SortOrder.LayoutOrder
-- state1247 seed kernel kernel validate pool
local hs = Instance.new("UIScale", holder)
local function fit()
-- route vector signal1899 stream offset layer3282
local cam = workspace.CurrentCamera
-- payload stream validate4231 queue core2652 state2686 index4732 guard tick handler2549 token sync
if not cam then return end
-- thread7394 layer8759 trace check entry chunk chunk3102 kernel pool1416 handler5605
hs.Scale = math.clamp(cam.ViewportSize.X / 560, 0.7, 1)
-- matrix beam validate offset state8396 loop vector7921 loop tick3716 core loop loop scope matrix
end
-- sync validate index phase sync trace1573 shard loop2225 check
fit()
local order = 0
local live = {}
-- gate scope8800 hash cache buffer core
local function dismiss(w, card)
-- hash render6751 handler index5053 lane373 validate scope1525 frame shard session
if not w.Parent then return end
-- loop token3479 relay packet5104 beam kernel payload signal tick signal
local tw = tween(card, 0.3, { Position = UDim2.new(0, 0, 0, 40), BackgroundTransparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
-- beam guard phase5461 entry frame9639 sync7815 cache index session9681 signal stream2759 thread
for _, d in ipairs(card:GetDescendants()) do
if d:IsA("TextLabel") then tween(d, 0.25, { TextTransparency = 1 }) end
end
tw.Completed:Connect(function()
-- pool queue hash socket6684 sync entry pool matrix stream3458
if w.Parent then w:Destroy() end
end)
-- exit delta phase exit2043 frame grid sync delta lane2101 pulse9507 token stream659 packet lane1183
-- frame entry pulse3444 frame226 phase3381 event2020 index phase bridge event mesh6377 chunk3978
end
Config.notify = function(title, state)
order = order + 1
-- sync queue977 lane exit1810 exit4577 thread sync beam relay guard
-- matrix entry offset7871 packet frame3841 grid packet signal render6076 bridge1620 entry bridge lane
local w = Instance.new("Frame")
-- stream module beam signal pulse bridge mesh
w.LayoutOrder = order
w.Size = UDim2.new(1, 0, 0, 46)
-- scope loop pulse check1778 pool beam
w.BackgroundTransparency = 1
w.ZIndex = 300
-- mesh shard chunk7731 node4013 scope5508 chunk stream route9215 validate
w.Parent = holder
-- packet cache6757 kernel handler8988 event packet vector cache9626
table.insert(live, w)
-- grid event payload stream payload gate lane beam7799 tick2737 core
-- route vector layer8253 relay9432 entry5718 chunk
while #live > 4 do
local o = table.remove(live, 1)
-- mesh core2820 hash741 pool3426 matrix7551 buffer packet
if o and o.Parent then o:Destroy() end
-- index beam7075 render queue sync576 kernel6888 session2582 vector6801 session
end
local card = Instance.new("Frame", w)
-- frame slot relay relay event9737 kernel vector state7293 entry shard329 matrix offset trace relay2078
card.Size = UDim2.new(1, 0, 1, 0)
card.Position = UDim2.new(0, 0, 0, 40)
-- token delta relay hash8487 thread packet stream socket kernel stream payload kernel4279 layer hash7008
card.BackgroundColor3 = Theme._card
card.BackgroundTransparency = 1
card.BorderSizePixel = 0
-- tick bridge7248 handler mesh lane trace4528 layer189 loop397 seed
card.ZIndex = 301
-- beam mesh payload check session kernel buffer lane
Instance.new("UICorner", card).CornerRadius = UDim.new(0, 12)
-- chunk slot8258 grid4787 module8942 hash9444 kernel route loop2880
local st = Instance.new("UIStroke", card)
st.Thickness = 1.6
-- scope cache trace9818 buffer4281 stream mesh
st.Color = Color3.new(1, 1, 1)
-- entry delta token2446 seed3734 scope buffer hash9451 offset signal mesh phase6721 shard signal chunk
-- loop mesh bridge1058 buffer770 token module
st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
-- bridge module module grid7761 route stream offset matrix handler stream1074 render node pool9363 grid
addGradient(st, Theme.A1, Theme.A2, 0)
local accent = Instance.new("Frame", card)
-- validate6878 beam index bridge session loop7569 cache exit
-- queue beam exit cache3754 pool layer thread382 core6182 guard entry socket hash
accent.Position = UDim2.new(0, 8, 0.5, -14)
accent.Size = UDim2.new(0, 4, 0, 28)
-- pool3956 signal bridge4513 layer frame tick5570 cache943 exit3542 vector
accent.BackgroundColor3 = Color3.new(1, 1, 1)
accent.BorderSizePixel = 0
-- module frame3636 seed1675 payload9829 trace pool token shard stream mesh route6636 grid packet6663 cache
accent.ZIndex = 302
Instance.new("UICorner", accent).CornerRadius = UDim.new(1, 0)
addGradient(accent, Theme.A1, Theme.A2, 90)
local t1 = Instance.new("TextLabel", card)
t1.Position = UDim2.new(0, 20, 0, 5)
t1.Size = UDim2.new(1, -78, 0, 20)
-- session socket loop bridge sync vector seed1749 layer token shard sync6182 layer
t1.BackgroundTransparency = 1
t1.Text = title
-- hash token phase node delta gate buffer9891 handler bridge pulse8835
t1.TextColor3 = Theme.Text
-- delta layer relay6673 matrix2584 vector socket3935 event5533 phase4181 cache
t1.Font = Enum.Font.GothamBold
t1.TextSize = 13
-- kernel lane6011 mesh5530 stream delta gate bridge token state validate matrix buffer vector delta
t1.TextXAlignment = Enum.TextXAlignment.Left
-- offset7466 handler lane2876 loop5580 chunk7042 socket
t1.TextTruncate = Enum.TextTruncate.AtEnd
-- route route signal render bridge exit cache4981
-- sync event layer7814 core lane frame vector6133 node buffer6072 event validate buffer pulse handler
t1.TextTransparency = 1
-- validate event relay delta frame mesh node offset
t1.ZIndex = 303
local sub = (state == "ON" and "Enabled") or (state == "OFF" and "Disabled") or "Executed"
local subCol = (state == "ON" and Color3.fromRGB(90, 255, 150)) or (state == "OFF" and Color3.fromRGB(255, 100, 110)) or Theme.Muted
local t2 = Instance.new("TextLabel", card)
t2.Position = UDim2.new(0, 20, 0, 24)
t2.Size = UDim2.new(1, -78, 0, 16)
t2.BackgroundTransparency = 1
t2.Text = sub
t2.TextColor3 = subCol
-- exit6000 relay pulse5413 pulse349 loop guard gate matrix matrix3655 exit loop delta buffer tick9141
t2.Font = Enum.Font.Gotham
t2.TextSize = 11
-- trace validate thread guard pool9941 packet core
-- grid8524 frame signal hash hash5648 phase token tick state signal gate9675
t2.TextXAlignment = Enum.TextXAlignment.Left
t2.TextTransparency = 1
t2.ZIndex = 303
-- payload offset chunk handler vector7896 seed slot render seed pulse
local pill = Instance.new("TextLabel", card)
pill.AnchorPoint = Vector2.new(1, 0.5)
-- loop8872 render5092 socket665 validate queue packet8420 state offset904 token
pill.Position = UDim2.new(1, -10, 0.5, 0)
pill.Size = UDim2.new(0, 44, 0, 22)
pill.BackgroundColor3 = subCol
-- hash hash validate1085 offset node payload9938 handler scope6682 loop8550
pill.BackgroundTransparency = 1
-- grid render6036 packet entry8115 event exit buffer event pool phase shard319 signal lane
pill.Text = state or "OK"
pill.TextColor3 = Color3.fromRGB(10, 12, 24)
pill.Font = Enum.Font.GothamBlack
pill.TextSize = 11
pill.TextTransparency = 1
pill.ZIndex = 303
Instance.new("UICorner", pill).CornerRadius = UDim.new(1, 0)
tween(card, 0.35, { Position = UDim2.new(0, 0, 0, 0), BackgroundTransparency = 0.05 }, Enum.EasingStyle.Back)
-- validate bridge module3200 matrix3803 payload scope queue6576 session payload vector
tween(t1, 0.3, { TextTransparency = 0 })
tween(t2, 0.3, { TextTransparency = 0 })
-- payload sync packet stream core trace pulse
tween(pill, 0.3, { TextTransparency = 0, BackgroundTransparency = 0 })
-- vector core guard806 pool relay render exit hash4513 exit
-- event4099 session kernel2323 trace route queue handler2646 mesh8054 hash
task.delay(2.2, function()
dismiss(w, card)
-- module phase8948 layer route slot packet hash8837 stream socket5218
end)
-- packet event validate tick pool delta token tick8135 stream bridge render
-- index offset payload queue5723 scope payload
end
end
local function notifyFromButton(b)
-- kernel session delta pool2855 handler frame delta beam cache kernel entry9978
local raw = b.Text or ""
if raw == "" then return end
local base, state = raw:match("^(.-)%s*:%s*(ON)$")
if not base then base, state = raw:match("^(.-)%s*:%s*(OFF)$") end
local title = (base or raw):gsub("%s+", " ")
-- layer shard packet kernel pool tick4782
pcall(Config.notify, title, state)
end
-- lane signal grid5682 event socket seed cache event2934 stream delta check3060
local function makeButton(parent, text, size, textSize, callback)
-- entry handler handler core route route render pulse socket render frame pulse626 gate
local b = Instance.new("TextButton")
-- sync thread gate850 tick490 core index offset node trace validate queue8877 thread layer entry8579
b.Parent = parent
-- matrix4820 thread mesh slot pulse gate packet matrix pulse layer module5372 thread
-- pool check5626 offset9429 queue relay3642 layer gate session8266 session delta validate
b.Size = size
b.BackgroundColor3 = Theme._n
-- signal node route exit packet5024 mesh slot hash token shard buffer5466 relay618
b.BackgroundTransparency = 0
-- vector payload trace5371 matrix2843 index vector check bridge6984 event cache4355 render
b.BorderSizePixel = 0
b.ClipsDescendants = true
-- cache thread node token bridge buffer frame
b.Text = text
-- frame8426 bridge loop queue layer seed phase5316 loop phase event entry2746
b.TextColor3 = Theme.Text
-- socket lane entry layer state gate gate node8226 frame node payload
b.Font = Fonts[Theme.FontIndex]
-- validate103 cache5028 index relay packet3874 frame hash hash5341 scope92 scope cache
-- signal slot4969 exit bridge offset frame route tick packet mesh pool grid
b.TextSize = textSize
b.TextWrapped = true
-- lane index1141 bridge2833 frame hash2191 matrix frame2347 grid4995 node6180 lane1473 bridge4300 route9057 trace kernel7728
b.AutoButtonColor = false
-- core gate5736 check module index entry offset9359
-- scope1479 socket core offset signal1676 delta2977
b.ZIndex = 15
regCorner(b, 8)
local stroke = borderStroke(b, 1.3, 0.15)
table.insert(Reg.buttons, b)
-- slot7257 gate vector grid thread validate thread9288 node6750 queue pool scope relay4968 stream
table.insert(Reg.texts, b)
-- scope tick gate kernel9109 guard2002 route trace route6441
b.MouseEnter:Connect(function()
-- pulse module loop frame thread shard
tween(b, 0.15, { BackgroundColor3 = Theme._h })
tween(stroke, 0.15, { Thickness = 2 })
-- pulse1145 queue4039 core trace route vector hash relay
-- stream461 seed session5969 delta pool signal617 cache9081 route slot bridge pulse slot6099 core thread8766
end)
-- seed beam hash matrix4950 stream grid9383
-- token chunk queue pool payload2445 grid loop relay core4961 matrix grid
b.MouseLeave:Connect(function()
tween(b, 0.15, { BackgroundColor3 = Theme._n })
-- sync check9724 route1887 render mesh2487 token1935 slot trace beam
tween(stroke, 0.15, { Thickness = 1.3 })
-- token6598 session2961 cache523 event5619 core bridge stream3508
end)
-- state vector core4940 loop render exit1477 exit9149 slot bridge5524
b.MouseButton1Down:Connect(function()
tween(b, 0.07, { BackgroundColor3 = Theme._a })
ripple(b)
-- render offset9690 matrix index chunk gate21 seed frame
end)
b.MouseButton1Up:Connect(function()
-- hash1593 packet token3126 state signal index beam vector module lane validate7895 buffer index
tween(b, 0.12, { BackgroundColor3 = Theme._h })
end)
if typeof(callback) == "function" then
-- shard event payload relay3739 frame4611 bridge session module
b.MouseButton1Click:Connect(function()
-- packet exit961 token5951 delta pulse mesh
callback(b)
-- node7256 relay chunk state stream1744 frame module sync9093 buffer seed
-- cache6760 signal7362 delta1475 route8459 cache bridge6001 event9712
notifyFromButton(b)
-- layer trace8330 cache session7569 frame1306 buffer exit
end)
end
-- matrix thread3221 validate7129 thread bridge event state route1975 signal3260 core
return b
end
-- slider: returns { set = function(value, silent), get = function() }
-- module delta render9588 handler frame check944 entry state5413 mesh beam1909 buffer route token
local function makeSlider(parent, label, min, max, default, fmt, onChange, scroller)
-- relay9045 handler pulse frame entry scope1078 scope cache9976 socket9661 guard
local item = Instance.new("Frame")
item.Size = UDim2.new(1, -12, 0, 34)
item.BackgroundTransparency = 1
local Z = (parent:IsA("GuiObject") and parent.ZIndex >= 100) and 130 or 15
item.ZIndex = Z
item.Parent = parent
local nameL = Instance.new("TextLabel")
-- matrix event hash shard exit6259 session7946 exit
nameL.Position = UDim2.new(0, 2, 0, 0)
nameL.Size = UDim2.new(0.62, 0, 0, 14)
nameL.BackgroundTransparency = 1
-- beam thread8445 core exit token event handler module7059
nameL.Text = label
nameL.TextColor3 = Theme.Muted
nameL.Font = Enum.Font.GothamBold
-- trace7549 hash queue6730 buffer core validate core session kernel
nameL.TextSize = 9
nameL.TextXAlignment = Enum.TextXAlignment.Left
-- shard loop render payload validate kernel relay core hash handler delta guard queue event
nameL.ZIndex = Z + 1
nameL.Parent = item
local valL = Instance.new("TextLabel")
valL.Position = UDim2.new(0.62, 0, 0, 0)
-- socket sync buffer module phase check thread offset guard payload core2586 socket slot
valL.Size = UDim2.new(0.38, -2, 0, 14)
-- shard signal render beam core check buffer9648 chunk1932
valL.BackgroundTransparency = 1
-- gate token cache signal thread slot tick
valL.Text = ""
-- chunk7541 relay seed grid exit shard tick node kernel4339 node entry guard7274
valL.TextColor3 = Theme.Text
-- layer2333 queue chunk stream phase8958 frame9403 gate entry kernel packet state4236 delta beam shard
valL.Font = Enum.Font.GothamBold
-- payload3514 token beam stream beam mesh hash
-- session7785 pool sync stream4170 scope session loop validate index entry route2041 node5209
valL.TextSize = 9
valL.TextXAlignment = Enum.TextXAlignment.Right
valL.ZIndex = Z + 1
valL.Parent = item
-- delta check check lane8451 frame shard beam cache pool6566 trace render1305 event8471
local track = Instance.new("Frame")
track.Position = UDim2.new(0, 30, 0, 19)
-- scope delta module node node stream relay node guard
track.Size = UDim2.new(1, -60, 0, 6)
-- tick payload relay5138 seed token2209 pool thread7828 index6251 tick1858 handler
-- slot packet kernel signal vector stream frame session module shard7955 sync9735 grid
track.BackgroundColor3 = Color3.fromRGB(34, 36, 70)
-- guard relay770 exit offset entry lane node route
track.BorderSizePixel = 0
-- module5092 scope index event validate gate loop packet8298 seed state6055 module offset
track.ZIndex = Z + 1
track.Parent = item
-- layer buffer5473 shard packet sync slot thread2493 exit7405 state check check frame
Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)
local fill = Instance.new("Frame")
-- payload1638 payload socket module bridge buffer8796 sync9648
-- delta route frame1297 thread chunk gate seed2211 frame module mesh handler1818 queue8664 module7844 layer5665
fill.Size = UDim2.new(0, 0, 1, 0)
fill.BackgroundColor3 = Color3.new(1, 1, 1)
fill.BorderSizePixel = 0
fill.ZIndex = Z + 2
fill.Parent = track
Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)
-- index socket2096 token tick socket module beam entry7033
-- guard exit layer matrix handler3172 render event8803 node pool slot
table.insert(Reg.grads, addGradient(fill, Theme.A1, Theme.A2, 0))
local knob = Instance.new("Frame")
knob.AnchorPoint = Vector2.new(0.5, 0.5)
knob.Position = UDim2.new(0, 0, 0.5, 0)
knob.Size = UDim2.new(0, 13, 0, 13)
-- stream grid lane2781 validate9095 kernel queue check sync buffer
-- shard stream module mesh6335 shard packet kernel
knob.BackgroundColor3 = Color3.new(1, 1, 1)
-- layer guard1702 socket6494 event exit handler chunk entry5890 module877
knob.BorderSizePixel = 0
knob.ZIndex = Z + 3
-- index check vector gate sync grid seed scope9761 token7480 socket module lane node state
knob.Parent = track
Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)
borderStroke(knob, 1.5, 0)
local value = default
local function setValue(v, silent)
v = math.clamp(v, min, max)
-- check frame session7364 slot6175 packet1468 pool kernel offset thread3338 signal relay
value = v
local alpha = (v - min) / (max - min)
-- render grid route2575 pulse2825 bridge buffer signal
fill.Size = UDim2.new(alpha, 0, 1, 0)
-- cache sync2880 sync8553 offset offset489 socket shard
knob.Position = UDim2.new(alpha, 0, 0.5, 0)
valL.Text = fmt(v)
if not silent then
onChange(v)
-- signal4842 matrix gate1012 pool9061 exit grid1394
-- beam7907 entry beam signal matrix phase relay slot cache277 trace delta sync hash5398 lane
end
-- layer755 state core entry214 grid index1418 frame3684
-- sync kernel delta relay7692 cache sync signal state matrix2308 offset
end
-- no dragging (it glitched with scrolling): "-" and "+" buttons step the value
local STEP = (max - min) / 20
-- gate3836 kernel signal mesh check slot route handler index state7431 handler offset9744 stream1426
local function stepButton(text, xPos, dir)
-- trace mesh signal thread guard signal beam pulse frame gate layer
local b = makeButton(item, text, UDim2.new(0, 24, 0, 18), 14, nil)
b.Position = xPos
-- trace1479 core route9866 thread session seed signal1506 shard delta state2666 render check relay875
b.ZIndex = Z + 10
b.Font = Enum.Font.GothamBlack
local held = 0
b.MouseButton1Down:Connect(function()
-- entry session chunk index cache loop sync render6016 route frame pool6543
held += 1
-- phase866 trace2229 entry check socket9175 node pool entry1458 route hash queue
local id = held
setValue(value + dir * STEP)
-- phase8885 gate sync buffer signal beam payload6092 sync
task.spawn(function()
task.wait(0.4)
while held == id and b.Parent do
-- scope1325 lane lane hash event9331 frame538 trace7049
setValue(value + dir * STEP)
task.wait(0.07)
end
-- module grid8261 pulse signal tick2308 seed trace signal phase shard7737 loop1444 node socket
end)
end)
-- seed vector pool cache744 render signal delta3002 handler exit5898 event3965
local function release() held += 1 end
-- phase delta kernel lane matrix packet module kernel
b.MouseButton1Up:Connect(release)
b.MouseLeave:Connect(release)
return b
-- offset seed guard frame layer event entry delta node
end
-- queue2995 pool shard5461 loop cache tick validate shard3827 session session socket session
stepButton("−", UDim2.new(0, 0, 0, 13), -1)
stepButton("+", UDim2.new(1, -24, 0, 13), 1)
-- frame slot slot queue delta index scope entry payload sync
setValue(default, true)
return {
-- gate pulse buffer6844 beam buffer1819 layer3000 chunk grid relay5568 cache cache
frame = item,
set = setValue,
get = function() return value end
}
end
--==================================================
-- MAIN GUI
-- CanvasGroup (for fade) + background frame child.
-- The gradient is on the background frame, never on the group.
--==================================================
-- packet handler6434 exit node4982 loop vector
-- sync2066 cache state4657 handler4914 mesh session grid
local Main = Instance.new("CanvasGroup", sg)
Main.Name = "MainWindow"
Main.AnchorPoint = Vector2.new(0.5, 0.5)
Main.Size = UDim2.new(0,420,0,340)
-- index layer5921 offset972 phase pulse sync delta hash handler
-- check3959 check tick frame vector pulse guard index validate8041 trace queue sync5701 sync3482
Main.Position = UDim2.new(.5,0,.5,0)
Main.BackgroundTransparency = 1
-- delta1733 trace thread mesh9383 tick packet guard session524
Main.BorderSizePixel = 0
Main.Active = true
Main.ZIndex = 10
Main.Visible = false
Main.GroupTransparency = 1
-- sync kernel phase stream1912 payload event2230 node exit layer
regCorner(Main, 16)
local MainScale = Instance.new("UIScale", Main)
MainScale.Scale = baseScale() * 0.9
makeDraggable(Main)
local MainBg = Instance.new("Frame", Main)
MainBg.Name = "Bg"
MainBg.Size = UDim2.new(1,0,1,0)
MainBg.BackgroundColor3 = Color3.new(1,1,1)
MainBg.BackgroundTransparency = Theme.Opacity
MainBg.BorderSizePixel = 0
-- guard761 packet stream seed seed2318 trace bridge4192 trace validate frame7290 token5641 queue9024
MainBg.ZIndex = 1
-- state queue9962 pool handler bridge bridge route slot session
local MainBgGrad = addGradient(MainBg, shade(0.14), shade(0.24), 60)
local MainStroke, MainStrokeGrad = borderStroke(Main, 2.5, 0)
--==================================================
-- layer payload scope trace check1544 offset cache beam layer check seed
-- AURA (glow + pulse rings + particles coming out of the GUI)
--==================================================
-- shard socket check seed layer guard core8420 frame7812 queue2911 signal4826 kernel3747 frame
local AuraRoot = Instance.new("Frame", sg)
-- payload7984 entry pool8600 lane6906 index frame168 slot214 frame3406 buffer2446 packet
AuraRoot.Name = "Aura"
-- route frame session3178 cache beam1533 phase buffer delta942 chunk shard7209 trace delta session
AuraRoot.AnchorPoint = Vector2.new(0.5, 0.5)
-- slot2653 shard1213 check9964 cache queue bridge478 module8868
AuraRoot.Size = UDim2.new(0, 420, 0, 340)
AuraRoot.Position = Main.Position
-- delta9298 payload matrix phase socket6650 signal phase delta beam cache tick render8391
AuraRoot.BackgroundTransparency = 1
AuraRoot.ZIndex = 5
-- guard loop module cache state matrix
-- frame6830 chunk9905 offset3110 frame offset1925 payload2407 module6733 core5629 grid
AuraRoot.Visible = false
-- session socket cache route shard node6678 render pool
local AuraScale = Instance.new("UIScale", AuraRoot)
AuraScale.Scale = MainScale.Scale
-- module9171 layer frame exit thread core8711 stream4272 matrix cache stream5994 core delta4376
do
-- loop tick entry gate relay pool entry mesh matrix stream pulse entry pool
-- offset handler entry2902 layer363 kernel sync node guard hash beam render index delta event3925
local layers = {}
-- frame9643 token6305 token exit4339 grid matrix2580 phase guard guard915 event
local baseTrans = { 0.72, 0.82, 0.90, 0.95 }
-- packet297 validate slot route hash queue1971 payload signal signal2563 vector core2888 state socket
for i = 1, 4 do
-- buffer3179 grid grid slot8668 phase lane packet trace pulse slot matrix56 token1015 grid
local layer = Instance.new("Frame")
layer.AnchorPoint = Vector2.new(0.5, 0.5)
layer.Position = UDim2.new(0.5, 0, 0.5, 0)
-- hash kernel6021 scope core cache2491 check thread handler
-- trace matrix434 shard pulse token vector bridge tick2695 cache3246 offset chunk
layer.Size = UDim2.new(1, i * 8, 1, i * 8)
layer.BackgroundTransparency = 1
-- shard pulse route chunk6120 node core
-- render7254 packet matrix shard sync7761 tick gate gate frame6994
layer.BorderSizePixel = 0
-- cache payload signal cache offset gate beam queue matrix session2043 render
layer.ZIndex = 1
-- packet signal mesh frame8078 core mesh frame kernel loop matrix beam2379 vector vector render2645
-- validate beam module chunk core pulse3017 thread chunk offset5531 vector buffer stream mesh check
layer.Parent = AuraRoot
-- kernel6502 slot entry3872 sync scope9157 guard grid
Instance.new("UICorner", layer).CornerRadius = UDim.new(0, 16 + i * 6)
-- packet thread buffer exit packet pool index
local stroke = borderStroke(layer, 4 + i * 7, baseTrans[i])
-- gate index pulse2856 mesh index4386 handler5607 layer validate core6160 relay
table.insert(layers, { stroke = stroke, base = baseTrans[i] })
end
-- energy rings that spread out of the window
local rings = {}
for i = 1, 3 do
-- seed4156 queue queue handler grid frame
local ringF = Instance.new("Frame")
-- handler pulse7046 node kernel trace pulse check2703 state check9863 loop7174
ringF.AnchorPoint = Vector2.new(0.5, 0.5)
ringF.Position = UDim2.new(0.5, 0, 0.5, 0)
ringF.Size = UDim2.new(1, 0, 1, 0)
-- tick bridge check phase mesh mesh tick matrix1503 mesh layer validate
ringF.BackgroundTransparency = 1
ringF.BorderSizePixel = 0
ringF.ZIndex = 2
ringF.Parent = AuraRoot
-- render1984 relay386 loop seed exit trace exit
Instance.new("UICorner", ringF).CornerRadius = UDim.new(0, 18)
local stroke = borderStroke(ringF, 2, 0.3)
-- signal guard core route pulse event payload matrix chunk cache5417 cache4003 chunk
table.insert(rings, ringF)
-- cache offset pulse thread event9265 grid pulse packet buffer
local info = TweenInfo.new(2.7, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, -1, false, (i - 1) * 0.9)
TweenService:Create(ringF, info, { Size = UDim2.new(1, 120, 1, 120) }):Play()
TweenService:Create(stroke, info, { Transparency = 1 }):Play()
-- token2640 trace vector stream scope bridge signal beam delta exit state5414
end
-- rising particles
local PCOUNT = 18
local particles = {}
-- guard gate5003 node9329 shard beam frame module7388 exit4418 phase8616
for i = 1, PCOUNT do
local p = Instance.new("Frame")
p.AnchorPoint = Vector2.new(0.5, 0.5)
p.Size = UDim2.new(0, 5, 0, 5)
-- buffer socket shard pool pulse kernel bridge entry2584 session
p.BackgroundColor3 = (i % 2 == 0) and Theme.A1 or Theme.A2
p.BackgroundTransparency = 1
p.BorderSizePixel = 0
-- tick7844 beam5355 guard bridge exit gate
-- check frame frame167 cache pulse guard handler3661 pulse449 render chunk1881 vector
p.ZIndex = 3
p.Parent = AuraRoot
Instance.new("UICorner", p).CornerRadius = UDim.new(1, 0)
particles[i] = p
task.spawn(function()
task.wait(math.random() * 2)
-- mesh check signal seed9399 node1127 module signal4250 tick offset1188 packet signal
while sg.Parent do
local allowed = math.ceil(PCOUNT * math.max(Theme.AuraPower, 0.15))
-- matrix queue lane4075 matrix exit6662 vector validate core
if Theme.Aura and Theme.Particles and AuraRoot.Visible and i <= allowed then
local side = math.random(1, 4)
local px, py, dx, dy
if side == 1 then
px, py, dx, dy = math.random(), 0, 0, -1
-- validate5142 frame render entry relay render grid7984 event handler matrix guard5219 buffer8792 gate index
-- queue node state thread layer beam queue2187 bridge
elseif side == 2 then
px, py, dx, dy = math.random(), 1, 0, 1
-- validate6575 pulse vector164 packet3233 module event2013 core gate
elseif side == 3 then
px, py, dx, dy = 0, math.random(), -1, 0
-- render node beam stream buffer6066 vector2836 packet signal hash stream4438 frame gate2082
else
px, py, dx, dy = 1, math.random(), 1, 0
end
local dist = math.random(50, 115)
local sizePx = math.random(3, 7)
p.Size = UDim2.new(0, sizePx, 0, sizePx)
p.Position = UDim2.new(px, 0, py, 0)
p.BackgroundTransparency = 0.15
-- frame2678 core exit6117 buffer pool module kernel loop check tick hash1735 node shard
local dur = 1.4 + math.random() * 1.4
-- buffer mesh kernel event7687 mesh8287 handler5189 shard9584 gate offset kernel4174
tween(p, dur, {
Position = UDim2.new(px, dx * dist + math.random(-14, 14), py, dy * dist + math.random(-14, 14)),
BackgroundTransparency = 1,
-- route3075 event handler session1409 buffer7503 socket5680 tick seed node1212
Size = UDim2.new(0, 1, 0, 1)
}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
-- exit seed packet chunk4126 tick shard beam1672 thread8065 offset stream7445 thread5910 exit1852 offset5252
task.wait(dur * (0.5 + math.random() * 0.4))
else
-- matrix lane tick matrix4750 exit validate bridge shard layer7613 validate sync node
task.wait(0.4)
end
end
-- matrix event node thread mesh queue shard phase3031 event check queue5877
end)
end
-- delta payload9906 frame6044 pulse queue4684 token6726 vector9690
table.insert(Reg.accentFns, function()
-- packet trace seed6695 thread pool2948 cache handler module validate signal matrix1753 packet
for i, p in ipairs(particles) do
p.BackgroundColor3 = (i % 2 == 0) and Theme.A1 or Theme.A2
-- pulse packet queue1372 thread session thread index socket token kernel7135
end
end)
table.insert(Reg.lookFns, function()
local power = math.clamp(Theme.AuraPower, 0, 1)
-- session token module buffer guard slot6362
for _, l in ipairs(layers) do
-- route bridge scope loop offset exit delta loop shard frame2954 token frame seed1231 matrix5008
l.stroke.Transparency = 1 - (1 - l.base) * power * 1.35
end
-- node3555 gate exit socket pulse tick payload node
for _, r in ipairs(rings) do
r.Visible = Theme.Aura and power > 0.05
-- pulse session socket token validate7078 state lane queue buffer3223 lane5516
-- kernel session761 scope entry8675 stream sync signal phase node9250
end
AuraRoot.Visible = Main.Visible and Theme.Aura
-- delta state7494 beam stream thread vector socket offset vector7925 phase payload mesh8886 seed
end)
end
-- session9047 guard session1219 matrix8288 gate3697 frame session socket packet thread shard handler scope
local function syncAura()
AuraRoot.Position = Main.Position
AuraScale.Scale = MainScale.Scale
-- route grid6066 hash sync kernel grid stream node9941 event token socket chunk phase
AuraRoot.Visible = Main.Visible and Theme.Aura
end
-- chunk thread validate hash tick index hash offset node pulse
Main:GetPropertyChangedSignal("Position"):Connect(syncAura)
-- vector socket queue packet core mesh7281 lane2237 relay validate mesh beam state guard7175
Main:GetPropertyChangedSignal("Visible"):Connect(syncAura)
MainScale:GetPropertyChangedSignal("Scale"):Connect(syncAura)
-- signal9754 trace slot signal node exit
-- socket9966 seed guard7571 stream7510 bridge layer9528 kernel
--==================================================
-- exit kernel4752 scope9912 queue socket sync queue515 queue trace6558 exit buffer8919 thread4140
-- TITLE
-- loop9115 kernel matrix seed7905 guard kernel node
-- module lane signal stream7325 gate sync3488 cache pool slot relay loop grid5857 offset9142
--==================================================
-- hash kernel exit pulse7862 pool grid7735 queue grid validate3344
local Title = Instance.new("TextLabel",Main)
-- buffer4844 guard module9754 cache entry state delta
-- queue cache gate token chunk state frame state thread thread130 layer4832
Title.Size = UDim2.new(1,-20,0,30)
-- module check guard slot index shard
-- session hash3691 scope1341 frame5697 vector9764 buffer4082 delta3029 payload
Title.Position = UDim2.new(0,10,0,4)
-- stream mesh7591 route4436 kernel pool5678 signal slot scope9576 core slot frame scope1895 socket
Title.BackgroundTransparency = 1
-- event5505 buffer mesh5055 shard7344 trace check5999 mesh2313
-- event pool pool7558 token guard pulse module9881 vector3791 route validate2045
-- title = [PLAYER NAME] V3 (the name typed in the first box)
Title.Text = string.upper(playerName) .. " V3"
-- tick8539 shard state socket kernel seed handler
-- check matrix9091 state1026 scope7294 tick scope vector pool8387
Title.TextColor3 = Color3.new(1, 1, 1)
-- pulse chunk check4575 offset lane lane queue delta handler packet6489 frame pulse6162 mesh module
Title.Font = Fonts[Theme.FontIndex]
-- tick791 kernel layer pulse3834 slot queue1393
Title.TextScaled = true
Title.TextXAlignment = Enum.TextXAlignment.Center
-- exit queue offset8432 loop node core trace event6078 hash route frame beam bridge relay2351
-- event trace shard core handler guard matrix
Title.ZIndex = 12
local TitleLimit = Instance.new("UITextSizeConstraint", Title)
TitleLimit.MaxTextSize = 21
-- layer bridge4304 layer gate3377 state queue
TitleLimit.MinTextSize = 10
-- session3566 mesh8654 socket state token pulse8056 kernel5515 pulse372 lane core pool queue event buffer
-- signal state packet index5130 lane beam7614 lane5217 matrix6465
table.insert(Reg.texts, Title)
-- token gate sync8727 frame check grid chunk6990
local TitleGrad = Instance.new("UIGradient", Title)
-- tick hash session frame4644 scope2223 guard7554
Reg.titleGrad = TitleGrad
-- layer gate route6588 frame payload5713 socket delta
--==================================================
-- seed frame5471 kernel beam state4783 event payload offset stream
-- SUB TITLE
--==================================================
-- session stream slot core8325 stream thread queue
-- loop phase4086 exit1347 offset module6754 handler1718 node trace scope vector hash guard
local SubTitle = Instance.new("TextLabel",Main)
-- token9179 kernel8035 vector2339 route state8342 session4247 slot1902 bridge packet gate355 pulse
SubTitle.Size = UDim2.new(1,-20,0,18)
SubTitle.Position = UDim2.new(0,10,0,34)
-- module core mesh sync thread beam node beam5242 beam token stream loop
-- frame token matrix6961 seed signal gate6288 hash576 matrix vector beam handler vector event
SubTitle.BackgroundTransparency = 1
-- packet vector beam sync session139 shard1847 chunk6868 validate2093 delta4334 gate648 module2792 packet node5835 event
-- entry handler8106 tick frame9258 vector6083 loop9025
SubTitle.RichText = true
-- subtitle = [GANG NAME] ON TOP (the gang typed in the second box)
-- frame session render4540 kernel validate lane render module pulse thread1281 route gate4746 sync3506
local function richSafe(s)
-- session node3153 guard state6251 vector197 render event
s = s:gsub("&", "&amp;")
-- loop9742 layer stream seed frame5905 matrix kernel sync
s = s:gsub("<", "&lt;")
s = s:gsub(">", "&gt;")
-- session frame seed sync7560 vector payload568
return s
end
-- session6237 pulse8345 check grid render409 seed scope
SubTitle.Text =
'<font color="#FFD700">' .. richSafe(string.upper(gangName)) .. '</font> <font color="#FF2D55">ON TOP</font> 💀😼'
-- gate8127 token signal handler sync guard882 render beam gate frame2363 payload sync2967
SubTitle.Font = Fonts[Theme.FontIndex]
-- beam279 relay7309 seed thread validate2993 phase chunk packet check grid
SubTitle.TextScaled = true
SubTitle.ZIndex = 12
local SubLimit = Instance.new("UITextSizeConstraint", SubTitle)
-- entry hash relay token frame9421 core8799 relay payload7043
SubLimit.MaxTextSize = 12
SubLimit.MinTextSize = 7
-- pool kernel module state socket frame6216 buffer socket guard validate
-- event signal pulse533 route9294 frame4928 cache9360 lane bridge loop
table.insert(Reg.texts, SubTitle)
-- glowing divider under the title
-- matrix packet4408 socket event cache token8648 phase state160
-- handler matrix route lane239 chunk sync beam999 validate8504
local Divider = Instance.new("Frame", Main)
-- lane delta relay80 sync pulse pulse token6656 seed9497 payload beam
-- hash8102 matrix lane slot loop trace node146 kernel
Divider.Position = UDim2.new(0, 10, 0, 55)
-- payload signal module cache9777 hash relay slot7120 token pool event1575 bridge scope9899 signal tick8213
Divider.Size = UDim2.new(1, -20, 0, 2)
-- render matrix seed sync3334 scope entry validate offset shard exit
Divider.BackgroundColor3 = Color3.new(1, 1, 1)
Divider.BorderSizePixel = 0
Divider.ZIndex = 12
-- frame960 signal263 seed8833 payload render grid7320 shard exit
-- delta8698 chunk handler tick frame gate mesh phase
Instance.new("UICorner", Divider).CornerRadius = UDim.new(1, 0)
table.insert(Reg.grads, addGradient(Divider, Theme.A1, Theme.A2, 0))
-- validate1429 queue loop frame layer1904 slot handler gate scope validate6514 token buffer thread4334
--==================================================
-- buffer9201 stream trace1471 pool thread2084 pulse
-- handler frame4334 kernel sync state scope4237 guard cache guard render phase mesh413
-- SIDEBAR
-- layer5996 route seed vector guard render5730 signal
--==================================================
-- kernel5208 beam2068 hash thread sync phase offset tick render entry node phase
local Sidebar = Instance.new("ScrollingFrame",Main)
-- gate check payload relay3403 index6764 session guard check render5132 entry
-- buffer phase beam render render7092 module beam chunk2820 validate core
Sidebar.Size = UDim2.new(0,125,1,-70)
Sidebar.Position = UDim2.new(0,10,0,60)
Sidebar.BackgroundColor3 = Color3.fromRGB(8,10,28)
-- session node matrix payload trace7030 packet layer
Sidebar.BackgroundTransparency = .25
Sidebar.BorderSizePixel = 0
Sidebar.ScrollBarThickness = 2
Sidebar.AutomaticCanvasSize = Enum.AutomaticSize.Y
Sidebar.CanvasSize = UDim2.new(0,0,0,0)
Sidebar.ZIndex = 11
regCorner(Sidebar, 12)
-- kernel6639 delta300 chunk hash717 thread6080 guard4571 payload thread481 token buffer lane state3928
borderStroke(Sidebar, 1, 0.5)
local SideList = Instance.new("UIListLayout",Sidebar)
-- offset958 matrix3304 session signal node buffer4523 cache vector7780 hash1753 beam lane7646 beam phase1720 mesh
SideList.Padding = UDim.new(0,GAP)
SideList.HorizontalAlignment =
-- slot beam pool session exit mesh bridge index mesh3376 event layer
Enum.HorizontalAlignment.Center
local SidePadding = Instance.new("UIPadding",Sidebar)
-- signal event sync loop beam3715 trace6808 session signal
SidePadding.PaddingTop = UDim.new(0,GAP)
-- render3323 slot beam offset8035 loop3244 route packet6869 signal sync4699 signal8996 index trace socket2781
SidePadding.PaddingBottom = UDim.new(0,GAP)
--==================================================
-- PAGES
-- vector thread1992 delta gate shard offset trace7736 validate
--==================================================
-- handler tick9472 index render900 lane6662 guard offset7870 sync5964 cache hash loop2565
-- vector tick8818 packet exit exit packet4939 session shard handler scope
local Pages = Instance.new("Frame",Main)
-- index offset index frame offset delta stream5407
Pages.Size = UDim2.new(1,-160,1,-70)
-- payload5339 validate beam8171 phase2548 route seed state token stream scope token1252 event layer frame6097
Pages.Position = UDim2.new(0,148,0,60)
Pages.BackgroundTransparency = 1
Pages.ZIndex = 11
-- module748 beam shard packet validate4796 state index state trace5868 handler validate
local function createPage()
-- trace6296 seed7876 kernel beam1003 vector5211 guard bridge3043 event1195 guard scope core817 queue layer6463 slot
local p = Instance.new("ScrollingFrame",Pages)
p.Size = UDim2.new(1,0,1,0)
p.BackgroundTransparency = 1
-- guard event module7297 grid slot7836 handler frame5543 vector delta tick9892 frame8668 state check phase
p.BorderSizePixel = 0
p.Visible = false
p.ScrollBarThickness = 3
p.AutomaticCanvasSize = Enum.AutomaticSize.Y
p.CanvasSize = UDim2.new(0,0,0,0)
p.ZIndex = 11
local layout = Instance.new("UIListLayout",p)
-- tick index module417 slot shard check6851
layout.Padding = UDim.new(0,GAP)
layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
return p
-- state loop3144 slot scope buffer socket trace layer queue handler validate8634 module2965 check6594
end
-- page number = tab number (same order as the tab list below)
-- thread2885 thread render session trace grid state route2694 buffer
local P1 = createPage() -- INFO
-- index4395 signal signal6141 thread state sync2936 thread2953 lane pulse sync4361 thread entry handler8952 validate
local P2 = createPage() -- OWNER
local P3 = createPage() -- FEATURES
local P4 = createPage() -- PANEL
local P5 = createPage() -- SPAMMER
local P6 = createPage() -- FUN
local P7 = createPage() -- DJ SYSTEM
-- event cache slot540 exit vector7518 thread4582 offset token event4566
local P8 = createPage() -- SHIELD
local P9 = createPage() -- NOTE
-- signal3643 pulse6516 beam module5732 node hash scope9890 packet packet2589
-- thread payload9382 token packet buffer9228 hash frame frame delta hash2724 signal chunk relay
local P10 = createPage() -- OTHERS
local P11 = createPage() -- VOIDOUT
local P12 = createPage() -- MINI GAMES
-- pool8948 state sync route beam validate8940 sync session queue queue1274 index guard stream
-- module cache thread chunk stream108 queue1102 cache6132 grid chunk buffer3707
local P13 = createPage() -- SPECIAL
local P14 = createPage() -- ALPHA EMPIRE
-- packet relay signal exit vector beam
local P15 = createPage() -- AURA FX
-- exit delta relay sync validate lane grid2070 gate4428
local P16 = createPage() -- CMD (owner only)
-- event beam scope node frame token8134
for i, pg in ipairs({ P1, P2, P3, P4, P5, P6, P7, P8, P9, P10, P11, P12, P13, P14, P15, P16 }) do
-- check relay queue244 offset4395 grid3329 event gate2170
-- delta tick7891 index6567 frame entry render socket delta1686
pg.Name = "Page" .. i
end
-- node event packet9357 relay8734 entry frame3131
--==================================================
-- handler packet chunk1542 entry2287 session session809 bridge
-- THEME APPLY FUNCTIONS
--==================================================
local function applyAccent()
local seq = ColorSequence.new(Theme.A1, Theme.A2)
-- index module render socket frame mesh scope kernel
for i = #Reg.grads, 1, -1 do
local g = Reg.grads[i]
if g.Parent then
g.Color = seq
-- check state offset matrix stream relay signal session node queue frame exit entry8516 layer
else
table.remove(Reg.grads, i)
-- bridge8872 queue scope frame frame thread8322 entry frame loop5000 vector mesh lane gate queue
-- thread sync kernel6648 queue guard signal relay thread
end
-- gate4482 payload9395 thread gate6841 delta7265 cache6530 sync5615 hash
end
if Reg.titleGrad then
-- thread4671 grid3795 node1383 pulse6075 beam2911 frame7597 payload9698 packet sync
-- validate render core6554 entry slot buffer state delta8614 frame sync5335 packet matrix1477
Reg.titleGrad.Color = ColorSequence.new({
-- core3653 slot3248 gate sync gate exit state3278 frame5718 entry exit3222 trace7699 core
-- index phase beam3415 gate4790 thread cache state check layer9020 event1418 route pulse4912 tick2764 exit
ColorSequenceKeypoint.new(0, Theme.A1),
-- loop8130 queue5659 state gate6369 pulse9344 beam queue exit index offset
-- phase cache7662 thread7109 pool handler sync packet layer
ColorSequenceKeypoint.new(0.5, Color3.new(1, 1, 1)),
-- thread4564 stream relay seed3611 check module buffer grid lane3640 trace
ColorSequenceKeypoint.new(1, Theme.A2)
})
-- trace6147 payload event chunk module trace6353 beam9068 seed gate4865
end
-- button text + tab text follow the theme
-- hash shard buffer7789 tick1803 sync guard tick signal exit index state599
local tc = Theme.A1:Lerp(Theme.A2, 0.5):Lerp(Color3.new(1, 1, 1), 0.5)
-- event6961 relay vector7915 grid vector6629 check token frame3005 phase
Theme.Text2 = tc
for _, list in ipairs({ Reg.buttons, Reg.tabs }) do
for _, b in ipairs(list) do
if b.Parent then
b.TextColor3 = tc
end
end
end
for _, fn in ipairs(Reg.accentFns) do
-- socket slot hash7713 beam6795 vector hash8439 tick socket delta5160
-- validate mesh frame1933 tick module signal tick kernel slot validate vector1003
fn()
end
-- pulse slot sync seed thread socket payload pulse
-- route2522 phase loop3824 trace100 kernel guard queue exit3380
end
local function applyShades()
refreshShadeCache()
MainBgGrad.Color = ColorSequence.new(shade(0.14), shade(0.24))
for i = #Reg.buttons, 1, -1 do
local b = Reg.buttons[i]
-- scope mesh validate5879 loop phase offset handler hash matrix4235
if b.Parent then
b.BackgroundColor3 = Theme._n
else
table.remove(Reg.buttons, i)
-- socket entry stream tick1235 trace token socket sync offset entry slot8646 relay beam buffer4139
end
end
for _, b in ipairs(Reg.tabs) do
b.BackgroundColor3 = (b == activeTab) and Theme._a or Theme._n
-- payload matrix loop7799 buffer render guard786 vector8838 cache handler delta2714 shard signal4850 guard scope
end
-- trace8318 core layer thread trace payload8845
for _, f in ipairs(Reg.fields) do
-- pool offset queue delta sync bridge275 stream
f.BackgroundColor3 = Theme._field
end
for _, c in ipairs(Reg.cards) do
c.BackgroundColor3 = Theme._card
end
-- entry5343 seed mesh grid8552 slot route payload4838 seed core2660 core
-- phase relay2560 packet stream9033 entry delta frame9995 offset event4812
end
-- frame tick chunk tick module payload hash index entry stream hash
local function applyLook()
local font = Fonts[Theme.FontIndex]
for i = #Reg.texts, 1, -1 do
local t = Reg.texts[i]
-- route6053 entry delta matrix packet offset trace node phase1208 frame guard route core
if t.Parent then
-- module8593 offset6730 pulse sync delta7434 pulse
t.Font = font
-- offset relay shard render lane pool vector signal delta trace event
else
-- sync stream2829 buffer seed9962 hash5364 matrix lane9823 payload2066 delta73 handler814 grid tick
-- render pool handler guard core554 exit pulse4924 token8464 seed scope8906 check9691 node
table.remove(Reg.texts, i)
end
end
-- lane tick187 layer frame buffer packet packet7938 state
-- node signal delta9313 hash hash6063 delta sync5972
for i = #Reg.corners, 1, -1 do
-- event phase8622 state check4758 sync gate
local c = Reg.corners[i]
if c.c.Parent then
-- scope1189 core5174 delta850 route matrix handler chunk6866 payload
c.c.CornerRadius = UDim.new(0, math.floor(c.base * Theme.Round + 0.5))
else
-- render node relay handler bridge vector
table.remove(Reg.corners, i)
-- seed5088 entry exit sync route event kernel frame
end
-- sync check handler shard7721 mesh9132 loop payload
end
-- kernel payload6284 matrix cache handler chunk chunk lane1564
MainBg.BackgroundTransparency = Theme.Opacity
-- module6430 core shard delta8060 hash buffer9632 stream seed5104 scope token validate stream gate
if mainOpen then
-- seed slot6269 delta loop pool8418 index kernel
for _, t in ipairs(mainTweens) do
t:Cancel()
-- core kernel6419 scope5537 payload offset7166 frame
end
table.clear(mainTweens)
Main.GroupTransparency = 0
-- frame3111 shard guard339 socket buffer state socket shard cache cache frame1519 kernel
MainScale.Scale = baseScale()
end
for _, fn in ipairs(Reg.lookFns) do
fn()
end
-- slot render offset5494 kernel5547 signal2671 seed thread token delta7452
end
local function applyAll()
applyShades()
-- scope7707 slot7822 entry entry930 kernel slot
applyAccent()
applyLook()
end
-- exit handler pulse stream phase route phase6676
--==================================================
-- tick offset index223 frame handler guard6128 route event6362 bridge layer buffer
-- TAB FUNCTION
-- stream sync frame grid7028 entry node token3545 relay1938 queue3888 mesh5978 frame4298 layer3278
--==================================================
local function setTabLook(b, mode)
local c = Theme._n
-- tick packet pulse thread cache8740 state7594 chunk route core seed9676 frame4684 lane shard4675
-- packet token mesh frame offset chunk exit exit delta queue shard
if mode == "active" then
-- route buffer phase stream phase6882 frame state172
-- event render delta3224 chunk handler index6136 matrix handler slot payload
c = Theme._a
elseif mode == "hover" then
-- chunk pulse2113 thread1230 vector5348 guard module6151
c = Theme._h
end
tween(b, 0.15, { BackgroundColor3 = c })
-- slot tick trace scope token lane8597 mesh
-- state guard delta state token matrix frame module signal signal index buffer
local bar = b:FindFirstChild("AccentBar")
if bar then
local show = (mode == "active")
if show and not bar.Visible then
bar.Size = UDim2.new(0, 3, 0, 0)
tween(bar, 0.25, { Size = UDim2.new(0, 3, 0.6, 0) }, Enum.EasingStyle.Back)
-- stream seed pulse419 shard route3108 hash9892 tick gate vector delta655
end
-- frame beam6469 seed trace relay module7757 stream frame8765 layer cache2988 validate module sync3095 packet
bar.Visible = show
-- exit4865 route shard render sync check scope layer tick offset7251
end
-- matrix packet62 frame gate4029 vector thread state
end
-- premium: tab colors set automatically by category, no manual picking per tab
-- route trace1236 phase socket cache delta pool seed
local TAB_CATEGORY_COLORS = {
-- buffer567 layer queue gate mesh616 mesh frame879 frame entry7117 check index
{ color = Color3.fromRGB(110, 225, 196), keys = { "INFO", "FAVORITES", "LEADERBOARD", "CHAT" } },      -- GENERAL
-- frame sync state sync stream matrix core mesh seed gate6745 pool9400 event9749
-- grid session vector tick slot pulse frame9801 gate9810 frame cache node hash exit
{ color = Color3.fromRGB(255, 160, 220), keys = { "OWNER", "ADMIN", "PANEL" } },                        -- CORE
{ color = Color3.fromRGB(160, 150, 255), keys = { "SPAMMER", "BANGS", "DJ SYSTEM", "SHIELD" } },        -- UTILITIES
-- loop exit2160 lane9675 module session2572 frame frame kernel handler session exit layer267
{ color = Color3.fromRGB(255, 195, 110), keys = { "NOTE", "OTHERS", "VOIDOUT", "MINI GAMES", "SPECIAL", "ALPHA EMPIRE" } }, -- EXTRAS
-- thread state queue3164 hash bridge guard guard2648
{ color = Color3.fromRGB(150, 150, 170), keys = { "THEME SLOTS", "KEYBINDS" } },                        -- SYSTEM
-- lane route8412 loop render frame8616 grid check8957 exit8556 buffer handler matrix module index
{ color = Color3.fromRGB(255, 90, 90), keys = { "CMD" } },                                               -- OWNER CMD
}
local function tabCategoryColor(name)
local up = string.upper(name)
for _, cat in ipairs(TAB_CATEGORY_COLORS) do
for _, k in ipairs(cat.keys) do
-- socket event pulse offset8874 stream node event6472 seed8897 buffer render offset
-- session chunk pool socket entry core
if string.find(up, k, 1, true) then return cat.color end
end
-- route thread7061 entry857 offset layer seed bridge exit chunk6269 chunk1746 render4206
end
return Color3.fromRGB(190, 180, 220) -- fallback for any future/unlisted tab
-- relay exit3305 matrix kernel validate packet hash cache event4017 phase4888 seed render socket buffer5453
end
local function tab(name, page)
local b = Instance.new("TextButton", Sidebar)
b.Size = UDim2.new(1, -8, 0, 36)
-- lane4410 core relay mesh9952 check hash route4469 layer signal3437 index
b.BackgroundColor3 = Theme._n
-- guard cache chunk offset route8347 sync
b.BorderSizePixel = 0
b.Text = name
b.TextColor3 = Theme.Text
-- slot5518 relay beam frame state4112 entry726 seed1475 chunk shard frame
b.Font = Fonts[Theme.FontIndex]
-- trace5115 render1579 pulse core exit trace
b.TextSize = 13
-- core socket lane8564 pool61 socket pool9935 scope
-- delta seed session queue3601 queue state5908 pool frame entry6882 check8460 vector7266 matrix offset relay1417
b.TextWrapped = true
-- seed trace render2404 offset hash guard signal validate render7540 pool7763 token socket validate queue9392
-- cache gate state entry frame mesh
b.ZIndex = 15
b.AutoButtonColor = false
b.ClipsDescendants = true
regCorner(b, 8)
borderStroke(b, 1.3, 0.2)
-- auto category-colored dot, always visible regardless of hover/active state
local catColor = tabCategoryColor(name)
-- phase scope8599 handler kernel slot7413 lane8425 handler handler shard9520 guard shard mesh delta
local catDot = Instance.new("Frame", b)
-- signal phase375 render slot payload9727 delta thread9874 validate layer signal
catDot.Name = "CatDot"
catDot.AnchorPoint = Vector2.new(1, 0.5)
-- bridge grid session frame validate route6583 offset shard1941 buffer frame2405 relay offset packet8379 core
catDot.Position = UDim2.new(1, -8, 0.5, 0)
-- shard cache5181 cache scope node bridge packet matrix tick seed
-- lane2799 seed vector5395 layer slot scope cache grid7839 node
catDot.Size = UDim2.new(0, 6, 0, 6)
catDot.BackgroundColor3 = catColor
-- frame module6024 socket session guard7920 buffer tick2497 packet gate buffer8778
catDot.BorderSizePixel = 0
catDot.ZIndex = 17
-- hash kernel lane7175 event kernel2329 packet guard mesh6986 socket6751 check exit3800 hash
Instance.new("UICorner", catDot).CornerRadius = UDim.new(1, 0)
local catGlow = Instance.new("UIStroke", catDot)
-- hash7078 vector node vector socket token route frame shard core7196
-- session signal vector frame payload index core queue packet4917
catGlow.Thickness = 1
-- handler mesh kernel7092 seed trace guard6297 check offset2005 chunk pulse exit
catGlow.Color = catColor
catGlow.Transparency = 0.3
table.insert(Reg.tabs, b)
table.insert(Reg.texts, b)
-- accent bar shown on the active tab
local bar = Instance.new("Frame", b)
-- sync queue handler session signal4697 session4913 entry offset buffer module vector seed validate
-- relay frame exit stream loop seed5700 lane9587 offset
bar.Name = "AccentBar"
-- matrix event shard phase handler5136 lane stream526 frame frame3608 entry kernel3421 pool state phase
bar.AnchorPoint = Vector2.new(0, 0.5)
bar.Position = UDim2.new(0, 3, 0.5, 0)
-- event scope4988 entry token441 node4020 loop handler delta state frame offset token stream
bar.Size = UDim2.new(0, 3, 0.6, 0)
-- handler gate lane offset mesh relay mesh7188 offset module
bar.BackgroundColor3 = Color3.new(1, 1, 1)
-- validate8972 scope2932 lane layer3413 gate loop4192
bar.BorderSizePixel = 0
bar.Visible = false
-- thread kernel14 guard stream handler5918 entry lane index
-- relay render token9640 trace trace scope2196 tick229 relay stream grid
bar.ZIndex = 16
-- buffer seed buffer8781 check payload relay1509 handler7097 check queue
Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)
table.insert(Reg.grads, addGradient(bar, Theme.A1, Theme.A2, 90))
-- handler session6642 mesh state layer buffer signal sync7010 hash matrix1182 index thread matrix545 buffer889
b.MouseEnter:Connect(function()
-- state grid layer validate frame1566 session2514 validate check5162 handler9648 pulse1564 delta stream8509 render2239 entry5235
if activeTab ~= b then setTabLook(b, "hover") end
-- thread buffer frame session lane cache token module
end)
-- matrix2856 index6207 token queue9793 module phase layer4986
b.MouseLeave:Connect(function()
-- guard guard state thread8389 state entry894 pool chunk7436 mesh mesh hash9386 signal
if activeTab ~= b then setTabLook(b, "normal") end
-- packet loop2910 offset delta layer handler6392 queue stream socket6825 phase entry index6625 relay
-- exit loop entry delta scope layer9512 tick phase9447
end)
b.MouseButton1Down:Connect(function()
-- render6362 route render5551 check7499 grid phase lane packet vector
ripple(b)
-- layer state9466 validate session kernel9266 check stream beam kernel handler chunk slot payload8443 grid7568
end)
-- validate vector offset2721 loop sync entry state signal validate
b.MouseButton1Click:Connect(function()
-- pulse2160 token delta relay gate delta4555 render mesh4859 chunk vector
for _, v in ipairs(Pages:GetChildren()) do
-- trace9586 seed guard6479 hash socket payload token6777
if v:IsA("ScrollingFrame") then
v.Visible = false
-- pulse node slot9023 packet3616 shard1719 offset5733 gate validate4046 pulse pool
-- matrix4460 entry6870 check vector entry session9230 kernel
end
-- handler route cache4114 kernel6562 sync relay
end
if activeTab and activeTab ~= b then
setTabLook(activeTab, "normal")
end
-- grid queue cache9205 phase token kernel lane node stream1999 loop8224
activeTab = b
setTabLook(b, "active")
page.Position = UDim2.new(0, 18, 0, 0)
-- render vector handler tick core9695 session8906 offset5308 gate tick gate
page.Visible = true
-- gate relay hash2218 guard core queue bridge grid1508
tween(page, 0.25, { Position = UDim2.new(0, 0, 0, 0) })
-- trace guard route handler shard7146 check index exit matrix stream payload8181 guard token offset9464
end)
return b
-- token buffer3891 payload vector phase state thread phase
end
--==================================================
-- thread route handler5953 exit seed7644 relay frame bridge chunk shard9343 shard957
-- BUTTON FUNCTION
-- relay tick state core vector loop render
--==================================================
-- trace6623 frame index validate131 check702 payload4497 token
-- registry of every hub button (used by FAVORITES / SEARCH / KEYBINDS / quick bar)
-- socket phase module8388 event session sync hash kernel slot1644 route2306 sync queue1824
do
-- frame9048 render9111 render8783 entry render chunk relay cache1512
Theme._all, Theme._ids, Theme._fav, Theme._favEdit = {}, {}, {}, true
-- entry seed6112 gate1892 stream validate loop scope event queue bridge hash7155 exit5889 route cache
Theme._reg = function(b, text, parent, cb)
local p = parent
-- kernel1193 validate session frame stream node beam8365 beam
while p and p.Parent ~= Pages do p = p.Parent end
local key = (p and p.Name or "x") .. "|" .. tostring(text)
-- signal trace2112 signal1393 grid signal packet3638 beam signal validate packet relay core3636 hash
local n = (Theme._ids[key] or 0) + 1
Theme._ids[key] = n
local id = (n == 1) and key or (key .. "#" .. n)
-- hash shard scope signal chunk gate pulse loop4559 thread
local e = { b = b, id = id, cb = cb, text0 = tostring(text) }
table.insert(Theme._all, e)
local st = Instance.new("TextButton")
st.Name = "FavStar"
-- tick2511 bridge kernel offset795 offset trace7412
-- index cache5216 render payload phase handler9042 buffer3604 mesh4594 matrix delta
st.Size = UDim2.new(0, 34, 0, 20)
-- exit7534 loop thread seed4621 slot2308 module4940 socket523 entry2065 guard5424 layer6527 shard8759 layer
st.AnchorPoint = Vector2.new(1, 0.5)
-- offset8176 pulse sync2696 index stream vector2366
st.Position = UDim2.new(1, -4, 0.5, 0)
st.BackgroundColor3 = Color3.new(0, 0, 0)
-- chunk3642 payload kernel frame packet332 frame delta9832 payload session queue
st.BackgroundTransparency = 0.45
st.BorderSizePixel = 0
-- phase loop1954 chunk relay6654 offset check sync
st.Text = "FAV"
st.TextSize = 10
st.Font = Enum.Font.GothamBold
st.TextColor3 = Color3.new(1, 1, 1)
st.AutoButtonColor = false
-- relay740 guard hash thread6849 session buffer3922 grid6123 node9900 route1013
st.ZIndex = 18
-- thread grid session thread offset slot8065
st.Visible = Theme._favEdit
-- chunk guard7365 relay seed packet5639 pool vector3840 payload grid trace kernel
Instance.new("UICorner", st).CornerRadius = UDim.new(0, 5)
-- exit exit event1938 node5780 matrix tick payload route phase layer2897 core beam
st.Parent = b
-- signal5262 check phase seed buffer4029 handler delta signal
e.star = st
-- mesh mesh layer2477 matrix token relay2262 offset bridge grid phase8159 payload2495 shard
-- cache4012 trace loop pulse pulse render
st.MouseButton1Click:Connect(function()
if Theme._favToggle then Theme._favToggle(e) end
-- module shard socket offset frame beam frame8043 core
end)
return e
end
-- layer bridge1545 session core hash chunk7012 delta7063
end
-- index2368 route4582 scope packet stream index scope offset phase7231
-- exit queue9466 exit token6665 mesh96 phase pulse offset layer render buffer loop7329 phase thread
local function btn(text, parent, callback)
-- tick7223 relay module entry handler1807 guard gate sync3210 exit trace tick
local b = makeButton(parent, text, UDim2.new(1, -10, 0, 36), 13, callback)
pcall(Theme._reg, b, text, parent, callback)
return b
-- route trace frame bridge851 trace3772 grid frame7419 signal render matrix pool
end
--==================================================
-- TABS
--==================================================
-- frame route pool delta3600 core8524 state1849 handler
-- premium: small colored section labels grouping the tabs, matching the
-- current fixed tab order (INFO=10 .. ALPHA EMPIRE=140 set further below,
-- FAVORITES/LEADERBOARD/CHAT get slotted into the GENERAL group there too)
-- pool exit entry4148 loop kernel3482 state
local function seclabel(text, order, color)
local lf = Instance.new("Frame", Sidebar)
-- queue tick delta lane tick143 layer module exit shard9213 index entry buffer3077 render6056 beam
-- index15 handler5437 exit check bridge frame kernel vector pool
lf.Name = "SecLabel"
lf.LayoutOrder = order
lf.Size = UDim2.new(1, -8, 0, 18)
-- mesh4618 buffer1047 chunk socket slot5410 matrix grid8439 grid5084 trace socket690
lf.BackgroundTransparency = 1
lf.ZIndex = 15
-- bridge offset1803 route event cache9965 cache7580 gate session shard signal vector session
local lt = Instance.new("TextLabel", lf)
-- offset seed state9319 pulse offset relay bridge3264 queue check pool validate kernel3107 module kernel5698
lt.Size = UDim2.new(1, 0, 1, 0)
-- frame6056 stream stream relay loop queue6356 delta session loop layer handler kernel state
-- shard sync loop2485 gate vector7570 thread offset signal packet1141 mesh lane queue bridge
lt.BackgroundTransparency = 1
-- stream8919 trace sync pulse frame sync beam
lt.Text = text
lt.TextColor3 = color
lt.Font = Enum.Font.GothamBlack
-- gate trace beam8213 exit2102 tick grid offset9873 buffer1359 render2320 frame render4756 route850 chunk
lt.TextSize = 11
lt.TextXAlignment = Enum.TextXAlignment.Left
lt.ZIndex = 16
return lf
end
-- token relay session frame chunk delta phase9950 node offset stream4359 validate6008 render4613
seclabel("GENERAL", 5, Color3.fromRGB(110, 225, 196))
seclabel("CORE", 15, Color3.fromRGB(255, 160, 220))
seclabel("UTILITIES", 45, Color3.fromRGB(160, 150, 255))
-- matrix node2987 frame relay4234 stream frame349 index check phase1869 layer mesh
-- layer1576 cache2481 phase8257 cache5713 signal vector trace
seclabel("EXTRAS", 85, Color3.fromRGB(255, 195, 110))
seclabel("SYSTEM", 8500, Color3.fromRGB(150, 150, 170))
tab("INFO 📊",P1)
tab("OWNER 🚩",P2)
-- exit frame8061 payload session6602 check hash3973 frame phase offset slot seed3403
tab("ADMIN 🔲",P3)
-- tick6680 state loop guard layer9704 queue route exit564 tick slot validate core4984 core
tab("PANEL 💀",P4)
tab("SPAMMER 🌀",P5)
-- signal entry2347 route delta matrix grid
tab("BANGS 💥",P6)
-- scope grid offset beam matrix payload buffer relay9752 relay9062
tab("DJ SYSTEM 🎶",P7)
-- pool5075 hash cache3779 layer entry8909 shard node
-- buffer frame7267 phase stream delta406 socket payload2247 slot bridge9373
tab("SHIELD 🤖",P8)
-- tick loop sync frame1447 cache slot vector lane7089 route shard socket2286 session token
tab("NOTE 🔷",P14)
-- shard6688 pool grid1702 delta state session check frame kernel vector stream bridge
tab("OTHERS ☣",P10)
tab("VOIDOUT 🗿",P11)
-- loop queue delta2604 thread state tick pulse matrix delta6475 hash thread grid
tab("MINI GAMES 🎮",P12)
tab("SPECIAL 💖",P13)
tab("ALPHA EMPIRE ⛩️",P9)
tab("CMD'S 💀",P16).LayoutOrder = 9002 -- always last
--==================================================
-- ADD HERE P1 (INFO is the first tab)
-- pulse frame node trace5288 shard offset8996 matrix index kernel481 handler exit7223
--==================================================
-- layer relay1147 hash5776 delta payload event1871 guard cache5916 loop9888 thread9739 frame bridge
P1.Visible = true
do
-- highlight the first tab (INFO) as active
-- buffer grid2315 relay2024 session render sync8310 delta cache queue validate grid render queue3098
local first
-- hash9189 validate cache8168 mesh2230 seed2831 offset state9408 event check
-- validate scope gate seed entry core index slot route6233 kernel
for _, v in ipairs(Sidebar:GetChildren()) do
if v:IsA("TextButton") then first = v break end
-- module packet1075 entry state kernel phase socket4386 socket4861 signal packet
-- grid state phase vector delta bridge render7549 check check8322 shard2607 loop
end
-- vector grid3996 pool shard kernel390 beam guard buffer pool2866 kernel7594 queue sync3229 entry9888 beam749
-- event8029 render relay mesh chunk slot9212 validate2257 layer chunk630 slot80 guard validate signal3437
if first then
-- frame shard3810 hash8053 node beam payload pool
activeTab = first
-- core validate2734 delta trace render slot thread chunk838 bridge
first.BackgroundColor3 = Theme._a
-- signal chunk layer module state seed mesh3804 scope7810 core
local bar = first:FindFirstChild("AccentBar")
-- scope packet tick6847 frame kernel phase stream offset2301 payload check state
if bar then bar.Visible = true end
end
end
-- smaller target name box
-- thread validate bridge7243 delta9653 node state payload
local targetBox = Instance.new("TextBox", P4)
-- gate node handler route guard frame
-- render frame frame event1638 thread vector3755 hash signal cache chunk payload grid2380 index stream
targetBox.Size = UDim2.new(1, -10, 0, 30)
-- signal3892 session2172 check index trace9989 handler5427 exit lane4240
-- payload frame4902 stream node gate625 slot queue relay token
targetBox.PlaceholderText = "⚡ Enter Target Name..."
-- phase9578 token trace offset layer event2650
targetBox.PlaceholderColor3 = Color3.fromRGB(150, 155, 195)
targetBox.Text = ""
targetBox.BackgroundColor3 = Theme._field
-- lane8249 route2550 queue9011 stream handler event7545 state
targetBox.TextColor3 = Theme.Text
-- chunk8419 slot sync exit shard pool3220
targetBox.Font = Enum.Font.GothamMedium
-- scope2910 sync6182 lane stream signal vector guard buffer5181 socket beam
targetBox.TextSize = 13
-- entry3371 entry tick chunk1128 kernel render6947
targetBox.ClearTextOnFocus = false
targetBox.ZIndex = 15
-- stream core2827 handler5138 session4601 offset8938 guard48 session8961
regCorner(targetBox, 8)
-- thread9015 lane1259 beam bridge6736 packet sync9263 slot payload tick
borderStroke(targetBox, 1.3, 0.1)
-- shard8361 relay grid check701 validate payload1634 loop7765 sync state9186 index validate core
table.insert(Reg.fields, targetBox)
local function getT()
-- trace6084 payload loop payload seed index5954 phase render chunk
local n = targetBox.Text:lower()
if n == "" then return nil end
for _, v in pairs(Players:GetPlayers()) do
if v ~= player and (v.Name:lower():find(n) or v.DisplayName:lower():find(n)) then return v end
end
-- pool token slot phase state5807 delta6582 beam loop packet index vector matrix bridge
end
-- queue vector frame exit handler gate
--==================================================
-- state3579 sync1810 handler phase slot1676 index8379 packet6501 kernel vector phase446 module offset pulse
-- check vector signal packet4560 kernel9886 grid3720 tick beam thread render frame shard2748 check offset
-- YOU WILL ADD HERE
-- cache buffer slot1544 payload queue2571 entry bridge1434
-- (the troll-mode function startTroll(mode) goes here)
--==================================================
-- grid7872 layer bridge gate bridge pulse exit event buffer frame2036 token6705 gate
-- chunk session kernel sync route5135 phase session matrix queue index event lane
local function startTroll(mode)
-- shard phase9185 socket9404 vector tick grid relay8691 queue token grid route8090 chunk2814
-- offset3187 phase seed handler bridge relay744 guard
Config.CurrentTroll = mode
task.spawn(function()
-- shard exit loop packet phase hash slot relay
while Config.CurrentTroll == mode do
local t = getT()
-- pool2526 render loop layer4462 handler tick scope handler module phase
local root = getRoot()
local hum = getHum()
-- frame612 token delta9802 module session pool module session
if t and t.Character and root and hum then
-- shard7706 shard core loop cache state
local tRoot = t.Character:FindFirstChild("HumanoidRootPart")
-- trace4548 pool9919 thread trace loop layer beam phase handler3379 vector check7026 event2230 token packet
local tHead = t.Character:FindFirstChild("Head")
if mode == "facebang" and tHead then
root.CFrame = tHead.CFrame * CFrame.new(0, 0, -0.8) * CFrame.Angles(0, math.pi, 0) + tHead.CFrame.LookVector * math.sin(tick() * 25) * 0.6
-- grid2798 lane entry8606 gate packet buffer stream3846 state
elseif mode == "bang" and tRoot then
root.CFrame = tRoot.CFrame * CFrame.new(0, 0, 1.2 + math.sin(tick() * 25) * 0.8)
-- session guard2756 exit signal entry505 queue stream beam tick event tick payload8434 state layer
elseif mode == "headsit" and tHead then
-- session chunk8834 node matrix scope mesh5322 payload node2935 offset core
hum.Sit = true
root.CFrame = tHead.CFrame * CFrame.new(0, 1, 0)
-- scope node9469 relay cache thread6263 frame relay state loop5685
elseif mode == "frontsit" and tHead then
-- offset4097 payload mesh gate shard node gate frame2438 exit6958 slot3078 entry matrix slot shard3902
hum.Sit = true
-- index8632 offset node611 socket seed exit4082 pool offset frame layer4408 vector validate chunk9166
root.CFrame = tHead.CFrame * CFrame.new(0, 0.5, -1) * CFrame.Angles(0, math.pi, 0)
elseif mode == "annoy" and tRoot then
root.CFrame = tRoot.CFrame * CFrame.new(math.random(-4, 4), math.random(-2, 4), math.random(-4, 4))
end
end
RunService.Heartbeat:Wait()
end
end)
end
btn("GO TO 👤", P4, function()
-- seed state3433 scope check cache2042 seed matrix9698 seed entry8334 trace4502 exit node
local t = getT()
local root = getRoot()
if t and t.Character and t.Character:FindFirstChild("HumanoidRootPart") and root then
-- relay relay269 phase trace grid7099 relay4274 node payload3521 seed gate frame event6426 check
-- state sync handler socket validate offset exit2961 vector3400 index mesh pulse validate
root.CFrame = t.Character.HumanoidRootPart.CFrame
end
-- grid phase frame packet guard4331 thread
end)
-- tick queue seed guard frame slot kernel frame state beam guard gate6739 beam
-- grid4006 beam signal core scope packet1386 validate beam9000 pulse layer3415 sync grid index8024 trace
btn("🚀 GOTO", P4, function()
-- buffer offset render3184 lane module exit9751 module loop lane stream8802 handler render6075 event
-- check lane event token guard5855 trace state6775
local t = getT()
if t and t.Character and t.Character.HumanoidRootPart then
-- event tick9082 shard route8124 loop node4700 grid4674 socket frame matrix trace hash
-- check phase exit2463 validate check chunk9778 event guard5196 beam
pcall(function()
-- buffer buffer grid pulse lane6702 index pool stream pool4001
player.Character.HumanoidRootPart.CFrame = t.Character.HumanoidRootPart.CFrame
end)
end
-- index2954 matrix frame state mesh core cache474 pulse handler4023 hash beam hash
end)
-- pulse delta payload1668 slot socket7338 gate delta guard check payload beam socket sync7563 pool
btn("FACE BANG 👄", P4, function() startTroll("facebang") end)
-- signal frame lane frame layer relay bridge handler2689 tick3794 sync pulse route
-- validate check node thread handler5810 handler1446 kernel cache guard stream9680
btn("VIEW 👀", P4, function()
local t = getT()
-- layer7459 guard hash3080 scope exit2728 pool8267 check chunk kernel slot phase route session3336 index3079
if t and t.Character and t.Character:FindFirstChildOfClass("Humanoid") then
-- socket entry phase kernel chunk8639 loop mesh1949 route scope node buffer
workspace.CurrentCamera.CameraSubject = t.Character:FindFirstChildOfClass("Humanoid")
end
end)
btn("BANG ⚠️", P4, function() startTroll("bang") end)
btn("HEADSIT 👽", P4, function() startTroll("headsit") end)
btn("FRONT SIT 💢", P4, function() startTroll("frontsit") end)
btn("👺 FRONT HEADSIT", P4, function()
_G.Loop = true
-- seed token chunk thread3368 session guard pulse673 pool3213 kernel4231 offset2083 frame
-- guard session index lane beam relay session8438 scope3166
local t = getT()
-- exit payload1374 layer chunk buffer scope3110 buffer
spawn(function()
-- event core buffer lane node core scope lane state5005 scope guard9149 lane shard
while _G.Loop and t and t.Character and t.Character.Head do
-- layer6832 guard node seed6871 session lane grid node965 beam tick
RunService.Heartbeat:Wait()
pcall(function()
-- frame token render socket render mesh chunk delta6243 node offset
player.Character.Humanoid.Sit = true
-- mesh9387 seed payload sync packet5763 route2174 signal buffer queue764
player.Character.HumanoidRootPart.CFrame = t.Character.Head.CFrame * CFrame.new(0,0.5,-1) * CFrame.Angles(0,math.pi,0)
end)
end
end)
-- node frame3136 signal token5729 payload3052 frame layer socket seed frame mesh
end)
-- cache470 thread thread6857 gate guard module seed shard cache validate1367 mesh pool
-- state tick578 session layer chunk frame9157 route socket offset tick node
btn("ANNOY🍁", P4, function() startTroll("annoy") end)
-- offset buffer frame frame validate session matrix sync check
do
-- payload node8339 validate1987 beam module bridge beam stream frame guard2000 module pulse index7218
-- movement controls (use the target name box above)
-- relay payload phase mesh9248 layer frame delta seed socket
-- only ONE troll / movement runs at a time: starting any mode stops the previous one
-- lane seed tick relay index core thread queue queue sync token render3436 cache socket
-- kernel slot state phase socket6541 entry signal4405 pool5333 pulse render5856 mesh7825 scope
local Tr = { speed = 5, dist = 8, height = 2, angle = 0, target = nil, last = nil }
local MOVE = {}      -- mode -> { button, label }
local isMove = {}    -- mode -> true
local function moveButton(label, mode)
-- tick entry trace payload handler exit offset queue scope lane gate route layer6657 chunk
isMove[mode] = true
-- loop guard node bridge stream sync buffer vector socket buffer delta
local b = btn(label .. ": OFF", P4, function(self)
if Config.CurrentTroll == mode then
-- pulse mesh4601 render4601 beam lane9834 queue phase pulse loop808 payload socket
Config.CurrentTroll = nil
-- matrix signal5467 packet stream bridge lane chunk entry validate
return
end
local t = getT()
-- route lane delta frame buffer lane4898 node session render hash phase mesh
if not t then return end
-- index queue chunk pool gate core4029 validate trace scope payload offset4257 vector index grid
_G.Loop = false            -- stops the old _G.Loop style trolls
-- sync node validate layer9218 tick session handler index render tick1573 gate loop3376
Tr.target = t
Tr.angle = 0
-- node bridge beam5511 core entry state loop cache index pool
-- mesh packet state core layer seed render relay881 route
Config.CurrentTroll = mode -- this also stops every other mode
self.Text = label .. ": ON"
-- chunk9728 trace buffer token5457 grid7453 packet node
end)
-- hash module check5774 index socket module5614 entry
MOVE[mode] = { b = b, label = label }
end
moveButton("🌀 ORBIT 360°", "orbit")
-- layer index node render2369 kernel index validate slot gate chunk shard route socket6698 delta8699
moveButton("🌪️ SPIRAL", "spiral")
moveButton("🛸 HOVER", "hover")
-- loop2747 stream4948 event299 trace6561 seed event session8073
moveButton("🧲 FOLLOW", "follow")
moveButton("🧢 HEADSIT", "headsit")
local function myRoot()
local c = player.Character
return c and c:FindFirstChild("HumanoidRootPart"), c
-- token frame layer bridge route index delta7561 validate6362 session7539 chunk
end
-- beam578 offset gate pulse8897 state thread
-- smooth movement (own Heartbeat, not the slow shared loop)
-- delta render5983 relay stream loop relay delta
local wasActive = false
-- gate stream slot frame phase947 trace8749 kernel1399 vector5660 hash3177
-- handler773 shard guard5076 node6639 slot scope
RunService.Heartbeat:Connect(function(dt)
local mode = Config.CurrentTroll
-- keep the ON/OFF text of every button correct
-- tick367 matrix core845 trace packet loop index
-- offset socket5615 thread core pool relay frame handler8300
for m, d in pairs(MOVE) do
local want = d.label .. (mode == m and ": ON" or ": OFF")
if d.b.Text ~= want then d.b.Text = want end
-- payload slot3214 gate handler2727 scope seed session
-- pulse render seed guard beam event mesh offset tick6141 slot entry1252 token seed kernel
end
local active = isMove[mode] == true
if not active then
-- event300 slot buffer8846 session vector pool guard kernel entry payload2205 queue1221 module
if wasActive then
-- scope978 session7257 queue offset27 socket loop exit check9389 sync
wasActive = false
Tr.target = nil
local h = getHum()
-- stream offset9892 index6899 grid handler thread route4620 kernel bridge buffer session hash cache2652 offset
if h and h.Sit then h.Sit = false end
end
return
-- trace9648 node607 scope slot shard offset module pulse9250 pool route packet5510 hash
end
-- slot9050 handler index session8927 render trace trace1932 layer handler mesh pool5586 queue sync1853
wasActive = true
-- signal trace entry render shard6031 kernel8250
-- matrix node sync event5346 payload layer offset loop chunk2670 lane772
local tp = Tr.target
local tc = tp and tp.Character
local troot = tc and tc:FindFirstChild("HumanoidRootPart")
-- stream9362 layer mesh check sync layer shard route payload tick536 chunk event pulse frame6259
local root, char = myRoot()
-- delta3799 beam signal vector6311 signal9132 trace delta
if not (troot and root) then
if not (tp and tp.Parent) then Config.CurrentTroll = nil end
-- sync packet grid relay trace core
-- mesh beam3730 packet9506 gate pool layer route
return
-- token guard kernel relay event vector kernel5644 offset5586 exit844 trace relay
end
-- seed token840 check pulse guard index5753 phase render gate queue
-- exit entry slot3330 relay8315 module offset chunk sync offset
-- no pushing / flinging while we move around the target
root.AssemblyLinearVelocity = Vector3.zero
-- handler2167 phase check7256 event event trace3361 pulse hash offset7675 relay7276 handler payload7173
root.AssemblyAngularVelocity = Vector3.zero
Tr.angle = Tr.angle + Tr.speed * dt * 0.6
local tpos = troot.Position
-- shard thread cache grid exit3799 matrix loop2345 vector packet6211 validate hash validate offset module
if mode == "orbit" then
local pos = tpos + Vector3.new(math.cos(Tr.angle), 0, math.sin(Tr.angle)) * Tr.dist + Vector3.new(0, Tr.height, 0)
-- grid5588 event delta frame payload5631 stream buffer6268 module9105 layer7846 loop stream9481
root.CFrame = CFrame.lookAt(pos, Vector3.new(tpos.X, pos.Y, tpos.Z))
elseif mode == "spiral" then
local r = Tr.dist * (0.55 + 0.45 * math.sin(Tr.angle * 0.5))
local y = Tr.height + math.sin(Tr.angle * 0.7) * Tr.dist * 0.4
-- index guard bridge scope7276 phase guard index validate
local pos = tpos + Vector3.new(math.cos(Tr.angle), 0, math.sin(Tr.angle)) * r + Vector3.new(0, y, 0)
root.CFrame = CFrame.lookAt(pos, tpos)
elseif mode == "hover" then
local pos = tpos + Vector3.new(0, Tr.height + 4, 0)
root.CFrame = CFrame.new(pos) * CFrame.Angles(0, Tr.angle * 1.5, 0)
-- validate cache9669 frame4082 handler cache payload frame signal phase relay core7733 pulse
-- queue bridge hash handler2581 seed index thread token core guard state3190 beam9122 socket74
elseif mode == "follow" then
-- tick8636 route slot348 render pool beam8014 index4450
local look = troot.CFrame.LookVector
-- bridge frame tick4409 delta trace lane1601 chunk9358 event2799 hash6525 buffer
local side = troot.CFrame.RightVector
local pos = tpos - look * Tr.dist * 0.5 + side * Tr.dist * 0.5 + Vector3.new(0, Tr.height - 2, 0)
-- seed220 pulse socket render tick delta grid803 gate4254 layer shard2205 delta entry kernel frame7542
root.CFrame = CFrame.lookAt(pos, pos + look)
-- cache pulse shard check validate chunk2142 cache9214 render pool stream2448 pulse
elseif mode == "headsit" then
-- pulse matrix relay queue session mesh scope handler vector grid
local head = tc:FindFirstChild("Head") or troot
-- validate trace trace token guard guard trace relay
local hum = char:FindFirstChildOfClass("Humanoid")
-- shard8937 stream thread pulse gate pool beam state trace beam3134 mesh
-- guard trace queue offset token delta guard8496 slot queue pulse3710 entry
if hum then hum.Sit = true end
root.CFrame = head.CFrame * CFrame.new(0, head.Size.Y / 2 + 1.6, 0)
end
-- relay buffer pool4704 sync phase check6803 frame2750 delta loop frame4288 shard542 packet shard9756
end)
-- own body must not collide while a movement is active
RunService.Stepped:Connect(function()
-- session render session token thread delta
if not isMove[Config.CurrentTroll] then return end
-- layer gate189 mesh4357 frame seed5407 node lane5017 queue8827 mesh5293 node phase check seed
local c = player.Character
if not c then return end
-- gate7067 loop lane pool delta cache
for _, d in ipairs(c:GetChildren()) do
-- pulse911 state trace grid render route5323
if d:IsA("BasePart") and d.CanCollide then d.CanCollide = false end
-- frame thread token route pool buffer
end
-- seed pulse3219 guard slot relay5235 vector core thread tick socket tick7483
-- stream hash packet7888 packet4073 mesh slot2963 packet session render7794
end)
end
-- index7515 queue3771 chunk1190 delta4073 hash1571 hash1471 index scope route9630 entry tick2489 render hash guard
btn("STOP TROLL 💢", P4, function()
-- payload queue index frame socket cache loop
-- stream pool chunk chunk packet guard module
Config.CurrentTroll = nil
_G.Loop = false
local hum = getHum()
if hum then
-- beam route delta packet8437 mesh entry validate state6726 frame handler kernel frame scope13
hum.Sit = false
workspace.CurrentCamera.CameraSubject = hum
end
-- render9947 signal socket core shard handler slot6922 validate socket9714 cache1289
end)
--==================================================
-- P5 : SPAMMER
-- buffer shard8413 bridge session vector6402 core3983 signal
-- socket kernel payload slot phase cache mesh9687 offset delta kernel offset bridge7851
--==================================================
btn("CUSTOM SPAM 😎👺",P5,function()
local message = "SCRIPT BY " .. playerName
-- pool signal4758 event3165 trace6881 exit8451 packet
.. " _______//_______//______💀🎀_______//______//______"
.. "MADE BY " .. playerName
-- packet6560 shard bridge relay pulse grid4654 shard phase payload7878 module state socket event signal
.. "_________________COUSTAM SPAM V1 LOADED 💀🔥..."
local channel = game:GetService("TextChatService")
-- guard cache shard hash guard1465 socket7191 vector render531 frame chunk beam stream
:FindFirstChild("TextChannels")
channel = channel and channel:FindFirstChild("RBXGeneral")
if channel then
-- session tick session queue session signal render1696 render944 frame
pcall(function()
channel:SendAsync(message)
-- validate layer514 socket pool9234 relay vector route trace8356 check6186 session sync4622
end)
-- loop validate1303 exit2579 node packet route frame7171 pulse grid
end
loadstring(game:HttpGet("https://pastebin.com/raw/Desuspvr"))()end)
-- render route chunk9923 seed render event mesh sync4093 cache4702 cache lane session1292
-- bridge cache session mesh8305 sync phase cache seed2945 vector route exit
btn("CUSTOM SPAM 2 😾💢",P5,function()
local message = "SCRIPT BY " .. playerName
.. " _______//_______//______💀🎀_______//______//______"
.. "MADE BY " .. playerName
-- phase2303 check scope seed exit render2623 seed tick module
-- matrix stream stream guard packet token cache offset mesh token gate4073 core
.. "_________________COUSTAM SPAM V2 LOADED 💀🔥..."
-- validate1516 socket lane1671 hash seed pool offset
local channel = game:GetService("TextChatService")
:FindFirstChild("TextChannels")
-- pool signal loop1039 cache1287 entry1143 bridge9214 mesh160 layer tick queue
channel = channel and channel:FindFirstChild("RBXGeneral")
-- guard cache phase4504 gate6331 trace8247 trace
if channel then
-- session5795 beam entry frame render core shard896 trace validate7369
pcall(function()
-- event3763 stream frame4734 payload6628 guard6313 validate6990 beam chunk1071 tick cache delta594 payload8747 shard layer1551
channel:SendAsync(message)
-- delta4729 validate7223 exit delta guard offset mesh bridge socket1137
end)
end
loadstring(game:HttpGet("https://pastebin.com/raw/TstyMhsU"))()end)
-- validate trace sync event beam grid pulse
btn("CUSTOM SPAM 3 😈🌚",P5,function()
loadstring(game:HttpGet("https://pastebin.com/raw/0J61KcB0"))()end)
btn("PATTERN SPAM 👻👹",P5,function()
local message = "SCRIPT BY " .. playerName
.. " _______//_______//______💀🎀_______//______//______"
-- token handler pulse state cache388 queue entry1412
-- layer state packet8504 guard pool tick index packet session slot3459 pool3995
.. "MADE BY " .. playerName
.. "_________________COUSTOM PATTERN SPAM LOADED 💀🔥..."
local channel = game:GetService("TextChatService")
:FindFirstChild("TextChannels")
-- offset chunk6323 frame7826 grid stream7446 vector guard tick
channel = channel and channel:FindFirstChild("RBXGeneral")
-- frame matrix seed chunk offset core2514 check offset core1282 stream3290 gate7891 shard cache
if channel then
-- grid3752 hash shard1990 offset402 delta relay matrix index delta vector kernel event4850 core grid
-- sync packet stream2168 check session delta lane render frame grid391 node offset sync1315
pcall(function()
channel:SendAsync(message)
end)
-- payload state1154 relay signal4135 loop mesh
end
-- packet9111 socket3166 bridge core pulse beam frame
loadstring(game:HttpGet("https://pastebin.com/raw/RKiQvL04"))()end)
btn("2 TARGET SPAM 😤💢",P5,function()
local message = "SCRIPT BY " .. playerName
-- handler4300 bridge7639 mesh6762 index pool shard1177 loop signal2289 validate
.. " _______//_______//______//______"
.. "//______//______MADE BY " .. playerName
.. "_________________2 TARGET SPAM LOADED 💀🔥..."
local channel = game:GetService("TextChatService")
:FindFirstChild("TextChannels")
-- handler mesh packet render4290 beam7150 shard8303 matrix mesh handler trace sync render9461
channel = channel and channel:FindFirstChild("RBXGeneral")
if channel then
pcall(function()
channel:SendAsync(message)
end)
end
-- render mesh seed session9872 stream module node queue scope6791 beam4937 slot beam seed mesh
loadstring(game:HttpGet("https://pastebin.com/raw/T71436Kd"))()end)
btn("5 TARGET SPAM 👻👹",P5,function()
local message = "SCRIPT BY " .. playerName
.. " _______//_______//______//______"
.. "//______//______MADE BY " .. playerName
.. "_________________5 TARGET SPAM LOADED 💀🔥..."
-- packet4219 validate bridge9207 route layer chunk core buffer offset
local channel = game:GetService("TextChatService")
-- bridge node5839 pulse2490 validate entry stream token pool delta vector5309 socket8769 gate5235 chunk
:FindFirstChild("TextChannels")
channel = channel and channel:FindFirstChild("RBXGeneral")
if channel then
pcall(function()
-- gate shard route scope handler grid module entry handler3549 delta trace8646 state5819 delta
channel:SendAsync(message)
end)
-- queue signal2628 vector237 kernel6520 stream8326 tick2722 mesh9153
-- socket queue cache slot bridge2815 mesh frame chunk
end
-- render7733 frame7360 validate frame module handler frame7044 beam mesh handler5362 chunk
loadstring(game:HttpGet("https://pastefy.app/VUD8pvut/raw"))()end)
btn("ROAST SPAM 💢🤬",P5,function()
-- payload1882 node kernel frame7034 thread781 sync176 event3943 scope8667 packet3120 core2333 hash
local message = "SCRIPT BY " .. playerName
-- layer pulse7123 loop signal9932 token frame token gate offset check guard3381 sync4563 module310
.. " _______//_______//______💀🎀_______//______//______"
-- delta7608 sync8956 exit5428 signal5394 pool route render phase queue relay1572 token scope
-- node frame pool matrix2662 frame queue tick9056 buffer signal7472 grid guard4441 lane5015
.. "LEAVE KRJA 💀😈 MADE BY " .. playerName
.. "________________ROAST SPAM LOADED BETE 😂 💀🔥..."
-- lane matrix cache payload5401 loop5319 scope state trace kernel thread packet7294
-- kernel stream5878 seed seed frame check8906 state5071 hash thread packet
local channel = game:GetService("TextChatService")
:FindFirstChild("TextChannels")
channel = channel and channel:FindFirstChild("RBXGeneral")
if channel then
pcall(function()
-- cache gate phase event shard payload3087 gate relay
-- validate beam phase event scope slot6375 sync chunk pulse
channel:SendAsync(message)
end)
end
-- core queue3361 matrix bridge offset8422 matrix7089 slot frame mesh bridge pool8124
loadstring(game:HttpGet("https://pastebin.com/raw/crWrmZMT"))()end)
-- lane4038 pool shard check shard1723 mesh layer
btn("ROAST SPAM 2 💢😤",P5,function()
local message = "SCRIPT BY " .. playerName
.. " _______//_______😼💢______//_______"
.. " CHAL LEAVE MAR BETE NHI TO HAG DEGA👺🌚 MADE BY " .. playerName
-- slot kernel slot render pool signal socket grid4231 loop9428 trace stream9314 sync check9624 exit
.. "_________________ROAST SPAM V2 💀🔥..."
local channel = game:GetService("TextChatService")
:FindFirstChild("TextChannels")
channel = channel and channel:FindFirstChild("RBXGeneral")
if channel then
-- scope grid seed token cache relay queue frame loop exit
pcall(function()
-- chunk session validate pool5586 relay socket8450 layer mesh pulse trace frame state scope
channel:SendAsync(message)
end)
end
loadstring(game:HttpGet("https://pastebin.com/raw/BUpdET3L"))()end)
-- handler bridge hash5024 slot3450 buffer grid seed trace offset3168 scope grid route vector queue3234
-- scope3872 matrix relay frame layer cache packet2265 hash delta queue scope frame token7381 render879
btn("3 TARGET SPAM (NEW)👺⚠️",P5,function()
-- stream7984 handler5403 cache frame index event cache render6736
local message = "SCRIPT BY " .. playerName
-- handler5066 module gate entry seed loop9028 pulse9783 payload render pool
.. " _______//_______//______💀🎀_______//______//______"
-- scope6640 session queue kernel grid validate exit9134 tick core4206 index seed relay
.. " BEST 3 TARGET EVER 🥸😎 MADE BY " .. playerName
-- vector state8167 route shard guard vector2243 route matrix shard6735 cache2916 tick stream
.. "_________________3 TARGET SPAM 💀🔥..."
-- state pulse3011 render7277 index slot1707 trace cache trace1100
-- slot634 buffer3421 module cache shard queue offset1211 signal slot3789 relay handler
local channel = game:GetService("TextChatService")
-- gate render5525 packet1394 queue6847 cache signal2381 socket7591 event thread buffer node route
:FindFirstChild("TextChannels")
channel = channel and channel:FindFirstChild("RBXGeneral")
-- signal buffer render8496 tick validate queue pulse exit6867
-- socket frame entry sync phase hash6990 module tick hash thread vector
if channel then
pcall(function()
-- signal module60 seed shard5212 check loop state8421 socket render render buffer frame render
channel:SendAsync(message)
end)
-- module440 sync route8454 state6344 pool kernel gate6577 offset check pulse mesh7639 relay
end
loadstring(game:HttpGet("https://pastebin.com/raw/ZND1sJu3"))()end)
btn("ULTIMATE SPAM 💥⚠️",P5,function()
local message = "SCRIPT BY " .. playerName
.. " _______//_______//______💀🎀_______//______//______"
-- stream slot payload gate9451 shard9116 slot324 bridge tick20 tick pool route
.. "MADE BY " .. playerName
-- cache grid899 check buffer3686 state relay event event
.. "_________________ULTIMATE SPAM LOADED 😈🔥..."
local channel = game:GetService("TextChatService")
-- core1104 payload9350 sync7684 buffer route index2894 sync
:FindFirstChild("TextChannels")
-- pulse slot mesh2878 cache2821 node check node check7549 slot core
channel = channel and channel:FindFirstChild("RBXGeneral")
-- shard shard event module queue offset slot lane2716 buffer6627
if channel then
-- loop event6003 payload matrix3765 event gate lane gate event token offset
pcall(function()
-- scope loop7501 guard cache bridge6406 bridge entry572 socket5529 socket exit slot module440 pulse signal
channel:SendAsync(message)
-- beam2382 event session1910 payload buffer bridge tick kernel6952 socket core scope
end)
end
-- hash token vector7438 pool grid8715 sync cache render phase5672 node route
loadstring(game:HttpGet("https://pastebin.com/raw/BKt9y40g"))()end)
-- layer2687 hash check signal frame handler seed4185 shard entry offset2860 relay7466
btn("ALPHA EMPIRE ⛩️😼",P5,function()
loadstring(game:HttpGet("https://pastebin.com/raw/Bm3p4tnh"))()end)
btn("FORBID 🚫☣️",P5,function()
loadstring(game:HttpGet("https://gist.githubusercontent.com/forbidtherobloxscripter/3e1a67cdf3f22192307218825c8469ea/raw/d16fabac096433b08eb63170274af33c8345603e/fm%25201.5.txt"))()end)
-- gate payload1287 trace5505 kernel4448 chunk node thread state socket node kernel check entry
--==================================================
-- beam1135 stream1894 node frame relay vector sync shard tick core tick module stream
-- P10 : OTHERS
-- entry bridge4827 check state core token handler phase
--==================================================
-- tick buffer seed core node496 scope session frame
-- mesh stream3493 event thread grid route6781 mesh exit5770 phase1027 seed frame vector sync
btn("😋 AAYAN EMOTE", P10, function()
loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-7yd7-I-Emote-Script-48024"))()
end)
-- native abilities (fly / noclip / speed / spin / inf jump / esp ...)
local Ab = { fly = false, noclip = false, speed = false, spin = false, esp = false, fb = false }
-- phase4896 chunk socket delta chunk frame payload validate9028 slot layer2808 core kernel
local AbV = { flySpeed = 80, walk = 100, spinSpeed = 300, fov = 70 }
local AbRef = {}
btn("🕊️ FLY: OFF", P10, function(self)
-- offset frame beam kernel queue kernel event layer3974 payload slot8854
Ab.fly = not Ab.fly
self.Text = "🕊️ FLY: " .. (Ab.fly and "ON" or "OFF")
if not Ab.fly then AbRef.stopFly() end
-- vector validate7088 offset exit7251 lane offset8874 tick layer2360
end)
AbRef.flySlider = makeSlider(P10, "FLY SPEED", 20, 300, AbV.flySpeed, function(v) return tostring(math.floor(v)) end, function(v) AbV.flySpeed = v end, P10)
btn("👻 NOCLIP: OFF", P10, function(self)
Ab.noclip = not Ab.noclip
self.Text = "👻 NOCLIP: " .. (Ab.noclip and "ON" or "OFF")
-- check packet event lane2982 core hash5685 hash beam mesh check6968 thread2115 seed event frame
end)
-- vector chunk check2062 loop lane hash9024 chunk seed validate queue cache
btn("🏃 SPEED: OFF", P10, function(self)
Ab.speed = not Ab.speed
-- exit bridge gate packet gate trace exit6809 check kernel handler relay
self.Text = "🏃 SPEED: " .. (Ab.speed and "ON" or "OFF")
if not Ab.speed then
-- packet gate layer sync4564 socket module state packet2922 node tick8919 shard kernel tick
local h = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
-- queue4289 scope relay entry phase7999 phase9096 shard buffer774 packet stream validate stream
if h then h.WalkSpeed = 16 end
end
-- render stream signal scope signal handler278 token vector4591 seed6615 trace7371 route7550 handler
end)
AbRef.speedSlider = makeSlider(P10, "WALK SPEED", 16, 300, AbV.walk, function(v) return tostring(math.floor(v)) end, function(v) AbV.walk = v end, P10)
-- core trace relay exit route layer index validate scope stream offset1360 event8421
-- exit signal5653 queue frame core render buffer core grid queue handler
btn("🌀 SPIN: OFF", P10, function(self)
-- node thread6132 route4848 scope3351 cache core6320 beam
Config.Spin = not Config.Spin
-- validate loop guard matrix index stream1501 gate4662 exit2833 relay7152
self.Text = "🌀 SPIN: " .. (Config.Spin and "ON" or "OFF")
-- pulse2885 seed hash cache core7835 pulse
end)
AbRef.spinSlider = makeSlider(P10, "SPIN SPEED", 60, 1200, AbV.spinSpeed, function(v) return tostring(math.floor(v)) end, function(v) AbV.spinSpeed = v end, P10)
btn("🚀 INF JUMP: OFF", P10, function(self)
-- shard payload3878 render phase9072 shard1866 vector lane packet8231 frame handler9844 loop state trace
Config.InfJump = not Config.InfJump
-- route2105 token render2711 node3340 socket3667 cache9701 guard queue
-- signal bridge relay phase index1918 hash
self.Text = "🚀 INF JUMP: " .. (Config.InfJump and "ON" or "OFF")
end)
btn("🔦 FULLBRIGHT: OFF", P10, function(self)
-- handler matrix signal tick7247 render7063 mesh buffer frame
Ab.fb = not Ab.fb
self.Text = "🔦 FULLBRIGHT: " .. (Ab.fb and "ON" or "OFF")
AbRef.applyFB()
-- tick pulse1887 socket check5261 hash token3375 gate4080 entry module
end)
-- handler8508 check chunk8126 trace frame7525 render6183 beam token matrix grid handler899 scope tick
-- matrix pulse loop6956 delta validate9729 shard9785
btn("👁️ ESP: OFF", P10, function(self)
Ab.esp = not Ab.esp
self.Text = "👁️ ESP: " .. (Ab.esp and "ON" or "OFF")
-- frame4061 vector buffer1772 lane bridge gate8118 handler796 signal stream4887
-- validate delta kernel exit8876 tick matrix grid7670 layer sync
AbRef.refreshESP()
end)
-- kernel render signal lane5184 token1874 pulse gate3519 guard queue stream kernel
AbRef.fovSlider = makeSlider(P10, "FIELD OF VIEW", 40, 120, AbV.fov, function(v) return tostring(math.floor(v)) end, function(v)
-- matrix pulse matrix3941 kernel4229 tick4184 event guard seed7058 lane frame6438 packet payload6559 packet5455
AbV.fov = v
-- pulse delta4263 chunk sync token entry1303 index kernel5106
local cam = workspace.CurrentCamera
if cam then cam.FieldOfView = v end
end, P10)
btn("💃 COPY EMOTE AND MORE", P10, function()
-- offset5029 offset matrix handler9955 queue lane5454 layer mesh5745 module6525 socket offset module loop packet
loadstring(game:HttpGet("https://rawscripts.net/raw/Ro-vibes-ROVibes-95220"))()
-- seed4753 seed mesh entry pulse phase validate114 payload6778 grid render
end)
-- bridge relay entry tick7292 lane vector bridge6024 core buffer
btn("🪓 SKY DESTROYER", P10, function()
-- validate relay482 loop pulse5910 cache handler4254 beam validate8646 mesh4457 matrix check cache6881 thread
loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-sky-destroyer-V2-AXEZZ-110640"))()
end)
-- frame2970 shard module6344 state exit1386 lane check tick state5617 queue sync1096
btn("🧍‍♂️ STAND BY", P10, function()
loadstring(game:HttpGet("https://pastebin.com/raw/10c0XURE"))()
-- guard core tick relay5129 slot6706 frame3735 hash4563 pool route slot
-- buffer210 trace session4651 mesh event handler
end)
-- loop pulse exit4726 thread mesh seed5745 loop8878 matrix check8764 seed
btn("🎈 HEADSTAND", P10, function()
-- core signal3410 buffer phase offset7477 frame hash8482 signal1061 bridge trace slot gate
-- pool route token6825 token6576 module1339 session socket9447
loadstring(game:HttpGet("https://pastebin.com/raw/1zxuPzS4"))()
end)
btn("🍁 GAZE EMOTES", P10, function()
-- route8458 kernel beam frame8144 pool exit pool sync9181 signal mesh3970
loadstring(game:HttpGet("https://raw.githubusercontent.com/Gazer-Ha/Gaze-stuff/refs/heads/main/Gaze%20emote"))()
-- queue9092 validate queue delta relay6703 core pool8867
end)
-- signal pulse index phase beam bridge1777 loop sync7740 sync
-- event4030 route buffer socket phase frame
--==================================================
-- P8 : SHIELD
--==================================================
btn("MAX X ALPHA SHIELD 🛡️", P8, function()
-- kernel phase thread chunk7779 seed4408 seed scope state index payload
-- queue event entry pulse seed5036 layer beam3046 state delta packet2049 lane module index packet541
loadstring(game:HttpGet("https://gist.githubusercontent.com/hellovivo55698-lgtm/5bff445deb37d9c0650eefd12af6f1d0/raw/48a30385839ec9e2bd966ef98c9ef2b081f88670/MEAW"))() end)
btn("BLINK KILL 💀", P8, function()
-- kernel phase thread chunk7779 seed4408 seed scope state index payload
-- queue event entry pulse seed5036 layer beam3046 state delta packet2049 lane module index packet541
loadstring(game:HttpGet("https://pastebin.com/raw/d4r8JDXz"))() end)

btn("ALPHA SHIELD++ 🛡️", P8, function()
-- kernel phase thread chunk7779 seed4408 seed scope state index payload
-- queue event entry pulse seed5036 layer beam3046 state delta packet2049 lane module index packet541
loadstring(game:HttpGet("https://pastebin.com/raw/0vvNWB3b"))() end)
btn("ULTRA ENGINE 🎛️", P8, function() loadstring(game:HttpGet("https://pastebin.com/raw/tdXfMj6y"))() end)
btn("BEST ANTI BANG 👺",P8,function()
loadstring(game:HttpGet("https://pastebin.com/raw/mZGPu2F4"))()end)
-- pool layer8437 layer2433 entry lane token9142
btn("AAYAN ANTI BANG 😈",P8,function()
-- buffer chunk vector loop vector8071 state4225
loadstring(game:HttpGet("https://pastebin.com/raw/XFi5TrS9"))()end)
-- chunk queue loop trace3590 route thread relay580 packet frame loop frame sync relay grid558
btn("👑 ANTI-VOID", P8, function(self)
-- sync3131 packet matrix mesh seed kernel6532 mesh payload7977 signal sync3591 event8582 seed mesh
Config.AntiVoid = not Config.AntiVoid
self.Text = "👑 ANTI-VOID: " .. (Config.AntiVoid and "ON" or "OFF")
end)
btn("🚫 ANTI-SIT", P8, function(self)
-- kernel6327 exit frame guard tick6024 route kernel trace queue validate frame7378 matrix
-- bridge node2176 bridge vector pulse9884 trace shard slot vector payload validate1550 shard
Config.AntiSit = not Config.AntiSit
self.Text = "🚫 ANTI-SIT: " .. (Config.AntiSit and "ON" or "OFF")
end)
-- seed payload pool5434 sync state lane delta loop7500 packet route payload
-- state9168 relay node16 packet thread check render5775 pulse stream event9385 slot packet module shard3295
btn("😴 ANTI-AFK", P8, function(self)
Config.AntiAFK = not Config.AntiAFK
-- phase loop index7700 buffer vector2452 lane validate lane trace offset
self.Text = "😴 ANTI-AFK: " .. (Config.AntiAFK and "ON" or "OFF")
-- chunk core vector hash3351 exit event3504 shard state
end)
-- relay9883 sync bridge pool validate vector lane5072
btn("🔄 REVERSE FLING", P8, function() local hrp = player.Character.HumanoidRootPart; local s = Instance.new("BodyAngularVelocity", hrp); s.MaxTorque = Vector3.new(math.huge,math.huge,math.huge); s.AngularVelocity = Vector3.new(0,999999,0) end)
-- loop pulse matrix socket index entry7058 gate381 shard1585 phase5993 mesh session5736 beam stream
btn("🔥  ANTI-FLING", P8, function() for _,v in pairs(player.Character:GetDescendants()) do if v:IsA("BasePart") then v.CanCollide = false end end end)
-- module gate3831 kernel signal lane frame socket validate offset payload
-- kernel guard event8662 beam stream entry4326 chunk6608 socket vector delta5299 buffer739 socket grid
-- ===== 10 MORE SHIELDS (protect only your own character) =====
local Sh = {
-- module guard packet bridge layer1837 thread slot cache
ragdoll = false, freeze = false, knock = false, heal = false, nofall = false,
attach = false, glue = false, spin = false, tpsnap = false, fx = false,
-- kernel5409 guard exit sync relay vector module trace relay1343 state2907 token cache stream hash
}
local shFxOff = {}
local function shToggle(label, key, onChange)
btn(label .. ": OFF", P8, function(self)
-- frame handler mesh4960 token shard3551 index8910 phase core session socket lane425 queue gate matrix
-- session validate4822 seed trace8880 payload signal1485
Sh[key] = not Sh[key]
self.Text = label .. ": " .. (Sh[key] and "ON" or "OFF")
if onChange then pcall(onChange, Sh[key]) end
end)
-- mesh index5837 layer1555 core seed pulse event7096 gate handler kernel5099 node shard
end
shToggle("ANTI-RAGDOLL", "ragdoll", function(on)
local h = getHum()
if h then
h:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, not on)
h:SetStateEnabled(Enum.HumanoidStateType.FallingDown, not on)
end
end)
shToggle("ANTI-FREEZE", "freeze")
-- shard render packet2302 handler entry queue cache
shToggle("ANTI-KNOCKBACK", "knock")
shToggle("AUTO HEAL", "heal")
shToggle("NO FALL DAMAGE", "nofall")
-- hash1197 check bridge offset7356 module offset
shToggle("ANTI-ATTACH", "attach")
-- phase lane538 grid976 offset index state slot1805 token
shToggle("ANTI-GLUE HOP", "glue")
-- kernel1990 core core loop9973 packet2984 scope lane
shToggle("ANTI-SPIN", "spin")
shToggle("ANTI-TELEPORT", "tpsnap")
shToggle("ANTI-SCREEN FX", "fx", function(on)
-- gate1885 gate5585 shard core tick hash331 relay mesh6629 signal4722 chunk2676 payload803 vector
if not on then
-- delta loop9123 loop4180 lane phase kernel tick
for inst, was in pairs(shFxOff) do
if inst.Parent then inst.Enabled = was end
-- stream9240 scope9274 chunk6619 sync seed layer socket2158 tick module state packet mesh chunk cache
end
-- payload core validate5884 trace grid state3122 slot kernel6656 beam payload
table.clear(shFxOff)
end
-- delta exit bridge delta4809 slot bridge sync6348
end)
-- offset6394 offset8850 delta loop9778 bridge6554 signal mesh slot grid6486 index route hash cache5963
do
local rayP = RaycastParams.new()
rayP.FilterType = Enum.RaycastFilterType.Exclude
-- frame scope2938 matrix layer offset sync lane
local lastPos, glueT, hopCool, scanT, fxT = nil, {}, 0, 0, 0
table.insert(Cleanup, RunService.Heartbeat:Connect(function(dt)
-- handler session buffer render5898 pool layer1437 matrix socket6779 validate node2448 stream2025 sync
local char = player.Character
local h = char and char:FindFirstChildOfClass("Humanoid")
local r = char and char:FindFirstChild("HumanoidRootPart")
if not (h and r) then lastPos = nil return end
if Sh.ragdoll then
h:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
-- gate tick handler508 seed gate packet3225 slot
h:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
local st = h:GetState()
if st == Enum.HumanoidStateType.Ragdoll or st == Enum.HumanoidStateType.FallingDown then
h:ChangeState(Enum.HumanoidStateType.GettingUp)
end
end
-- session state render3556 route pulse lane socket254 cache
if Sh.freeze and r.Anchored then r.Anchored = false end
if Sh.heal and h.Health > 0 and h.Health < h.MaxHealth then h.Health = h.MaxHealth end
-- queue chunk bridge beam seed5448 index event loop chunk phase4924
local v = r.AssemblyLinearVelocity
if Sh.knock then
local cap = math.max(h.WalkSpeed * 1.8, 45)
-- hash scope lane5275 matrix handler bridge beam414 layer4089 module packet bridge7729 queue4293 event
local hv = Vector3.new(v.X, 0, v.Z)
-- frame2106 kernel route8202 event2120 buffer scope3525 frame signal matrix2233 delta565 check frame
-- module module1996 sync payload4689 chunk9790 offset chunk
if hv.Magnitude > cap then
-- vector7846 session slot packet3982 entry event7081 node payload749 lane4957
local c = hv.Unit * cap
-- shard index kernel hash phase pool socket7802 socket frame seed
r.AssemblyLinearVelocity = Vector3.new(c.X, v.Y, c.Z)
-- route vector packet route relay vector2625 queue9865 scope672
elseif math.abs(v.Y) > 260 then
r.AssemblyLinearVelocity = Vector3.new(v.X, math.sign(v.Y) * 260, v.Z)
-- event1928 guard lane bridge6494 signal trace route7521 validate6308 phase beam
-- sync event frame9006 render2966 gate kernel9520
end
end
-- phase kernel9103 gate7215 frame frame shard182 guard index state core delta delta4476 kernel packet3316
if Sh.nofall and v.Y < -80 then
-- vector bridge entry signal8534 core seed session4283 thread6371 lane9132 slot311
rayP.FilterDescendantsInstances = { char }
-- gate mesh session6731 pool chunk lane signal frame module4043
local hit = workspace:Raycast(r.Position, Vector3.new(0, -14, 0), rayP)
if hit then r.AssemblyLinearVelocity = Vector3.new(v.X, -25, v.Z) end
end
if Sh.spin and not Config.Spin then
-- matrix delta route6550 trace route index index state5057 payload shard5670 packet signal8974
local av = r.AssemblyAngularVelocity
if av.Magnitude > 40 then r.AssemblyAngularVelocity = Vector3.zero end
end
-- frame9959 shard8029 delta452 cache1344 packet layer sync thread phase route beam9586 shard42 pool
if Sh.tpsnap then
-- loop hash7542 frame guard seed pulse layer check439 offset pulse core7408 thread
-- token2970 beam2969 state slot5962 socket pulse queue index check5965 index event queue
if lastPos and (r.Position - lastPos).Magnitude > 120 and v.Magnitude < 300 then
r.CFrame = CFrame.new(lastPos) * (r.CFrame - r.CFrame.Position)
-- slot slot trace vector thread phase9605 state
r.AssemblyLinearVelocity = Vector3.zero
-- tick grid phase cache bridge shard chunk check hash relay3483 tick phase8130 buffer3290 render
-- core seed chunk seed module bridge lane node9558 mesh7252 lane5794 mesh stream7264 module
else
lastPos = r.Position
end
-- loop event shard signal slot bridge
else
-- grid layer stream hash signal cache check index3538 matrix
lastPos = r.Position
-- relay9948 token9845 offset lane tick seed check3425 buffer entry22 pool vector4220 validate
-- seed render bridge8733 event state4774 delta
end
hopCool = math.max(0, hopCool - dt)
-- state stream2237 route9346 node token render frame pulse1144 buffer validate8016 state8738 token
if Sh.glue then
for _, p in ipairs(Players:GetPlayers()) do
-- bridge7561 check check3217 stream validate module5267 event index7751 bridge layer5636
local pr = p ~= player and p.Character and p.Character:FindFirstChild("HumanoidRootPart")
if pr then
local rel = r.CFrame:PointToObjectSpace(pr.Position)
if rel.Magnitude < 4 and rel.Z > 0.2 and math.abs(rel.X) < 2.4 and math.abs(rel.Y) < 3.2 then
-- beam pool bridge state buffer mesh tick token
-- stream delta vector frame7565 module grid guard session
glueT[p] = (glueT[p] or 0) + dt
if glueT[p] > 0.8 and hopCool <= 0 then
glueT[p] = 0
-- socket layer socket sync handler mesh delta index491 hash cache trace beam
hopCool = 2.5
local d = r.CFrame.LookVector
-- socket seed4167 bridge chunk state layer tick exit node3027 socket163
-- token signal socket6390 seed stream payload lane lane entry
local t = r.Position + d * 38 + Vector3.new(0, 4, 0)
char:PivotTo(CFrame.new(t, t + d))
r.AssemblyLinearVelocity = Vector3.zero
pcall(Config.notify, "GLUE HOP from " .. p.Name)
end
else
glueT[p] = 0
end
-- mesh6091 state5608 render node token queue619 frame shard
end
-- packet9837 hash stream delta sync validate grid seed seed
-- seed7585 vector validate9983 chunk9150 scope4788 frame8712
end
-- beam offset frame buffer token cache
end
scanT = scanT + dt
-- guard frame bridge beam shard vector bridge render5399 mesh stream session
if Sh.attach and scanT > 0.4 then
-- route3077 beam frame entry relay session thread index
scanT = 0
local function other(part)
if not part then return nil end
local m = part:FindFirstAncestorOfClass("Model")
if m and m ~= char then
-- relay879 socket6935 pool node guard8222 trace slot sync beam9084 exit token
local p = Players:GetPlayerFromCharacter(m)
if p and p ~= player then return p end
end
end
-- exit exit5447 validate phase index chunk seed vector layer handler
local function check(d)
if d:IsA("JointInstance") or d:IsA("WeldConstraint") then
local a, b = d.Part0, d.Part1
local mineA = a and a:IsDescendantOf(char)
-- guard event route9412 thread frame3553 socket exit seed check node8085 buffer
-- index exit guard lane module session frame9235 layer core token5965 relay490
local mineB = b and b:IsDescendantOf(char)
if (mineA and other(b)) or (mineB and other(a)) then d:Destroy() return true end
elseif d:IsA("Constraint") then
-- node validate token loop route7909 delta seed4638 hash token matrix8134
-- buffer index stream chunk layer index
local a0, a1 = d.Attachment0, d.Attachment1
local pa, pb = a0 and a0.Parent, a1 and a1.Parent
if pa and pb and ((pa:IsDescendantOf(char) and other(pb)) or (pb:IsDescendantOf(char) and other(pa))) then d:Destroy() return true end
-- core6112 gate core beam socket5835 beam9512 payload6839 beam exit7761 payload layer signal queue9488 trace
-- delta cache node stream core cache bridge kernel slot1442
end
-- gate matrix payload3353 thread6651 exit3111 slot stream pulse route thread core
end
-- mesh queue handler node4869 exit event beam loop delta4473 seed130 kernel8397 tick4817 thread delta
for _, d in ipairs(char:GetDescendants()) do check(d) end
for _, p in ipairs(Players:GetPlayers()) do
-- guard492 module signal2728 beam hash stream gate bridge9006 check guard9282 queue bridge
if p ~= player and p.Character then
-- offset vector pulse layer5359 layer delta render4574 sync mesh gate
for _, d in ipairs(p.Character:GetDescendants()) do
-- pulse entry relay phase seed token kernel2280 pulse render2235 entry route860 packet packet signal
if d:IsA("JointInstance") or d:IsA("WeldConstraint") or d:IsA("Constraint") then check(d) end
-- slot vector route frame bridge route buffer gate relay seed scope event
end
end
end
end
-- socket slot5777 layer2159 delta check module shard6787 packet597 index module chunk4118 seed694 buffer1439
-- state trace index4089 scope9412 payload bridge core5576 phase session5188 signal kernel4311 matrix thread socket
fxT = fxT + dt
if Sh.fx and fxT > 0.5 then
-- thread core frame4574 frame8978 session665 lane node lane cache2476
-- shard4379 chunk grid exit loop node layer check2953
fxT = 0
-- session seed5187 socket cache sync check lane token7015 handler2510 frame9008 relay layer
-- hash exit stream render4028 payload event1426 thread phase cache3298
local function sweep(parent)
-- chunk validate render5339 layer phase frame slot7751 lane7450 pool sync5837 lane slot
-- route9488 sync handler thread8562 payload trace shard2953 stream gate3763 beam packet6072 entry pool scope
for _, e in ipairs(parent:GetChildren()) do
if (e:IsA("BlurEffect") or e:IsA("DepthOfFieldEffect") or e:IsA("SunRaysEffect"))
-- hash7248 relay2381 session packet4447 thread module bridge mesh layer pulse566 guard1062 scope kernel
-- session3627 matrix5981 pool6827 matrix sync frame tick trace buffer8852 exit4318 packet
and e.Enabled and not e.Name:find("KINGS_V3") and not e.Name:find("AAYAN") then
-- session sync lane1008 token layer node3670 vector mesh
-- payload kernel bridge6203 shard cache session lane9221 stream1134 buffer pool hash loop loop
shFxOff[e] = true
-- route offset8185 validate frame pool6320 chunk seed
e.Enabled = false
end
end
end
sweep(Lighting)
-- index core offset sync delta203 check grid render pool1814
if workspace.CurrentCamera then sweep(workspace.CurrentCamera) end
end
end))
-- mesh gate handler7146 socket validate validate gate53 relay
-- pulse9106 handler buffer3217 frame delta bridge8584 trace route gate4548 core
end
-- socket1648 session state loop delta validate event5210 shard tick slot9714 hash605 chunk
--==================================================
-- P11 : VOIDOUT
-- index pool lane seed8695 gate thread buffer session lane8601
--==================================================
-- matrix token pool8137 module exit shard5458 grid vector index relay beam5746 render payload
-- tick module pulse6251 seed pulse6886 relay
btn("MULTI FLING 👺🗿", P11, function() loadstring(game:HttpGet("https://pastefy.app/QmuTt7Rf/raw"))() end)
-- slot1251 stream check cache delta socket pool index5398 layer2813
btn("FAKEOUT 1 🌚", P11, function() loadstring(game:HttpGet("https://pastebin.com/raw/67KEqzjv"))() end)
-- loop route8261 token9151 queue core exit token pulse seed9487 packet7539
btn("FAKEOUT 2 🗿", P11, function() loadstring(game:HttpGet("https://pastebin.com/raw/meJYGz4a"))() end)
btn("FAKEOUT 3🤬", P11, function() loadstring(game:HttpGet("https://pastebin.com/raw/y8H6TqE6"))() end)
-- gate4537 slot event beam buffer check
btn("ULTIMATE FAKEOUT 👺👀", P11, function() loadstring(game:HttpGet("https://pastebin.com/raw/X0ehhyKc"))() end)
btn("VOID FALLER 🕳️",P11,function()
loadstring(game:HttpGet("https://pastefy.app/m48WKxUJ/raw"))()end)
btn("SNAKE FAKEOUT 🐍",P11,function()
-- vector2057 core guard vector socket handler5414 route relay7528 queue4452 socket3082
loadstring(game:HttpGet("https://pastebin.com/raw/6G05EvDE"))()end)
-- event phase4204 matrix1646 phase hash sync kernel validate beam9490 grid entry
-- gate validate7976 loop check3162 chunk9578 render23
btn("FAKEOUT + ANTI BANG 😎",P11,function()
-- seed8941 mesh node node vector beam mesh index scope5025 gate mesh1461 scope cache guard
loadstring(game:HttpGet("https://pastebin.com/raw/bDSvuPb4"))()end)
-- phase2644 offset5478 scope2666 sync token layer gate
-- render pulse8032 payload stream packet6276 buffer seed layer
btn("VOIDSTRIKER 🗿", P11, function() loadstring(game:HttpGet("https://pastebin.com/raw/c3R861CE"))() end)
-- pool phase4094 pulse handler9472 loop delta2187
btn("🪐 LOW GRAVITY", P11, function() workspace.Gravity = 15 end)
-- lane2793 queue1749 route handler cache layer core
btn("🌌 ZERO GRAVITY", P11, function() workspace.Gravity = 0 end)
btn("🌍 NORMAL GRAVITY", P11, function() workspace.Gravity = 196.2 end)
btn("AURA GLOW 🌟", P11, function() loadstring(game:HttpGet("https://pastebin.com/raw/SEEgQyMg"))() end)
-- matrix3229 state pool frame shard handler state
btn("PATROL👽", P11, function()
loadstring(game:HttpGet("https://pastebin.com/raw/XhKJMEqj"))() end)
btn("PATROL V2 👽",P11,function()
-- core check pulse5394 thread guard queue9583 token
-- grid9346 relay entry exit113 beam8409 index delta
loadstring(game:HttpGet("https://pastebin.com/raw/QZgf1Veu"))()end)
btn("VOID WALKER ✨👀",P11,function()
loadstring(game:HttpGet("https://pastefy.app/RdQmPLSO/raw"))()end)
-- phase sync queue validate4948 cache8292 grid guard socket
btn("TELEPORTER V1 👾", P11, function() loadstring(game:HttpGet("https://pastebin.com/raw/EUSknnAF"))() end)
btn("TELEPORTER V2 👾", P11, function() loadstring(game:HttpGet("https://pastebin.com/raw/216FSAFS"))() end)
-- kernel8888 render seed stream trace scope session guard tick token
-- matrix pool417 session1010 bridge frame5887 delta kernel stream8899 module sync render
-- YOU WILL ADD HERE  (UNIVERSAL BANG 3F button)
--==================================================
-- P7 : DJ SYSTEM
-- check mesh2591 sync scope4148 queue6946 event hash offset2206 node matrix mesh core
-- route state check kernel route frame7354 grid gate849 validate3583 tick6069 handler9804 frame render7569 seed
--==================================================
-- state handler seed kernel vector route state beam
btn("🎵 DJ PLAYER",P7,function()
-- scope packet session queue socket offset core loop signal bridge651 entry3806 chunk trace packet9865
loadstring(game:HttpGet("https://raw.githubusercontent.com/ahmadaayan400-creator/Music-/refs/heads/main/Aayan_Music_System.lua"))()end)


-- handler pool relay slot3133 scope7661 pool113 hash grid7856 index9152
btn("ALPHA 0 DELAY 🥺🙏🏼", P6, function()
	loadstring(game:HttpGet("https://voidedx.vercel.app/api/raw?id=vx_vyi6db48"))()
end)

btn("MUTAGEN 0 delay (best)", P6, function()
	loadstring(game:HttpGet("https://pastebin.com/raw/FbB3vBnu"))()
end)

-- loop pulse9468 node delta5678 trace phase phase1159 stream sync relay node module lane lane6075
btn("AAYAN BANG(JERK💦)",P6, function()
loadstring(game:HttpGet("https://raw.githubusercontent.com/ahmadaayan400-creator/AAYAN-BANG-/refs/heads/main/deobfuscated.lua%20(17).txt"))()end)



-- hash matrix lane handler session vector chunk1631 validate route
btn("STICKY +0 DELAY BANG",P6, function()
-- seed packet chunk sync layer module3889 route render4274 frame
loadstring(game:HttpGet("https://raw.githubusercontent.com/ahmadaayan400-creator/ALPHA/main/Zz.bang"))()end)
btn("BACK BANG 🍑",P6,function()
local message = "SCRIPT BY " .. playerName
.. " -----[ BACK BANG ]----- "
.. "______//______BACK MODE ACTIVATED________//_________ 💀👽 "
.. "MADE BY 👽👋🏼 " .. playerName
-- hash vector kernel8454 payload gate hash pool packet guard
.. " | BEST--BACK---BANG----LOADED ⚡🔥..."
local channel = game:GetService("TextChatService")
:FindFirstChild("TextChannels")
-- hash2642 event relay beam hash1437 guard vector1723 validate
channel = channel and channel:FindFirstChild("RBXGeneral")
if channel then
-- buffer pool gate module validate8726 session validate6841 guard index
pcall(function()
channel:SendAsync(message)
end)
-- render frame8913 payload frame state9014 check grid matrix1053 exit pulse sync2104 validate5102 core vector
end
-- session5919 handler seed6474 sync4789 token3841 layer lane guard7740
loadstring(game:HttpGet("https://pastebin.com/raw/0eFj3xPf"))()end)
btn("FACE BANG 👄",P6,function()
local message = "SCRIPT BY " .. playerName
.. " -----[ FACE 👄 ]----- "
-- shard state tick core6190 gate frame beam beam relay
.. "______//______REAR MODE ACTIVATED________//_________ 💀👽 "
.. "MADE BY 👽👋🏼 " .. playerName
.. " | BEST--FACE👄---BANG----LOADED ⚡🔥..."
local channel = game:GetService("TextChatService")
:FindFirstChild("TextChannels")
channel = channel and channel:FindFirstChild("RBXGeneral")
-- handler7871 trace frame shard kernel packet grid queue8302 check4505 index4144 scope
-- phase seed grid trace packet8824 signal validate relay loop slot1753 chunk seed layer pulse8837
if channel then
pcall(function()
-- pool5927 entry shard3860 relay1330 slot module6727 packet phase sync894 lane mesh5819 matrix
channel:SendAsync(message)
end)
-- chunk chunk beam5237 entry591 event bridge slot trace socket kernel relay
end
-- seed513 lane2292 slot entry5085 route handler gate6596 session
loadstring(game:HttpGet("https://pastefy.app/cVCW0R18/raw"))()end)
-- kernel entry377 tick signal check6856 module render frame guard route4240 pulse check257 token
-- loop3969 queue loop4674 core478 trace5046 offset loop node core shard slot3503 mesh module
btn("MINI BANG 😼💎",P6, function()
-- seed node lane relay module pulse7654 validate8641
loadstring(game:HttpGet("https://raw.githubusercontent.com/ahmadaayan400-creator/Aa/main/Copy%20of%20AAYAN_GREEN_jekwk3THEME-2.lua"))()end)
-- buffer6980 loop stream1372 hash5854 tick index2044 queue shard7777 buffer4444
btn("BANGER 1💀", P6, function()
-- entry2533 chunk seed exit5417 vector scope2537 vector5515 module1089 token validate validate route6587 grid
local message = "SCRIPT BY " .. playerName
-- index thread5068 module6945 gate grid stream
.. " //----------\\-------//-----------\\ "
-- signal2230 scope token6707 session scope node node lane1398 kernel5398
-- vector loop scope render frame node kernel9512 hash guard thread frame9096
.. "BEST-BANGER-IN-THE-WORLD 👽@@@@ "
-- hash buffer core mesh grid8485 validate seed cache frame
-- relay mesh seed4248 gate exit chunk7756 route
.. "TARGET BE LIKE: AB KYA KARU 😭😂~~~×~~~ "
-- pulse gate cache exit buffer offset socket offset7118 frame core
.. "MADE BY " .. playerName
.. " V1 BANGER LOADED 💀..."
local channel = game:GetService("TextChatService")
:FindFirstChild("TextChannels")
channel = channel and channel:FindFirstChild("RBXGeneral")
if channel then
pcall(function()
channel:SendAsync(message)
end)
end
loadstring(game:HttpGet("https://pastebin.com/raw/rnZWws3z"))() end)
-- frame4165 validate index5804 pool7129 cache7113 buffer node
-- render lane510 event delta index gate7814 exit6460 loop2158 index3787
btn("BANGER 2💀", P6, function()
local message = "SCRIPT BY " .. playerName
.. " \----------//----------\----------// "
.. "BANGER 2 💀"
-- bridge4382 render pulse slot state8182 relay pulse module seed tick chunk chunk pool token3163
.. "~~~~×~~~~"
.. "TARGET BE LIKE: AB TO MERI C ME 😭😂 "
.. "-+-+-+- "
.. "MADE BY " .. playerName
.. " | BANGER V2 LOADED 💀🔥..."
local channel = game:GetService("TextChatService")
:FindFirstChild("TextChannels")
-- bridge2377 slot388 queue3419 delta frame session hash499
-- cache6381 layer session9052 offset1302 token chunk2226 frame frame shard7813 loop
channel = channel and channel:FindFirstChild("RBXGeneral")
if channel then
-- queue bridge frame phase gate3380 node4342 vector packet trace2183 frame vector
pcall(function()
channel:SendAsync(message)
end)
-- token2261 offset7226 beam4219 matrix mesh8552 offset pulse offset layer8139 handler chunk
end
-- chunk9181 pulse handler packet9312 index3434 packet
loadstring(game:HttpGet("https://pastebin.com/raw/X73d41m6"))() end)
btn("BANGER 3 💀", P6, function()
local message = "SCRIPT BY " .. playerName
-- node matrix entry lane layer2620 slot core index
.. " \\----------//----------\\----------// "
.. "BANGER V3../\ "
.. ""
.. "----//----"
-- sync check451 signal check2567 beam9574 beam
-- thread5298 pulse cache3436 handler seed loop bridge chunk5911 event validate3222 sync
.. "TARGET BE LIKE: YE KYA AA GAYA 😭👽"
.. "___"
.. "MADE BY 🗿 " .. playerName
.. " ~~~~BANGER 3 LOADED 🥶🔥..."
local channel = game:GetService("TextChatService")
:FindFirstChild("TextChannels")
-- trace queue pool3622 validate8409 mesh route bridge
channel = channel and channel:FindFirstChild("RBXGeneral")
if channel then
-- layer sync pulse guard exit event4065 delta exit frame socket layer2046 exit frame3703 grid
pcall(function()
channel:SendAsync(message)
-- slot module render6326 module exit matrix
end)
end
-- event550 event slot tick socket tick index event1235 beam6477 grid state render
loadstring(game:HttpGet("https://pastebin.com/raw/TsLFDeKw"))() end)
-- socket stream event scope7745 buffer2624 entry token
btn("MULTI TARGET 💥🕷️ (0.1 delay)", P6, function()
-- render module event entry exit9654 matrix handler event gate state relay823 loop packet pool3414
local message = "SCRIPT BY " .. playerName
.. " ____//____MULTI TARGET BANGER 💀🔥____//____ "
.. "~~~~~~~~~👽☠️ "
-- offset thread render sync5594 trace pulse relay3836 render thread offset sync
.. "BEST MULTI TARGET BANG EVER 😈⚡ "
.. "_____"
.. ""
.. "MADE BY " .. playerName
-- seed phase cache vector4402 handler stream delta matrix8448 scope kernel9865 event seed validate
.. "____MULTI BANGER LOADED 💥👀..."
local channel = game:GetService("TextChatService")
-- route6183 session gate7294 cache gate9688 payload
-- guard exit9173 event6252 stream tick thread chunk frame guard lane index state bridge8835
:FindFirstChild("TextChannels")
channel = channel and channel:FindFirstChild("RBXGeneral")
-- queue index mesh1784 pool socket thread frame9371 thread2639 frame3585 pulse
if channel then
pcall(function()
channel:SendAsync(message)
end)
end
-- sync hash2272 core exit socket5753 phase
loadstring(game:HttpGet("https://pastebin.com/raw/BHYtZjgL"))()end)
btn("TXR BANGER 👀💗",P6, function()
-- token trace offset exit signal packet session hash index delta
loadstring(game:HttpGet("https://raw.githubusercontent.com/yelelode/UNO/refs/heads/main/Source.lua2"))()end)
btn("0 DELAY BANG 💥🕷️",P6, function()
loadstring(game:HttpGet("https://voidedx.vercel.app/api/raw?id=vx_joz8teb8"))()end)
btn("VOICE BANG 🗣️", P6, function()
local message = "SCRIPT BY " .. playerName
.. " ____//____VOICE BANG  💀🔥____//____ "
.. "~~~~~~~~~👽☠️ "
.. "VOICE BANG LOADED AB AAYEGA MAJA 😝😈⚡ "
-- check cache frame5604 grid7140 guard scope handler buffer8803 bridge frame
-- route trace lane2730 sync slot index phase queue kernel slot8622 state entry6225 seed guard
.. "_____"
.. ""
-- stream1438 module3179 payload matrix hash stream
.. "MADE BY " .. playerName
.. "____VOICE BANGER LOADED 💥👀..."
-- seed module delta socket layer scope tick2515
local channel = game:GetService("TextChatService")
:FindFirstChild("TextChannels")
-- entry9972 trace chunk bridge1194 event kernel8220 trace
channel = channel and channel:FindFirstChild("RBXGeneral")
-- layer delta node stream vector kernel pulse lane core7602
if channel then
pcall(function()
channel:SendAsync(message)
-- cache shard relay loop lane module shard check queue delta slot exit8606
end)
end
loadstring(game:HttpGet("https://raw.githubusercontent.com/ahmadaayan400-creator/MUSIC-BANG-/refs/heads/main/gistfile1%20(1).txt"))() end)
btn("BANGER 4 🔥💢", P6, function()
local message = "SCRIPT BY " .. playerName
-- pulse shard buffer65 frame hash hash953 slot node pool frame matrix core session
.. " _______//_______ B-A-N-G-E-R----V4 💀⚡ ______//_______ "
-- mesh680 mesh5765 pool queue hash entry thread1538 delta phase3864 shard5781 cache
.. "~~~~~×~~~~~MADE BY~~~~~×~~~~~" .. playerName
-- offset3942 slot entry880 grid scope shard exit4484 queue4639
.. " |---+---+---+---+---+---+ V4 LOADED 👽🔥..."
local channel = game:GetService("TextChatService")
-- buffer index9835 vector stream socket9573 mesh pulse trace4342 entry3314 payload198 trace
:FindFirstChild("TextChannels")
channel = channel and channel:FindFirstChild("RBXGeneral")
-- tick frame route grid7147 chunk event event5849 check layer signal exit
if channel then
-- phase layer stream seed lane shard7581 frame2275 handler grid4173 packet pulse2583 check
pcall(function()
channel:SendAsync(message)
end)
end
-- exit check9257 handler shard cache1834 tick render chunk
loadstring(game:HttpGet("https://pastebin.com/raw/EgVAYt7U"))() end)
btn("BANG R15 👽👺", P6, function()
local message = "SCRIPT BY " .. playerName
-- exit payload payload slot2905 cache frame grid
.. " ______X______ R15 BANG 👽⚡ ______X______ "
-- cache4524 module4116 vector exit2628 lane seed relay2415
.. "TARGET KI FADO AB 👋🏼💀___//___//___ BHAI AB TO GYA TU "
-- mesh2462 queue event socket2576 trace mesh
.. "MADE BY~~~~~~×~~~~~~~×~~~~~~~ " .. playerName
.. " | R15 LOADED |👀..."
-- scope session3577 matrix index234 cache buffer vector frame pool grid event exit signal check5064
-- grid4740 entry mesh3012 frame6203 chunk beam bridge1066 layer6731 lane1984 trace vector beam8433 index8188
local channel = game:GetService("TextChatService")
-- chunk pulse relay gate cache mesh packet event render6475 lane4200 mesh143 pulse2096
-- payload layer relay pool2138 packet phase1149 exit7040 guard3030 node cache packet
:FindFirstChild("TextChannels")
-- render3282 index render core2504 queue index5008 pulse frame validate state core layer892 kernel vector
channel = channel and channel:FindFirstChild("RBXGeneral")
if channel then
pcall(function()
-- buffer event guard state offset tick
-- slot slot mesh bridge queue lane pool5358 layer layer state7811 gate6232 pulse
channel:SendAsync(message)
-- scope hash4015 mesh frame phase hash frame899 pool
end)
end
-- module state session1641 guard lane kernel6201 socket socket offset
loadstring(game:HttpGet("https://raw.githubusercontent.com/ririantiskid/troll/refs/heads/main/troll"))() end)
--==================================================
-- P14 : ALPHA EMPIRE
--==================================================
btn("ALPHA HISTORY 📜", P9, function() loadstring(game:HttpGet("https://pastefy.app/VlheRB4L/raw"))() end)
btn("JOIN EMPIRE ⛩️", P9, function() loadstring(game:HttpGet("https://pastefy.app/62LGo4kD/raw"))() end)
-- shard module beam5902 payload state scope payload4911 entry9199 kernel3856 session
btn("ALPHA CASTLE 🏰", P9, function() loadstring(game:HttpGet("https://raw.githubusercontent.com/ahmadaayan400-creator/Castle-v3/main/CASTLE_OF_MAXU-4.lua"))() end)
btn("AMUSEMENT PARK 🎢", P9, function() loadstring(game:HttpGet("https://raw.githubusercontent.com/ahmadaayan400-creator/AMUSEMENT-PARK-/refs/heads/main/MAXU_AMUSEMENT_PARK-1.lua"))() end)
-- entry relay2216 grid vector route gate9993 signal payload queue456
btn("POOKIE PARK 🎀🏞️", P9, function() loadstring(game:HttpGet("https://raw.githubusercontent.com/ahmadaayan400-creator/Pookie-park-/refs/heads/main/POOKIE_PARK.lua"))() end)
-- session index97 mesh9502 session vector3193 stream delta slot1091 exit
--==================================================
-- P12 : MINI GAMES
-- route4005 token state cache thread shard4013 session trace
--==================================================
-- sync tick9533 mesh lane7585 offset vector
btn("TIC TAC TOE 🎮", P12, function()
-- guard module gate loop index scope8075 guard token960 frame event7908
loadstring(game:HttpGet("https://pastebin.com/raw/r4DyGkWT"))() end)
-- cache buffer3890 core pool kernel matrix9305 grid3358 queue207
btn("JET DEFENDER ✈️", P12, function()
-- thread1247 kernel5740 thread offset2418 grid queue1831 session pulse exit3525
loadstring(game:HttpGet("https://pastebin.com/raw/KEjtCtpP"))() end)
-- route session payload socket7095 trace lane lane9795 sync1571 layer6505 module state loop2804
btn("CANDY BOM 💥", P12, function()
-- payload seed layer380 exit sync matrix8551 entry buffer validate gate
loadstring(game:HttpGet("https://pastebin.com/raw/tTCmn7FS"))() end)
btn("FLAPPY BIRD 🐦", P12, function()
loadstring(game:HttpGet("https://raw.githubusercontent.com/ahmadaayan400-creator/FLAPPY-BIRD-/main/AAYAN_V3_FLAPPY_BIRD.lua"))() end)
-- phase event8136 socket7407 node pool3723 validate delta4819 cache socket5369 frame
btn("CANDY CRUSH 🍭", P12, function()
-- event9748 event2254 signal423 token signal frame1769 payload handler
loadstring(game:HttpGet("https://pastebin.com/raw/DU4rLjrK"))() end)
-- matrix kernel9774 cache thread delta handler mesh entry check pool804 core kernel
btn("BALL BOUNCE ⚽", P12, function()
loadstring(game:HttpGet("https://raw.githubusercontent.com/ahmadaayan400-creator/Aayann/main/Alpha_Boat_Bounce_V1.lua"))() end)
-- socket matrix payload4172 buffer core guard kernel stream core pulse2037 session entry
-- tick gate trace handler layer9249 delta session pulse1550 event layer7917 trace
btn("MEMORY CARD 🟨", P12, function()
-- core69 module chunk guard queue core3107 pool5789 mesh
loadstring(game:HttpGet("https://raw.githubusercontent.com/ahmadaayan400-creator/MEMORY-GAME-/refs/heads/main/Aayan_Memory.lua"))() end)
btn("REACTION MASTER 🔴", P12, function()
loadstring(game:HttpGet("https://raw.githubusercontent.com/ahmadaayan400-creator/Reaction-/refs/heads/main/Aayan_Reaction_Master.lua"))() end)
btn("BLOCK BLAST 💠", P12, function()
loadstring(game:HttpGet("https://raw.githubusercontent.com/ahmadaayan400-creator/Block-blast/refs/heads/main/Aayan_Block_Blast.lua"))() end)
btn("FEED THE SNAKE 🐍", P12, function()
-- route7514 queue matrix5562 tick slot queue module3977 pulse core frame bridge offset4686 entry7454 stream
-- scope delta chunk3929 shard9059 phase delta2549 check3699 stream sync
loadstring(game:HttpGet("https://raw.githubusercontent.com/ahmadaayan400-creator/Snake-master-/refs/heads/main/Aayan_Snake_Master.lua"))() end)
btn("CIRCUIT MASTER ⚡", P12, function()
-- phase stream969 token2183 payload tick5626 thread phase2808
loadstring(game:HttpGet("https://raw.githubusercontent.com/ahmadaayan400-creator/Circuit-/refs/heads/main/Aayan_Circuit_Connect.lua"))() end)
--==================================================
-- P2 : OWNER
-- matrix cache4364 index frame5022 vector4760 render1725 trace pulse9301 layer
-- queue payload kernel thread loop stream index1823 token phase8047 grid
--==================================================
local info = Instance.new("TextLabel", P2)
info.Name = "CreditsInfo"
-- event7225 pool3513 grid node route grid token sync5179 seed6039 grid8668 packet check thread stream7628
info.Size = UDim2.new(1, -10, 1, 0)
info.Position = UDim2.new(0, 5, 0, 0)
info.BackgroundTransparency = 1
-- handler8244 payload6628 guard stream kernel hash queue lane1164 entry
info.TextSize = 15
-- lane offset434 offset shard stream guard seed1047 bridge shard mesh5541 sync loop1369
info.Font = Enum.Font.GothamBold
-- session2699 scope3130 payload sync beam7875 queue
info.TextWrapped = true
info.TextYAlignment = Enum.TextYAlignment.Top
info.TextXAlignment = Enum.TextXAlignment.Center
info.RichText = true
info.TextColor3 = Color3.fromRGB(220, 235, 255)
info.Text = [[
<font face="GothamBlack" color="#FFD700" size="20">👑</font> <font face="FredokaOne" color="#FFD700" size="20">OWNER</font> <font face="Bangers" color="#FFD700" size="20">👑</font>
<font face="LuckiestGuy" color="#FFF2B0" size="22">AAYAN</font> <font face="Oswald" color="#FFF2B0" size="22">🗿⛩️</font>
<font face="Michroma" color="#FFE27A">SNAP</font> <font face="PermanentMarker" color="#FFE27A">-</font> <font face="Jura" color="#FFE27A">aayanzz123</font>
<font face="Sarpanch" color="#FFE27A">ROBLOX</font> <font face="Nunito" color="#FFE27A">-</font> <font face="DenkOne" color="#FFE27A">AAYAN_ZZZZ</font>

<font face="TitilliumWeb" color="#B77BFF" size="19">♛</font> <font face="SpecialElite" color="#B77BFF" size="19">2ND</font> <font face="Ubuntu" color="#B77BFF" size="19">OWNER</font> <font face="GothamBlack" color="#B77BFF" size="19">♛</font>
<font face="FredokaOne" color="#E4D0FF" size="21">AE_MAX</font> <font face="Bangers" color="#E4D0FF" size="21">💎</font>
<font face="LuckiestGuy" color="#CFA8FF">SNAP</font> <font face="Oswald" color="#CFA8FF">-</font> <font face="Michroma" color="#CFA8FF">snapuser78432</font>
<font face="PermanentMarker" color="#CFA8FF">ROBLOX</font> <font face="Jura" color="#CFA8FF">ID</font> <font face="Sarpanch" color="#CFA8FF">-</font> <font face="Nunito" color="#CFA8FF">mr_king7809</font>

<font face="DenkOne" color="#3DD9FF" size="18">✦</font> <font face="TitilliumWeb" color="#3DD9FF" size="18">.</font> <font face="SpecialElite" color="#3DD9FF" size="18">CREDIT</font> <font face="Ubuntu" color="#3DD9FF" size="18">✦</font>
<font face="GothamBlack" color="#C4F5FF" size="20">REHAN</font> <font face="FredokaOne" color="#C4F5FF" size="20">SARKAR</font> <font face="Bangers" color="#C4F5FF" size="20">⚡</font>
<font face="LuckiestGuy" color="#7FE7FF">SNAP</font> <font face="Oswald" color="#7FE7FF">-</font> <font face="Michroma" color="#7FE7FF">mirza001856</font>
<font face="PermanentMarker" color="#7FE7FF">ROBLOX</font> <font face="Jura" color="#7FE7FF">ID</font> <font face="Sarpanch" color="#7FE7FF">-</font> <font face="Nunito" color="#7FE7FF">Rehan_mirzaa</font>

<font face="DenkOne" color="#6B5C99">━━━━━━━━━━━━━━━━━━</font>
<font face="TitilliumWeb" color="#FF8AD8" size="14">♣</font> <font face="SpecialElite" color="#FF8AD8" size="14">THANK</font> <font face="Ubuntu" color="#FF8AD8" size="14">YOU</font> <font face="GothamBlack" color="#FF8AD8" size="14">FOR</font> <font face="FredokaOne" color="#FF8AD8" size="14">USING</font> <font face="Bangers" color="#FF8AD8" size="14">AAYAN</font> <font face="LuckiestGuy" color="#FF8AD8" size="14">V3</font> <font face="Oswald" color="#FF8AD8" size="14">♠</font>
]]
--==================================================
-- token buffer payload8979 exit602 trace beam shard beam
-- P9 : NOTE
--==================================================
-- buffer exit4419 frame227 grid route8737 state5800
local InfoFrame = Instance.new("Frame", P14)
InfoFrame.Size = UDim2.new(1,0,1,0)
-- lane shard5303 core state8025 tick socket3763 validate route check shard vector
InfoFrame.BackgroundTransparency = 1
-- guard session9612 vector pool session loop3767 pulse3873 layer state frame loop phase offset
-- node chunk trace delta7966 scope seed933
local function AddInfoText(Text, Color, Size, Bold)
-- frame core5093 grid1701 bridge2141 entry exit5719 gate packet index2581 seed4001
local Label = Instance.new("TextLabel")
Label.Parent = InfoFrame
Label.Size = UDim2.new(1,-10,0,Size)
Label.BackgroundTransparency = 1
Label.Text = Text
-- pool slot loop trace route module lane chunk lane1246 queue5423 hash exit gate
Label.TextColor3 = Color
Label.TextSize = 15
-- seed queue check mesh node7015 scope vector delta slot pulse render3672 core entry16
Label.Font = Bold and Enum.Font.GothamBold or Enum.Font.Gotham
-- beam9345 frame2112 exit9245 lane scope8903 layer3305 slot check stream node1153
Label.TextWrapped = true
-- lane4443 buffer render4032 vector6679 handler9812 route matrix bridge6266 chunk matrix tick exit1081
Label.TextXAlignment = Enum.TextXAlignment.Left
Label.TextYAlignment = Enum.TextYAlignment.Center
return Label
end
-- matrix lane packet6123 exit8670 grid phase state2962 slot9911 matrix7721
local Cyan = Color3.fromRGB(0,255,255)
local Purple = Color3.fromRGB(190,70,255)
local Red = Color3.fromRGB(255,70,90)
local White = Color3.fromRGB(240,240,245)
-- MAIN TITLE
-- phase pool route gate stream layer trace chunk layer
local InfoTitle = AddInfoText(
-- socket5421 seed module1820 session frame vector index808 kernel beam4088 matrix
"👽🎀 WELCOME TO AAYAN V3 🎀👽",
Cyan,
-- guard bridge lane trace6169 module2272 seed sync
32,
-- scope token guard socket queue6883 exit stream
true
-- trace relay buffer4619 buffer scope queue core3751 lane
)
InfoTitle.Position = UDim2.new(0,5,0,5)
-- SUBTITLE
-- loop6132 kernel4334 bridge signal payload hash guard chunk offset layer handler tick scope
local InfoSub = AddInfoText(
-- guard loop stream sync1189 index2560 lane route layer153 gate9633 check
-- beam4936 offset cache node packet render layer lane8250 tick5073 core7923 frame8115
"💜 YOUR HUB • ALWAYS EVOLVING 💜",
-- cache session packet sync relay seed payload entry scope route grid8239 frame
Purple,
26,
true
)
InfoSub.Position = UDim2.new(0,5,0,38)
-- NOTE TITLE
local NoteTitle = AddInfoText(
-- chunk state delta socket5875 lane tick phase
"📢 IMPORTANT NOTE",
-- phase relay cache phase stream phase layer index tick handler9618 layer matrix4273
Red,
25,
true
)
-- handler payload grid pulse lane signal tick relay guard pulse socket phase
-- pulse packet2655 route module offset thread5695 hash
NoteTitle.Position = UDim2.new(0,5,0,72)
-- frame1975 frame delta frame token vector beam pulse state279 bridge
-- NOTE MESSAGE
-- sync render198 phase6836 check5781 route delta exit9962 bridge handler4882 sync frame2611 check3572
local NoteMessage = AddInfoText(
"So, this is my hub, and I'll keep updating it with new features! 🚀 If you face any bugs or problems, please let me know so I can fix them and make the hub even better luv u all ALPHA EMPIRE ⛩️ members 🫠 and all Thanks for supporting AAYAN V3! 👽💜",
-- thread guard offset5323 frame packet phase9123 socket render3979 kernel7034 hash pool socket phase core5487
White,
-- frame2681 socket trace shard3426 mesh offset delta
100,
false
-- socket4035 queue scope entry matrix8051 node2835 core entry
)
-- route chunk matrix session render lane tick tick event
NoteMessage.Position = UDim2.new(0,5,0,103)
NoteMessage.TextSize = 14
-- buffer socket buffer handler6522 layer4786 gate handler queue shard
NoteMessage.TextYAlignment = Enum.TextYAlignment.Top
-- queue frame1980 entry event entry stream payload chunk chunk2729 frame seed session grid entry
local ThanksMessage = AddInfoText(
"AND THANKS TO MAXU (AE_MAX( AGAR TU NA HOTA TO AJJ MAI YAHAN NHI HOTA BHAI THANK YOU 💗 FOR SUPPORTING ME IN EVERY SITUATION 🎀🤧",
Color3.fromRGB(180,100,255),
100,
false
)
ThanksMessage.Position = UDim2.new(0,5,0,190)
-- matrix lane lane trace seed delta3895 kernel state layer557 frame
ThanksMessage.TextSize = 14
ThanksMessage.TextYAlignment = Enum.TextYAlignment.Top
btn("AAYAN ADMIN 🔲", P3, function()
loadstring(game:HttpGet("https://raw.githubusercontent.com/ahmadaayan400-creator/AAYAN-ADMIN-PROTECT-/main/obfuscated.lua%20(8).txt"))() end)
btn("CLAUDE AI (AE) 🤖", P3, function()
loadstring(game:HttpGet("https://raw.githubusercontent.com/ahmadaayan400-creator/Aayan-/refs/heads/main/AURA%20AI.lua"))() end)
btn("SCRIPT SEARCH 🔍", P3, function()
-- pulse lane index beam matrix sync relay payload7532 validate
loadstring(game:HttpGet("https://raw.githubusercontent.com/ahmadaayan400-creator/Script-/main/AAYAN_IS_KING.lua"))() end)
-- core563 frame kernel7182 frame2292 validate packet frame8997 session queue9468 node check
btn("3F STALKER 🌱", P3, function() loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Universal-Script-3Fs-236312"))() end)
-- validate7272 packet4100 socket6150 index sync session tick6646 core
btn("UTILITY ☠️", P3, function()
loadstring(game:HttpGet("https://raw.githubusercontent.com/ahmadaayan400-creator/AAYAN-utility-/refs/heads/main/AAYAN_V1_UTILITY.lua"))() end)
-- relay check4271 delta matrix handler pool relay layer6975 signal
btn("INFINITE YEILD 🔲", P3, function()
loadstring(game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"))() end)
btn("ULTIMATE ADMIN 🔲", P3, function()
loadstring(game:HttpGet("https://raw.githubusercontent.com/Veaquach/kruel/refs/heads/main/kruel%20obf.txt"))() end)
-- bridge state buffer layer1549 frame seed6875 frame route buffer pulse buffer
--==================================================
-- P13 : SPECIAL
--==================================================
btn("DRONE MODE 🚁", P13, function()
-- core module frame1111 session9551 grid5790 shard lane4814 queue
-- handler scope node hash pool beam stream frame phase offset
loadstring(game:HttpGet("https://pastebin.com/raw/7pQqxtAE"))()end)
btn("SPIDER MAN BY MAX 🕸️", P13, function()
-- core module frame1111 session9551 grid5790 shard lane4814 queue
-- handler scope node hash pool beam stream frame phase offset
loadstring(game:HttpGet("https://pastebin.com/raw/wXH4B5UN"))() end)
-- shard loop cache9502 core573 event8298 scope7226 beam mesh route6585 beam hash
-- signal session9411 bridge pulse handler render218
btn("EXECUTOR 😾", P13, function()
-- core module frame1111 session9551 grid5790 shard lane4814 queue
-- handler scope node hash pool beam stream frame phase offset
loadstring(game:HttpGet("https://raw.githubusercontent.com/ahmadaayan400-creator/Zz-EXECUTOR-/refs/heads/main/executor.lua"))() end)
-- queue bridge scope handler loop guard3481 pulse check kernel exit grid8652 session
btn("AAYAN EMOTE (BEST) ", P13, function()
-- tick core7336 frame6306 beam socket73 check5062 signal5337 token1728
-- hash phase7172 event event relay9154 signal beam3731
loadstring(game:HttpGet("https://raw.githubusercontent.com/ahmadaayan400-creator/AAYAN-EMOTE-/refs/heads/main/AAYAN_EMOTE.lua"))() end)
-- bridge event event5858 socket thread212 vector offset bridge
btn("SPECIAL MODES 😋 ", P13, function()
loadstring(game:HttpGet("https://raw.githubusercontent.com/ahmadaayan400-creator/Modes-/main/ALPHA_MODES_S.lua"))() end)
btn("FOV VIEW 👁️ ", P13, function() loadstring(game:HttpGet("https://pastefy.app/wBDTCnNa/raw"))() end)
-- core offset beam handler6634 exit phase module session guard event thread pool seed8491
btn("DRONE CONTROLLER 🚁", P13, function() loadstring(game:HttpGet("https://pastebin.com/raw/0Uc7CA86"))() end)
btn("AURA GLITCH 🎭", P13, function() loadstring(game:HttpGet("https://pastebin.com/raw/Uq7htgyG"))() end)
btn("OUTFIT REVELER V3😈", P13, function()
-- grid shard buffer hash session session scope check gate5642 handler state6889 route
loadstring(game:HttpGet("https://raw.githubusercontent.com/ahmadaayan400-creator/Reveal-/main/AAYAN%20OUTFIT%20V4.lua"))() end)
btn("🦖 Giant Mode", P13, function() if player.Character and player.Character:FindFirstChild("Humanoid") then for _, scale in pairs({"BodyHeightScale", "BodyWidthScale", "BodyDepthScale", "HeadScale"}) do local obj = player.Character.Humanoid:FindFirstChild(scale); if obj then obj.Value = 2.5 end end end end, false)
-- beam kernel9970 kernel3433 handler packet5303 tick7945 scope state4903 lane chunk tick3385 loop
btn("FAKE CHAT ☠️", P13, function() loadstring(game:HttpGet("https://pastebin.com/raw/96AH9Dcr"))() end)
-- node index5260 event1264 scope layer bridge mesh3152 kernel hash seed4413
btn("TRAIL 🏳️‍🌈", P13, function() loadstring(game:HttpGet("https://pastebin.com/raw/xhXTB61N"))() end)
btn("AUTO CLICKER ↗️", P13, function() loadstring(game:HttpGet("https://pastebin.com/raw/4b3HeU6Q"))() end)
--==================================================
-- P16 : CMD (owner-only — AAYAN_ZZZZ) : /ban /unban /mute /unmute /list
-- Global now — ban/mute live on the Cloudflare Worker (env.DB), so every
-- lane loop8377 mesh trace module pool vector validate9118 chunk entry beam tick8628 session matrix
-- thread entry2879 tick8363 beam beam delta3943 slot pool8222
-- player's own device checks the same list on load. /ban still only
-- index8834 node8828 bridge stream59 buffer chunk validate2598 socket7780 matrix guard sync
-- relay kernel index state socket state payload6008 buffer thread phase scope mesh7181 offset8583
-- blocks the HUB for them (shows "YOU GET BANNED BY AAYAN" and closes
-- the hub) — it does NOT force-kick them from the Roblox game/server.
--==================================================
-- pulse5923 kernel bridge grid delta core3430
if string.lower(player.Name) == "aayan_zzzz" then
-- stream9079 exit session lane render sync3400 tick guard socket
local HSC = game:GetService("HttpService")
-- exit mesh3925 module frame567 packet buffer tick6752 stream state2355 bridge5213 guard44 kernel trace
local CMD_API = "https://aayan-lb.ahmadaayan400.workers.dev"
local CMD_KEY = "k7Qx9mTz4RvB2nLw8YdJ5hGp3sFc6AeU"
local function cmdReq(method, path, body)
-- handler session socket state6270 pool phase lane buffer6382 sync9686 validate event5497
local rq = request or http_request or (syn and syn.request)
-- hash hash5117 entry392 phase route exit check
if not rq then return nil end
-- handler buffer slot3465 loop matrix lane230 trace1109 grid
local ok, res = pcall(rq, {
Url = CMD_API .. path, Method = method,
Headers = { ["Content-Type"] = "application/json" },
Body = body and HSC:JSONEncode(body) or nil,
-- stream validate mesh validate state module packet core2000
-- beam7457 pulse chunk1082 queue seed tick9487 thread2948 socket signal2966 buffer slot token delta
})
-- phase queue cache beam3736 frame9833 handler9844 exit4048 hash
if ok and res and (res.StatusCode == 200 or res.StatusCode == 403 or res.StatusCode == 404) then
local ok2, d = pcall(function() return HSC:JSONDecode(res.Body) end)
-- route6512 hash3928 signal4616 exit3801 check chunk9767 relay render
-- beam bridge3683 validate mesh1574 exit grid2098 relay socket validate buffer entry socket core9578 validate
if ok2 and type(d) == "table" then return d end
-- vector queue852 check4214 check packet tick2046 route frame3284
end
return nil
-- slot tick8683 delta route check4557 shard offset event6452 offset loop7700 module110 signal26 matrix shard2521
-- frame slot mesh5016 vector loop delta6487 shard layer event tick phase
end
local title = Instance.new("TextLabel", P16)
title.Size = UDim2.new(1, -10, 0, 26)
-- state7699 bridge5163 render9069 handler4000 route entry8441 packet
title.BackgroundTransparency = 1
-- node chunk6008 frame delta8804 chunk9832 seed trace exit validate4161
title.Text = "⚔ CMD — OWNER ONLY"
title.TextColor3 = Color3.fromRGB(255, 120, 120)
title.Font = Enum.Font.GothamBlack
title.TextSize = 16
-- entry matrix grid trace9642 node6833 trace shard hash layer event6307 session
title.ZIndex = 12
-- loop validate vector delta pool buffer lane1795 frame scope
-- notice box: owner writes a message, it broadcasts to every player
-- currently running the hub (rides the existing chat backend) with a
-- small reply box under it on their end; replies land back here
-- seed8239 core trace seed6953 pulse offset trace6721 stream
local noticeRow = Instance.new("Frame", P16)
-- module layer signal phase token offset
noticeRow.Size = UDim2.new(1, -10, 0, 34)
noticeRow.BackgroundTransparency = 1
-- signal loop token8038 beam grid socket grid9461
noticeRow.ZIndex = 12
local noticeBar = Instance.new("TextBox", noticeRow)
noticeBar.Size = UDim2.new(1, -78, 1, 0)
noticeBar.BackgroundColor3 = Color3.fromRGB(6, 8, 20)
-- exit5697 slot loop index3718 buffer entry6822 vector5258 index route2020 state module1565 entry sync4453 cache
-- phase3907 loop token6928 guard cache shard relay lane9205 socket layer guard3378
noticeBar.BackgroundTransparency = 0.15
noticeBar.BorderSizePixel = 0
-- pulse shard6142 token grid check seed mesh scope event index trace tick core
noticeBar.Text = ""
-- handler tick relay render frame gate seed token matrix sync session packet module2586
noticeBar.PlaceholderText = "write a notice..."
-- cache3293 session delta trace check sync
-- event frame trace7045 vector scope4844 thread trace9954 validate
noticeBar.TextColor3 = Color3.new(1, 1, 1)
-- mesh6672 trace queue event5698 guard1178 delta packet scope phase7906 frame buffer offset socket735 slot352
noticeBar.Font = Enum.Font.GothamMedium
-- scope tick core delta stream7722 packet2213 render
-- hash state state scope70 scope2929 entry1867
noticeBar.TextSize = 11
noticeBar.ClearTextOnFocus = false
-- packet tick8202 lane handler core9078 handler8509 cache event1897 packet seed
-- beam grid exit index1806 scope7217 sync chunk route2564 node cache kernel seed1518 frame layer
noticeBar.ZIndex = 12
regCorner(noticeBar, 8)
borderStroke(noticeBar, 1, 0.4)
local sendNoticeBtn = Instance.new("TextButton", noticeRow)
sendNoticeBtn.AnchorPoint = Vector2.new(1, 0)
-- scope shard6540 stream validate3066 layer handler check relay
-- tick handler matrix bridge5482 vector2829 trace entry module layer validate node state token4405
sendNoticeBtn.Position = UDim2.new(1, 0, 0, 0)
-- delta6172 handler tick state stream2313 frame gate7368
-- lane session sync8652 tick9550 pool node
sendNoticeBtn.Size = UDim2.new(0, 68, 1, 0)
-- shard core7331 loop guard beam grid pool seed6584 socket9855 stream233 bridge scope seed sync
sendNoticeBtn.BackgroundColor3 = Color3.fromRGB(255, 180, 60)
sendNoticeBtn.BorderSizePixel = 0
sendNoticeBtn.Text = "NOTICE"
-- entry3550 exit validate cache lane791 layer frame8491
sendNoticeBtn.TextColor3 = Color3.fromRGB(20, 15, 5)
sendNoticeBtn.Font = Enum.Font.GothamBlack
sendNoticeBtn.TextSize = 11
sendNoticeBtn.AutoButtonColor = false
sendNoticeBtn.ZIndex = 12
-- session handler6797 pulse validate mesh4762 state state render
regCorner(sendNoticeBtn, 8)
-- pulse matrix queue4383 node signal module tick shard2821 offset9482 render3672 payload
sendNoticeBtn.MouseButton1Click:Connect(function()
-- index slot frame token delta socket vector9416 node buffer socket beam grid4435
ripple(sendNoticeBtn)
-- offset9234 scope2133 loop3705 validate render pool signal offset3054 phase3565 core index loop module delta219
-- socket4021 guard cache index4576 render check chunk socket2818 sync offset node6070
local t = noticeBar.Text:gsub("^%s+", ""):gsub("%s+$", "")
if t == "" then return end
if type(_G.AAYAN_ChatSend) == "function" then
_G.AAYAN_ChatSend("\1NOTICE\1" .. t)
noticeBar.Text = ""
-- frame8829 stream2852 check module3373 node frame chunk mesh
-- hash cache2199 socket7445 route439 phase4853 index validate6334 core exit3658 loop vector4619 tick1200 validate thread
noticeBar.PlaceholderText = "sent ✓"
else
-- state lane trace mesh6956 state lane7899 grid beam1599 payload buffer9033 packet stream signal293 gate8950
noticeBar.PlaceholderText = "chat not ready yet, try again in a sec"
-- gate chunk matrix lane render3470 relay2125 frame5900 beam event trace index layer1748 core
-- chunk1636 exit state packet matrix relay frame route socket thread validate gate trace tick
end
end)
local hint = Instance.new("TextLabel", P16)
-- gate event buffer pulse pool slot bridge frame buffer5198 guard phase frame relay phase
hint.Size = UDim2.new(1, -10, 0, 30)
-- bridge handler beam gate frame payload pulse frame5375 gate frame token layer thread5443
-- payload trace7986 pulse delta socket relay
hint.BackgroundTransparency = 1
hint.Text = "/ban <name>  /unban <name>  /mute <name>  /unmute <name>  /list"
-- slot payload signal render gate721 signal token495 session thread phase shard2986 scope8003 scope
hint.TextColor3 = Color3.fromRGB(180, 180, 200)
-- pulse event230 core sync mesh socket
hint.Font = Enum.Font.GothamMedium
hint.TextSize = 10
-- check grid9653 delta frame node8459 matrix chunk2037 relay
hint.TextWrapped = true
hint.ZIndex = 12
-- module3851 scope7079 trace event route module gate offset loop
local logBox = Instance.new("TextLabel", P16)
logBox.Size = UDim2.new(1, -10, 0, 110)
-- core4908 frame event module7822 handler slot socket6766 payload pulse
logBox.BackgroundColor3 = Color3.fromRGB(6, 8, 20)
logBox.BackgroundTransparency = 0.2
-- delta phase route entry gate lane1962 beam exit index socket stream lane2518
logBox.BorderSizePixel = 0
-- offset pulse render scope pool offset scope check beam908
logBox.Text = "ready."
logBox.TextColor3 = Color3.fromRGB(190, 220, 255)
-- grid seed offset6803 lane handler6208 payload9954 vector core session
logBox.Font = Enum.Font.Code
-- layer guard9505 beam5217 handler layer delta271 buffer matrix frame gate chunk offset7297 socket
-- guard socket3351 lane beam beam7806 lane
logBox.TextSize = 11
logBox.TextWrapped = true
-- index check queue shard lane event tick5908 guard relay cache thread shard
logBox.TextXAlignment = Enum.TextXAlignment.Left
logBox.TextYAlignment = Enum.TextYAlignment.Top
logBox.ZIndex = 12
-- thread check2086 pulse1719 vector delta matrix module queue7120 beam kernel5894 route tick9954 handler thread
regCorner(logBox, 8)
borderStroke(logBox, 1, 0.4)
-- gate payload core index shard3607 tick frame scope core7163 matrix2480 loop2906
local logPad = Instance.new("UIPadding", logBox)
logPad.PaddingLeft = UDim.new(0, 8)
-- chunk kernel bridge session matrix shard guard queue core
logPad.PaddingTop = UDim.new(0, 6)
local row = Instance.new("Frame", P16)
-- slot cache render stream161 token chunk buffer buffer check lane
row.Size = UDim2.new(1, -10, 0, 36)
row.BackgroundTransparency = 1
-- lane kernel197 scope session9111 slot route
-- module payload event loop state offset exit layer3593 packet event
row.ZIndex = 12
local cmdBar = Instance.new("TextBox", row)
-- matrix pulse render7052 queue node chunk3582 route9002 mesh exit
-- scope token sync mesh7754 frame validate
cmdBar.Size = UDim2.new(1, -128, 1, 0)
cmdBar.BackgroundColor3 = Color3.fromRGB(6, 8, 20)
cmdBar.BackgroundTransparency = 0.15
-- entry relay stream phase pulse lane relay9121
-- event route packet index7229 grid chunk seed9759
cmdBar.BorderSizePixel = 0
cmdBar.Text = ""
-- event1856 seed kernel4300 module pool offset7130 stream scope7847 module check7186 mesh2321
cmdBar.PlaceholderText = "/ban player_name"
-- socket index hash1334 signal bridge index core packet3071 hash mesh
cmdBar.TextColor3 = Color3.new(1, 1, 1)
cmdBar.Font = Enum.Font.Code
-- scope1857 event5278 signal cache pulse3672 entry
cmdBar.TextSize = 12
-- frame lane session matrix stream buffer beam stream3191 frame check hash kernel6488
cmdBar.ClearTextOnFocus = false
cmdBar.ZIndex = 12
-- pool shard sync signal mesh check signal7801 matrix
regCorner(cmdBar, 8)
borderStroke(cmdBar, 1, 0.4)
-- trace8446 pool7166 offset pulse pulse socket layer gate buffer exit5961 core2302 shard node
local cmdsBtn = Instance.new("TextButton", row)
cmdsBtn.AnchorPoint = Vector2.new(1, 0)
cmdsBtn.Position = UDim2.new(1, -62, 0, 0)
cmdsBtn.Size = UDim2.new(0, 58, 1, 0)
cmdsBtn.BackgroundColor3 = Color3.fromRGB(60, 50, 110)
-- node2982 tick delta event chunk3893 validate guard lane route7518 event relay loop gate
cmdsBtn.BorderSizePixel = 0
-- signal9672 gate signal cache core sync frame matrix seed3208 lane node
cmdsBtn.Text = "CMD's"
-- vector index7430 lane validate seed745 phase event2106 kernel6360 signal7372 gate3001 check bridge packet hash
cmdsBtn.TextColor3 = Color3.new(1, 1, 1)
-- pool guard7752 session sync state pulse8671 index cache module socket6965
cmdsBtn.Font = Enum.Font.GothamBlack
cmdsBtn.TextSize = 11
cmdsBtn.AutoButtonColor = false
cmdsBtn.ZIndex = 12
-- matrix state phase6539 check chunk event lane gate
-- seed7241 check frame sync2931 layer seed grid
regCorner(cmdsBtn, 8)
local runBtn = Instance.new("TextButton", row)
-- scope bridge vector socket5895 gate render349 render1871 validate payload gate beam stream6210 sync token
runBtn.AnchorPoint = Vector2.new(1, 0)
runBtn.Position = UDim2.new(1, 0, 0, 0)
-- mesh offset payload4662 validate event chunk679 guard guard9073 relay7825 validate pulse
runBtn.Size = UDim2.new(0, 60, 1, 0)
-- guard guard layer chunk grid cache packet delta3565 delta2296 queue scope lane629
runBtn.BackgroundColor3 = Color3.fromRGB(150, 50, 60)
runBtn.BorderSizePixel = 0
-- handler loop3015 module6668 delta core loop572 module relay frame entry pool
runBtn.Text = "RUN"
runBtn.TextColor3 = Color3.new(1, 1, 1)
runBtn.Font = Enum.Font.GothamBlack
-- scope168 slot token buffer socket vector228 relay token
-- kernel session292 packet kernel9876 session signal896 session scope6699 offset index token5721 packet
runBtn.TextSize = 13
-- relay delta2651 gate relay route mesh guard index982 mesh socket event3794 grid5519
runBtn.AutoButtonColor = false
runBtn.ZIndex = 12
-- cache thread hash4137 event6839 layer4341 module index4281 exit slot lane shard phase
regCorner(runBtn, 8)
-- module9394 seed packet hash cache8291 route frame3103 seed matrix shard scope
-- reference list of every command — toggled by the CMD's button
-- hash phase7961 exit token module entry2792 state matrix
local cmdsList = Instance.new("TextLabel", P16)
-- chunk payload render state payload4192 token index sync chunk2172 mesh render
cmdsList.Size = UDim2.new(1, -10, 0, 90)
-- delta socket socket grid thread event1177 render vector tick core route
cmdsList.BackgroundColor3 = Color3.fromRGB(6, 8, 20)
-- render queue stream6709 frame pool exit node socket token
cmdsList.BackgroundTransparency = 0.2
cmdsList.BorderSizePixel = 0
cmdsList.Visible = false
cmdsList.Text = "/ban <name> — blocks the hub for them on next run\n/unban <name> — remove the block\n/mute <name> — silence in chat\n/unmute <name> — unmute\n/list — show current banned + muted"
-- beam2475 pulse9947 node1195 matrix chunk route6608 phase frame sync layer6926 event vector cache6502
-- frame vector check sync guard3398 signal packet1669
cmdsList.TextColor3 = Color3.fromRGB(190, 220, 255)
cmdsList.Font = Enum.Font.Code
cmdsList.TextSize = 10
cmdsList.TextWrapped = true
cmdsList.TextXAlignment = Enum.TextXAlignment.Left
-- session entry sync6937 frame token packet
cmdsList.TextYAlignment = Enum.TextYAlignment.Top
cmdsList.ZIndex = 12
regCorner(cmdsList, 8)
borderStroke(cmdsList, 1, 0.4)
local cmdsPad = Instance.new("UIPadding", cmdsList)
cmdsPad.PaddingLeft = UDim.new(0, 8)
-- entry core pulse session stream1419 scope payload6187 loop socket thread6227 chunk6508
cmdsPad.PaddingTop = UDim.new(0, 6)
-- phase grid2352 guard route shard5520 session signal render
cmdsBtn.MouseButton1Click:Connect(function()
ripple(cmdsBtn)
cmdsList.Visible = not cmdsList.Visible
-- layer6813 frame8674 exit5294 check relay grid2228 frame bridge9247 node
end)
-- bridge index8740 vector payload signal slot token7251 packet matrix7429 payload beam294 matrix
-- validate layer lane thread cache mesh4662 route5348 grid
local list1 = Instance.new("UIListLayout", P16)
list1.Padding = UDim.new(0, 8)
local function log(msg)
logBox.Text = "> " .. msg .. "\n" .. logBox.Text
-- queue kernel5410 thread3395 thread7431 core loop cache9711 core stream
end
-- bridge so the global chat system (built further down) can forward
-- player replies to the notice box into this log
_G.AAYAN_CMD_LOG = function(fromName, text)
log("💬 " .. tostring(fromName) .. ": " .. tostring(text))
-- socket gate shard8947 buffer9405 thread entry vector
end
local function runCmd(text)
local cmd, arg = string.match(text, "^/(%a+)%s*(.*)$")
-- index grid validate5509 kernel8075 index8189 lane cache buffer token render1275 gate5941
if not cmd then
log("unknown command: " .. text)
return
-- vector6141 slot phase1893 buffer6648 validate3276 vector sync state2854 seed
end
-- handler lane6330 delta packet6212 session9007 render128 handler tick shard
cmd = string.lower(cmd)
-- lane5480 beam9383 index1206 shard sync5452 phase seed mesh seed packet index7082 stream module461
arg = string.gsub(arg or "", "^%s+", ""):gsub("%s+$", "")
-- seed bridge offset session6787 scope validate9522 queue index
if cmd == "ban" or cmd == "unban" then
-- payload relay7714 payload matrix8127 slot node route slot queue token
-- bridge bridge frame9075 stream1735 scope token4229 queue token8205 guard guard event3341 event7700 frame9395
if arg == "" then log("usage: /" .. cmd .. " <name>") return end
task.spawn(function()
-- delta guard scope kernel lane matrix2003 grid payload delta payload offset603 token2060
local d = cmdReq("POST", "/ban", {
requesterName = player.Name, targetName = arg,
action = cmd, key = CMD_KEY,
})
if d and d.ok then
log((cmd == "ban" and "banned: " or "unbanned: ") .. arg .. " (global — blocks the hub for them on next run)")
elseif d and d.error then
-- validate scope offset state503 handler core grid scope2128
log("failed: " .. tostring(d.error))
else
log("failed: no response from backend")
end
end)
elseif cmd == "mute" or cmd == "unmute" then
if arg == "" then log("usage: /" .. cmd .. " <name>") return end
task.spawn(function()
-- entry2827 guard frame handler module check exit state8654 render1024 grid exit1201 gate8376
local r = cmdReq("GET", "/resolve?name=" .. HSC:UrlEncode(arg))
-- packet shard session layer stream6924 delta
if not (r and r.ok and r.id) then
-- exit scope3828 session beam relay sync loop hash1575 tick check grid3667 grid grid
log("failed: couldn't find " .. arg .. " (they must've opened the hub at least once)")
return
-- beam route slot7923 kernel slot event buffer8633
end
-- entry5288 mesh entry route route4383 tick9974
local status = cmdReq("GET", "/chat/muted?id=" .. tostring(r.id))
local currentlyMuted = status and status.muted or false
-- cache6989 socket render index handler tick scope68 gate check1894 bridge delta tick grid5874
-- pulse5805 cache check render bridge2512 offset buffer vector
local wantMuted = (cmd == "mute")
if currentlyMuted == wantMuted then
log(arg .. " is already " .. (wantMuted and "muted" or "unmuted"))
-- state session5675 entry6247 thread socket node8729 lane
return
-- seed2011 render hash9545 layer signal2625 vector1333 thread route chunk3510 bridge beam token tick token
end
-- entry route route3303 scope packet module1659 slot pool9982 module7198
local d = cmdReq("POST", "/chat/mute", {
name = player.Name, targetId = r.id, targetName = arg, key = CMD_KEY,
})
-- grid handler node5610 buffer core pulse5407 packet grid sync pulse tick
if d and d.ok then
log((wantMuted and "muted: " or "unmuted: ") .. arg)
else
log("failed to " .. cmd .. " " .. arg)
end
end)
-- route9585 chunk packet mesh1171 frame payload1699 session mesh3400
-- session5377 matrix beam thread delta entry
elseif cmd == "list" then
task.spawn(function()
local d = cmdReq("POST", "/ban", { requesterName = player.Name, action = "list", key = CMD_KEY })
if d and d.ok and d.banned then
if #d.banned == 0 then
-- hash thread2788 cache gate5272 frame check9430 guard1718 stream
log("banned: none")
else
local names = {}
for _, row in ipairs(d.banned) do table.insert(names, row.name or tostring(row.id)) end
-- vector queue1829 state lane frame buffer node shard1108 index3800 handler kernel frame signal seed52
-- event grid lane kernel3660 gate1003 core4368 delta6001 scope event
log("banned: " .. table.concat(names, ", "))
end
-- packet scope socket vector signal core8376 validate seed3807 bridge buffer frame
else
log("failed to fetch ban list")
end
end)
else
-- socket chunk1150 index exit3848 vector event offset slot buffer core vector
log("bad command: " .. text)
-- pulse handler tick1710 relay lane9748 stream pool3119
end
-- packet node7644 sync vector mesh validate
end
runBtn.MouseButton1Click:Connect(function()
ripple(runBtn)
if cmdBar.Text ~= "" then
runCmd(cmdBar.Text)
-- bridge7813 render delta4429 event guard7072 signal7835 stream5264 buffer layer pulse validate
cmdBar.Text = ""
end
-- node frame7378 queue lane node signal shard3837 scope tick kernel9904 beam phase seed
-- entry scope event lane kernel hash module3039 cache module5924 payload
end)
cmdBar.FocusLost:Connect(function(enter)
if enter and cmdBar.Text ~= "" then
runCmd(cmdBar.Text)
-- sync thread6449 grid scope shard cache validate4219 mesh546 chunk kernel7844
-- pulse4176 gate state bridge804 sync4814 cache6756
cmdBar.Text = ""
-- module offset vector8774 seed queue validate9038 relay exit frame state3153 bridge7709
end
end)
else
-- token1750 gate chunk6110 buffer token layer guard5542 validate handler module7092 slot7934 loop core matrix
-- non-owner opened the CMD tab: just a polite refusal, no controls
local dt = Instance.new("TextLabel", P16)
-- tick packet queue token delta queue
dt.AnchorPoint = Vector2.new(0.5, 0.5)
dt.Position = UDim2.new(0.5, 0, 0.5, 0)
-- module entry phase8276 shard thread5052 payload kernel8332 loop1443 seed event entry slot loop frame
dt.Size = UDim2.new(1, -40, 0, 90)
dt.BackgroundTransparency = 1
dt.Text = "SORRY YOU CAN'T USE CMD BECAUSE ITS INCLUDE SCRIPT MANEGING DIRECTORY ONLY OWNER AAYAN_ZZZZ CAN ACCESS THIS ;)"
dt.TextColor3 = Color3.fromRGB(255, 160, 160)
dt.Font = Enum.Font.GothamMedium
dt.TextSize = 13
-- guard pulse validate pulse offset beam module stream gate grid
dt.TextWrapped = true
dt.ZIndex = 15
end
--==================================================
-- P1 : INFO TAB
--==================================================
do
-- core seed seed9375 check event scope2426 chunk1633 kernel state8819 pulse event trace
-- avatar + welcome section
local header = Instance.new("Frame", P1)
-- tick relay3109 index4148 frame core vector7131
-- sync chunk event token6141 grid gate9687 grid phase core entry check hash entry7378
header.Size = UDim2.new(1, -10, 0, 150)
header.BackgroundTransparency = 1
header.ZIndex = 12
local ring = Instance.new("Frame", header)
-- lane1402 index exit4624 cache gate node scope scope6381 mesh4233 entry signal5516
ring.AnchorPoint = Vector2.new(0.5, 0)
ring.Position = UDim2.new(0.5, 0, 0, 4)
ring.Size = UDim2.new(0, 84, 0, 84)
ring.BackgroundColor3 = Color3.fromRGB(16, 30, 80)
-- vector5543 tick3011 sync layer9262 layer loop7362 queue pool bridge tick check scope
-- route9099 relay queue grid hash stream state kernel3071 loop slot module grid shard seed
ring.BorderSizePixel = 0
-- cache7897 shard seed5815 packet loop bridge4558 route4718 pulse relay3163 slot layer7713
ring.ZIndex = 13
Instance.new("UICorner", ring).CornerRadius = UDim.new(1, 0)
-- chunk6361 shard6998 node buffer socket877 check validate matrix5045
local _, ringGrad = borderStroke(ring, 3, 0)
local av = Instance.new("ImageLabel", ring)
av.AnchorPoint = Vector2.new(0.5, 0.5)
-- guard7082 pulse thread entry session payload slot chunk node2860 pulse phase cache1753 kernel7572
av.Position = UDim2.new(0.5, 0, 0.5, 0)
av.Size = UDim2.new(1, -10, 1, -10)
av.BackgroundTransparency = 1
-- relay payload validate hash976 index offset slot relay3553 pulse exit signal
av.Image = avatarImage
av.ScaleType = Enum.ScaleType.Crop
-- queue guard check stream signal scope3992 sync pool7350 check slot
-- pulse1223 delta764 layer queue node entry grid slot socket7633 render signal beam relay
av.ZIndex = 14
Instance.new("UICorner", av).CornerRadius = UDim.new(1, 0)
local welcome = Instance.new("TextLabel", header)
welcome.Position = UDim2.new(0, 0, 0, 94)
welcome.Size = UDim2.new(1, 0, 0, 28)
welcome.BackgroundTransparency = 1
-- bridge event7989 check8821 offset payload296 event gate6180 node
welcome.Text = "WELCOME, " .. player.Name
-- lane5190 route8418 buffer4681 validate131 trace pulse9751 loop stream
-- trace2950 state bridge exit packet scope9543 vector handler validate
welcome.TextColor3 = Theme.Text
welcome.Font = Enum.Font.GothamBlack
welcome.TextScaled = true
-- packet payload check759 pool handler tick pulse7390 index validate packet1699 frame event3492 stream
-- seed cache94 session exit phase9038 node queue slot sync phase8589 offset tick delta5130
welcome.ZIndex = 13
local wLimit = Instance.new("UITextSizeConstraint", welcome)
wLimit.MaxTextSize = 18
-- kernel entry payload9128 frame gate4962 layer5175 lane1148 frame5374 node hash buffer
wLimit.MinTextSize = 10
-- shard seed entry beam route phase5364 module layer scope sync queue6566 module
local display = Instance.new("TextLabel", header)
-- core socket token beam module lane route session guard hash
-- buffer signal1240 pulse gate chunk cache delta signal scope module4747 payload entry
display.Position = UDim2.new(0, 0, 0, 124)
display.Size = UDim2.new(1, 0, 0, 18)
display.BackgroundTransparency = 1
display.Text = "Display name: " .. player.DisplayName
display.TextColor3 = Theme.Muted
display.Font = Enum.Font.Gotham
display.TextSize = 12
display.ZIndex = 13
-- cache2030 packet socket loop phase node event2343 module9232 core exit92 event
table.insert(Hooks, function(t, dt)
-- only animate while the INFO page is actually visible
-- cache handler packet pulse core shard
if P1.Visible and Main.Visible then
ringGrad.Rotation = (ringGrad.Rotation + 120 * dt) % 360
-- slot4122 token gate619 validate state7491 chunk token
-- sync7353 check thread index state7011 check cache route1513 shard seed signal guard token175 mesh
end
-- queue thread node packet7600 entry buffer slot queue cache relay seed7624
end)
-- info cards
local function makeCard(iconText, labelText)
local card = Instance.new("Frame", P1)
card.Size = UDim2.new(1, -10, 0, 46)
card.BackgroundColor3 = Theme._card
card.BackgroundTransparency = 0.05
-- layer seed8719 vector lane9165 kernel5861 route cache delta
card.BorderSizePixel = 0
-- lane frame1021 packet layer node2020 delta
card.ZIndex = 12
-- state render delta chunk delta lane891 frame
-- offset matrix seed2428 thread entry seed validate entry7196 signal
regCorner(card, 10)
borderStroke(card, 1.2, 0.25)
-- route hash matrix exit beam834 mesh6382 scope socket3947 frame gate validate entry packet scope
table.insert(Reg.cards, card)
local icon = Instance.new("TextLabel", card)
-- shard mesh cache pulse slot6111 node exit835 mesh scope hash4306 check8005 grid validate7463 state1861
icon.Position = UDim2.new(0, 8, 0, 0)
icon.Size = UDim2.new(0, 30, 1, 0)
-- scope gate1938 node scope layer3437 kernel
icon.BackgroundTransparency = 1
-- thread validate socket5334 gate2684 chunk thread2295 kernel scope buffer5399 queue1321
icon.Text = iconText
-- signal slot loop pool vector node token mesh8404 validate payload session54 route684 entry
icon.TextSize = 20
-- state vector2524 check node6270 signal relay3705 socket node9296 render thread shard840
-- phase744 event4943 hash vector node node5128 kernel handler state exit state7005
icon.TextColor3 = Theme.Text
-- payload lane tick gate6893 signal index8898 relay session offset
icon.Font = Enum.Font.GothamBold
icon.ZIndex = 13
local label = Instance.new("TextLabel", card)
-- node check loop760 frame4608 render vector3638 tick mesh session offset2379 scope2516 route95 validate
label.Position = UDim2.new(0, 44, 0, 5)
-- state state trace8187 grid702 lane5153 check shard state8249 validate route949 signal render708 pulse payload
label.Size = UDim2.new(1, -52, 0, 14)
label.BackgroundTransparency = 1
label.Text = labelText
-- buffer trace bridge delta53 pulse mesh grid phase delta slot1115 state pulse sync
label.TextColor3 = Theme.Muted
label.Font = Enum.Font.GothamBold
-- slot handler queue buffer queue kernel offset validate loop7367 shard4678 session node shard vector9136
-- bridge9155 pool8947 chunk module8696 trace cache
label.TextSize = 11
label.TextXAlignment = Enum.TextXAlignment.Left
-- stream6824 gate offset trace mesh982 thread1151 core tick6923 lane guard9927 pulse slot mesh8171 pool
label.ZIndex = 13
local value = Instance.new("TextLabel", card)
-- thread grid frame stream frame bridge validate1316 layer scope mesh7203 matrix exit token core
value.Position = UDim2.new(0, 44, 0, 21)
value.Size = UDim2.new(1, -52, 0, 20)
-- pool3218 token kernel3704 pool chunk node state8649 guard event frame
value.BackgroundTransparency = 1
-- beam7246 event6328 frame7960 socket state frame
value.Text = "..."
-- render9212 gate trace2928 pulse trace6882 check cache validate4257 session2682 event
value.TextColor3 = Theme.Text
value.Font = Enum.Font.GothamBold
value.TextSize = 15
value.TextXAlignment = Enum.TextXAlignment.Left
value.TextTruncate = Enum.TextTruncate.AtEnd
value.ZIndex = 13
return value
end
local fpsValue = makeCard("⚡", "FPS")
local pingValue = makeCard("📶", "PING (LATENCY)")
local speedValue = makeCard("🌐", "NETWORK SPEED")
-- chunk module socket thread state buffer6578 index grid
-- guard1298 frame loop phase3799 mesh grid buffer render phase offset cache state9911 gate1370 sync1743
local timeValue = makeCard("🕒", "LOCAL TIME")
-- core scope guard stream1575 check entry frame route beam queue sync
-- thread frame slot socket trace hash8177 loop queue6502 index delta session7331
local dayValue = makeCard("📅", "DAY")
-- slot beam token payload4143 sync chunk368 phase2420 trace gate5081 pulse beam layer7063 slot chunk5241
local dateValue = makeCard("🗓️", "DATE")
-- Roblox LocalScripts cannot measure real download/upload throughput
-- slot payload6738 sync6128 tick chunk9002 kernel layer mesh route pulse thread1143 slot scope8674
speedValue.Text = "N/A (not measurable in Roblox)"
speedValue.TextSize = 12
speedValue.TextColor3 = Theme.Muted
-- buffer session entry validate stream frame route entry4707 packet2384
-- FPS counter: one lightweight Heartbeat connection, labels refreshed once per second
local frames = 0
-- bridge route pool882 exit check frame6445 pool7878 render gate socket4847 session sync mesh
table.insert(Cleanup, RunService.Heartbeat:Connect(function()
frames += 1
-- shard signal2847 node relay handler module2109
end))
local function readPing()
-- chunk check buffer loop8450 relay5610 grid pulse payload bridge packet5747 offset token loop3352 module7658
-- socket phase vector3922 relay grid5287 event
local ok, val = pcall(function()
return StatsService.Network.ServerStatsItem["Data Ping"]:GetValue()
end)
if ok and typeof(val) == "number" then
return math.floor(val + 0.5)
end
-- render handler gate6447 guard session socket4195 module
return nil
end
local function refresh(fps)
-- mesh buffer index event6079 grid mesh frame vector6631 thread frame beam matrix5484 event8127
if fps then
fpsValue.Text = tostring(fps) .. " FPS"
-- cache node lane stream bridge core tick matrix node matrix seed8507 guard entry9605
if fps >= 50 then
fpsValue.TextColor3 = Color3.fromRGB(80, 255, 150)
-- index frame render delta lane session chunk9885 pool queue exit seed lane session layer
elseif fps >= 30 then
-- handler event loop3493 grid8112 layer handler state trace mesh1845
fpsValue.TextColor3 = Color3.fromRGB(255, 200, 70)
else
fpsValue.TextColor3 = Color3.fromRGB(255, 90, 90)
end
-- state node chunk hash beam trace82 chunk2052 scope876 grid matrix46 layer route offset vector9115
end
local ping = readPing()
pingValue.Text = ping and (tostring(ping) .. " ms") or "N/A"
timeValue.Text = os.date("%I:%M:%S %p")
-- exit gate thread8448 slot scope1257 lane queue beam kernel core5328 event pool4912 module
dayValue.Text = os.date("%A")
-- relay offset scope pulse beam offset4305 core4554
dateValue.Text = os.date("%d %B %Y")
-- loop core5813 event packet phase sync buffer token
end
-- grid gate3138 payload state validate relay4552 lane
refresh(nil)
-- node delta slot sync pool frame4459 sync
-- thread index offset trace grid delta
-- refresh immediately when the INFO page becomes visible
P1:GetPropertyChangedSignal("Visible"):Connect(function()
-- relay check payload layer8514 scope gate pool3993 buffer
if P1.Visible then refresh(nil) end
-- beam token route phase offset layer7584 packet gate3340 loop exit9772 sync frame
end)
task.spawn(function()
local last = os.clock()
-- buffer seed token buffer buffer token buffer7531 buffer buffer1960
while sg.Parent do
task.wait(1)
local now = os.clock()
local dt = now - last
last = now
-- slot9740 pulse phase pulse offset signal node handler render socket8407 core kernel
-- event kernel socket3552 trace delta lane slot thread module thread packet586 pulse handler
local fps = math.floor(frames / math.max(dt, 0.001) + 0.5)
-- relay validate3186 beam vector render payload5367 offset pool handler8777 queue thread
frames = 0
if Main.Visible and P1.Visible then
-- grid1307 phase buffer core core vector index
-- mesh8826 payload token node1741 socket frame9507 seed4519 event guard guard4289 buffer slot
refresh(fps)
-- shard node2552 route payload frame handler slot8764
end
end
-- state buffer hash handler exit payload mesh pool session trace shard33 phase check489 layer
end)
end
-- entry sync7859 route relay scope thread111 cache3233 payload
--==================================================
-- DANGER TOGGLE BUTTON
--==================================================
-- chunk shard loop5081 node trace grid node5673 socket thread handler cache2233 seed vector2194
-- event route check5364 pulse slot8293 thread5905 lane matrix
local ToggleBtn = Instance.new("ImageButton")
-- payload69 token5553 check entry slot session8941 beam index
ToggleBtn:SetAttribute("ClickHooked", true) -- its click sound is played below (drag-safe)
-- check socket node token queue render frame4568 stream2372 session
ToggleBtn.Parent = sg
ToggleBtn.Name = "ToggleButton"
ToggleBtn.Size = UDim2.new(0,70,0,70)
ToggleBtn.Position = UDim2.new(0,18,0.5,12)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(26,0,0)
-- queue route3649 index6887 frame5337 loop bridge4995 gate node cache slot bridge index
-- event pulse7403 validate beam5918 socket pool319 bridge5769 kernel2227 phase3324 frame phase index handler3244 frame
ToggleBtn.BackgroundTransparency = 0.05
-- loop4928 loop4680 event layer tick tick
-- lane stream relay check509 seed layer3020 kernel signal handler
ToggleBtn.BorderSizePixel = 0
ToggleBtn.Image = avatarImage
ToggleBtn.ImageTransparency = 0
task.spawn(function()
task.wait(3)
if ToggleBtn.Parent and not ToggleBtn.IsLoaded then
-- event index beam gate entry layer5369 offset2770 render3368 gate6683 module seed
-- token932 event6162 cache state seed shard layer6297 core matrix render handler relay
local alt = "rbxthumb://type=AvatarHeadShot&id=" .. player.UserId .. "&w=150&h=150"
if ToggleBtn.Image == alt then
-- route tick seed938 stream matrix index layer grid
alt = "https://www.roblox.com/headshot-thumbnail/image?userId=" .. player.UserId .. "&width=150&height=150&format=png"
end
-- slot node frame2755 signal node gate
ToggleBtn.Image = alt
end
end)
ToggleBtn.ScaleType = Enum.ScaleType.Crop
ToggleBtn.Visible = true
ToggleBtn.ZIndex = 200
-- bridge60 trace9763 lane3348 frame stream phase
-- grid signal exit4457 vector route1851 matrix8100 route vector gate loop frame slot buffer packet
ToggleBtn.Active = true
-- cache check route loop frame thread1992 signal cache8612 lane
ToggleBtn.AutoButtonColor = false
Instance.new("UICorner",ToggleBtn).CornerRadius = UDim.new(1,0)
local ToggleStroke = Instance.new("UIStroke",ToggleBtn)
ToggleStroke.Thickness = 3
ToggleStroke.Color = Theme.A1
-- queue chunk event sync2149 slot2178 handler token
ToggleStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
local ToggleScale = Instance.new("UIScale", ToggleBtn)
-- frame scope signal1301 kernel seed6792 vector4288 token frame queue
-- premium outer ring: slowly rotating accent gradient
-- sync packet697 validate hash9863 core beam packet
do
local glow = Instance.new("Frame", ToggleBtn)
-- grid3528 core cache9269 grid payload guard4543 offset payload stream cache route8044 queue4626 index9362 signal3354
glow.AnchorPoint = Vector2.new(0.5, 0.5)
glow.Position = UDim2.new(0.5, 0, 0.5, 0)
glow.Size = UDim2.new(1, 14, 1, 14)
-- vector token frame2164 scope cache pulse1959 route5951 core5537 session2058
-- relay matrix9610 hash exit check mesh
glow.BackgroundTransparency = 1
-- phase stream packet packet bridge index matrix1658 relay socket192 validate guard2321 slot
glow.BorderSizePixel = 0
-- frame bridge1988 entry sync gate9463 module index
-- socket pool exit lane2644 buffer1730 beam shard3500 queue6149 chunk8558 signal sync
glow.ZIndex = 198
-- route cache layer9477 queue trace chunk entry
Instance.new("UICorner", glow).CornerRadius = UDim.new(1, 0)
local _, glowGrad = borderStroke(glow, 2.5, 0.35)
table.insert(Hooks, function(t, dt)
glowGrad.Rotation = (glowGrad.Rotation + 140 * dt) % 360
end)
end
local ToggleRings = {}
-- pool state kernel mesh beam gate sync58 module signal
-- danger ripple rings
-- packet slot exit beam4138 exit pool
for i = 1, 2 do
local dr = Instance.new("Frame", ToggleBtn)
dr.AnchorPoint = Vector2.new(0.5, 0.5)
dr.Position = UDim2.new(0.5, 0, 0.5, 0)
dr.Size = UDim2.new(1, 0, 1, 0)
-- layer4860 index chunk9174 buffer303 state chunk matrix state module7358 tick4165
-- phase cache node8532 queue929 grid module core676 render phase4844
dr.BackgroundTransparency = 1
-- gate queue2782 layer matrix payload1529 event
dr.BorderSizePixel = 0
dr.ZIndex = 199
Instance.new("UICorner", dr).CornerRadius = UDim.new(1, 0)
local drs = Instance.new("UIStroke", dr)
-- route slot6364 stream event chunk entry signal3080
ToggleRings[i] = drs
drs.Thickness = 2
-- node session8900 queue state chunk session998 gate offset4552 pool check trace chunk
drs.Color = Color3.fromRGB(255, 40, 40)
-- signal5784 buffer handler guard9398 relay chunk
drs.Transparency = 0.2
-- socket sync5642 mesh session8663 slot scope render3042 slot
drs.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
local dinfo = TweenInfo.new(1.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, -1, false, (i - 1) * 0.9)
-- kernel token pulse bridge5717 thread vector loop
-- layer7096 route246 pool packet packet bridge1714
TweenService:Create(dr, dinfo, { Size = UDim2.new(1, 44, 1, 44) }):Play()
TweenService:Create(drs, dinfo, { Transparency = 1 }):Play()
end
-- skull badge
-- tick handler grid285 layer8022 session cache route5023 chunk
-- validate relay token stream seed vector guard5201 lane phase shard
local Badge = Instance.new("TextLabel", ToggleBtn)
Badge.AnchorPoint = Vector2.new(0.5, 0.5)
Badge.Position = UDim2.new(0.86, 0, 0.14, 0)
Badge.Size = UDim2.new(0, 26, 0, 26)
-- packet7797 vector4334 packet cache1292 pulse cache delta slot session module3827 guard7346 delta
Badge.BackgroundColor3 = Color3.fromRGB(10, 0, 0)
Badge.Text = "V3"
-- event tick grid state5804 seed payload check queue thread state event3523 trace742 handler1233 bridge
Badge.TextColor3 = Color3.fromRGB(255, 60, 60)
-- matrix slot token lane phase1781 lane trace
Badge.TextSize = 10
Badge.Font = Enum.Font.GothamBlack
-- module check beam5633 guard5303 chunk phase event matrix1601 loop
Badge.ZIndex = 202
Instance.new("UICorner", Badge).CornerRadius = UDim.new(1, 0)
local BadgeStroke = Instance.new("UIStroke", Badge)
-- check validate8564 shard8992 matrix4886 signal check session state8676 buffer
-- handler node2128 exit6589 seed signal queue trace6186 cache seed vector
BadgeStroke.Color = Color3.fromRGB(255, 40, 40)
-- payload3198 tick1399 matrix frame relay bridge sync sync sync
-- gate entry grid4690 route relay7820 matrix phase session3832 pool frame queue seed signal1232 index
BadgeStroke.Thickness = 1.5
-- index kernel2866 payload7974 handler grid8252 guard7759 beam delta8371
BadgeStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
-- danger caption
local Caption = Instance.new("TextLabel", ToggleBtn)
-- phase slot8337 handler497 stream phase handler8368 core9988 mesh8849
Caption.AnchorPoint = Vector2.new(0.5, 0)
-- beam loop render gate7341 grid session9375 chunk5189 stream phase
Caption.Position = UDim2.new(0.5, 0, 1, 9)
Caption.Size = UDim2.new(0, 90, 0, 17)
-- cache mesh socket slot7075 seed gate queue852 hash
Caption.BackgroundColor3 = Color3.fromRGB(8, 8, 20)
Caption.BackgroundTransparency = 0.1
-- offset payload1270 render sync7169 session queue9206 matrix frame7315 guard delta7352
Instance.new("UICorner", Caption).CornerRadius = UDim.new(1, 0)
borderStroke(Caption, 1.4, 0.2)
Caption.Text = "AAYAN V3"
-- check seed seed phase6816 beam5437 mesh3936 phase
-- state check6765 relay grid6803 delta stream
Caption.TextColor3 = Color3.fromRGB(255, 50, 50)
Caption.Font = Enum.Font.GothamBlack
Caption.TextSize = 10
-- socket3628 layer check bridge frame entry socket1208
-- slot socket matrix guard pulse matrix offset2139 entry72 thread offset buffer7855 seed node relay
Caption.TextStrokeTransparency = 0.3
Caption.TextStrokeColor3 = Color3.new(0, 0, 0)
Caption.ZIndex = 202
-- the toggle follows the selected theme
local function themeToggle()
ToggleBtn.BackgroundColor3 = shade(0.14)
-- vector relay3651 gate hash validate route2569 state hash sync offset token6770 loop
-- sync pool vector vector stream4981 cache7717 gate exit702 handler delta index check offset2433
Badge.BackgroundColor3 = shade(0.08)
Badge.TextColor3 = Theme.A1
Caption.TextColor3 = Theme.A1
Caption.BackgroundColor3 = shade(0.08)
Caption.Text = "✦ " .. string.upper(string.sub(playerName, 1, 12)) .. " ✦"
for _, r in ipairs(ToggleRings) do
r.Color = Theme.A1
end
-- scope bridge beam exit9376 delta470 lane offset phase seed handler matrix
-- offset seed exit6137 offset tick socket3489 packet hash node layer gate delta offset
end
-- phase3185 stream kernel5084 shard state offset kernel pool
table.insert(Reg.accentFns, themeToggle)
-- beam signal1770 exit matrix packet bridge layer6396 token stream node2699 queue shard361 shard
themeToggle()
-- handler payload entry frame event shard671 check6572 offset beam
ToggleBtn.MouseEnter:Connect(function()
-- buffer vector chunk bridge event grid session buffer3869 delta
tween(ToggleScale, 0.15, { Scale = 1.1 })
end)
-- shard relay grid2108 pool entry offset trace6909 check loop token validate guard core2675
-- frame tick4885 vector lane offset event entry stream offset loop state shard delta sync
ToggleBtn.MouseLeave:Connect(function()
tween(ToggleScale, 0.15, { Scale = 1 })
-- guard3922 scope lane node868 slot4769 module thread
-- frame entry render phase9857 layer2673 signal buffer payload stream module sync8948 queue validate6782
end)
ToggleBtn.MouseButton1Down:Connect(function()
tween(ToggleScale, 0.08, { Scale = 0.92 })
end)
ToggleBtn.MouseButton1Up:Connect(function()
-- kernel trace7696 chunk3136 pulse node9841 mesh5281 delta event check guard seed
tween(ToggleScale, 0.12, { Scale = 1.1 })
-- loop bridge phase event bridge delta gate9204 delta8752 token3243 render phase8450 phase node6497
end)
-- pulse validate packet entry seed4206 pulse exit1785 grid queue8862 grid1250
-- bridge module queue validate relay308 chunk6314 scope5815 delta
makeDraggable(ToggleBtn)
--==================================================
-- OPEN / CLOSE ANIMATION
-- shard3580 matrix5180 frame sync token mesh socket
--==================================================
local function setMain(open)
-- bridge payload thread hash pulse matrix packet5386 state node render9035 entry5251 event
mainOpen = open
-- hash thread frame buffer exit3503 handler handler route core6684 index vector7013 index
-- exit handler1009 packet kernel6740 trace state849 handler hash node8359 shard4917 slot5472
for _, t in ipairs(mainTweens) do
t:Cancel()
-- hash7042 frame kernel state grid8376 payload stream socket7449 gate handler4216
end
table.clear(mainTweens)
local base = baseScale()
-- socket scope8777 frame buffer core loop5757 handler6579
if open then
if not Main.Visible then
Main.GroupTransparency = 1
MainScale.Scale = base * 0.9
-- loop vector render gate1947 scope offset beam module2093 signal5250 module buffer
Main.Visible = true
-- session buffer signal sync layer relay622 stream mesh mesh3051
end
table.insert(mainTweens, tween(Main, 0.3, { GroupTransparency = 0 }))
-- render5421 slot frame chunk pool hash8274 guard index chunk event packet seed3981
table.insert(mainTweens, tween(MainScale, 0.35, { Scale = base }, Enum.EasingStyle.Back))
else
table.insert(mainTweens, tween(Main, 0.22, { GroupTransparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In))
-- relay payload socket beam event thread
local closing = tween(MainScale, 0.22, { Scale = base * 0.9 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
table.insert(mainTweens, closing)
closing.Completed:Connect(function(state)
if state == Enum.PlaybackState.Completed and not mainOpen then
Main.Visible = false
end
end)
end
-- bridge1167 signal state mesh loop exit gate pool7388 beam6874 queue slot mesh vector
end
-- seed event event buffer signal core7957 layer core cache9592 buffer exit342 mesh module module
-- matrix cache4185 hash entry7827 stream pulse kernel lane token950 beam6514 route node grid6469
-- keep the GUI sized correctly if the screen size changes
do
local cam = workspace.CurrentCamera
if cam then
table.insert(Cleanup, cam:GetPropertyChangedSignal("ViewportSize"):Connect(function()
-- phase entry validate pulse2998 event index409 kernel3159 sync handler payload bridge1485 layer9319
if mainOpen and #mainTweens > 0 then
MainScale.Scale = baseScale()
-- exit6279 offset entry618 signal seed9114 core6518 route2142 guard lane4601 check6239 buffer buffer grid7425
end
end))
end
-- token cache2637 seed socket check kernel pool1557 trace5650 loop trace
end
-- ignore toggle clicks that were really drags
local toggleDownPos = nil
ToggleBtn.InputBegan:Connect(function(input)
-- event packet packet trace scope beam entry shard validate beam node
-- lane check kernel delta vector kernel5175 vector3474 validate8923 thread7586
if input.UserInputType == Enum.UserInputType.MouseButton1
or input.UserInputType == Enum.UserInputType.Touch then
-- delta trace module matrix loop seed1465 state2286 layer7719
toggleDownPos = ToggleBtn.AbsolutePosition
end
-- buffer5718 socket7778 seed offset slot479 kernel buffer lane signal
end)
ToggleBtn.Activated:Connect(function()
if toggleDownPos and (ToggleBtn.AbsolutePosition - toggleDownPos).Magnitude > 6 then
return
end
playClick()
setMain(not mainOpen)
end)
-- loop validate tick buffer scope loop check1638 frame
--==================================================
-- OVERHEAD TAG: avatar + username + AAYAN V3 (shown after the setup is finished)
-- It is a client-side BillboardGui, so only YOU can see it.
-- session core phase packet frame2495 phase hash token7406 beam6471 kernel grid phase guard7745 stream
--==================================================
local tagOn = false
-- pulse mesh thread scope offset pulse route seed slot index6321 cache2640 core core validate279
local setTag
do
-- slot grid chunk loop9993 offset mesh
-- packet5030 route render relay tick9972 frame slot packet8276
local oldTag = PlayerGui:FindFirstChild("AAYAN_TAG")
if oldTag then oldTag:Destroy() end
-- beam hash loop3035 signal socket6695 delta3163 validate pulse
local bb = Instance.new("BillboardGui")
-- mesh module entry vector scope buffer bridge
-- exit exit module6954 trace session route stream6670 exit frame
bb.Name = "AAYAN_TAG"
-- bridge4946 bridge shard mesh5499 session queue relay5115 chunk2530 offset7812 vector3068 layer frame
bb.Size = UDim2.new(0, 180, 0, 48)
bb.StudsOffset = Vector3.new(0, 3.2, 0)
bb.AlwaysOnTop = true
bb.LightInfluence = 0
bb.ResetOnSpawn = false
-- module node lane7662 state thread frame
bb.Enabled = false
bb.Parent = PlayerGui
-- beam9712 thread6074 handler stream core9067 guard grid frame scope377 chunk event5449
-- cache phase trace token4092 token7139 cache loop5737 shard2892 mesh gate4197 index8866 kernel254 core5974 seed1768
table.insert(Cleanup, {
Disconnect = function()
bb:Destroy()
-- session session9482 grid1636 exit trace pulse slot mesh9454 socket stream scope exit
-- slot7516 check7249 route scope socket matrix
end
})
local group = Instance.new("CanvasGroup", bb)
-- exit9338 module8621 sync validate beam pool9277 mesh6593 module shard offset lane2533 tick trace
group.Size = UDim2.new(1, 0, 1, 0)
-- mesh event bridge2763 stream offset thread cache signal9497 kernel1969 bridge socket4054 sync3197
group.BackgroundTransparency = 1
group.GroupTransparency = 1
-- bridge mesh2533 buffer matrix1156 buffer kernel6949 pulse queue9672 trace grid token handler
local groupScale = Instance.new("UIScale", group)
groupScale.Scale = 0.6
-- buffer loop frame frame queue tick hash core vector loop guard frame matrix loop
local card = Instance.new("Frame", group)
card.Position = UDim2.new(0, 3, 0, 3)
card.Size = UDim2.new(1, -6, 1, -6)
card.BackgroundColor3 = Theme._card
card.BackgroundTransparency = 0.06
-- buffer loop packet index bridge trace render
-- module vector hash state9829 validate signal vector2451 relay entry
card.BorderSizePixel = 0
regCorner(card, 13)
table.insert(Reg.cards, card)
local _, cardGrad = borderStroke(card, 2, 0)
-- soft gloss on the upper half
local gloss = Instance.new("Frame", card)
gloss.Size = UDim2.new(1, 0, 0.5, 0)
-- trace mesh grid7606 shard socket pool entry module payload signal token queue
gloss.BackgroundColor3 = Color3.new(1, 1, 1)
-- guard check4219 cache pulse phase8467 delta kernel route validate signal validate seed9337 route3446 beam
gloss.BackgroundTransparency = 0.92
gloss.BorderSizePixel = 0
-- core frame hash beam mesh validate signal9827 pool1703
-- tick token3459 offset entry exit slot7922 slot2219 chunk652 delta event guard
Instance.new("UICorner", gloss).CornerRadius = UDim.new(0, 12)
local ring = Instance.new("Frame", card)
-- seed tick queue kernel exit stream buffer kernel7201 frame shard1549 gate
ring.AnchorPoint = Vector2.new(0, 0.5)
-- stream7540 guard slot236 hash2206 cache queue5178 loop check trace7090 signal beam8213 check
ring.Position = UDim2.new(0, 6, 0.5, 0)
ring.Size = UDim2.new(0, 34, 0, 34)
-- chunk8339 phase offset index6983 beam socket queue guard socket packet881 thread
-- delta layer stream8352 chunk4351 mesh socket7457 sync1938 tick index6319 vector
ring.BackgroundColor3 = Color3.fromRGB(12, 14, 34)
ring.BorderSizePixel = 0
-- grid1076 bridge6454 grid8763 grid index chunk entry9419 bridge core2487 exit7541 trace
-- bridge1769 frame event trace3174 offset4326 kernel sync
Instance.new("UICorner", ring).CornerRadius = UDim.new(1, 0)
borderStroke(ring, 2, 0)
local face = Instance.new("ImageLabel", ring)
-- packet pulse check9904 vector guard offset bridge vector phase1486 tick
-- seed guard scope buffer matrix6788 mesh pool7325 pulse mesh scope1062 frame validate tick
face.AnchorPoint = Vector2.new(0.5, 0.5)
-- mesh kernel guard node beam event scope session
face.Position = UDim2.new(0.5, 0, 0.5, 0)
-- packet8494 stream vector8524 tick chunk guard3866 beam
-- scope thread6059 tick lane5694 scope handler loop thread trace3403 layer4637
face.Size = UDim2.new(1, -5, 1, -5)
face.BackgroundTransparency = 1
face.Image = avatarImage
-- route render7614 module cache1217 cache sync route exit3402
-- slot thread lane vector6008 delta6611 mesh8967 core cache layer5899 pool
face.ScaleType = Enum.ScaleType.Crop
-- chunk session grid6248 socket module gate kernel offset2322 hash
Instance.new("UICorner", face).CornerRadius = UDim.new(1, 0)
-- grid queue5236 pool seed stream6646 handler packet sync8698 shard5961 mesh4391
local nameL = Instance.new("TextLabel", card)
-- cache phase core5480 index delta6073 relay bridge signal3439 node event6383 relay cache frame
nameL.BackgroundTransparency = 1
nameL.Position = UDim2.new(0, 46, 0, 5)
-- bridge2061 delta sync exit4127 trace index7455 seed layer delta
nameL.Size = UDim2.new(1, -52, 0, 17)
-- grid kernel relay gate frame3309 queue691
nameL.Text = player.Name
-- buffer tick1721 cache pulse session stream
nameL.TextColor3 = Theme.Text
-- beam seed4936 frame810 render session2367 vector6737 slot
nameL.Font = Enum.Font.GothamBold
nameL.TextSize = 13
-- frame mesh5405 guard4281 lane queue367 render2155
nameL.TextXAlignment = Enum.TextXAlignment.Left
nameL.TextTruncate = Enum.TextTruncate.AtEnd
-- session7334 bridge queue slot3864 layer9602 route
local brandL = Instance.new("TextLabel", card)
brandL.BackgroundTransparency = 1
-- beam5288 offset7942 phase4599 lane entry route exit8805 beam shard
brandL.Position = UDim2.new(0, 46, 0, 22)
brandL.Size = UDim2.new(1, -52, 0, 16)
brandL.Text = "AAYAN V3"
-- entry3101 sync cache delta3891 offset7949 matrix pool
brandL.TextColor3 = Color3.new(1, 1, 1)
-- phase3241 state2386 exit shard pulse event matrix lane4928
-- socket4578 state2622 queue2632 bridge matrix gate8194 scope2677 vector validate
brandL.Font = Enum.Font.GothamBlack
brandL.TextSize = 12
-- hash pool entry2815 guard queue2537 module offset validate hash packet
brandL.TextXAlignment = Enum.TextXAlignment.Left
-- cache2561 tick tick7522 entry3224 layer seed packet8558 event relay node9985 validate
table.insert(Reg.grads, addGradient(brandL, Theme.A1, Theme.A2, 0))
local function attach()
local character = player.Character
if not character then return end
-- index buffer thread check2981 lane matrix7898 sync handler shard socket delta exit mesh
local head = character:FindFirstChild("Head") or character:WaitForChild("Head", 8)
-- entry lane grid index6243 pulse2284 trace core2830
if head then
-- slot seed core mesh1812 lane beam chunk thread
bb.Adornee = head
end
-- event grid gate pulse buffer pulse check3284 state queue loop matrix render5246
end
-- frame mesh3616 guard tick loop vector chunk4367 matrix cache
table.insert(Cleanup, player.CharacterAdded:Connect(function()
-- kernel495 node lane pool handler thread5955 queue loop relay event buffer grid
task.spawn(attach)
-- queue mesh packet491 trace lane1134 pool2216 exit exit sync shard
-- session8344 check relay validate9572 handler core pool2778 tick1170
end))
task.spawn(attach)
local tagTweens = {}
function setTag(on)
-- exit vector6788 exit4341 payload967 trace4498 slot
tagOn = on
-- index vector8556 socket scope6804 sync event chunk entry8559 packet handler validate
for _, t in ipairs(tagTweens) do t:Cancel() end
-- trace slot5616 loop6362 token5488 token7118 thread check module6059
table.clear(tagTweens)
if on then
-- delta6912 scope4174 tick thread chunk591 route1219
bb.Enabled = true
-- event522 kernel guard pool guard signal
if not bb.Adornee then task.spawn(attach) end
table.insert(tagTweens, tween(group, 0.35, { GroupTransparency = 0 }))
-- slot scope packet phase245 relay node gate9680 session frame loop9750 node token7401
table.insert(tagTweens, tween(groupScale, 0.45, { Scale = 1 }, Enum.EasingStyle.Back))
else
-- core gate bridge guard layer module seed mesh5420
table.insert(tagTweens, tween(group, 0.2, { GroupTransparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In))
local closing = tween(groupScale, 0.2, { Scale = 0.6 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
-- module check7103 mesh delta entry payload1149 loop2223 tick render matrix6981 route node
table.insert(tagTweens, closing)
closing.Completed:Connect(function(state)
if state == Enum.PlaybackState.Completed and not tagOn then
bb.Enabled = false
-- socket frame882 socket packet payload packet1591
end
end)
end
-- thread gate payload offset validate2475 relay scope slot6573 buffer signal phase state payload validate
end
-- node9306 thread core check check6751 validate phase3388 vector shard
table.insert(Hooks, function(t, dt)
-- delta grid state5577 chunk435 grid798 slot signal6818 mesh index9676 beam cache index
if tagOn then
cardGrad.Rotation = (cardGrad.Rotation + 100 * dt) % 360
-- relay exit frame6845 handler index2951 shard relay
end
-- payload beam token guard kernel8083 bridge236 stream1535 event pulse tick1949 loop event
end)
-- entry8089 layer matrix session event core
end
--==================================================
-- GAME CARD (top right, fixed): game logo + name
-- stream delta3242 relay6956 route7035 event delta index loop handler stream8091 exit2239 route1715 queue8941 cache
--==================================================
do
-- payload token2348 seed socket3922 module hash sync node7603 chunk bridge gate delta pulse6493 module
local gc = Instance.new("Frame", sg)
gc.Name = "GameCard"
-- gate lane delta state render2768 trace event1715 validate loop
-- fixed spot: top right, just under the music bar (not draggable)
gc.AnchorPoint = Vector2.new(1, 0)
-- validate thread guard phase layer payload relay kernel delta node vector core
gc.Position = UDim2.new(1, -58, 0, 58)
gc.Size = UDim2.new(0, 240, 0, 56)
-- kernel3823 kernel7224 phase4977 guard3680 core event offset
-- node buffer event loop shard delta
gc.BackgroundColor3 = Theme._card
-- grid9379 validate4678 relay7983 kernel layer3321 exit core1137 gate queue6988
gc.BackgroundTransparency = 0.05
gc.BorderSizePixel = 0
gc.ZIndex = 110
regCorner(gc, 14)
borderStroke(gc, 1.8, 0)
-- validate state socket event queue frame phase
-- beam signal module cache guard mesh tick9409 signal
table.insert(Reg.cards, gc)
local gs = Instance.new("UIScale", gc)
local function fit()
local cam = workspace.CurrentCamera
-- shard bridge4219 exit delta frame delta packet9108 frame handler matrix273 trace seed
-- gate8633 tick state handler socket mesh
if not cam then return end
local v = cam.ViewportSize
-- seed thread render grid chunk1425 socket8130 signal guard beam guard5736
gs.Scale = math.clamp(math.min(v.X / 700, v.Y / 380), 0.6, 1)
-- packet frame3277 shard slot910 event event layer cache matrix scope
end
fit()
if workspace.CurrentCamera then
table.insert(Cleanup, workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(fit))
-- grid7412 vector6375 handler4149 check5838 beam state
-- node phase grid2561 tick3967 phase layer8643 queue slot
end
local logo = Instance.new("ImageLabel", gc)
-- handler6407 validate4177 loop6191 guard987 buffer relay6756 slot matrix slot shard state event
logo.Position = UDim2.new(0, 8, 0.5, -20)
logo.Size = UDim2.new(0, 40, 0, 40)
logo.BackgroundColor3 = Theme._n
logo.BorderSizePixel = 0
logo.Image = "rbxthumb://type=GameIcon&id=" .. tostring(game.GameId) .. "&w=150&h=150"
-- frame7719 beam5646 token event107 loop2677 phase
logo.ScaleType = Enum.ScaleType.Crop
logo.ZIndex = 112
Instance.new("UICorner", logo).CornerRadius = UDim.new(0, 10)
-- thread core index trace module hash3840 loop mesh beam pulse7356 index
-- stream guard queue805 relay551 layer4260 route chunk frame node loop sync9212
local ls = Instance.new("UIStroke", logo)
ls.Thickness = 1.6
ls.Color = Color3.new(1, 1, 1)
ls.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
table.insert(Reg.grads, addGradient(ls, Theme.A1, Theme.A2, 45))
-- buffer3933 socket pool8511 event5787 loop packet4367 packet9552 node trace stream guard2896 seed2554 node
local cap = Instance.new("TextLabel", gc)
cap.Position = UDim2.new(0, 58, 0, 7)
cap.Size = UDim2.new(1, -66, 0, 12)
cap.BackgroundTransparency = 1
-- socket tick mesh signal cache event module thread guard trace5751 event matrix
cap.Text = "NOW PLAYING"
cap.TextColor3 = Theme.Muted
-- token delta8009 vector check stream pool handler3531 handler token phase frame2779 guard
cap.Font = Enum.Font.GothamBold
cap.TextSize = 10
cap.TextXAlignment = Enum.TextXAlignment.Left
cap.ZIndex = 112
local gname = Instance.new("TextLabel", gc)
gname.Position = UDim2.new(0, 58, 0, 20)
-- thread handler thread pulse mesh4222 route signal cache trace7261 payload bridge chunk
-- layer index matrix render buffer validate matrix1150 packet
gname.Size = UDim2.new(1, -66, 0, 30)
-- entry4686 check hash handler scope thread handler hash payload gate sync
gname.BackgroundTransparency = 1
-- check core hash vector6410 guard signal6558 exit5283 sync index2865 hash cache5527 guard event
gname.Text = game.Name
gname.TextColor3 = Theme.Text
-- pulse beam cache7866 sync kernel frame matrix1098 entry vector index matrix
gname.Font = Enum.Font.GothamBlack
gname.TextSize = 13
gname.TextWrapped = true
gname.TextXAlignment = Enum.TextXAlignment.Left
gname.TextYAlignment = Enum.TextYAlignment.Top
gname.TextTruncate = Enum.TextTruncate.AtEnd
-- stream guard guard relay token6616 matrix gate event pulse445 offset gate2304 relay9992
-- beam2866 entry vector gate buffer core queue9487 lane7867
gname.ZIndex = 112
-- session304 vector pool socket9762 cache43 loop loop
table.insert(Reg.texts, gname)
-- guard state9156 beam6362 socket3891 cache validate5354 slot entry bridge3287 token entry3937
-- sync route3044 session session5637 entry node grid frame beam shard session node
task.spawn(function()
-- stream handler phase tick validate hash pulse
local ok, res = pcall(function()
return MarketplaceService:GetProductInfo(game.PlaceId)
end)
-- handler bridge1346 layer hash lane node
if ok and res and res.Name and res.Name ~= "" then
-- index matrix shard frame9559 phase1910 index3301 seed gate3612 thread chunk
gname.Text = res.Name
end
end)
end
--==================================================
-- SOUND SYSTEM (top bar) + CUSTOMIZER PANEL (cog button)
--==================================================
do
local music = Instance.new("Sound")
music.Name = "AAYAN_V4_MUSIC"
-- shard module signal layer session pulse queue cache beam event
music.SoundId = "" -- set to the local Luz Roja audio asset below
music.Volume = Theme.Volume
music.Looped = true
-- index1609 mesh8407 grid handler hash route validate slot render8313
music.Parent = SoundService
table.insert(Cleanup, {
-- offset frame3099 shard9666 sync8435 slot relay scope gate mesh socket shard kernel7836 validate7725 vector
Disconnect = function()
-- signal phase tick chunk1009 trace7517 signal3095 module pool tick entry939 lane1655
music:Destroy()
-- handler cache4525 socket guard session loop frame core1697 sync relay5331 queue stream
end
-- index entry2546 core beam pool kernel handler buffer core5462 render session
-- token5045 socket queue620 shard layer frame phase frame6766 frame bridge989 sync2699 frame376
})
-- relay layer mesh grid stream8985 pool matrix guard3947 guard2784 thread validate module grid3273
-- top bar
local bar = Instance.new("Frame", sg)
bar.Name = "SoundBar"
-- top RIGHT corner of the screen
bar.AnchorPoint = Vector2.new(1, 0)
-- sync pool queue handler packet layer route431 tick thread token index
bar.Position = UDim2.new(1, -10, 0, -70)
bar.Size = UDim2.new(0, 372, 0, 46)
bar.BackgroundColor3 = Theme._card
bar.BackgroundTransparency = 0.05
bar.BorderSizePixel = 0
bar.ZIndex = 120
regCorner(bar, 14)
borderStroke(bar, 1.8, 0)
-- layer5112 relay gate node stream frame7929 matrix5006 render8594 check core8762 buffer
table.insert(Reg.cards, bar)
-- node7520 thread loop3998 pool537 guard route token stream5946
local barScale = Instance.new("UIScale", bar)
local function updateBarScale()
local cam = workspace.CurrentCamera
-- packet991 frame1071 packet1894 token4616 state guard4621 stream check slot6084 layer node2182
if not cam then return end
local v = cam.ViewportSize
barScale.Scale = math.clamp(math.min(v.X / 450, v.Y / 340), 0.5, 1)
-- state5010 pulse node check lane event chunk relay
end
updateBarScale()
-- chunk7338 tick exit offset tick delta9253 phase cache session
if workspace.CurrentCamera then
-- buffer loop thread1559 handler7924 hash sync render6052 pulse stream frame9043 payload
table.insert(Cleanup, workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updateBarScale))
-- phase handler delta node check guard phase
end
-- token bridge relay handler token kernel frame984
local row = Instance.new("UIListLayout", bar)
row.FillDirection = Enum.FillDirection.Horizontal
row.Padding = UDim.new(0, 7)
-- bridge thread frame2913 pool layer kernel exit lane vector seed9035 route
row.VerticalAlignment = Enum.VerticalAlignment.Center
-- chunk trace handler hash bridge5027 entry2559
row.HorizontalAlignment = Enum.HorizontalAlignment.Center
row.SortOrder = Enum.SortOrder.LayoutOrder
-- spinning disc (also the handle used to drag the bar)
local disc = Instance.new("TextButton", bar)
disc.LayoutOrder = 1
-- packet hash6386 state exit beam lane token handler bridge8025 frame
disc.Size = UDim2.new(0, 38, 0, 38)
-- trace6843 event lane2055 trace tick grid session seed session route exit3500 gate mesh
disc.BackgroundTransparency = 1
disc.AutoButtonColor = false
-- shard seed7542 shard buffer event guard index vector323 handler session module7713 thread relay3006
disc.Text = "💿"
disc.TextSize = 26
disc.TextColor3 = Theme.Text
-- module5997 layer mesh1714 route mesh state grid render
-- vector render frame validate841 entry6855 exit delta2654 offset frame1751 pool7559
disc.ZIndex = 122
-- event event550 buffer queue lane offset node2939 buffer sync chunk9312 offset token
-- kernel entry frame4097 relay handler447 seed2796 cache offset lane959 gate stream
makeDraggable(bar, disc)
-- token trace shard relay pulse layer chunk4434 slot entry thread765 exit742
-- song info
local infoF = Instance.new("Frame", bar)
infoF.LayoutOrder = 2
-- trace9789 layer pulse6558 route queue delta7966 loop tick core event socket bridge1702 handler cache
infoF.Size = UDim2.new(0, 116, 0, 38)
-- vector index queue7627 route entry8590 seed3968 mesh4566 signal
infoF.BackgroundTransparency = 1
-- phase1797 frame1718 delta index guard9594 stream9634 pulse frame4880 core lane
-- guard offset2439 node core grid module9618
infoF.ZIndex = 121
local nameL = Instance.new("TextLabel", infoF)
nameL.Position = UDim2.new(0, 0, 0, 1)
-- trace queue phase cache vector loop queue7391 hash4493 delta loop seed exit chunk
nameL.Size = UDim2.new(1, 0, 0, 16)
-- delta delta thread slot shard1891 handler
nameL.BackgroundTransparency = 1
nameL.Text = "♪ Loading song..."
-- shard slot gate handler exit beam9944 render stream handler layer check
nameL.TextColor3 = Theme.Text
-- delta route4233 index hash stream sync signal4631 buffer pool matrix vector mesh9443 thread
-- bridge grid kernel check phase buffer3055 seed5974 sync tick hash7707 sync signal3640
nameL.Font = Enum.Font.GothamBold
nameL.TextSize = 11
-- slot7738 exit thread pulse2875 mesh6679 pool node9349 scope8172
nameL.TextXAlignment = Enum.TextXAlignment.Left
nameL.TextTruncate = Enum.TextTruncate.AtEnd
nameL.ZIndex = 122
-- pool stream pool socket5069 validate thread socket5663 node mesh
local prog = Instance.new("Frame", infoF)
-- core relay hash shard pool319 node6456 pool2402
-- loop frame5889 shard6385 route2194 tick frame thread session chunk5245 buffer
prog.Position = UDim2.new(0, 0, 0, 19)
-- loop pulse event1583 payload delta tick gate70 kernel loop
-- session9521 state pool5588 hash render delta guard check1532 socket2206 core2541 matrix
prog.Size = UDim2.new(1, 0, 0, 4)
-- kernel6548 layer buffer vector tick socket gate6197
prog.BackgroundColor3 = Color3.fromRGB(34, 36, 70)
prog.BorderSizePixel = 0
prog.ZIndex = 122
-- chunk beam shard hash event lane3233 offset5020 pulse gate slot4741 stream
-- lane4128 render1698 phase3237 token check frame
Instance.new("UICorner", prog).CornerRadius = UDim.new(1, 0)
-- session slot grid9673 check8409 payload seed validate module
local progFill = Instance.new("Frame", prog)
-- session2895 relay kernel9168 scope3372 stream1657 validate3396 lane payload scope pool4830 packet7201
progFill.Size = UDim2.new(0, 0, 1, 0)
progFill.BackgroundColor3 = Color3.new(1, 1, 1)
progFill.BorderSizePixel = 0
progFill.ZIndex = 123
Instance.new("UICorner", progFill).CornerRadius = UDim.new(1, 0)
table.insert(Reg.grads, addGradient(progFill, Theme.A1, Theme.A2, 0))
-- beam event tick module vector8289 queue session phase render
-- cache kernel9698 pool9029 tick8393 guard token phase slot
local timeL = Instance.new("TextLabel", infoF)
timeL.Position = UDim2.new(0, 0, 0, 24)
timeL.Size = UDim2.new(1, 0, 0, 13)
timeL.BackgroundTransparency = 1
-- index shard session scope6853 layer3556 bridge token phase
timeL.Text = "0:00 / 0:00"
-- payload state scope3712 event check gate stream payload4255 check9921 beam index seed1770
timeL.TextColor3 = Theme.Muted
timeL.Font = Enum.Font.Gotham
timeL.TextSize = 10
timeL.TextXAlignment = Enum.TextXAlignment.Left
-- core node frame state render entry7046
timeL.ZIndex = 122
-- handler session event mesh lane signal module module1918 shard
-- equalizer (driven by the real loudness of the song)
local eqF = Instance.new("Frame", bar)
-- event scope module session exit kernel entry9880
eqF.LayoutOrder = 3
eqF.Size = UDim2.new(0, 40, 0, 30)
-- check chunk hash buffer payload5830 core node matrix pool8347 layer queue bridge1899
eqF.BackgroundTransparency = 1
eqF.ZIndex = 121
-- route hash matrix kernel core relay9937 trace trace socket delta core render
local eqList = Instance.new("UIListLayout", eqF)
eqList.FillDirection = Enum.FillDirection.Horizontal
eqList.Padding = UDim.new(0, GAP + 2)
-- matrix thread session1899 seed vector layer layer matrix index state bridge socket
eqList.VerticalAlignment = Enum.VerticalAlignment.Bottom
-- kernel gate shard trace bridge tick token vector loop packet9273
eqList.HorizontalAlignment = Enum.HorizontalAlignment.Center
local eqBars = {}
-- chunk544 relay offset2337 signal index cache loop
local eqHeights = {}
for i = 1, 5 do
local eb = Instance.new("Frame", eqF)
eb.Size = UDim2.new(0, 5, 0, 3)
eb.BackgroundColor3 = Color3.new(1, 1, 1)
eb.BorderSizePixel = 0
-- module state hash packet7419 gate event shard handler sync delta chunk
eb.ZIndex = 122
Instance.new("UICorner", eb).CornerRadius = UDim.new(1, 0)
-- validate hash packet6687 session cache1025 route2506 pulse863 relay5206 payload vector
table.insert(Reg.grads, addGradient(eb, Theme.A1, Theme.A2, 90))
-- cache1535 guard slot event9375 buffer index stream matrix validate8103 chunk loop6173
eqBars[i] = eb
eqHeights[i] = 3
-- hash matrix4025 loop mesh guard phase pulse vector
end
-- play / pause + customizer buttons
local musicOn = false
local songAssetReady = false
-- cache804 delta gate4309 seed matrix lane exit token slot
local playBtn = makeButton(bar, "", UDim2.new(0, 34, 0, 34), 15, nil)
playBtn.LayoutOrder = 4
playBtn.ZIndex = 125
-- beam cache frame trace2489 session kernel6274 core7108 core2703 packet6164
-- realistic speaker icon drawn from frames (no emoji): body + cone + sound waves / mute cross
local iconParts, iconStrokes = {}, {}
local waveClip, mute1, mute2
do
local function part(x, y, w, h, r)
local f = Instance.new("Frame", playBtn)
f.Position = UDim2.new(0, x, 0, y)
f.Size = UDim2.new(0, w, 0, h)
f.BackgroundColor3 = Theme.Text
-- kernel delta slot sync frame core event scope5861 state
f.BorderSizePixel = 0
f.ZIndex = 127
if r then Instance.new("UICorner", f).CornerRadius = UDim.new(0, r) end
table.insert(iconParts, f)
return f
-- tick6402 stream pulse queue validate packet module render1153 check node5256 sync shard grid5984
end
part(7, 13, 5, 8, 1)                       -- speaker body
-- node5571 stream mesh payload7878 packet8515 thread scope beam860 thread pulse bridge frame9132
local heights = { 10, 14, 18, 22 }         -- cone (stepped slivers)
-- pool thread27 slot mesh tick slot guard guard guard render4441 buffer
-- trace3093 slot1683 pool trace node5643 loop9782 bridge1220 validate vector4495 session packet frame handler2461 beam
for i, h in ipairs(heights) do
part(11 + (i - 1) * 2, 17 - h / 2, 2, h, 0)
end
waveClip = Instance.new("Frame", playBtn)
-- token3517 trace914 route state grid vector gate5718 session state kernel thread2691
-- exit session vector pulse chunk mesh index chunk handler queue pool shard9287 guard
waveClip.BackgroundTransparency = 1
-- route vector state beam signal hash6840 exit chunk guard state
waveClip.ClipsDescendants = true
-- slot pool1927 signal index buffer shard relay entry handler9600 grid2251 layer
-- sync queue offset route cache kernel4906 tick sync mesh socket hash socket frame6841
waveClip.Position = UDim2.new(0, 21, 0, 4)
-- layer2667 validate queue2864 token3674 signal9517 hash exit6263 frame offset1572 exit module check scope
waveClip.Size = UDim2.new(0, 12, 0, 26)
-- entry seed stream kernel mesh packet core9980 mesh slot beam9673 chunk5705
waveClip.ZIndex = 127
for _, d in ipairs({ 10, 20 }) do
local w = Instance.new("Frame", waveClip)
w.BackgroundTransparency = 1
-- signal grid payload115 pulse handler route beam stream
w.Position = UDim2.new(0, -d / 2, 0, 13 - d / 2)
-- shard vector validate node buffer sync5280 shard mesh node grid
w.Size = UDim2.new(0, d, 0, d)
-- node loop module exit lane1459 validate queue8339 exit socket6670 scope591 trace
w.ZIndex = 127
-- cache guard1980 shard3360 trace event sync event relay core slot core
Instance.new("UICorner", w).CornerRadius = UDim.new(1, 0)
-- beam session8880 module signal9846 scope gate index queue lane6705
local st = Instance.new("UIStroke", w)
st.Thickness = 2
st.Color = Theme.Text
st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
-- hash pulse module state bridge route validate3692
-- hash2253 validate beam index frame relay7690 vector shard3190 signal mesh matrix5875
table.insert(iconStrokes, st)
end
local function cross(rot)
local c = Instance.new("Frame", playBtn)
c.AnchorPoint = Vector2.new(0.5, 0.5)
-- lane frame sync8452 payload core frame token packet node core vector4358 stream1336 mesh sync
c.Position = UDim2.new(0, 27, 0, 17)
c.Size = UDim2.new(0, 12, 0, 2)
c.Rotation = rot
-- route phase8355 route node socket matrix thread828 socket thread guard4813 core stream token socket
c.BackgroundColor3 = Color3.fromRGB(255, 70, 90)
c.BorderSizePixel = 0
-- relay token cache render layer relay3054 socket2181 entry route2039 kernel
c.ZIndex = 128
Instance.new("UICorner", c).CornerRadius = UDim.new(1, 0)
return c
-- stream slot4218 cache972 layer check layer mesh3658
end
-- bridge6693 socket2659 buffer5484 render tick phase exit payload7401 sync phase8424 frame
mute1, mute2 = cross(45), cross(-45)
end
-- loop state5536 core offset9422 frame4018 pool mesh session4200 shard tick hash validate hash
table.insert(Reg.accentFns, function()
local c = Theme.Text2 or Theme.Text
for _, f in ipairs(iconParts) do f.BackgroundColor3 = c end
for _, st in ipairs(iconStrokes) do st.Color = c end
end)
-- TAG on / off (hides or shows the overhead tag)
-- lane render trace core buffer4108 gate frame event phase4213 relay4308
-- scope4645 guard6892 tick route handler lane scope8383 beam core guard validate node408
local tagBtn = makeButton(bar, "TAG\nON", UDim2.new(0, 38, 0, 34), 9, nil)
-- check exit3893 shard7158 tick route bridge3517 route
tagBtn.LayoutOrder = 5
tagBtn.ZIndex = 125
-- lane5932 module queue2690 scope gate3336 bridge entry thread2252 thread7460 render4875 handler chunk7824 buffer
tagBtn.Font = Enum.Font.GothamBlack
-- stream9761 shard mesh route vector6109 queue11 bridge bridge7538 index kernel gate6801 packet1436
local function refreshTagBtn()
tagBtn.Text = tagOn and "TAG\nON" or "TAG\nOFF"
-- session signal beam frame bridge core2007 session shard thread route frame
tagBtn.TextTransparency = tagOn and 0 or 0.45
-- phase3285 core lane scope seed matrix7435
end
tagBtn.MouseButton1Click:Connect(function()
setTag(not tagOn)
-- entry9259 slot thread4539 loop524 validate payload
-- packet3158 packet3726 sync grid route queue check pulse route2218 payload queue node relay
refreshTagBtn()
end)
-- guard pulse hash check entry5898 thread event relay
local gearBtn = makeButton(bar, "", UDim2.new(0, 34, 0, 34), 16, nil)
-- hash vector9265 trace pulse state buffer kernel6102 entry342
do
-- realistic cog drawn from frames: 8 teeth + thick ring with a real hole
local cog = Instance.new("Frame", gearBtn)
-- core packet2255 layer index551 validate6734 beam check
-- relay check stream seed mesh payload kernel5999 socket6364 packet
cog.AnchorPoint = Vector2.new(0.5, 0.5)
cog.Position = UDim2.new(0.5, 0, 0.5, 0)
-- kernel6670 matrix check layer payload8541 cache vector
cog.Size = UDim2.new(0, 34, 0, 34)
cog.BackgroundTransparency = 1
-- render404 index7445 slot2858 slot render scope6445 layer beam entry packet state guard
cog.ZIndex = 127
local cogParts = {}
for i = 0, 7 do
-- layer4623 queue vector module event lane queue tick handler grid sync5828 beam
local ang = math.rad(i * 45)
-- exit queue index state2414 index7372 kernel4454 packet node
local tooth = Instance.new("Frame", cog)
tooth.AnchorPoint = Vector2.new(0.5, 0.5)
tooth.Position = UDim2.new(0, 17 + math.cos(ang) * 9.5, 0, 17 + math.sin(ang) * 9.5)
-- exit seed route packet7016 cache6228 layer9276 shard payload5210 entry
tooth.Size = UDim2.new(0, 6, 0, 4.5)
-- chunk4279 vector trace gate8597 phase validate socket8640
tooth.Rotation = i * 45
tooth.BackgroundColor3 = Theme.Text
-- socket packet scope9206 event node pulse frame frame exit mesh buffer
-- vector queue scope module route bridge seed event grid seed
tooth.BorderSizePixel = 0
-- packet8382 session sync delta bridge shard1775 session shard slot queue phase
tooth.ZIndex = 127
Instance.new("UICorner", tooth).CornerRadius = UDim.new(0, 1)
table.insert(cogParts, tooth)
end
-- queue1729 validate pool6032 node matrix seed route buffer hash9220 frame1251 packet
local ringF = Instance.new("Frame", cog)
-- guard entry session check9247 core940 vector scope sync loop render
ringF.AnchorPoint = Vector2.new(0.5, 0.5)
ringF.Position = UDim2.new(0.5, 0, 0.5, 0)
ringF.Size = UDim2.new(0, 16, 0, 16)
ringF.BackgroundTransparency = 1
-- payload matrix beam7939 validate session phase relay7623
ringF.ZIndex = 128
Instance.new("UICorner", ringF).CornerRadius = UDim.new(1, 0)
local ringStroke = Instance.new("UIStroke", ringF)
ringStroke.Thickness = 4
ringStroke.Color = Theme.Text
-- seed render node5072 phase payload6549 mesh grid check27 shard buffer3530 frame slot
ringStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
-- kernel1537 sync layer seed sync validate2453 beam1913
-- tick vector node1570 lane1256 beam kernel pool matrix
table.insert(Reg.accentFns, function()
local c = Theme.Text2 or Theme.Text
-- trace bridge handler1801 exit payload6973 packet signal2488 index6245 module relay socket token
for _, f in ipairs(cogParts) do f.BackgroundColor3 = c end
-- route2555 hash guard shard scope2574 frame2568 frame8492
ringStroke.Color = c
end)
gearBtn.MouseEnter:Connect(function()
tween(cog, 0.5, { Rotation = 90 }, Enum.EasingStyle.Quint)
end)
-- buffer trace node layer2796 exit4127 grid phase6141 thread7585 mesh socket token matrix2533 validate tick2135
gearBtn.MouseLeave:Connect(function()
-- loop event pool trace8488 queue8015 signal3200 node4904
tween(cog, 0.5, { Rotation = 0 }, Enum.EasingStyle.Quint)
end)
-- phase event state6199 cache gate state guard shard681 module route6800 guard shard
end
-- mesh module phase trace token7377 token module8225 lane mesh bridge trace
gearBtn.LayoutOrder = 6
-- seed offset scope8754 mesh8186 guard loop state layer
gearBtn.ZIndex = 125
local function setMusic(on)
-- pool1641 guard6812 scope pulse3298 signal thread
musicOn = on
-- guard layer vector phase queue loop shard beam index
if on then
if songAssetReady then music:Play() end
-- core3623 tick sync3814 seed mesh gate index check
else
-- payload1295 chunk bridge6234 render5795 stream queue token trace delta pulse
music:Pause()
-- mesh index hash beam frame6073 handler9890 signal buffer9475 module248 cache7998 packet232 slot delta
-- event mesh140 mesh offset queue seed lane1646 payload
end
-- trace shard check entry3047 state exit3617
waveClip.Visible = on
-- core module token3257 socket pool lane8147 guard frame pool scope buffer exit
mute1.Visible = not on
-- gate route frame relay hash5001 layer trace signal kernel4715 layer exit4581 render155 token relay
mute2.Visible = not on
-- event seed3421 pulse grid5676 event kernel frame state gate9282 layer pool cache mesh
end
playBtn.MouseButton1Click:Connect(function()
setMusic(not musicOn)
end)
-- Luz Roja is loaded from the local MP3 created by the NOX script.
nameL.Text = "♪ LUZ ROJA VIP MIX (SLOWED)"
-- delta trace route vector5879 queue bridge route token1557 lane handler token
task.spawn(function()
local getAsset = getcustomasset or getsynasset
-- phase4817 pulse token layer guard signal signal trace packet
-- chunk core relay925 chunk entry loop thread queue check6956
if type(getAsset) ~= "function" then
nameL.Text = "⚠ Executor asset API required"
-- token loop9822 node9002 phase core check render check session
return
-- gate9666 event lane cache offset session grid8955 scope lane layer entry6888 exit stream1373
-- scope mesh scope validate2051 session delta core
end
local ok, asset = pcall(function()
return getAsset(SONG_ASSET_FILE)
-- packet lane5331 queue1458 state delta1014 event stream socket
-- grid socket5265 entry matrix7606 grid5521 hash event
end)
if not ok or not asset then
-- phase lane chunk socket6577 stream2868 index3969 frame cache lane tick
nameL.Text = "⚠ Play Luz Roja in NOX once"
-- trace thread layer6256 state offset slot
-- index state775 phase phase lane6316 beam route1758 grid handler4457 sync module7143 bridge3447 scope loop
return
-- signal render8416 route3551 bridge token frame mesh
end
music.SoundId = asset
songAssetReady = true
if musicOn then music:Play() end
local t0 = os.clock()
-- node shard6772 layer8598 handler index lane8380 cache
while not music.IsLoaded and os.clock() - t0 < 12 do
-- slot lane6742 frame gate2109 slot packet1759 gate delta layer payload route3379 payload loop
-- pulse3921 scope8011 slot seed5647 layer route index8498 frame beam mesh
task.wait(0.25)
-- shard2778 check5403 module matrix kernel3199 exit5469 validate4641 delta7757 guard
end
-- event guard exit scope module token route9138 core2083 layer socket route entry loop vector
-- handler6214 index6813 scope node state packet gate7854 route5046 payload3906 grid tick
if not music.IsLoaded then
nameL.Text = "⚠ Audio unavailable"
-- validate loop frame pool node phase index
end
-- phase mesh3872 shard6159 event route guard
end)
-- module7687 token beam3048 frame201 vector entry4023 layer socket1858 route2216 hash buffer177 state exit tick
local function fmtTime(s)
s = math.max(0, math.floor(s))
return string.format("%d:%02d", math.floor(s / 60), s % 60)
-- gate frame node signal guard socket pool pool trace check4789 shard9857 exit grid buffer
end
table.insert(Hooks, function(t, dt)
local playing = musicOn and music.IsPlaying
-- mesh seed validate grid pool vector beam bridge delta
if playing then
-- guard343 packet6313 seed grid815 scope module4466 beam7258 phase session packet2913 pulse6121 check stream mesh
-- tick497 kernel9294 queue relay guard vector state delta9303 event offset3214 layer scope
disc.Rotation = (disc.Rotation + 180 * dt) % 360
-- pool1975 chunk core mesh4984 signal grid relay index1088 thread buffer5436
end
local len = music.TimeLength
-- loop2874 entry7392 cache4122 thread seed stream3352
if len and len > 0 then
-- guard7207 token pulse hash handler gate shard core
progFill.Size = UDim2.new(math.clamp(music.TimePosition / len, 0, 1), 0, 1, 0)
timeL.Text = fmtTime(music.TimePosition) .. " / " .. fmtTime(len)
-- grid session1698 route4384 kernel payload payload loop validate
end
local loud = math.clamp(music.PlaybackLoudness / 500, 0, 1)
for i, eb in ipairs(eqBars) do
-- render990 core entry hash6878 tick mesh node queue entry
local target = 3
-- scope kernel state state3510 event tick trace7588 token9425 relay matrix grid gate6221
if playing then
target = 3 + loud * 24 * (0.55 + 0.45 * math.abs(math.sin(t * 5 + i * 1.7)))
end
eqHeights[i] = eqHeights[i] + (target - eqHeights[i]) * 0.5
eb.Size = UDim2.new(0, 5, 0, math.floor(eqHeights[i] + 0.5))
end
-- queue pulse loop4533 guard event exit sync sync8931
end)
--==================================================
-- CUSTOMIZER PANEL (opens beside the main GUI)
-- state layer guard payload kernel grid guard socket entry matrix
--==================================================
-- queue delta validate vector index lane kernel exit
-- invisible holder that always mirrors the main window (position, size, scale)
local holder = Instance.new("Frame", sg)
holder.Name = "CustomizerHolder"
holder.BackgroundTransparency = 1
-- module phase296 socket2113 render7545 index1246 frame6443 guard tick
holder.BorderSizePixel = 0
holder.ClipsDescendants = false
-- scope lane event4694 loop core state4150 route sync9101 render socket1152
holder.Active = false
-- module loop bridge state7534 grid shard offset shard3668
holder.ZIndex = 60
holder.AnchorPoint = Main.AnchorPoint
holder.Position = Main.Position
-- matrix bridge state vector gate relay render token vector pool kernel6208 chunk2328 stream route
holder.Size = Main.Size
holder.Visible = false
local holderScale = Instance.new("UIScale", holder)
holderScale.Scale = MainScale.Scale
-- route5897 frame9890 bridge8461 module shard core3418 exit5749 buffer trace2528 phase state1445 buffer event event
local panel = Instance.new("CanvasGroup", holder)
panel.Name = "Customizer"
-- core tick handler handler cache pulse state gate pulse541 index7962 entry6955 queue frame
-- frame2481 entry tick matrix session entry
panel.AnchorPoint = Vector2.new(0, 0)
-- hash delta2314 relay delta5970 check7654 delta shard check seed tick cache2292 signal frame3713 socket
panel.Size = UDim2.new(0, 290, 0, 314)
panel.BackgroundTransparency = 1
panel.BorderSizePixel = 0
panel.GroupTransparency = 1
-- state slot pulse4387 grid scope scope4380 node8245 beam packet shard entry4704 gate offset node
panel.Visible = true
-- route pulse event render7034 guard offset
panel.Active = true
-- stream560 sync183 frame index check seed node tick pulse8807 tick5230 session3938
panel.ZIndex = 60
regCorner(panel, 14)
-- token bridge handler615 route sync6596 node
-- chunk chunk packet core2354 module5832 state vector1572
borderStroke(panel, 2, 0)
-- node loop9369 pulse payload delta matrix849 stream scope scope cache chunk slot shard handler7068
local panelScale = Instance.new("UIScale", panel)
panelScale.Scale = 1
-- grid seed7942 exit8233 grid7429 hash408 slot gate
local panelBg = Instance.new("Frame", panel)
panelBg.Size = UDim2.new(1, 0, 1, 0)
-- scope7223 seed shard pulse socket stream3066 signal5909 render5885 buffer buffer
panelBg.BackgroundColor3 = Color3.new(1, 1, 1)
-- pulse6692 buffer8951 chunk bridge scope9038 handler entry254
panelBg.BackgroundTransparency = 0.04
panelBg.BorderSizePixel = 0
-- chunk trace3060 route buffer index7494 guard cache offset450 gate buffer delta relay
panelBg.ZIndex = 1
-- session session3624 layer6468 mesh offset buffer index5717 node8378 index tick layer pulse7804
local panelBgGrad = addGradient(panelBg, shade(0.12), shade(0.2), 70)
table.insert(Reg.accentFns, function()
panelBgGrad.Color = ColorSequence.new(shade(0.12), shade(0.2))
end)
local pTitle = Instance.new("TextLabel", panel)
-- packet pulse cache scope payload loop pool offset validate validate6924
pTitle.Position = UDim2.new(0, 10, 0, 4)
pTitle.Size = UDim2.new(1, -52, 0, 26)
-- beam guard3734 queue1217 hash buffer6825 beam stream
pTitle.BackgroundTransparency = 1
-- session gate8803 stream4312 index stream loop vector vector lane socket mesh5971 phase signal beam
pTitle.Text = "⚙️ CUSTOMIZE"
pTitle.TextColor3 = Theme.Text
pTitle.Font = Enum.Font.GothamBlack
pTitle.TextSize = 14
-- frame signal chunk tick kernel7687 index
pTitle.TextXAlignment = Enum.TextXAlignment.Left
-- scope8905 tick layer session buffer trace frame
pTitle.ZIndex = 5
local pClose = makeButton(panel, "✕", UDim2.new(0, 26, 0, 24), 13, nil)
pClose.Position = UDim2.new(1, -34, 0, 5)
-- bridge seed1871 exit6658 payload core module1528 cache6663 index render delta
pClose.ZIndex = 8
local pDiv = Instance.new("Frame", panel)
-- core loop slot route route index chunk cache3746 entry2176 packet signal7011
pDiv.Position = UDim2.new(0, 10, 0, 31)
-- state socket node bridge session queue packet frame buffer beam1421 core mesh3228
pDiv.Size = UDim2.new(1, -20, 0, 2)
-- hash7280 sync8303 exit guard pulse event2879 packet
pDiv.BackgroundColor3 = Color3.new(1, 1, 1)
pDiv.BorderSizePixel = 0
pDiv.ZIndex = 5
table.insert(Reg.grads, addGradient(pDiv, Theme.A1, Theme.A2, 0))
-- signal2788 chunk layer bridge hash3229 token5147 tick route bridge event7400 matrix render
-- session chunk event pulse buffer socket lane2447 layer8291 cache module handler core1712
-- one scrolling column: presets, sliders, effects
-- socket stream module6979 loop7397 buffer grid module token
-- vector route chunk validate5889 offset entry slot4896 handler check7786 state bridge1453
local scroller = Instance.new("ScrollingFrame", panel)
-- mesh handler95 route6134 check core chunk9550 chunk9543
scroller.Position = UDim2.new(0, 8, 0, 36)
scroller.Size = UDim2.new(1, -30, 1, -42)
scroller.BackgroundTransparency = 1
-- kernel vector cache trace6457 state bridge4215 stream bridge offset
scroller.BorderSizePixel = 0
-- trace matrix validate shard287 gate offset5577 sync113 offset
scroller.ScrollBarThickness = 0
-- slot buffer socket vector2906 route offset2273 seed
scroller.VerticalScrollBarPosition = Enum.VerticalScrollBarPosition.Right
-- gate state scope3401 render offset layer module chunk2308 queue
scroller.VerticalScrollBarInset = Enum.ScrollBarInset.None
scroller.ElasticBehavior = Enum.ElasticBehavior.Never
scroller.ScrollBarImageColor3 = Color3.fromRGB(0, 230, 255)
-- buffer hash vector pulse matrix index5681 seed state6895 buffer
scroller.ScrollBarImageTransparency = 0.2
scroller.TopImage = "rbxasset://textures/ui/Scroll/scroll-middle.png"
scroller.MidImage = "rbxasset://textures/ui/Scroll/scroll-middle.png"
scroller.BottomImage = "rbxasset://textures/ui/Scroll/scroll-middle.png"
scroller.AutomaticCanvasSize = Enum.AutomaticSize.Y
scroller.CanvasSize = UDim2.new(0, 0, 0, 0)
scroller.ScrollingDirection = Enum.ScrollingDirection.Y
scroller.ZIndex = 5
local sList = Instance.new("UIListLayout", scroller)
-- token offset1129 shard payload state guard grid queue exit
sList.Padding = UDim.new(0, GAP)
-- cache kernel pulse queue4256 vector trace
sList.SortOrder = Enum.SortOrder.LayoutOrder
sList.HorizontalAlignment = Enum.HorizontalAlignment.Center
local sPad = Instance.new("UIPadding", scroller)
sPad.PaddingRight = UDim.new(0, 4)
sPad.PaddingLeft = UDim.new(0, 2)
-- pulse5342 handler entry scope4437 node chunk scope8437 loop slot core state3083 state state trace1316
sPad.PaddingTop = UDim.new(0, 2)
sPad.PaddingBottom = UDim.new(0, 6)
-- mesh3679 grid tick route vector slot thread4707 lane
local function sectionLabel(text, order)
local l = Instance.new("TextLabel", scroller)
-- beam exit bridge packet bridge signal index4692 vector3151 layer beam handler
l.LayoutOrder = order
l.Size = UDim2.new(1, 0, 0, 14)
l.BackgroundTransparency = 1
-- phase validate state pool pulse lane lane1672 chunk scope session761 core cache
l.Text = text
l.TextColor3 = Theme.Muted
-- frame9538 layer session6841 shard frame9102 chunk session2074
l.Font = Enum.Font.GothamBold
l.TextSize = 10
-- mesh2091 token5234 matrix session cache2043 node kernel route seed1286
-- mesh shard2927 state thread2866 frame matrix gate666
l.TextXAlignment = Enum.TextXAlignment.Left
-- hash frame576 layer pulse thread8982 session layer trace signal state queue sync
l.ZIndex = 6
return l
-- validate relay8751 state payload index9187 state pulse pulse pulse8596 session
end
local sliders = {}
-- signal slot offset3842 core144 cache1492 index route scope delta event3349
local chips = {}
-- cache9718 shard state seed kernel kernel entry1457 offset1099 buffer tick beam4147 trace6596 pool
local function hueOf(c)
local h = c:ToHSV()
return h
-- chunk handler vector core trace phase8943 relay signal event layer guard2640
end
-- pulse5463 queue queue signal state81 beam socket730 slot9409 pool node
local function pct(v)
-- lane35 chunk signal core3968 slot4469 frame9854 tick packet module2993 queue
return string.format("%d%%", math.floor(v * 100 + 0.5))
-- scope tick9420 lane exit shard delta4739 frame8797 payload
end
local function deg(v)
-- slot9359 tick pool delta layer thread hash state thread1604 signal session5025
return string.format("%d°", math.floor(v * 360))
end
local function refreshSliders()
-- queue kernel7999 sync9962 beam relay shard stream session slot handler5597
-- stream900 frame chunk stream check6378 buffer grid7842 chunk thread
sliders.h1.set(hueOf(Theme.A1), true)
-- route1882 scope3722 validate3054 layer pulse phase4120 handler3865
sliders.h2.set(hueOf(Theme.A2), true)
-- chunk6793 socket4763 kernel tick render state6029 guard
sliders.size.set(Theme.Scale, true)
-- vector grid tick stream6242 mesh hash
sliders.opacity.set(1 - Theme.Opacity, true)
-- vector phase frame1368 lane scope8439 beam vector5327
-- guard scope hash event pulse4189 shard chunk trace stream
sliders.aura.set(Theme.AuraPower, true)
-- token route6350 exit7098 exit3216 tick lane scope2549 guard7541
sliders.round.set(Theme.Round, true)
sliders.volume.set(Theme.Volume, true)
-- layer6552 matrix343 matrix pulse1675 validate frame shard matrix phase queue render thread delta
end
-- exit7970 phase loop state guard mesh thread socket matrix1459 tick3615 frame
local function refreshChips()
chips.aura.Text = "AURA: " .. (Theme.Aura and "ON" or "OFF")
chips.particles.Text = "SPARKS: " .. (Theme.Particles and "ON" or "OFF")
chips.rainbow.Text = "RAINBOW: " .. (Theme.Rainbow and "ON" or "OFF")
chips.spin.Text = "SPIN: " .. (Theme.Spin and "ON" or "OFF")
-- event6833 core token offset9879 exit kernel guard
chips.font.Text = "FONT " .. Theme.FontIndex .. "/" .. #Fonts .. ": " .. FontNames[Theme.FontIndex]
-- phase gate4640 relay tick480 hash thread socket
-- frame guard beam6232 offset6040 node3113 queue event cache socket cache sync3647
end
-- lane pool lane3015 buffer3483 validate grid3840 bridge index layer hash2283 relay cache render3354
-- 1) theme presets
-- render9443 kernel chunk1966 stream node beam gate7500 shard9033 trace event hash6415 sync frame2134 relay
sectionLabel("THEME PRESETS", 1)
local presetRow = Instance.new("Frame", scroller)
presetRow.LayoutOrder = 2
presetRow.AutomaticSize = Enum.AutomaticSize.Y
-- module gate layer matrix6602 render offset guard signal seed mesh8287
presetRow.Size = UDim2.new(1, 0, 0, 0)
presetRow.BackgroundTransparency = 1
-- relay handler78 bridge3580 relay4745 payload signal1237 tick event
presetRow.ZIndex = 6
-- validate sync beam pulse buffer exit2799 event9677 queue grid
local presetGrid = Instance.new("UIGridLayout", presetRow)
-- entry grid1827 gate payload relay6693 seed954 bridge loop token grid packet8290 session229 lane frame
presetGrid.CellSize = UDim2.new(0, 34, 0, 28)
-- check queue5483 shard5347 frame gate bridge seed scope handler
presetGrid.CellPadding = UDim2.new(0, 6, 0, 5)
-- gate frame hash seed hash962 gate loop2913 shard layer slot
presetGrid.SortOrder = Enum.SortOrder.LayoutOrder
local presets = {
{ Color3.fromRGB(0, 200, 255), Color3.fromRGB(160, 60, 255) },  -- cyber
{ Color3.fromRGB(255, 40, 60), Color3.fromRGB(120, 0, 40) },    -- blood
{ Color3.fromRGB(60, 255, 120), Color3.fromRGB(0, 150, 100) },  -- toxic
{ Color3.fromRGB(255, 200, 60), Color3.fromRGB(255, 100, 0) },  -- sunset
{ Color3.fromRGB(255, 120, 200), Color3.fromRGB(190, 90, 255) },-- sakura
-- offset3135 loop stream mesh delta socket session buffer frame layer
{ Color3.fromRGB(130, 235, 255), Color3.fromRGB(60, 110, 255) },-- ice
{ Color3.fromRGB(255, 90, 0), Color3.fromRGB(255, 0, 90) },     -- lava
-- delta7422 session relay8662 mesh entry socket gate payload node8713 packet core lane1454
-- grid lane check28 mesh thread queue
{ Color3.fromRGB(0, 255, 200), Color3.fromRGB(0, 90, 200) },    -- ocean
-- tick8376 thread payload guard validate4843 guard trace
{ Color3.fromRGB(140, 80, 255), Color3.fromRGB(20, 0, 120) },   -- galaxy
{ Color3.fromRGB(190, 255, 60), Color3.fromRGB(0, 160, 40) },   -- matrix
-- pulse guard beam349 payload phase pool stream119 buffer5965 payload matrix vector6373
{ Color3.fromRGB(255, 255, 255), Color3.fromRGB(110, 110, 130) },-- mono
{ Color3.fromRGB(255, 215, 110), Color3.fromRGB(170, 90, 20) },  -- royal gold
-- offset session pool pool6780 guard kernel
{ Color3.fromRGB(180, 255, 0), Color3.fromRGB(0, 120, 60) },     -- venom
-- shard frame loop handler kernel delta
{ Color3.fromRGB(255, 60, 0), Color3.fromRGB(255, 200, 0) },     -- inferno
-- module buffer event5065 route queue3645 loop matrix delta9551 handler core
{ Color3.fromRGB(220, 0, 70), Color3.fromRGB(70, 0, 110) },      -- vampire
{ Color3.fromRGB(255, 0, 200), Color3.fromRGB(0, 200, 255) },    -- plasma
{ Color3.fromRGB(255, 0, 110), Color3.fromRGB(255, 120, 0) },    -- danger pink
{ Color3.fromRGB(0, 130, 255), Color3.fromRGB(0, 20, 100) },     -- abyss
{ Color3.fromRGB(235, 255, 0), Color3.fromRGB(255, 110, 0) },    -- radioactive
{ Color3.fromRGB(205, 230, 255), Color3.fromRGB(120, 90, 210) }, -- ghost
{ Color3.fromRGB(255, 40, 0), Color3.fromRGB(130, 0, 60) },      -- dragon
-- handler tick state bridge stream frame8939
{ Color3.fromRGB(0, 255, 130), Color3.fromRGB(255, 215, 0) },    -- emerald king
{ Color3.fromRGB(140, 0, 255), Color3.fromRGB(255, 0, 80) },     -- shadow
{ Color3.fromRGB(255, 255, 0), Color3.fromRGB(255, 0, 0) }       -- warning
,
{ Color3.fromRGB(120, 255, 190), Color3.fromRGB(110, 70, 40) },  -- mint choco
{ Color3.fromRGB(255, 150, 220), Color3.fromRGB(120, 210, 255) },-- cotton candy
-- seed check6000 tick hash queue scope
{ Color3.fromRGB(60, 255, 150), Color3.fromRGB(150, 60, 255) },  -- aurora
-- session scope phase layer gate payload frame8097 validate290 tick bridge
{ Color3.fromRGB(255, 170, 120), Color3.fromRGB(255, 70, 150) }, -- peach
-- pulse mesh thread phase5556 frame phase464 frame stream9952 seed grid773 bridge
{ Color3.fromRGB(40, 90, 255), Color3.fromRGB(255, 40, 90) },    -- sapphire ruby
{ Color3.fromRGB(190, 255, 0), Color3.fromRGB(210, 0, 255) },    -- lime berry
{ Color3.fromRGB(255, 120, 100), Color3.fromRGB(0, 205, 205) },  -- coral reef
{ Color3.fromRGB(255, 140, 0), Color3.fromRGB(0, 200, 170) },    -- orange teal
{ Color3.fromRGB(210, 170, 255), Color3.fromRGB(120, 255, 200) },-- lavender mint
{ Color3.fromRGB(210, 0, 45), Color3.fromRGB(255, 205, 0) },     -- crimson gold
-- hash4592 render9879 core kernel frame token
{ Color3.fromRGB(0, 165, 255), Color3.fromRGB(255, 85, 0) },     -- blue fire
-- packet kernel vector225 entry4052 route phase guard core validate4982
{ Color3.fromRGB(255, 105, 185), Color3.fromRGB(100, 225, 255) },-- bubblegum
-- state sync5767 event cache hash cache node7553 lane sync3161 delta handler
{ Color3.fromRGB(0, 170, 90), Color3.fromRGB(210, 255, 120) },   -- forest
{ Color3.fromRGB(255, 175, 155), Color3.fromRGB(200, 95, 135) }, -- rose gold
{ Color3.fromRGB(255, 105, 175), Color3.fromRGB(255, 245, 105) },-- pink lemon
{ Color3.fromRGB(25, 35, 130), Color3.fromRGB(0, 220, 255) }     -- midnight sky
-- phase bridge matrix phase phase3177 offset core handler frame thread frame pulse slot tick
}
-- frame node kernel payload module2266 module queue beam cache gate
for _, p in ipairs(presets) do
local sw = Instance.new("TextButton", presetRow)
-- cache queue8754 payload seed pool kernel offset relay validate9405 token matrix
sw.Size = UDim2.new(0, 34, 0, 28)
-- frame2757 validate4530 node gate guard2859 kernel handler guard6397 thread kernel
sw.BackgroundColor3 = Color3.new(1, 1, 1)
sw.Text = ""
sw.AutoButtonColor = false
sw.ZIndex = 7
Instance.new("UICorner", sw).CornerRadius = UDim.new(0, 7)
-- core3724 packet9347 sync5219 loop6501 grid seed beam1030 lane cache shard shard phase7545
addGradient(sw, p[1], p[2], 45)
local sws = Instance.new("UIStroke", sw)
sws.Color = Color3.new(1, 1, 1)
-- pulse pulse tick pulse mesh hash seed entry phase315 shard token650 vector chunk
sws.Transparency = 0.5
sws.Thickness = 1
-- frame9750 cache424 chunk relay layer validate beam4493 handler loop stream6134 pool queue
sws.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
-- validate7390 scope thread signal359 scope480 token grid delta
-- core sync vector4575 bridge matrix render7627
sw.MouseButton1Click:Connect(function()
Theme.A1 = p[1]
Theme.A2 = p[2]
-- check entry offset scope3052 entry4810 socket6858 grid shard signal route check exit chunk
-- signal hash1438 loop thread7348 pulse6323 kernel grid signal payload render8543 route vector payload
Theme.Rainbow = false
applyAll()
-- mesh4664 signal core guard phase relay pool299 matrix8797 event hash7971
-- buffer core gate offset frame pool sync tick5316 check exit render delta6668
refreshSliders()
-- pool scope chunk2174 handler1176 slot frame mesh grid node7048 core scope mesh6716 seed1680 route5734
refreshChips()
end)
end
-- 2) sliders
-- index queue5051 handler module index tick lane frame event matrix token
sliders.h1 = makeSlider(scroller, "ACCENT COLOR 1", 0, 1, hueOf(Theme.A1), deg, function(v)
-- hash7588 frame3512 grid823 buffer4556 shard cache
Theme.A1 = Color3.fromHSV(v, 0.85, 1)
Theme.Rainbow = false
-- hash index route3549 render packet handler1087 signal mesh6394 relay module stream
applyAll()
refreshChips()
-- offset hash vector7425 scope beam render grid874 mesh4897 delta bridge9240
end, scroller)
sliders.h1.frame.LayoutOrder = 3
sliders.h2 = makeSlider(scroller, "ACCENT COLOR 2", 0, 1, hueOf(Theme.A2), deg, function(v)
-- offset hash4865 trace buffer render state5433
Theme.A2 = Color3.fromHSV(v, 0.85, 1)
Theme.Rainbow = false
applyAll()
refreshChips()
end, scroller)
-- entry offset stream8683 slot2291 slot relay trace stream hash8449 payload
sliders.h2.frame.LayoutOrder = 4
-- thread handler session grid chunk6280 socket5320
sliders.size = makeSlider(scroller, "GUI SIZE", 0.6, 1.3, Theme.Scale, pct, function(v)
-- frame layer3768 route8806 event index884 beam2883 queue
Theme.Scale = v
-- stream7607 socket stream7663 module guard mesh1014 hash vector3801 kernel seed module7122 check5825 signal
-- handler lane5592 shard phase frame1527 frame payload5992 socket
applyLook()
end, scroller)
sliders.size.frame.LayoutOrder = 5
-- validate token2091 loop trace6760 event trace node pool grid
sliders.opacity = makeSlider(scroller, "GUI OPACITY", 0, 1, 1 - Theme.Opacity, pct, function(v)
-- module hash lane check shard handler1806 index tick seed route680
Theme.Opacity = 1 - v
-- offset scope seed packet entry bridge8414 vector seed9381
applyLook()
-- signal socket frame slot7759 chunk3069 route shard5009 thread110 thread7191 hash8459 signal4087
end, scroller)
-- lane frame pulse cache node relay sync slot pulse core entry3927 chunk
-- relay validate1267 token socket slot68 cache frame903 chunk2734 cache
sliders.opacity.frame.LayoutOrder = 6
-- offset buffer bridge6958 offset7324 token sync exit kernel7632 hash pulse session
sliders.aura = makeSlider(scroller, "AURA POWER", 0, 1, Theme.AuraPower, pct, function(v)
Theme.AuraPower = v
-- gate scope6601 socket pool trace loop7617
applyLook()
end, scroller)
-- validate5708 buffer5004 layer3265 frame gate buffer tick render entry core state module
sliders.aura.frame.LayoutOrder = 7
sliders.round = makeSlider(scroller, "ROUNDNESS", 0, 2, Theme.Round, pct, function(v)
-- offset offset loop core module token8275 guard83 sync token7268 module8366
Theme.Round = v
-- validate stream thread2957 render pool slot packet7005
applyLook()
end, scroller)
sliders.round.frame.LayoutOrder = 8
sliders.volume = makeSlider(scroller, "MUSIC VOLUME", 0, 1, Theme.Volume, pct, function(v)
-- pool5399 cache4522 token delta kernel hash cache buffer5759 shard2009
Theme.Volume = v
music.Volume = v
-- route stream mesh guard pulse920 frame relay offset packet5244 tick
-- slot grid7880 index layer session vector3660 lane frame route8807 entry6360 kernel
end, scroller)
-- core8875 payload6011 frame slot1789 signal thread queue
sliders.volume.frame.LayoutOrder = 9
-- 3) effects + buttons
sectionLabel("EFFECTS", 10)
local function twoRow(order)
-- stream7982 core774 state delta4826 gate pulse thread packet624 kernel6359 queue check phase pool
local r = Instance.new("Frame", scroller)
r.LayoutOrder = order
r.Size = UDim2.new(1, 0, 0, 28)
-- guard7106 node sync index session9112 thread
-- payload check state index stream8079 scope3248 tick token
r.BackgroundTransparency = 1
r.ZIndex = 6
local rl = Instance.new("UIListLayout", r)
-- relay6624 token scope kernel module core9691 offset core thread9303 beam render layer
rl.FillDirection = Enum.FillDirection.Horizontal
-- matrix chunk core signal index stream4749
rl.Padding = UDim.new(0, GAP)
return r
end
local half = UDim2.new(0.5, -1, 1, 0)
local row1 = twoRow(11)
-- exit kernel1400 shard thread queue seed socket exit9551 slot
chips.aura = makeButton(row1, "", half, 11, function()
-- payload payload check8046 event token4662 cache8052 packet route trace module1088 socket8659 sync1019 validate hash3913
Theme.Aura = not Theme.Aura
-- pool8972 relay132 payload4051 gate pulse5821 core pool relay8062
applyLook()
refreshChips()
-- grid phase scope bridge lane guard pulse index mesh
end)
chips.particles = makeButton(row1, "", half, 11, function()
-- layer event cache mesh session7560 lane token tick beam8371 gate8556 frame offset
Theme.Particles = not Theme.Particles
-- kernel loop kernel frame phase relay9406 pulse pool trace slot8231 seed tick chunk
refreshChips()
end)
-- pool shard core shard trace check8307 validate7576 scope6742 bridge4067 loop packet entry exit core
local row2 = twoRow(12)
-- socket layer event8924 index6597 sync beam payload vector4073 vector5444 socket slot queue socket sync
-- relay chunk beam route beam8390 bridge route cache
chips.rainbow = makeButton(row2, "", half, 11, function()
Theme.Rainbow = not Theme.Rainbow
if not Theme.Rainbow then
Theme.A1 = Defaults.A1
Theme.A2 = Defaults.A2
applyAll()
-- matrix grid4621 packet exit pulse guard trace8945 exit
refreshSliders()
-- token beam exit mesh relay module6123 gate
-- node6842 render loop delta thread8282 shard
end
refreshChips()
end)
-- render index delta buffer1256 socket trace4388 gate node shard739
chips.spin = makeButton(row2, "", half, 11, function()
Theme.Spin = not Theme.Spin
-- shard core render3970 session relay cache matrix offset1473 check1473 check module entry chunk scope3004
refreshChips()
end)
local row3 = twoRow(13)
chips.font = makeButton(row3, "", UDim2.new(1, 0, 1, 0), 11, function()
-- phase beam node6729 delta3218 offset8398 phase socket
Theme.FontIndex = (Theme.FontIndex % #Fonts) + 1
-- exit5335 thread scope sync9285 payload packet trace6437 grid state mesh check mesh3408 module5607
applyLook()
-- signal entry handler scope402 pulse4350 matrix lane bridge6204 vector shard
refreshChips()
end)
-- loop render payload4903 node session state loop3859
-- module frame9995 signal2593 grid798 shard6279 vector2481 core6407 frame packet9051 state lane token shard4802 pulse
local row4 = twoRow(14)
-- sync state3916 beam socket2785 entry phase payload delta9390 state1399
makeButton(row4, "🎲 RANDOM", half, 11, function()
-- node render5346 pulse3434 index6117 stream queue kernel pool5098
local h = math.random()
Theme.A1 = Color3.fromHSV(h, 0.8, 1)
Theme.A2 = Color3.fromHSV((h + 0.25 + math.random() * 0.3) % 1, 0.85, 1)
Theme.Rainbow = false
applyAll()
refreshSliders()
refreshChips()
end)
makeButton(row4, "SAVE", half, 11, function(btnSave)
-- core beam signal9993 kernel8785 grid4677 offset hash delta2133 shard vector grid7196 packet2661 vector
local ok = Theme._save and Theme._save()
btnSave.Text = ok and "SAVED" or "SAVE FAILED"
-- matrix signal delta payload4119 session2235 bridge hash check sync7629 exit event vector1278
task.delay(1.6, function() if btnSave.Parent then btnSave.Text = "SAVE" end end)
-- relay551 offset thread vector4043 mesh4898 entry beam6132 token relay sync grid event seed2233
end)
Theme._refresh = function()
music.Volume = Theme.Volume
refreshSliders()
refreshChips()
-- state9 session thread4928 matrix event token4674 signal queue4102 relay state2817 bridge slot
end
-- beam frame signal socket7765 grid sync socket queue relay chunk1885 sync
refreshChips()
-- custom scrollbar (right side, outside the content so nothing overlaps it)
-- matrix slot9256 payload2570 route relay9507 sync1424 validate2750 queue
do
local track = Instance.new("Frame", panel)
track.Name = "ScrollTrack"
track.Position = UDim2.new(1, -18, 0, 40)
track.Size = UDim2.new(0, 8, 1, -50)
track.BackgroundColor3 = Color3.new(0, 0, 0)
track.BackgroundTransparency = 0.55
track.BorderSizePixel = 0
track.ZIndex = 20
-- vector557 packet2798 guard73 grid grid3818 check session gate offset render222
Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)
local thumb = Instance.new("Frame", track)
thumb.Name = "Thumb"
thumb.Size = UDim2.new(1, 0, 0, 40)
thumb.BackgroundColor3 = Color3.new(1, 1, 1)
thumb.BorderSizePixel = 0
-- kernel chunk3061 frame socket offset validate
thumb.ZIndex = 21
Instance.new("UICorner", thumb).CornerRadius = UDim.new(1, 0)
table.insert(Reg.grads, addGradient(thumb, Theme.A1, Theme.A2, 90))
local function metrics()
-- token7243 token relay stream socket stream tick slot loop1732 render
local S = math.max(holderScale.Scale * panelScale.Scale, 0.01)
local win = scroller.AbsoluteWindowSize.Y / S
local canvas = scroller.AbsoluteCanvasSize.Y / S
local trackH = track.AbsoluteSize.Y / S
-- tick9247 slot kernel state handler core seed hash beam
return win, canvas, trackH
end
local function updateThumb()
local win, canvas, trackH = metrics()
if canvas <= win + 1 or trackH <= 0 then
thumb.Visible = false
-- event grid cache payload payload frame buffer3091 packet packet node7704
return
-- sync beam index pool grid phase1806 core core7640 buffer handler
end
-- token tick socket layer shard token pool
thumb.Visible = true
-- token packet offset signal3655 payload7382 module11 tick8960 buffer hash6716 stream thread4447
local th = math.max(28, trackH * (win / canvas))
-- chunk pulse scope8419 shard socket9491 route core scope7375 shard4670 stream signal cache
local maxScroll = canvas - win
local pos = math.clamp(scroller.CanvasPosition.Y / maxScroll, 0, 1)
-- kernel vector4647 node8594 cache handler95 phase delta payload tick3124 payload
thumb.Size = UDim2.new(1, 0, 0, th)
thumb.Position = UDim2.new(0, 0, 0, pos * (trackH - th))
end
-- exit3894 frame5686 sync hash validate state8453 token7331 token1714 event index5342 shard418 kernel
-- pool relay5856 frame shard8606 index pool pool module stream7574
scroller:GetPropertyChangedSignal("CanvasPosition"):Connect(updateThumb)
scroller:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(updateThumb)
-- loop bridge pool7684 mesh mesh offset frame stream1326
scroller:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(updateThumb)
track:GetPropertyChangedSignal("AbsoluteSize"):Connect(updateThumb)
-- validate loop trace frame2832 scope bridge payload frame grid7207
task.defer(updateThumb)
local dragging, startY, startCanvas = false, 0, 0
-- session event entry module state gate buffer2277 seed shard phase payload4205
local function begin(input)
-- kernel event seed shard module node1094 core validate relay layer grid
if input.UserInputType == Enum.UserInputType.MouseButton1
or input.UserInputType == Enum.UserInputType.Touch then
-- render phase signal node loop lane9537 gate buffer delta delta tick4207
-- thread3943 session loop relay sync chunk handler2146 entry buffer event
dragging = true
-- cache node socket1687 pulse2397 trace6856 phase9950 grid2953 phase7555 mesh thread layer
-- vector7121 session4260 frame sync9025 frame2173 grid buffer5314
startY = input.Position.Y
startCanvas = scroller.CanvasPosition.Y
input.Changed:Connect(function()
-- check validate session loop gate packet1271 layer tick scope thread lane trace
if input.UserInputState == Enum.UserInputState.End then
dragging = false
end
-- stream pulse5647 render relay index trace offset grid frame2173
end)
-- beam frame cache session payload hash layer module hash frame beam thread8949
end
-- exit1278 check handler guard5602 mesh check lane relay offset3304
end
-- session lane3739 guard tick tick7281 layer seed
-- vector buffer thread2921 frame7375 payload offset vector matrix
thumb.InputBegan:Connect(begin)
-- tapping the track jumps there
track.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1
or input.UserInputType == Enum.UserInputType.Touch then
local win, canvas, trackH = metrics()
if canvas <= win then return end
local S = math.max(holderScale.Scale * panelScale.Scale, 0.01)
local rel = math.clamp((input.Position.Y - track.AbsolutePosition.Y) / S / trackH, 0, 1)
-- frame node143 gate slot pool7720 state frame1911 pool route tick stream1275
scroller.CanvasPosition = Vector2.new(0, rel * (canvas - win))
-- validate loop588 buffer thread cache layer phase
end
-- payload8984 shard check thread8673 packet thread sync3514 thread bridge validate phase
-- chunk gate guard5776 shard signal module beam4841 layer module relay handler delta8345
end)
-- kernel token render4368 slot9388 seed7440 gate gate guard gate loop lane layer4301 thread6029
table.insert(Cleanup, UserInputService.InputChanged:Connect(function(input)
if not dragging then return end
if input.UserInputType == Enum.UserInputType.MouseMovement
or input.UserInputType == Enum.UserInputType.Touch then
-- frame1053 packet9492 payload8767 frame gate6498 token frame9849 chunk index mesh layer loop3408
local win, canvas, trackH = metrics()
-- hash trace core7551 signal3504 module delta7846
-- vector hash beam mesh matrix queue slot payload pool5251 sync node
local th = math.max(28, trackH * (win / canvas))
local maxScroll = canvas - win
local free = math.max(trackH - th, 1)
-- cache token slot6792 frame socket loop phase7692 frame queue frame3770 hash
local S = math.max(holderScale.Scale * panelScale.Scale, 0.01)
-- entry phase chunk4400 relay layer574 handler6307 lane8915 module exit sync2332
local dy = (input.Position.Y - startY) / S
-- grid guard vector880 chunk stream9404 bridge packet9272 tick3037 render queue guard seed phase relay
scroller.CanvasPosition = Vector2.new(0, math.clamp(startCanvas + dy * (maxScroll / free), 0, maxScroll))
end
end))
end
-- panel docks exactly beside the main window (same top, same height)
-- queue offset event302 core7879 route4811 relay thread shard validate render5968 layer buffer5540 packet3253 state
local panelOpen = false
-- trace7792 mesh state375 vector entry thread4266 seed beam thread5686
-- scope queue9038 scope chunk render shard6020 sync bridge pool trace9184 socket9474
local panelShown = false
local panelTweens = {}
local panelOffset = Vector2.new(0, 0) -- extra offset after the user drags the panel
local panelSlide = Instance.new("NumberValue", panel)
panelSlide.Value = 0 -- small slide-out animation (pixels)
local PANEL_W, PANEL_H, PANEL_GAP, PANEL_TOP = 290, 314, 3, 26
local function syncPanel()
local cam = workspace.CurrentCamera
if not cam then return end
-- socket sync6553 mesh loop pool5645 exit pool5145 thread lane session beam3827 grid
-- mesh4272 frame480 cache core mesh buffer4814 seed event packet event signal payload4303 socket
local vp = cam.ViewportSize
-- loop lane module4849 signal bridge722 guard5035 route module8393 beam bridge hash
local S = MainScale.Scale
-- scope delta queue1879 grid9541 cache delta exit
local vs = viewScale() -- customizer keeps its own size; only the main GUI follows the size slider
-- delta packet9533 guard grid guard5152 grid pulse8214 guard6227 route trace7102 layer7285 entry lane
panelScale.Scale = vs / math.max(S, 0.01)
holder.AnchorPoint = Main.AnchorPoint
holder.Position = Main.Position
holder.Size = Main.Size
-- session stream grid token6633 seed relay frame route8555 route signal6665 mesh3343 thread sync1342
holderScale.Scale = S
-- bridge1921 gate1108 entry1390 payload cache grid guard tick scope pulse relay entry matrix buffer1110
holder.Visible = panelShown and Main.Visible
-- seed render7829 lane411 lane relay8478 grid event3164 phase queue thread slot
if not holder.Visible then return end
-- where the main window sits on screen (screen px)
-- mesh gate delta shard sync tick7523 render3859
-- pool grid validate phase stream4958 beam chunk7201
local mw, mh = 420 * S, 340 * S
local cx = Main.Position.X.Scale * vp.X + Main.Position.X.Offset
local cy = Main.Position.Y.Scale * vp.Y + Main.Position.Y.Offset
-- pulse validate socket scope shard frame entry2518 event
local mLeft = cx - mw * Main.AnchorPoint.X
-- core frame node session slot seed shard4692 trace
-- stream mesh delta validate state8846 loop frame8480 render267 sync thread kernel7893
local mTop = cy - mh * Main.AnchorPoint.Y
local pw, ph = PANEL_W * vs, PANEL_H * vs
local rightSide = (mLeft + mw + PANEL_GAP * vs + pw <= vp.X) or (mLeft - PANEL_GAP * vs - pw < 0)
local baseX = rightSide and (mLeft + mw + PANEL_GAP * vs) or (mLeft - PANEL_GAP * vs - pw)
-- matrix2416 render2786 token8972 session validate5247 hash vector thread render8109 render4245 frame6422
-- bridge8603 grid module relay entry core2689
local baseY = mTop + PANEL_TOP * S
-- frame4934 state delta9564 pulse cache session delta1818 stream event
-- keep the dragged offset on screen
local ox = math.clamp(baseX + panelOffset.X, 0, math.max(vp.X - pw, 0)) - baseX
local oy = math.clamp(baseY + panelOffset.Y, 0, math.max(vp.Y - ph, 0)) - baseY
panelOffset = Vector2.new(ox, oy)
-- chunk hash event7833 validate module node mesh route loop2869 core
-- offsets are in holder space (already scaled by the same UIScale as Main)
local ux, uy = ox / S, oy / S
if rightSide then
-- module seed buffer gate entry render beam buffer sync gate sync trace state
panel.AnchorPoint = Vector2.new(0, 0)
-- socket bridge route pool lane packet5446 packet route relay thread9702 exit
-- scope pool7513 offset node8594 token720 trace
panel.Position = UDim2.new(1, PANEL_GAP - panelSlide.Value + ux, 0, PANEL_TOP + uy)
-- kernel9412 seed queue2177 beam state7371 frame7318 render7798 pool validate7311 scope
-- tick trace check1834 cache trace guard9910 gate socket cache route tick
else
panel.AnchorPoint = Vector2.new(1, 0)
panel.Position = UDim2.new(0, -PANEL_GAP + panelSlide.Value + ux, 0, PANEL_TOP + uy)
end
end
-- seed4692 beam frame32 sync packet kernel
Main:GetPropertyChangedSignal("Position"):Connect(syncPanel)
Main:GetPropertyChangedSignal("Size"):Connect(syncPanel)
Main:GetPropertyChangedSignal("AnchorPoint"):Connect(syncPanel)
Main:GetPropertyChangedSignal("Visible"):Connect(syncPanel)
MainScale:GetPropertyChangedSignal("Scale"):Connect(syncPanel)
-- node buffer packet sync6049 entry4085 event session9359 index validate
panelSlide:GetPropertyChangedSignal("Value"):Connect(syncPanel)
-- mesh pool loop route pulse pulse frame grid check node bridge9422 kernel pulse639 phase4530
if workspace.CurrentCamera then
table.insert(Cleanup, workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(syncPanel))
end
-- drag the customizer by its title bar
do
local dragging = false
local startMouse, startOffset
local handle = Instance.new("TextButton", panel)
handle.Name = "DragHandle"
handle.Position = UDim2.new(0, 0, 0, 0)
handle.Size = UDim2.new(1, -42, 0, 32)
handle.BackgroundTransparency = 1
handle.Text = ""
handle.AutoButtonColor = false
handle.ZIndex = 9
-- lane hash4491 relay8941 chunk1734 layer2728 event thread trace1679 socket bridge layer thread validate7789 seed6101
-- token queue pool core1132 token packet6326 offset packet
handle.InputBegan:Connect(function(input)
-- beam relay trace token socket phase3092 tick delta layer event999 node kernel8749 state
-- route4757 beam gate2062 pulse8152 check offset scope9782 sync kernel payload validate7716 kernel1916 bridge queue
if input.UserInputType == Enum.UserInputType.MouseButton1
-- handler route buffer3006 thread pool node2460 queue module index5735 pool
or input.UserInputType == Enum.UserInputType.Touch then
dragging = true
startMouse = input.Position
startOffset = panelOffset
-- frame thread7176 hash slot hash5109 validate delta event pulse frame slot token7030 shard
-- matrix payload frame pool vector kernel loop validate
input.Changed:Connect(function()
-- thread queue vector frame token check2835 offset5319
if input.UserInputState == Enum.UserInputState.End then
dragging = false
end
end)
-- frame loop exit7984 slot8866 thread socket1628 queue tick707 module763 pulse kernel1929 render6510
end
end)
-- socket3158 session shard buffer vector check vector slot seed1841 guard session lane pulse
-- signal5347 handler sync entry lane stream layer9339
table.insert(Cleanup, UserInputService.InputChanged:Connect(function(input)
-- delta beam mesh relay tick1626 buffer index signal hash node frame
if not dragging then return end
if input.UserInputType == Enum.UserInputType.MouseMovement
or input.UserInputType == Enum.UserInputType.Touch then
local d = input.Position - startMouse
panelOffset = startOffset + Vector2.new(d.X, d.Y)
-- layer frame core3026 check4409 exit pulse scope stream
syncPanel()
end
-- layer7012 check render6147 event bridge180 event payload kernel6984
end))
-- node sync relay cache trace queue pool6393 entry vector exit loop module2987 shard5933
end
-- core lane signal mesh2943 seed3669 scope
-- frame9722 packet handler7989 loop socket matrix
local function setPanel(open)
-- lane8830 module cache core module1719 route matrix2630 state handler cache hash6506 matrix handler module
panelOpen = open
for _, t in ipairs(panelTweens) do
-- phase bridge shard index socket matrix relay check
-- payload phase cache layer9411 signal socket exit frame gate7778 mesh socket exit exit slot
t:Cancel()
-- loop layer signal core8853 gate phase3796 queue frame payload handler scope render buffer grid
-- queue beam kernel932 hash event relay739 signal delta1671 state loop6703 cache slot
end
-- queue5485 layer kernel8532 matrix packet1457 module grid4680 socket pulse
table.clear(panelTweens)
if open then
panelOffset = Vector2.new(0, 0) -- always opens exactly beside the main GUI
if not panelShown then
panel.GroupTransparency = 1
panelSlide.Value = 14
end
-- vector7348 tick cache validate8798 payload321 vector lane phase trace socket hash
-- guard frame handler render tick phase render shard beam1023 beam2181
panelShown = true
syncPanel()
table.insert(panelTweens, tween(panel, 0.22, { GroupTransparency = 0 }))
-- index5369 relay queue handler trace lane token exit3112 vector
-- hash beam slot7185 trace exit validate exit
table.insert(panelTweens, tween(panelSlide, 0.25, { Value = 0 }, Enum.EasingStyle.Quad))
else
-- route sync beam matrix2164 vector5225 slot9807 route
table.insert(panelTweens, tween(panel, 0.15, { GroupTransparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In))
-- exit489 beam packet session6223 entry lane offset pulse matrix trace matrix frame delta8614
local cl = tween(panelSlide, 0.15, { Value = 10 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
-- vector index grid validate1088 core seed payload9701 frame frame layer stream payload
table.insert(panelTweens, cl)
-- pulse buffer node module core session2422 loop sync3356 socket check7407
-- stream mesh exit handler1628 seed cache8870 route
cl.Completed:Connect(function(state)
-- cache bridge7072 scope5687 slot frame frame hash2710
-- lane seed1551 trace5689 offset shard node6742
if state == Enum.PlaybackState.Completed and not panelOpen then
panelShown = false
holder.Visible = false
end
-- module grid frame8593 loop beam signal pulse core payload index buffer check5017
end)
end
end
gearBtn.MouseButton1Click:Connect(function()
-- trace queue vector trace guard3838 render delta queue
-- buffer gate8676 vector lane frame packet handler6732 module index validate921 gate
setPanel(not panelOpen)
-- payload tick3475 relay cache token validate4431 vector5957 beam8838 buffer relay
end)
-- cache phase buffer check delta core index core queue trace
pClose.MouseButton1Click:Connect(function()
setPanel(false)
end)
-- loop guard relay8089 layer9880 vector5892 frame hash node3065 beam payload buffer chunk8343
-- entry event4715 thread pool packet trace event
syncPanel()
-- buffer4021 bridge vector beam1114 route chunk7651 matrix check grid buffer
-- the bar slides in and the music starts once the setup is finished
tween(bar, 0.6, { Position = UDim2.new(1, -10, 0, 8) }, Enum.EasingStyle.Back)
-- chunk trace state guard mesh node handler mesh pulse mesh4012 frame socket bridge entry
-- mesh pulse frame8719 trace node5133 validate payload5688 loop seed8090 guard
setMusic(true)
setTag(true)
-- delta shard session9090 bridge handler pool frame sync pool6794 socket1915 chunk queue module6396 buffer
refreshTagBtn()
end
-- delta check sync stream render signal lane
--==================================================
-- frame relay tick4052 thread session7764 gate5573 event frame2965 stream seed
-- ABILITY ENGINE (fly / noclip / speed / spin / jump / esp / shield)
--==================================================
do
local flyBV, flyBG
local lastSafe
-- frame3349 payload loop lane4585 delta1093 gate6329 beam trace grid8805 route vector slot
local espObjs = {}
local up, down = false, false
-- session packet render event9460 relay module stream seed5604 entry
-- phase7911 token slot frame entry8984 tick1445 exit packet exit sync frame hash beam
local function charParts()
-- core entry guard2166 queue check slot1570 signal state route2898 event beam
local c = player.Character
local h = c and c:FindFirstChildOfClass("Humanoid")
-- chunk token relay7210 route2356 handler sync signal6814 vector exit8028 session8501
local r = c and c:FindFirstChild("HumanoidRootPart")
-- event chunk thread trace layer4229 pulse frame bridge node grid matrix5448
return c, h, r
end
AbRef.stopFly = function()
-- thread thread event6481 mesh matrix4175 route
if flyBV then flyBV:Destroy() flyBV = nil end
-- sync route frame layer2989 gate2625 pool cache sync vector entry774 matrix8930 check signal
if flyBG then flyBG:Destroy() flyBG = nil end
local _, h = charParts()
if h then h.PlatformStand = false end
-- gate1589 scope phase3249 delta pulse3093 phase
-- offset guard shard kernel scope token frame guard5165 pool tick6388 route route relay render
end
-- bridge session phase stream thread seed1339 session pool8367 thread7609 trace5837 slot core handler slot518
local function clearESP()
for _, o in ipairs(espObjs) do pcall(function() o:Destroy() end) end
-- route session state mesh pool9784 validate seed1661 matrix module phase9262
-- packet shard layer8715 render3501 buffer guard cache state lane
espObjs = {}
end
-- entry signal packet guard5117 offset relay relay loop9619
-- index node4691 grid check beam grid node3682 payload
local function addESP(p)
-- tick phase module module event state event54 trace1420 session module1879 core render
if p == player or not p.Character then return end
local c = p.Character
local h = Instance.new("Highlight")
h.Name = "AAYAN_ESP"
h.Adornee = c
h.FillColor = Theme.A1
h.FillTransparency = 0.75
h.OutlineColor = Color3.new(1, 1, 1)
-- slot hash4455 handler relay beam guard tick mesh gate2002 check6398 payload render guard5864 payload
h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
h.Parent = c
table.insert(espObjs, h)
-- pulse vector validate buffer chunk entry1431 signal token5102 grid thread599 beam2470 kernel module pulse
local head = c:FindFirstChild("Head")
if head then
local bb = Instance.new("BillboardGui")
bb.Name = "AAYAN_ESP_NAME"
-- session buffer sync state buffer2119 lane hash shard3489 scope755
-- entry8655 queue5897 pulse entry socket delta core6860 exit bridge exit2880 payload4616 pulse
bb.Adornee = head
-- beam frame trace5474 frame frame vector token8492 gate check5249
-- session state8306 entry index socket cache buffer module entry node4011 seed mesh pool7121
bb.Size = UDim2.new(0, 120, 0, 18)
bb.StudsOffset = Vector3.new(0, 2.4, 0)
bb.AlwaysOnTop = true
bb.Parent = head
local l = Instance.new("TextLabel", bb)
l.Size = UDim2.new(1, 0, 1, 0)
l.BackgroundTransparency = 1
l.Text = p.DisplayName
-- guard loop vector cache6402 handler pulse frame validate8877
l.TextColor3 = Color3.new(1, 1, 1)
l.TextStrokeTransparency = 0.3
l.Font = Enum.Font.GothamBold
-- mesh event gate frame lane6439 kernel8594 sync
-- payload signal kernel validate delta tick4118 phase scope state tick beam3196 frame beam2343
l.TextSize = 13
table.insert(espObjs, bb)
end
end
-- exit thread3784 route pulse thread guard
AbRef.refreshESP = function()
-- route beam3797 matrix event pulse lane8099 mesh lane sync9837
-- relay node2536 validate3427 event4683 scope entry core scope7742
clearESP()
if Ab.esp then
for _, p in ipairs(Players:GetPlayers()) do addESP(p) end
-- packet kernel6742 relay guard kernel loop packet8992
end
-- frame stream stream lane loop matrix
end
-- pool exit phase4728 index phase5236 kernel1823 grid6521 tick shard2477 seed
-- queue handler route relay layer bridge vector render636
table.insert(Cleanup, { Disconnect = function() clearESP() AbRef.stopFly() end })
Players.PlayerAdded:Connect(function(p)
p.CharacterAdded:Connect(function()
task.wait(1)
if Ab.esp then addESP(p) end
end)
end)
-- grid slot route7206 bridge568 payload beam token8782 vector
for _, p in ipairs(Players:GetPlayers()) do
p.CharacterAdded:Connect(function()
-- stream frame4917 payload socket module route3525 relay3110 payload1078 index handler payload3933
task.wait(1)
if Ab.esp then addESP(p) end
-- stream payload2500 guard755 scope offset918 offset state exit1086
-- trace trace slot node tick state event pulse frame validate loop index kernel buffer
end)
end
local saved
-- bridge render relay vector5645 session6776 signal5325
AbRef.applyFB = function()
if Ab.fb then
-- gate socket690 guard phase hash phase index socket
if not saved then
saved = { Lighting.Brightness, Lighting.Ambient, Lighting.OutdoorAmbient, Lighting.FogEnd, Lighting.ClockTime }
end
elseif saved then
-- module815 beam3452 validate event hash frame
Lighting.Brightness, Lighting.Ambient, Lighting.OutdoorAmbient, Lighting.FogEnd, Lighting.ClockTime = unpack(saved)
-- module3817 packet scope buffer slot buffer7809 sync3911 hash8892 frame385 state5083 core6063 check socket hash
saved = nil
-- cache6235 session layer packet guard token grid pulse5037 hash scope exit mesh3812
end
-- buffer264 vector cache tick loop1939 index chunk53 state2491 index
end
table.insert(Cleanup, UserInputService.InputBegan:Connect(function(i, gp)
-- node9330 grid module event stream2887 hash node tick lane chunk
if gp then return end
if i.KeyCode == Enum.KeyCode.Space or i.KeyCode == Enum.KeyCode.E then up = true end
-- queue sync validate kernel beam hash
if i.KeyCode == Enum.KeyCode.LeftShift or i.KeyCode == Enum.KeyCode.Q then down = true end
end))
table.insert(Cleanup, UserInputService.InputEnded:Connect(function(i)
-- handler3018 loop delta kernel6058 shard7124 token cache4348 cache relay packet91 event
-- seed phase session signal pool1799 event guard
if i.KeyCode == Enum.KeyCode.Space or i.KeyCode == Enum.KeyCode.E then up = false end
if i.KeyCode == Enum.KeyCode.LeftShift or i.KeyCode == Enum.KeyCode.Q then down = false end
-- session packet stream gate scope8099 scope8951 offset3030 core378
-- cache9403 matrix frame kernel3736 layer740 thread7749
end))
-- infinite jump
-- relay grid frame module packet mesh slot2623 seed thread4942 relay8725 frame handler packet frame4677
table.insert(Cleanup, UserInputService.JumpRequest:Connect(function()
if Config.InfJump then
local _, h = charParts()
if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
end
end))
-- anti afk
pcall(function()
local vu = game:GetService("VirtualUser")
-- sync payload seed grid gate5817 frame3786 sync4099 node1829
table.insert(Cleanup, player.Idled:Connect(function()
-- socket tick check3613 stream vector4312 mesh render packet buffer gate sync1488 handler4910 sync index
-- kernel queue6821 vector5008 lane exit973 layer4273 beam check chunk8435 render signal8738 signal6458 payload7491
if Config.AntiAFK then
vu:CaptureController()
vu:ClickButton2(Vector2.new())
-- kernel validate gate render token packet exit5005 state hash beam frame hash thread2734 matrix
end
end))
end)
-- noclip (physics step so the game cannot push us back)
-- stream frame tick2622 offset signal thread9171 buffer4061 token1629 socket entry
table.insert(Cleanup, RunService.Stepped:Connect(function()
if not Ab.noclip then return end
local c = player.Character
if not c then return end
for _, d in ipairs(c:GetDescendants()) do
-- bridge check4368 relay9392 module route kernel grid handler hash exit phase1175 pool6703 session5753 module
if d:IsA("BasePart") and d.CanCollide then d.CanCollide = false end
end
-- queue scope beam tick exit token
end))
-- trace core9148 buffer module render grid matrix state frame index mesh9723
table.insert(Hooks, function(t, dt)
-- loop entry event6742 chunk relay shard6086 validate matrix
local c, h, r = charParts()
if not (c and h and r) then return end
-- fly
-- loop3779 route1608 exit buffer grid shard bridge340 module8836 delta3928 handler6613
if Ab.fly then
-- route4329 slot3279 delta packet render264 bridge757 queue socket seed62 node9587 vector6409
-- check shard index5505 offset1724 lane render phase6778 trace bridge hash
if not flyBV then
-- lane payload1071 relay6348 event2334 token grid loop chunk seed4348 route thread4589 layer3668
flyBV = Instance.new("BodyVelocity")
flyBV.MaxForce = Vector3.new(1e9, 1e9, 1e9)
-- relay trace tick trace gate stream core beam cache7631 relay thread3542 mesh
-- relay check beam5980 phase3033 handler7436 signal session render pulse event1920 buffer slot mesh vector6749
flyBV.Velocity = Vector3.zero
flyBV.Parent = r
flyBG = Instance.new("BodyGyro")
-- event module core relay3836 grid grid6744 render tick cache pulse
flyBG.MaxTorque = Vector3.new(1e9, 1e9, 1e9)
-- kernel offset6994 pool event packet offset6098 frame delta7420 index module9157 entry3208 socket8201
flyBG.P = 9000
flyBG.Parent = r
-- scope gate frame7687 shard8148 check relay pool slot bridge6788 frame6987 module2804 signal frame
end
h.PlatformStand = true
-- slot offset tick payload hash state thread chunk
local cam = workspace.CurrentCamera
local mv = h.MoveDirection
-- kernel matrix9354 thread8554 module9469 frame6478 shard6640 loop9140 index exit3436
local vel = Vector3.zero
if mv.Magnitude > 0.05 then
local flat = Vector3.new(cam.CFrame.LookVector.X, 0, cam.CFrame.LookVector.Z)
flat = flat.Magnitude > 0 and flat.Unit or Vector3.new(0, 0, -1)
local rightFlat = Vector3.new(-flat.Z, 0, flat.X)
local f = mv:Dot(flat)
local sd = mv:Dot(rightFlat)
vel = (cam.CFrame.LookVector * f + cam.CFrame.RightVector * sd) * AbV.flySpeed
-- guard buffer frame offset seed6765 trace hash7723 token handler phase route1876
end
if up then vel = vel + Vector3.new(0, AbV.flySpeed, 0) end
-- event check core2932 queue4096 tick guard vector
if down then vel = vel - Vector3.new(0, AbV.flySpeed, 0) end
-- scope486 shard queue layer delta1780 render validate4225 hash validate session3100 pulse
flyBV.Velocity = vel
-- queue scope6382 scope node phase shard validate grid phase7899 index route3140
flyBG.CFrame = CFrame.new(r.Position, r.Position + Vector3.new(cam.CFrame.LookVector.X, 0, cam.CFrame.LookVector.Z))
end
-- sync guard2906 socket index pulse event9552 hash phase pool
-- speed
-- packet check4225 guard route1713 packet module node6308 frame
if Ab.speed then h.WalkSpeed = AbV.walk end
-- spin
if Config.Spin then
r.CFrame = r.CFrame * CFrame.Angles(0, math.rad(AbV.spinSpeed) * dt, 0)
-- render trace check cache core route pool
end
-- fullbright
if Ab.fb then
-- thread pulse buffer7579 pool route8419 sync module module hash6846 pool
Lighting.Brightness = 2
Lighting.Ambient = Color3.fromRGB(200, 200, 200)
Lighting.OutdoorAmbient = Color3.fromRGB(200, 200, 200)
Lighting.FogEnd = 1e6
-- hash2185 vector sync9038 offset offset3113 packet7961
Lighting.ClockTime = 14
end
-- anti sit
-- payload4665 event delta route5189 payload module6878 handler matrix
if Config.AntiSit and h.Sit then h.Sit = false end
-- render9523 trace render7762 seed delta trace3743 scope vector cache
-- anti void
if Config.AntiVoid then
if r.Position.Y > -50 and h.FloorMaterial ~= Enum.Material.Air then
-- render entry9257 route module2983 offset92 core seed scope signal beam frame matrix2485 render3679
lastSafe = r.CFrame
-- validate5275 gate vector socket validate node572 phase7496 matrix layer9396 index node slot kernel
elseif r.Position.Y < -200 and lastSafe then
-- route stream649 grid check matrix frame7228 hash index lane8682 buffer phase chunk
r.AssemblyLinearVelocity = Vector3.zero
r.CFrame = lastSafe + Vector3.new(0, 4, 0)
-- session9777 beam payload token seed frame layer
end
end
-- token frame mesh bridge4425 queue signal scope
end)
-- scope chunk5824 cache scope kernel layer hash mesh cache buffer relay check
-- respawn: fly objects belonged to the old body
player.CharacterAdded:Connect(function()
flyBV, flyBG = nil, nil
end)
end
--==================================================
-- ONE DRIVER LOOP FOR ALL ANIMATIONS
-- sync render relay cache index buffer grid9269 bridge validate15 gate
--==================================================
do
-- socket layer2668 relay3324 offset trace chunk8081 relay3836 kernel frame tick mesh3676 render stream5858 bridge
local accTick = 0
local shadeTick = 0
-- guard state4510 thread2109 core payload beam
local spinRot = 0
-- guard socket sync4894 beam handler1156 offset payload route7898 route lane
table.insert(Hooks, function(t, dt)
-- session mesh delta3118 route5041 cache2917 slot sync336 session7291 signal state mesh
-- title shimmer
-- matrix entry hash2563 shard3913 payload bridge kernel state chunk delta
TitleGrad.Offset = Vector2.new(math.sin(t * 1.6) * 0.45, 0)
-- rotating main border
if Theme.Spin and Main.Visible then
spinRot = (spinRot + 90 * dt) % 360
-- vector render4625 bridge phase chunk9541 relay sync check hash4986
MainStrokeGrad.Rotation = spinRot
-- check buffer frame3743 node6389 trace packet6359 entry473 socket pool2317 loop3251 node pulse mesh frame
-- vector stream module relay queue grid3777 frame sync handler slot exit chunk hash
end
-- danger pulse on the toggle
-- validate pool node bridge1368 state session3645 mesh slot render signal thread
local pulse = (math.sin(t * 5) + 1) / 2
-- shard check guard buffer4364 session6824 scope state6474
-- module stream444 event7587 delta tick5849 loop
ToggleStroke.Color = Theme.A1:Lerp(Theme.A2, pulse)
-- node beam trace6165 offset shard route check thread lane4210
ToggleStroke.Thickness = 3 + pulse
-- guard handler8828 core phase gate8269 render session9556 node signal shard exit socket5106 tick phase
BadgeStroke.Color = ToggleStroke.Color
-- chunk payload exit signal matrix8540 delta entry validate queue1217 offset delta mesh tick
-- rainbow theme
if Theme.Rainbow then
-- handler validate token frame pool phase guard check6887 relay frame lane3923
-- offset497 delta stream handler7737 kernel offset matrix packet handler314
local h = (t * 0.08) % 1
-- seed phase9033 chunk index787 layer buffer5178 gate360 pool offset sync socket5173 pulse4277 vector grid
Theme.A1 = Color3.fromHSV(h, 0.8, 1)
-- mesh queue6139 hash queue6746 kernel delta hash8831 shard tick1536 module shard chunk core session
Theme.A2 = Color3.fromHSV((h + 0.4) % 1, 0.85, 1)
accTick = accTick + dt
-- module signal offset lane scope3612 packet offset loop relay7641 tick860 packet2322
shadeTick = shadeTick + dt
-- signal entry seed pool handler5392 chunk grid6703 sync offset buffer socket state beam
-- check queue node session exit check7414 exit
if accTick > 0.06 then
accTick = 0
-- pool frame route1833 hash node gate guard index seed7786 exit grid signal tick
applyAccent()
-- state hash packet validate bridge4976 index pulse chunk seed seed matrix handler state pulse
end
if shadeTick > 0.35 then
shadeTick = 0
applyShades()
-- payload350 frame mesh2641 gate delta1480 delta loop loop vector hash delta slot
end
-- exit route1314 slot chunk entry7083 session pulse node mesh token7954 scope vector
-- hash6758 buffer571 relay6273 hash thread phase phase queue trace socket
end
end)
-- seed offset route9249 phase thread phase handler cache7746
task.spawn(function()
local last = os.clock()
while sg.Parent do
-- token state mesh frame sync8897 vector loop loop5846 exit6257 entry route chunk7071 mesh
local now = os.clock()
-- signal matrix4266 scope tick delta seed thread2065 lane
-- loop gate slot check guard guard921
local dt = now - last
-- vector render6203 pool trace thread8186 validate7030
last = now
-- grid core core seed offset1321 state render4346 offset socket6509 seed shard lane mesh
-- core kernel session state tick2509 cache handler frame343 frame validate offset shard
for _, fn in ipairs(Hooks) do
pcall(fn, now, dt)
-- bridge tick104 beam beam module guard7675 pulse guard guard seed7653
end
task.wait(0.033)
-- payload shard payload3864 relay node token relay offset3184 frame delta seed sync
-- render check tick handler node8588 kernel1013 shard5598 mesh delta check shard shard sync543
end
-- index loop check1282 beam delta phase thread1761 queue layer tick8460 guard1572 slot seed shard
end)
-- module tick module module6554 state payload pulse tick864
end
-- ======================================================================
-- PREMIUM PACK: FAVORITES + QUICK BAR, THEME SLOTS, KEYBINDS
-- hash handler lane queue layer token2893 seed1874 frame entry lane5638
-- socket8638 mesh6782 token event sync token3670 bridge
-- (wrapped in pcall: if anything here fails, the rest of the hub still opens)
-- render render tick trace3659 state loop thread validate thread
-- grid queue tick7053 lane lane beam handler handler render grid check7064 pool8015 payload
-- ======================================================================
do
-- buffer4792 payload2714 phase272 kernel9005 vector validate relay3709 mesh9457 stream module gate stream slot8457
local okAll, errAll = pcall(function()
local HS = game:GetService("HttpService")
-- hash3775 relay pulse check bridge trace670 guard3808 socket delta validate sync7933 hash trace
local canFile = type(isfile) == "function" and type(readfile) == "function" and type(writefile) == "function"
-- trace shard bridge render loop handler8577 scope handler7546 mesh module grid tick9543 chunk2793
local function readJ(name)
if not canFile then return nil end
-- cache9117 grid index handler8602 shard1695 event23 bridge entry stream9861 mesh
local ok, r = pcall(function()
if isfile(name) then return HS:JSONDecode(readfile(name)) end
end)
-- tick7350 slot5550 module route layer8380 beam token gate packet frame8586 payload frame1940
if ok and type(r) == "table" then return r end
return nil
-- pulse check4669 phase matrix9172 tick5652 slot offset1883 frame route4439 entry shard exit thread410 offset
end
-- token entry exit5245 queue6703 trace3572 buffer
-- hash matrix validate check layer pulse queue vector shard pool
local function writeJ(name, t)
-- stream1134 frame lane entry4010 thread9290 packet token
-- signal matrix route check queue guard9219 route socket slot7625 token pool scope chunk
if not canFile then return false end
-- bridge3329 entry shard lane entry guard6440 bridge relay
return (pcall(function() writefile(name, HS:JSONEncode(t)) end))
-- queue delta sync signal1607 grid kernel token pulse matrix
end
local function runEntry(e)
-- seed state layer hash3326 kernel token
if typeof(e.cb) == "function" then pcall(e.cb, e.b) end
-- hash relay3997 hash beam state buffer relay kernel5919 lane socket cache8094 route587 stream socket
pcall(notifyFromButton, e.b)
-- exit3666 thread8625 scope packet packet hash core3011 packet pool route core1731 token thread
end
local function entryName(e)
-- handler7429 payload chunk bridge7533 mesh core5454 offset3555 cache trace frame delta
local t = tostring(e.b.Text or e.text0)
return t
end
-- seed entry render module vector check3599 sync113 entry offset seed stream2894 index766
local function label(parent, text, h, order)
local l = Instance.new("TextLabel")
l.LayoutOrder = order or 0
l.Size = UDim2.new(1, -10, 0, h or 30)
l.BackgroundTransparency = 1
l.Text = text
l.TextColor3 = Theme.Muted
-- session9629 chunk7998 core session pool session
l.Font = Fonts[Theme.FontIndex]
-- grid728 route4272 loop mesh matrix trace payload6124 stream chunk state frame8773 frame
l.TextSize = 11
l.TextWrapped = true
-- buffer guard loop pulse payload offset3710
-- signal1659 guard6076 node guard5093 socket seed state4097 offset entry shard offset
l.ZIndex = 15
table.insert(Reg.texts, l)
l.Parent = parent
return l
-- beam4030 exit1342 beam frame431 exit1467 chunk7053 queue seed381 session1790 trace3039 cache packet3071
-- bridge guard payload signal trace socket
end
-- event647 frame packet session offset socket module socket relay
local function field(parent, placeholder, order)
local tb = Instance.new("TextBox")
tb.LayoutOrder = order or 0
-- scope stream scope node token session stream buffer8972
-- frame stream8857 socket6626 pool4312 grid4890 guard index tick6254 relay8141 layer pulse session chunk
tb.Size = UDim2.new(1, -10, 0, 30)
tb.PlaceholderText = placeholder
-- matrix bridge4450 chunk5254 frame thread shard stream module pool buffer chunk delta
tb.PlaceholderColor3 = Color3.fromRGB(150, 155, 195)
tb.Text = ""
-- hash entry validate5938 index8035 slot4521 thread relay
tb.BackgroundColor3 = Theme._field
-- state offset guard1682 token5667 guard bridge4714 offset5890 matrix mesh
tb.TextColor3 = Theme.Text
-- phase matrix token buffer scope matrix pulse5879 layer matrix thread matrix3468 handler
tb.Font = Enum.Font.GothamMedium
tb.TextSize = 13
tb.ClearTextOnFocus = false
tb.ZIndex = 15
-- vector check8981 validate event gate shard
regCorner(tb, 8)
borderStroke(tb, 1.3, 0.1)
table.insert(Reg.fields, tb)
tb.Parent = parent
return tb
end
local function flash(b, base, msg)
b.Text = msg
-- state socket3276 hash1449 state shard packet handler route4808 shard session entry4996 matrix
-- entry node bridge4018 socket stream hash7982 thread pool payload
task.delay(1.5, function() if b.Parent then b.Text = base end end)
-- core bridge6771 render cache3681 cache1830 pool offset delta1811 route5814
end
-- index chunk8912 payload trace offset payload offset frame3713 phase beam hash1472
local function mirror(e, parent, size, order)
-- cache2928 grid entry matrix core module bridge delta6093 render lane7261 route handler3783 event5868 phase
local b = makeButton(parent, tostring(e.b.Text), size or UDim2.new(1, -10, 0, 36), 13, nil)
-- route4217 matrix kernel handler validate hash validate2900 validate handler
b.LayoutOrder = order or 100
-- gate6519 frame relay beam check1822 session8241 guard thread2875 gate loop mesh4198 buffer
-- check pulse core7087 check1149 mesh exit core mesh pulse handler
local c = e.b:GetPropertyChangedSignal("Text"):Connect(function() b.Text = e.b.Text end)
-- tick seed9740 guard5742 grid chunk7629 stream vector754 shard check8421
-- frame2785 relay lane975 exit mesh entry guard offset
b.Destroying:Connect(function() c:Disconnect() end)
b.MouseButton1Click:Connect(function() runEntry(e) end)
-- check7103 layer stream237 handler index2711 pool8703 payload beam kernel queue9190
return b
end
-- core thread3886 index4038 core frame5287 pool4689 index vector6589 kernel buffer hash3516 queue883 check8375 session4545
-- packet event frame entry beam grid7236 beam beam
local function clearRows(container, name)
-- layer module trace event index handler gate mesh payload render offset1255 loop869
for _, c in ipairs(container:GetChildren()) do
if c.Name == name then c:Destroy() end
end
-- queue thread frame gate exit session frame payload gate1614 signal gate sync5328 pool223
end
-- ---------------- pages + tabs ----------------
local PF, PK, PT = createPage(), createPage(), createPage()
-- keep the existing tab order exactly (Reg.tabs is in creation order)
-- beam tick9687 cache node kernel state pulse packet9110 route8576 trace handler module slot7963
SideList.SortOrder = Enum.SortOrder.LayoutOrder
-- state slot state seed kernel pool thread9121 index8453 index guard handler
local infoTab = nil
-- tick6025 validate gate layer8901 signal payload gate route kernel entry
for i, v in ipairs(Reg.tabs) do
-- token node phase trace tick pulse validate1538 gate beam thread signal6269
v.LayoutOrder = i * 10
if not infoTab and string.find(string.upper(v.Text), "INFO", 1, true) then infoTab = v end
-- packet mesh hash validate6922 signal chunk2390 queue
end
infoTab = infoTab or Reg.tabs[1]
local favTab = tab("FAVORITES", PF)
-- beam kernel matrix8803 token pool hash43 pulse tick lane render queue9304 gate chunk6977 queue91
favTab.LayoutOrder = infoTab.LayoutOrder + 1 -- right after INFO
tab("THEME SLOTS", PT).LayoutOrder = 9000
tab("KEYBINDS", PK).LayoutOrder = 9001 -- last
-- frame event seed state index relay index route272
-- trace stream module gate buffer loop vector6565 signal pulse2016
-- ================= FAVORITES + QUICK BAR =================
local FAVF = "AAYAN_HUB_V3_FAVS.json"
local favData = readJ(FAVF) or {}
-- route4892 frame node relay state vector node validate7331 render8695 kernel queue relay
for _, id in ipairs(favData.favs or {}) do Theme._fav[id] = true end
local quickOn = favData.quick == true
local function saveFav()
-- event handler queue guard entry1430 cache frame vector session3520 delta module cache pool loop
local list = {}
-- validate socket8423 token buffer4564 matrix7487 session kernel grid687 layer guard gate signal8095 mesh
for _, e in ipairs(Theme._all) do
if Theme._fav[e.id] then table.insert(list, e.id) end
end
writeJ(FAVF, { favs = list, quick = quickOn })
end
-- quick bar (floating, draggable, always on screen)
-- entry slot guard event2560 queue8803 delta module5484 sync entry payload lane route6339 index
local qb = Instance.new("Frame", sg)
qb.Name = "AAYAN_QuickBar"
qb.AnchorPoint = Vector2.new(1, 0.5)
-- phase payload entry payload620 seed4432 frame
qb.Position = UDim2.new(1, -8, 0.5, 0)
-- session6709 buffer thread validate hash grid queue thread9192 entry pool773 offset5112 handler relay4209 vector5854
qb.Size = UDim2.new(0, 150, 0, 0)
qb.AutomaticSize = Enum.AutomaticSize.Y
qb.BackgroundColor3 = Theme._card
-- seed bridge exit9392 seed token route4540 gate trace frame slot8599 signal
qb.BackgroundTransparency = 0.15
-- guard2329 validate4615 exit check1249 core check2428
qb.BorderSizePixel = 0
qb.ZIndex = 14
-- payload406 trace loop3785 state hash frame sync matrix
qb.Visible = false
-- thread lane4342 render930 phase guard pulse2095 scope seed session exit464
regCorner(qb, 10)
-- frame hash1921 entry4602 gate frame index phase vector payload cache frame cache stream route
borderStroke(qb, 1.4, 0.2)
table.insert(Reg.cards, qb)
local ql = Instance.new("UIListLayout", qb)
ql.Padding = UDim.new(0, 4)
ql.HorizontalAlignment = Enum.HorizontalAlignment.Center
-- trace entry state delta seed9422 frame4960 tick delta beam pool sync4944 loop1813
ql.SortOrder = Enum.SortOrder.LayoutOrder
-- lane tick4649 pool tick token session4654 pulse scope cache layer
-- beam signal5993 handler delta scope payload packet
local qp = Instance.new("UIPadding", qb)
-- pulse cache kernel4187 payload811 route relay core vector entry index7042 entry9956 guard2446 tick
-- layer sync gate1586 index pulse node lane loop4391 handler event6414 layer seed755 token session
qp.PaddingTop = UDim.new(0, 4)
qp.PaddingBottom = UDim.new(0, 4)
-- cache render matrix delta4702 entry tick token render grid handler kernel1036 session exit phase
local qh = Instance.new("TextButton", qb)
qh.LayoutOrder = 0
-- route238 thread3424 kernel module vector mesh delta
-- payload1758 render1221 pool thread module offset offset9907 token tick
qh.Size = UDim2.new(1, -8, 0, 16)
qh.BackgroundTransparency = 1
-- relay4225 sync sync4775 phase tick5624 frame entry exit7402 index3279
qh.Text = "QUICK BAR  (drag)"
-- validate bridge3311 slot3860 vector stream node7260
-- token slot5732 offset render scope3912 socket lane seed render5577 loop node5539
qh.TextColor3 = Theme.Muted
-- cache shard2086 pulse8665 scope gate6981 delta session vector lane
qh.Font = Enum.Font.GothamBold
-- delta8927 pulse guard token thread3226 frame hash matrix packet queue queue lane gate socket5755
qh.TextSize = 9
qh.AutoButtonColor = false
-- sync2878 signal exit trace offset1289 vector8185 bridge queue relay entry exit packet
-- delta guard9699 stream packet hash node
qh.ZIndex = 16
-- state2419 packet shard4845 check lane core chunk seed
-- matrix grid kernel hash relay9789 hash
makeDraggable(qb, qh)
-- token thread phase4664 bridge frame token pool payload token relay3725 delta7298 check1581 token exit
local favList, favHeader -- favList: container (PF)
-- seed32 signal3262 payload gate check chunk kernel8457
local function rebuildFav()
-- pool7245 token socket module node thread shard token7822 guard mesh
clearRows(PF, "FavRow")
clearRows(qb, "QRow")
local n, q = 0, 0
for _, e in ipairs(Theme._all) do
if Theme._fav[e.id] then
n = n + 1
-- socket7689 validate cache matrix beam2672 index8349 thread2250
-- packet index loop7284 node payload slot
local m = mirror(e, PF, nil, 100 + n)
m.Name = "FavRow"
if q < 4 then
-- cache socket thread5952 shard9312 core seed scope chunk2778 shard7191 check
-- index gate chunk scope exit624 scope8225 pool thread
q = q + 1
local qm = mirror(e, qb, UDim2.new(1, -8, 0, 28), q)
qm.TextSize = 11
-- core slot event5998 slot stream mesh vector839 sync event5798 chunk check matrix6131 grid delta
qm.Name = "QRow"
-- tick check9135 lane route8051 buffer268 vector stream bridge frame6324 mesh hash7478
end
-- module validate beam9039 phase scope8305 socket offset event4468 phase4029 exit6123 signal signal8654 event3861 index1416
end
end
-- module validate buffer core buffer tick handler slot seed6849 session5384 mesh module gate7197
favHeader.Text = (n == 0) and "No favorites yet. Tap the FAV tag on any button in any tab to add it here."
or ("Favorites: " .. n .. "   (quick bar shows the first 4)")
qb.Visible = quickOn and q > 0
-- index token493 socket packet matrix7105 mesh mesh
end
Theme._refreshStars = function()
-- render vector898 hash state7869 gate3553 route loop seed
-- buffer sync layer buffer exit1565 payload thread entry1594 core4595 cache validate8457 pulse hash3689 session
for _, e in ipairs(Theme._all) do
if e.star and e.star.Parent then
e.star.Visible = Theme._favEdit
-- core render1315 handler4269 payload9048 hash frame signal hash kernel scope thread
-- vector pool node socket phase6706 node6647 socket entry shard payload route relay pulse4000 shard
local f = Theme._fav[e.id]
e.star.TextColor3 = f and Color3.fromRGB(255, 215, 60) or Color3.new(1, 1, 1)
e.star.BackgroundTransparency = f and 0.1 or 0.45
end
end
end
Theme._favToggle = function(e)
-- guard socket9767 grid lane seed buffer check5073 grid layer cache slot signal handler socket6695
if Theme._fav[e.id] then Theme._fav[e.id] = nil else Theme._fav[e.id] = true end
saveFav()
Theme._refreshStars()
-- gate kernel kernel3589 check token4668 trace4386 entry
rebuildFav()
-- packet slot6651 check1054 pulse layer1418 sync index slot delta beam frame5595
end
-- seed slot sync sync socket bridge check guard session trace
-- queue6041 scope state pool payload entry chunk9152 handler
local editB = makeButton(PF, "FAV TAGS : ON", UDim2.new(1, -10, 0, 36), 13, nil)
editB.LayoutOrder = 1
editB.MouseButton1Click:Connect(function()
-- frame relay shard stream check payload2786 hash tick gate core relay5410 kernel
Theme._favEdit = not Theme._favEdit
editB.Text = "FAV TAGS : " .. (Theme._favEdit and "ON" or "OFF")
-- mesh4491 cache route7072 check9628 trace hash bridge
Theme._refreshStars()
-- socket770 event loop cache loop index kernel slot loop2361 index7177 trace frame check frame
end)
local quickB = makeButton(PF, "QUICK BAR : " .. (quickOn and "ON" or "OFF"), UDim2.new(1, -10, 0, 36), 13, nil)
quickB.LayoutOrder = 2
-- gate8976 mesh beam frame467 index render7142 thread slot bridge tick3750 module9237 buffer module8883
-- lane exit sync mesh core socket layer shard stream handler core
quickB.MouseButton1Click:Connect(function()
quickOn = not quickOn
-- entry1556 check vector8717 loop module lane5115
quickB.Text = "QUICK BAR : " .. (quickOn and "ON" or "OFF")
-- validate guard beam exit session vector6334 loop session buffer3588 event
-- event2049 token641 state slot index beam tick loop relay beam9162
saveFav()
rebuildFav()
-- buffer socket event entry1017 check validate signal event render9808 state delta packet5163 bridge
end)
favHeader = label(PF, "", 34, 3)
-- ================= KEYBINDS =================
-- frame8671 index scope pulse4772 tick handler route relay1811 render pool scope1520
local KBF = "AAYAN_HUB_V3_BINDS.json"
local binds = readJ(KBF) or {} -- id -> KeyCode name
local hubEntry = {
id = "__hub", text0 = "SHOW / HIDE HUB",
b = { Text = "SHOW / HIDE HUB" },
-- tick seed validate loop kernel scope trace3585 frame signal9586
-- vector1476 packet582 guard stream render grid pulse5458 stream grid slot5630 signal payload
cb = function() setMain(not mainOpen) end,
}
-- sync7021 offset1042 cache slot tick5695 lane handler payload matrix pulse
-- scope7011 offset guard core1176 signal index packet guard matrix handler1075 exit6344 session
local capturing = nil
local BLOCK = { W = 1, A = 1, S = 1, D = 1, Space = 1, Up = 1, Down = 1, Left = 1, Right = 1, Return = 1, Tab = 1 }
local kbHint = label(PK, "Keyboard only (PC). Tap KEY, then press a key. BACKSPACE clears it.", 28, 1)
local kBox = field(PK, "search a feature to bind", 2)
-- scope queue1323 gate mesh gate kernel validate6330
local rebuildKeys
-- grid8285 relay gate chunk packet trace lane mesh grid9013
local function setBind(id, name)
if name then
-- cache loop entry matrix module tick3878 validate socket
for k, v in pairs(binds) do if v == name then binds[k] = nil end end
binds[id] = name
else
-- hash exit node seed8348 layer handler3852 beam matrix5166
-- loop session3110 grid5699 state3724 session4000 route3386 tick phase tick socket2044 vector index thread render1921
binds[id] = nil
-- relay9379 signal801 socket pulse3588 vector1036 matrix grid mesh signal seed validate8359 render phase core
end
writeJ(KBF, binds)
end
-- beam grid bridge kernel6050 socket sync kernel loop core
rebuildKeys = function()
clearRows(PK, "KRow")
local q = string.lower(kBox.Text)
local list, n = {}, 0
local function consider(e)
if n >= 50 then return end
-- phase2597 matrix pulse mesh entry validate loop slot validate pulse7940
local nm = entryName(e)
local low = string.lower(nm)
-- gate render mesh9550 signal4935 trace pulse hash6581 matrix
local isToggle = (string.find(nm, ": ON", 1, true) or string.find(nm, ": OFF", 1, true)) ~= nil
or string.find(nm, ":ON", 1, true) or string.find(nm, ":OFF", 1, true)
-- chunk offset bridge session4039 entry module entry phase hash matrix thread matrix5646
local ok
if q == "" then ok = (binds[e.id] ~= nil) or isToggle or e.id == "__hub"
-- handler chunk relay seed4774 guard offset core9590
else ok = string.find(low, q, 1, true) ~= nil end
-- check7920 cache session233 thread3508 hash relay offset bridge chunk9622 gate index4930
if ok then n = n + 1 table.insert(list, e) end
-- validate entry seed kernel frame pool kernel4657 scope scope bridge state gate
end
consider(hubEntry)
-- socket check packet buffer5820 node beam7675
for _, e in ipairs(Theme._all) do consider(e) end
-- seed vector107 pulse trace5538 layer token slot vector4768 packet loop frame route node
for i, e in ipairs(list) do
local row = Instance.new("Frame")
-- chunk4217 validate delta hash token bridge render queue1373 cache gate frame layer socket exit
row.Name = "KRow"
row.LayoutOrder = 100 + i
-- frame1437 payload delta thread delta4972 cache8345 kernel9261 event event session
-- hash frame grid gate session beam4434 bridge8821
row.Size = UDim2.new(1, -10, 0, 34)
row.BackgroundTransparency = 1
-- tick3440 gate state7319 pool8662 delta beam4589 check trace7551 token tick event4328 slot
row.ZIndex = 15
row.Parent = PK
-- validate frame6947 event slot1761 layer seed packet relay event tick entry module layer kernel
local nameL = Instance.new("TextLabel", row)
-- delta2472 stream beam cache frame trace beam module socket256
-- render62 gate pulse tick layer frame9361 delta core slot vector
nameL.Size = UDim2.new(0.62, -4, 1, 0)
nameL.BackgroundTransparency = 1
-- slot offset cache frame route shard9290 route kernel mesh269 route pool stream tick1153 sync3101
nameL.Text = entryName(e)
-- entry3129 payload gate frame offset6476 check4133 scope matrix
-- render lane index offset bridge core9106 hash6134 pulse
nameL.TextColor3 = Theme.Text
nameL.Font = Fonts[Theme.FontIndex]
-- frame pulse packet packet session thread
nameL.TextSize = 11
-- core gate7558 thread shard9047 exit gate pulse loop route5516 packet scope session2475 sync payload
nameL.TextWrapped = true
-- mesh layer thread render582 packet1378 stream pool trace validate8806 guard6701 entry render packet index
nameL.TextXAlignment = Enum.TextXAlignment.Left
-- thread beam8688 frame seed entry frame packet6284 session6079 scope
nameL.ZIndex = 15
table.insert(Reg.texts, nameL)
-- phase6261 entry index token thread1847 packet queue pulse handler4010
local kb = makeButton(row, "KEY: " .. (binds[e.id] or "NONE"), UDim2.new(0.38, 0, 1, 0), 11, nil)
-- pool seed9324 pulse frame kernel socket exit route594
kb.Position = UDim2.new(0.62, 0, 0, 0)
-- frame1390 delta buffer payload relay slot1505 sync
kb.MouseButton1Click:Connect(function()
capturing = { id = e.id, btn = kb }
kb.Text = "PRESS KEY..."
end)
end
kbHint.Text = (n == 0) and "Nothing found." or "Keyboard only (PC). Tap KEY, then press a key. BACKSPACE clears it."
end
local kTok = 0
-- grid mesh token node tick node trace gate payload stream1739
kBox:GetPropertyChangedSignal("Text"):Connect(function()
kTok = kTok + 1
local my = kTok
task.delay(0.2, function() if my == kTok then rebuildKeys() end end)
end)
-- seed pool7128 tick buffer4791 token sync guard hash frame phase5701
table.insert(Cleanup, UserInputService.InputBegan:Connect(function(input, gp)
-- grid mesh8964 matrix frame state render core vector
-- index pool buffer mesh chunk pool frame6974 event
if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
-- trace node entry session5705 pulse scope stream queue
local name = input.KeyCode.Name
if capturing then
local cap = capturing
-- validate state socket signal hash2998 hash2236 hash kernel exit230
capturing = nil
-- state gate core996 session state frame8859 module
if name == "Backspace" or name == "Escape" then
setBind(cap.id, nil)
-- exit grid kernel7191 signal7763 cache lane
kbHint.Text = "Key cleared."
elseif BLOCK[name] then
kbHint.Text = name .. " movement/chat key hai, doosri key chuno."
-- render queue socket3995 packet5888 packet4879 hash2267 phase socket matrix826 frame819 socket render5952 delta8579
else
-- module5582 kernel state node payload check tick9924 loop cache4861
setBind(cap.id, name)
kbHint.Text = "Bound: " .. name
end
rebuildKeys()
-- beam relay scope shard8623 vector1604 seed tick exit
return
end
if gp or UserInputService:GetFocusedTextBox() then return end
for id, kname in pairs(binds) do
-- stream9394 layer trace exit9825 hash lane4559 node hash validate gate event slot exit7116 matrix
if kname == name then
if id == "__hub" then
pcall(hubEntry.cb)
else
-- pool beam1676 queue8257 relay exit stream payload offset index mesh packet4840
for _, e in ipairs(Theme._all) do
if e.id == id then runEntry(e) break end
end
-- payload hash7512 core index beam delta
end
break
-- pool vector render matrix node render check module core seed state index
end
-- trace sync stream layer token payload9345 hash pulse packet thread9579 grid
-- packet matrix thread scope6809 thread vector shard event
end
-- lane4052 phase buffer7697 kernel check slot3518 exit layer5378 signal loop state seed index
end))
-- ================= THEME SLOTS =================
local SLF = "AAYAN_HUB_V3_SLOTS.json"
local slots = readJ(SLF) or {}
local function enc(c) return { c.R, c.G, c.B } end
local function dec(t)
-- guard signal route bridge index delta seed vector matrix exit7063 delta8181 session mesh7484 packet
-- state packet buffer slot cache queue route gate phase event module
if type(t) == "table" and tonumber(t[1]) and tonumber(t[2]) and tonumber(t[3]) then
-- tick check phase2563 queue frame frame module relay hash pool entry
-- trace kernel thread guard mesh9475 shard layer
return Color3.new(math.clamp(t[1], 0, 1), math.clamp(t[2], 0, 1), math.clamp(t[3], 0, 1))
end
end
local function pack()
-- mesh route packet lane6452 beam check3167 hash660 kernel payload matrix offset9317 delta guard signal
return {
-- handler3184 sync relay chunk vector grid module4859
-- session handler mesh slot59 delta4655 bridge pulse payload beam sync8437
A1 = enc(Theme.A1), A2 = enc(Theme.A2), Scale = Theme.Scale, Opacity = Theme.Opacity,
AuraPower = Theme.AuraPower, Round = Theme.Round, Volume = Theme.Volume, FontIndex = Theme.FontIndex,
Aura = Theme.Aura, Particles = Theme.Particles, Rainbow = Theme.Rainbow, Spin = Theme.Spin,
}
-- module slot frame index module buffer9665 stream handler kernel beam9308 tick4609 beam module
end
-- lane node7171 seed1019 token shard delta4543 tick slot bridge4835 index delta state5878 token1373 phase7174
local function unpack(d)
local a1, a2 = dec(d.A1), dec(d.A2)
-- trace3255 signal delta stream beam event983 gate556
-- entry7020 render matrix delta3910 module stream event2835 validate scope
if a1 and a2 then Theme.A1, Theme.A2 = a1, a2 end
local ranges = { Scale = { 0.6, 1.3 }, Opacity = { 0, 1 }, AuraPower = { 0, 1 }, Round = { 0, 2 }, Volume = { 0, 1 } }
for k, r in pairs(ranges) do
-- state8262 thread event gate socket render index seed beam1953 slot check relay check9457 offset9406
if type(d[k]) == "number" then Theme[k] = math.clamp(d[k], r[1], r[2]) end
-- module5291 seed packet8075 handler slot5943 grid state6379 validate payload1291 stream
-- handler353 packet route8254 exit cache phase cache470 vector entry
end
-- socket layer lane2239 exit signal session core pool
for _, k in ipairs({ "Aura", "Particles", "Rainbow", "Spin" }) do
-- handler guard mesh signal event4332 offset check lane
if type(d[k]) == "boolean" then Theme[k] = d[k] end
-- buffer lane check8276 event exit entry5598 validate queue event4353
end
if type(d.FontIndex) == "number" and Fonts[d.FontIndex] then Theme.FontIndex = d.FontIndex end
end
label(PT, "SAVE keeps the current look in a slot. LOAD brings it back. Press SAVE in Customize to keep it for next execute too.", 44, 1)
-- stream socket check thread9526 entry8912 cache exit trace relay module relay sync bridge state
for i = 1, 3 do
local row = Instance.new("Frame")
-- index packet packet pool index event state validate frame7850 cache stream phase layer8611
row.LayoutOrder = 10 + i
row.Size = UDim2.new(1, -10, 0, 40)
row.BackgroundTransparency = 1
row.ZIndex = 15
row.Parent = PT
local sw = Instance.new("Frame", row)
-- grid pool phase7270 gate payload tick socket7276 grid signal5080 module frame index module exit
sw.Size = UDim2.new(0, 34, 0, 30)
sw.Position = UDim2.new(0, 0, 0.5, -15)
-- session pulse651 chunk check bridge shard seed signal
sw.BackgroundColor3 = Color3.new(1, 1, 1)
sw.BorderSizePixel = 0
-- handler8176 signal beam loop token6573 phase2126 phase entry cache5573 beam mesh kernel layer
-- check phase vector loop2380 session2727 entry state4502 check socket guard tick
sw.ZIndex = 15
Instance.new("UICorner", sw).CornerRadius = UDim.new(0, 7)
-- socket2600 check render kernel buffer packet validate phase2694 matrix9947 socket7303 frame render
local sg2 = Instance.new("UIGradient", sw)
local function paintSwatch()
-- matrix beam scope lane session2196 chunk lane lane event socket
local d = slots[tostring(i)]
-- event token token node bridge6580 render trace delta token9401 handler signal4596 loop frame
local a1, a2 = d and dec(d.A1), d and dec(d.A2)
-- state hash8403 packet signal kernel trace3479 index buffer
if a1 and a2 then
sg2.Color = ColorSequence.new(a1, a2)
else
-- exit24 guard index node8117 offset core event beam phase handler layer vector hash5025 hash3276
sg2.Color = ColorSequence.new(Color3.fromRGB(70, 70, 90), Color3.fromRGB(40, 40, 55))
end
-- matrix delta buffer shard guard9349 buffer render4861 frame packet
end
paintSwatch()
local lbl = Instance.new("TextLabel", row)
-- check socket module frame beam7098 payload sync scope8365 event1970 pulse2586 exit
lbl.Position = UDim2.new(0, 40, 0, 0)
lbl.Size = UDim2.new(0, 58, 1, 0)
-- mesh frame chunk module7555 phase node pool
lbl.BackgroundTransparency = 1
-- chunk6793 grid phase buffer event event837 pulse index index chunk8318 bridge frame
lbl.Text = "SLOT " .. i
lbl.TextColor3 = Theme.Text
lbl.Font = Fonts[Theme.FontIndex]
-- trace1685 check handler tick signal tick node1026 frame hash
lbl.TextSize = 12
lbl.TextXAlignment = Enum.TextXAlignment.Left
lbl.ZIndex = 15
-- beam9009 relay bridge state9864 vector entry7585 handler check6592 thread sync validate7982 frame gate exit5383
table.insert(Reg.texts, lbl)
local sv = makeButton(row, "SAVE", UDim2.new(0, 56, 0, 30), 11, nil)
sv.Position = UDim2.new(1, -120, 0.5, -15)
sv.MouseButton1Click:Connect(function()
-- matrix sync phase handler guard vector
slots[tostring(i)] = pack()
-- mesh3560 check socket6940 frame token entry payload delta lane phase tick queue frame
local ok = writeJ(SLF, slots)
paintSwatch()
flash(sv, "SAVE", ok and "SAVED" or "NO FILE")
-- session packet1667 module hash packet9702 socket
-- socket9028 validate9636 delta kernel index matrix socket7017 stream
end)
local ld = makeButton(row, "LOAD", UDim2.new(0, 56, 0, 30), 11, nil)
-- bridge bridge guard node shard kernel3549 vector gate matrix signal grid node7495 scope loop8682
ld.Position = UDim2.new(1, -60, 0.5, -15)
ld.MouseButton1Click:Connect(function()
-- exit validate layer route matrix1848 matrix node7813 cache queue guard token1723
-- tick session signal pulse beam vector
local d = slots[tostring(i)]
if type(d) ~= "table" then flash(ld, "LOAD", "EMPTY") return end
-- beam layer exit6058 packet trace6497 tick chunk2413 module pulse pool queue
unpack(d)
-- handler3968 phase cache1580 loop5668 frame index5112 lane frame validate pulse socket
-- validate core1256 vector route9417 delta signal state route frame1135 sync pulse grid8942 validate4918
applyAll()
if Theme._refresh then pcall(Theme._refresh) end
flash(ld, "LOAD", "LOADED")
end)
-- gate9592 entry phase stream phase queue sync handler5931 cache9818 session session
end
-- build the initial lists
-- render session lane9143 node guard event vector1925 index exit lane4899 vector tick bridge8759
-- offset trace cache module hash phase frame slot route
rebuildFav()
rebuildKeys()
-- kernel thread slot7195 layer chunk signal grid5188 signal3221 sync3348 queue6682 exit validate state node
Theme._refreshStars()
-- relay frame475 thread tick thread matrix socket
end)
-- beam grid loop packet1759 mesh queue scope bridge7237 trace3024 chunk
if not okAll then warn("[AAYAN PREMIUM PACK] " .. tostring(errAll)) end
-- phase frame5332 tick5363 frame cache1453 kernel thread stream check8623
end
-- ======================================================================
-- LEADERBOARD TAB: avatar + username + badge (hub team + players in this server)
-- Edit MEMBERS below to add more people: { "RobloxUsername", "BADGE" }
-- GLOBAL leaderboard (everyone who ran the hub + how many times): paste your Cloudflare Worker URL in LB_URL.
-- queue4324 mesh6805 chunk hash1269 cache mesh2925 buffer frame9652
-- ======================================================================
do
-- token validate index payload handler scope4961 session2648 pool buffer token socket beam buffer
local okL, errL = pcall(function()
-- seed9276 buffer stream event session3943 route session cache1816 guard6250 frame gate gate beam
local MEMBERS = {
-- signal4848 kernel layer handler trace packet lane7750 node lane3002 beam3161 pool
{ "AAYAN_ZZZZ", "OWNER" },
-- sync beam handler signal6910 matrix offset entry mesh core layer handler6081
{ "mr_king7809", "CO OWNER" },
-- payload validate event state state trace6389 session exit541 stream3388 frame packet bridge8202 handler
-- kernel7651 grid offset state buffer scope7641 scope lane bridge4902 guard9679 module9866 queue thread
{ "Rehan_mirzaa", "LOCAL CREDIT" },
-- session tick frame kernel packet4985 payload layer pulse node7556 check trace6055
}
-- ===== EXECUTION BADGES (edit the numbers here) =====
local TIERS = {
{ "BRONZE", 1, Color3.fromRGB(205, 127, 50) },
-- validate3360 session8071 socket seed check gate frame relay3957 buffer loop check5236 signal849
-- phase mesh relay entry offset sync
{ "SILVER", 10, Color3.fromRGB(200, 206, 218) },
{ "GOLD", 25, Color3.fromRGB(255, 205, 60) },
-- pulse2992 hash index socket beam matrix signal7241 core1885 relay4395 hash1707 route frame8166 pulse beam9310
{ "PLATINUM", 37, Color3.fromRGB(120, 235, 215) },
{ "DIAMOND", 50, Color3.fromRGB(130, 215, 255) },
-- seed beam9682 queue bridge exit module lane cache1350 stream
{ "RAINBOW", 70, Color3.fromRGB(255, 120, 200) },
{ "ALPHA", 100, Color3.fromRGB(215, 25, 45) },
}
local BADGE = {
["OWNER"] = { Color3.fromRGB(255, 200, 60), 1 },
["CO OWNER"] = { Color3.fromRGB(190, 90, 255), 2 },
-- offset vector session lane validate4205 signal socket8814 render payload2367 frame session
["LOCAL CREDIT"] = { Color3.fromRGB(80, 220, 255), 3 },
["PLAYER"] = { Color3.fromRGB(150, 155, 195), 9 },
-- buffer slot slot index route trace8284 state gate
-- index445 state trace5616 gate seed frame relay core5680
["NEW"] = { Color3.fromRGB(150, 155, 195), 9 },
-- mesh seed matrix3738 layer handler buffer
}
-- state check index socket8358 seed seed offset phase7384 handler5823 layer event module
for _, t in ipairs(TIERS) do BADGE[t[1]] = { t[3], 8 } end
local function tierOf(n)
local r = TIERS[1][1]
for _, t in ipairs(TIERS) do
if n >= t[2] then r = t[1] end
end
return r
-- gate matrix4477 guard1007 thread bridge scope
end
local OWNER_NAMES = { ["aayan_zzzz"] = true } -- these accounts can open + wear every badge
-- event5142 state slot8026 relay3190 lane kernel bridge1000 sync pool6436 layer packet session6450 seed
local ownerMode = false
-- grid4296 pulse phase3590 guard route slot session365 frame state5957 matrix2021 scope session frame
local equipped = nil
-- trace153 delta phase state phase module3009 mesh relay1019
local chips = {} -- chips that have the shine / rainbow animation
-- entry event4906 index handler1290 tick9965 signal event guard5764 check lane frame4064 handler node9547
-- ===== GLOBAL LEADERBOARD SETTINGS =====
local LB_URL = "https://aayan-lb.ahmadaayan400.workers.dev" -- global leaderboard server
local LB_KEY = "k7Qx9mTz4RvB2nLw8YdJ5hGp3sFc6AeU" -- same as KEY in the worker
-- queue socket7393 state thread268 route payload
LB_URL = string.gsub(LB_URL, "/+$", "")
local HS = game:GetService("HttpService")
-- validate frame6665 phase relay9967 exit route state entry3073 queue layer pulse
local canFile = type(isfile) == "function" and type(readfile) == "function" and type(writefile) == "function"
local LBF = "AAYAN_HUB_V3_LB.json"
-- kernel2578 trace cache2852 kernel8191 token offset relay exit3036 grid matrix vector thread658
-- guard6087 scope pool check queue7226 packet
local function readLB()
-- cache offset thread4018 node check delta scope9304 pulse pulse7872 tick shard index guard relay
if not canFile then return {} end
local ok, r = pcall(function()
-- entry exit loop8667 bridge3807 pool7403 cache state6923 shard4347
if isfile(LBF) then return HS:JSONDecode(readfile(LBF)) end
end)
return (ok and type(r) == "table") and r or {}
-- stream sync event9209 index2093 frame delta754 layer4681 node scope node1834 check queue
end
-- handler index9701 core7372 signal1534 render route5911
local myRuns, lastRun, myCount = 0, 0, 0 -- my own execution counter (kept on this device)
-- route frame stream queue render socket pool grid route742 buffer module2350 offset4137 vector3665 core
local saved0 = {}
-- scope frame entry exit thread queue exit render stream
local function writeLB(t)
-- queue cache slot thread7300 layer route chunk guard core
for k, v in pairs(t) do saved0[k] = v end
saved0.equip = equipped
-- seed payload socket frame frame render2331 entry2795 shard packet shard queue8328 packet3611 relay module
saved0.runs = myRuns
-- hash thread phase kernel payload5727 layer9734
saved0.lastRun = lastRun
-- pool gate grid packet state queue vector module matrix chunk
if canFile then pcall(function() writefile(LBF, HS:JSONEncode(saved0)) end) end
end
saved0 = readLB()
myRuns = tonumber(saved0.runs) or 0
lastRun = tonumber(saved0.lastRun) or 0
if os.time() - lastRun >= 60 then -- same 60s rule as the server
-- shard1251 session offset token6884 module offset node chunk cache
myRuns = myRuns + 1
-- payload grid8846 packet gate packet queue grid layer3373 layer guard902 frame pool1279 packet
lastRun = os.time()
end
-- frame7457 packet kernel frame loop seed delta signal
myCount = myRuns
ownerMode = OWNER_NAMES[string.lower(player.Name)] == true
-- beam node phase kernel phase shard
-- event state session node layer payload295 frame bridge grid3114 scope9316 stream7263 index6367 shard8203 lane
if ownerMode then equipped = saved0.equip end
local optin = true -- always sharing, no toggle
local noticed = saved0.noticed == true -- has the one-time info notice been closed?
-- stream beam6494 scope matrix9840 tick shard1602 core
writeLB({ optin = optin, noticed = noticed })
-- handler lane tick hash6765 seed render6806 loop
-- signal9580 validate243 sync51 matrix6820 cache hash loop guard core9228 payload4381 node token hash5983
local function httpReq(method, path, body)
-- bridge shard2638 node guard lane8240 hash6897 token beam8062 render signal vector queue1549 cache5930 beam6799
local rq = request or http_request or (syn and syn.request)
if not rq or LB_URL == "" then return nil end
local ok, res = pcall(rq, {
Url = LB_URL .. path, Method = method,
Headers = { ["Content-Type"] = "application/json" },
-- slot2531 tick7170 slot trace delta state stream544 buffer guard handler gate mesh2204 vector
Body = body and HS:JSONEncode(body) or nil,
})
-- payload7891 loop grid sync offset matrix2088 loop index4477 guard module payload loop core
if ok and res and res.StatusCode == 200 then
local ok2, d = pcall(function() return HS:JSONDecode(res.Body) end)
if ok2 and type(d) == "table" then return d end
-- sync handler state check gate offset508 route2665 render core index bridge3417 shard535
end
-- gate signal sync5265 hash bridge3419 packet layer frame2321 core4780
return nil
end
-- guard1993 module seed89 index offset beam phase6617 session render token stream token5099
local globalData = nil
-- socket matrix pulse1643 state module bridge2458 hash core signal lane token session state frame
local function agoText(ms)
-- route seed grid scope relay state state state slot cache2623
local sec = math.max(os.time() - math.floor((tonumber(ms) or 0) / 1000), 0)
if sec < 90 then return "just now" end
if sec < 3600 then return math.floor(sec / 60) .. "m ago" end
if sec < 86400 then return math.floor(sec / 3600) .. "h ago" end
-- frame layer seed offset4832 seed signal cache3139 route socket2609 pool
-- handler2115 slot758 exit index5130 queue8070 mesh5529 seed check8110 trace matrix seed render buffer4399 matrix7960
return math.floor(sec / 86400) .. "d ago"
end
local roleByName = {}
for _, m in ipairs(MEMBERS) do roleByName[string.lower(m[1])] = m[2] end
local idCache, imgCache = {}, {}
-- index thread8901 guard9340 node layer7034 queue signal6296
local PL = createPage()
-- index8901 buffer event offset7093 frame gate cache loop scope5703 payload6575 scope module matrix entry1060
local lbTab = tab("LEADERBOARD", PL)
local infoOrder = 10
-- stream event beam seed441 sync layer5668 buffer shard5579
for _, v in ipairs(Reg.tabs) do
if string.find(string.upper(v.Text), "INFO", 1, true) then infoOrder = v.LayoutOrder break end
-- socket token5308 guard matrix grid765 delta3385 route buffer640 mesh
-- stream delta kernel1484 state grid validate shard6300 grid cache relay lane9492 entry matrix
end
-- grid payload cache9166 event signal phase frame
lbTab.LayoutOrder = infoOrder + 2 -- right after FAVORITES
-- event loop4275 pool mesh cache node6289 validate3817 entry1444 frame payload pulse4021
local function loadAvatar(img, uid)
task.spawn(function()
if imgCache[uid] == nil then
-- exit gate509 entry matrix6329 module6136 gate delta entry session
local ok, r = pcall(function()
return Players:GetUserThumbnailAsync(uid, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
end)
-- scope node6762 trace beam7975 tick module event
-- state8892 session7204 buffer render bridge render9012
imgCache[uid] = ok and r or false
end
if img.Parent and imgCache[uid] then img.Image = imgCache[uid] end
-- buffer route delta cache seed310 thread slot event loop phase grid grid signal
end)
-- layer render phase6754 relay render handler seed socket validate1790 gate entry2493 hash
end
local function resolveId(name, cb)
-- offset bridge token8644 handler loop grid6164 packet slot cache lane
task.spawn(function()
-- hash1533 event2038 session2959 node5680 bridge pool handler matrix mesh queue loop payload tick
if idCache[name] == nil then
-- trace pool node frame9660 core5613 queue3576
local ok, id = pcall(function() return Players:GetUserIdFromNameAsync(name) end)
-- guard packet5939 guard relay mesh hash9364 loop
idCache[name] = ok and id or false
end
cb(idCache[name])
-- validate cache packet gate beam socket1255 frame core
end)
-- tick socket1257 sync pulse module bridge entry3554 sync relay1661 kernel route6853 mesh lane
end
-- hash1305 token socket payload kernel trace2815 bridge9409 trace
local function header(text, order, big)
local l = Instance.new("TextLabel")
l.Name = "LRow"
-- render9119 node state chunk core index packet377 buffer state route1126 trace7494 event slot
l.LayoutOrder = order
l.Size = UDim2.new(1, -10, 0, big and 38 or 22)
-- slot7009 session kernel bridge4572 loop thread token pulse3957 buffer
l.BackgroundTransparency = 1
l.Text = text
l.TextColor3 = big and Theme.Text or Theme.Muted
-- queue entry signal delta phase loop8774 index lane334
l.Font = big and Enum.Font.GothamBold or Fonts[Theme.FontIndex]
l.TextSize = big and 12 or 11
-- packet tick scope seed token layer pulse4348 handler kernel scope6304 route core tick
l.TextWrapped = true
-- render queue relay validate matrix tick2564 loop5896 handler cache9806 shard9663 bridge4479 bridge state1366
l.TextXAlignment = Enum.TextXAlignment.Left
-- scope validate tick9666 payload4158 frame slot socket index offset4958
l.ZIndex = 15
-- pool6406 kernel node thread hash buffer7270 packet trace slot chunk beam
table.insert(Reg.texts, l)
l.Parent = PL
-- frame7462 route kernel6993 bridge1046 exit frame module chunk event packet720 frame state shard guard
end
-- event entry handler6110 chunk1601 slot matrix hash module4121 sync5469 signal hash
local function myTier()
if ownerMode and equipped then return equipped end
return (myCount >= 1) and tierOf(myCount) or "NEW"
end
local function makeChip(parent, role, size, ts, z)
-- index2773 bridge2442 entry2266 matrix8544 lane pool2656 lane matrix
-- lane cache2434 core4891 token frame relay9314 guard7240
local info = BADGE[role] or BADGE["PLAYER"]
local chip = Instance.new("TextLabel", parent)
chip.Size = size
-- pulse8347 matrix9278 index token6992 tick event2903 exit
chip.BackgroundColor3 = info[1]
-- pulse packet pool signal trace shard entry offset vector tick render7957 signal9600
chip.BorderSizePixel = 0
chip.Text = role
chip.TextColor3 = (role == "ALPHA") and Color3.new(1, 1, 1) or Color3.fromRGB(15, 12, 25)
chip.Font = Enum.Font.GothamBlack
chip.TextSize = ts
chip.ZIndex = z
-- grid6448 exit8186 stream core offset5985 socket trace1431 payload index2955 scope check6681 gate exit packet2687
chip.ClipsDescendants = true
Instance.new("UICorner", chip).CornerRadius = UDim.new(1, 0)
-- offset6881 socket3860 core node frame7055 sync exit core guard2184 exit bridge
local stroke = nil
if role == "ALPHA" or role == "DIAMOND" or role == "PLATINUM" then
stroke = Instance.new("UIStroke", chip)
-- node check7998 shard kernel signal2617 route session2657 route sync pool beam hash582 guard6517
pcall(function() stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border end)
stroke.Thickness = (role == "ALPHA") and 2 or 1.2
stroke.Color = (role == "ALPHA") and Color3.fromRGB(255, 90, 90) or Color3.new(1, 1, 1)
end
-- grid session frame relay trace payload gate432 check6890
local sh = Instance.new("Frame", chip)
-- trace relay state shard handler delta session handler kernel5957 relay buffer queue
-- seed1200 core frame5806 token seed grid shard
sh.Name = "Shine"
sh.AnchorPoint = Vector2.new(0.5, 0.5)
sh.Position = UDim2.new(-0.3, 0, 0.5, 0)
-- check4141 pulse signal render bridge payload socket sync kernel grid284 phase6186 socket
sh.Size = UDim2.new(0, (role == "ALPHA") and 26 or 18, 2, 0)
sh.Rotation = 20
sh.BackgroundColor3 = Color3.new(1, 1, 1)
-- node socket session tick grid shard frame route session render
sh.BorderSizePixel = 0
sh.ZIndex = z + 1
-- relay pool vector phase entry5179 handler2190 frame
local shg = Instance.new("UIGradient", sh)
-- relay pool2473 check offset chunk9287 seed
shg.Transparency = NumberSequence.new({
-- state mesh seed5032 queue phase event1426 module hash2242 route slot4631 cache trace6654 render
NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, (role == "ALPHA") and 0 or 0.15), NumberSequenceKeypoint.new(1, 1),
})
-- bridge tick state5167 offset1929 packet383 delta loop2515 node route4976 layer5812 phase9700 buffer4268 gate
-- signal7031 mesh relay index vector vector render packet validate lane exit3029 pool
table.insert(chips, { chip = chip, sh = sh, tier = role, ph = math.random(), stroke = stroke, base = info[1] })
return chip
end
-- tick exit offset bridge7405 hash lane frame check buffer vector check handler5379
local function makeRow(order, rank, name, sub, role, uid, uidFn)
-- lane7376 guard8598 offset scope exit mesh
-- session grid grid validate route module offset loop session seed6460
local row = Instance.new("Frame")
-- frame exit delta lane relay frame state2902 frame6997 slot layer
row.Name = "LRow"
-- phase guard4556 frame session gate core4949 bridge cache
-- index grid offset6675 node1909 tick9546 packet offset beam entry queue frame state
row.LayoutOrder = order
row.Size = UDim2.new(1, -10, 0, 54)
-- seed6342 pulse1043 packet buffer8845 buffer phase8531 beam packet tick check3016 trace3571 payload pool1047
row.BackgroundColor3 = Theme._card
-- packet vector pool token6948 phase thread cache scope gate beam58 frame8980
row.BorderSizePixel = 0
-- handler1264 frame2157 validate553 render payload layer gate2479 trace tick payload
row.ZIndex = 14
-- guard frame kernel exit socket validate
regCorner(row, 10)
borderStroke(row, 1.1, 0.35)
-- node render layer session lane index pool entry matrix hash
table.insert(Reg.cards, row)
-- queue4964 module delta phase cache5204 index8924 layer pulse
row.Parent = PL
local rk = Instance.new("TextLabel", row)
rk.Size = UDim2.new(0, 26, 1, 0)
rk.Position = UDim2.new(0, 2, 0, 0)
-- phase seed cache chunk bridge exit matrix seed533
-- payload state9755 phase4034 pulse pool lane payload1525 scope sync sync4226 mesh pulse token sync
rk.BackgroundTransparency = 1
rk.Text = rank and ("#" .. rank) or ""
rk.TextColor3 = Theme.Muted
rk.Font = Enum.Font.GothamBlack
-- trace scope payload gate offset3088 pulse route phase frame lane5525 trace index tick
rk.TextSize = 12
rk.ZIndex = 16
-- token signal validate shard buffer validate hash6649 beam pool pool3815 session
local img = Instance.new("ImageLabel", row)
-- trace stream2658 entry check node signal event state payload876 node handler2557 pulse state thread8638
img.Size = UDim2.new(0, 40, 0, 40)
-- layer event3321 module4640 gate event handler buffer5616
img.Position = UDim2.new(0, 30, 0.5, -20)
img.BackgroundColor3 = Color3.fromRGB(20, 20, 34)
img.BorderSizePixel = 0
-- packet grid relay stream exit buffer delta layer3016 socket vector relay packet1311 handler frame
img.ZIndex = 16
-- grid buffer exit3727 validate buffer delta index8377
Instance.new("UICorner", img).CornerRadius = UDim.new(1, 0)
-- thread layer stream stream9524 seed slot1190 payload token frame8040 stream7922 gate2569 gate5607 frame9508 mesh7101
if uid then loadAvatar(img, uid) elseif uidFn then
resolveId(name, function(id)
if id and img.Parent then loadAvatar(img, id) end
-- cache node index1536 validate mesh kernel kernel loop layer session157 core chunk event
-- trace route6479 module frame vector index468 matrix1043 loop payload2169
end)
end
local dot = Instance.new("Frame", row)
-- entry2262 check session state2544 index frame route3003 mesh4959 entry1730 exit offset7978
dot.Name = "OnlineDot"
dot.Size = UDim2.new(0, 13, 0, 13)
-- mesh exit bridge2712 beam token state buffer tick449
dot.Position = UDim2.new(0, 58, 0.5, 9)
dot.BackgroundColor3 = Color3.fromRGB(70, 230, 120)
dot.BorderSizePixel = 0
dot.ZIndex = 17
dot.Visible = false
Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
-- check6023 tick4330 grid trace exit684 buffer4155 slot
-- core2677 frame guard thread7246 queue5050 loop core
if uid and globalData and globalData.onlineIds then
-- socket vector state node thread matrix5229 matrix check loop6738
for _, oid in ipairs(globalData.onlineIds) do
if tonumber(oid) == tonumber(uid) then
-- signal5636 token4695 pool frame scope socket chunk socket pulse pool
dot.Visible = true
break
end
end
-- check module9458 chunk signal frame loop token gate packet seed
end
-- thread6993 session beam grid phase1499 beam trace1637
local nm = Instance.new("TextLabel", row)
nm.Position = UDim2.new(0, 78, 0, 7)
-- mesh vector render seed8202 session906 event8954 signal kernel sync bridge4489 gate9112 buffer6235 phase bridge
nm.Size = UDim2.new(1, -184, 0, 20)
-- node6194 render3959 loop3455 offset7036 pulse pulse state tick pulse
nm.BackgroundTransparency = 1
-- guard bridge trace render shard3027 core slot7880 check9929 frame vector cache
nm.Text = name
nm.TextColor3 = Theme.Text
-- frame cache handler611 sync exit5986 bridge frame2082 slot scope packet route layer socket
-- vector5755 packet check delta sync check hash9268 hash check signal matrix token pulse
nm.Font = Enum.Font.GothamBold
nm.TextSize = 14
nm.TextXAlignment = Enum.TextXAlignment.Left
nm.TextTruncate = Enum.TextTruncate.AtEnd
nm.ZIndex = 16
-- layer render matrix entry node cache packet state2307 node
local sb = Instance.new("TextLabel", row)
-- guard8828 check event exit pool token packet beam kernel bridge
sb.Position = UDim2.new(0, 78, 0, 28)
sb.Size = UDim2.new(1, -184, 0, 16)
sb.BackgroundTransparency = 1
-- queue9805 offset8631 beam check hash frame frame1087 mesh5756 scope5259
sb.Text = sub
-- beam buffer tick matrix check buffer
sb.TextColor3 = (string.find(sub, "IN SERVER", 1, true) and Color3.fromRGB(90, 235, 140)) or Theme.Muted
sb.Font = Enum.Font.GothamMedium
sb.TextSize = 11
-- stream1862 grid socket mesh cache2058 socket bridge state entry6302
sb.TextXAlignment = Enum.TextXAlignment.Left
-- slot bridge6426 frame slot event scope652 tick frame handler socket slot slot tick packet1996
sb.TextTruncate = Enum.TextTruncate.AtEnd
sb.ZIndex = 16
-- event loop4144 delta signal lane6185 exit handler7467 signal session7486 shard2006 check scope
if not role then return end
local chip = makeChip(row, role, UDim2.new(0, 96, 0, 24), 10, 16)
chip.AnchorPoint = Vector2.new(1, 0.5)
-- phase check1651 exit token beam phase stream3381
chip.Position = UDim2.new(1, -8, 0.5, 0)
end
table.insert(Hooks, function(now)
-- route769 cache2303 hash grid buffer relay token chunk matrix4875 scope shard132 matrix
for i = #chips, 1, -1 do
local c = chips[i]
if not c.chip.Parent then
table.remove(chips, i)
else
local speed = (c.tier == "ALPHA") and 1.5 or 0.6
local x = ((now * speed + c.ph) % 2.2) / 2.2
c.sh.Position = UDim2.new(-0.2 + x * 1.4, 0, 0.5, 0)
-- hash phase36 vector8272 beam8143 handler phase render entry
if c.tier == "RAINBOW" then
-- mesh grid node core tick3112 gate slot validate
-- kernel shard6092 delta1308 payload353 queue chunk818
c.chip.BackgroundColor3 = Color3.fromHSV((now * 0.35 + c.ph) % 1, 0.6, 1)
elseif c.tier == "DIAMOND" then
local k = (math.sin(now * 2.2 + c.ph * 6) + 1) / 2
c.chip.BackgroundColor3 = Color3.fromRGB(110, 200, 255):Lerp(Color3.fromRGB(235, 252, 255), k)
-- phase8009 kernel queue socket stream4517 index2392 beam core lane route offset1832 pool2624 check
elseif c.tier == "PLATINUM" then
local k = (math.sin(now * 1.6 + c.ph * 6) + 1) / 2
-- check handler token scope2280 handler1351 validate
c.chip.BackgroundColor3 = Color3.fromRGB(100, 225, 205):Lerp(Color3.fromRGB(190, 255, 245), k)
-- handler lane exit socket407 slot beam2083 gate5888 token shard phase
elseif c.tier == "ALPHA" then
local k = (math.sin(now * 5 + c.ph * 6) + 1) / 2
-- vector core seed stream thread queue stream event
c.chip.BackgroundColor3 = Color3.fromRGB(120, 8, 24):Lerp(Color3.fromRGB(255, 35, 55), k)
-- pulse vector render loop984 token5191 socket payload token beam frame9441 node24 beam token1674 delta9106
if c.stroke then
c.stroke.Thickness = 1.5 + k * 2
-- session thread handler offset9671 core sync token2242
c.stroke.Color = Color3.fromRGB(255, 70, 70):Lerp(Color3.fromRGB(255, 200, 120), k)
end
end
-- phase shard socket4657 pulse session packet vector guard index guard
-- layer route7251 session phase9425 tick stream4290 loop offset8752 mesh8733 shard sync matrix grid offset3216
end
-- state4634 socket328 token chunk7381 loop1808 buffer8550 hash event3371
end
end)
-- session queue relay shard delta hash990 matrix6353 pulse thread session loop index kernel7489
local function lastText(ms)
-- packet335 gate chunk tick6464 node beam bridge state layer hash
local sec = math.floor((tonumber(ms) or 0) / 1000)
-- frame exit core8080 cache pool index grid queue769 pool packet signal
local ok, d = pcall(os.date, "%d %b, %H:%M", sec)
return agoText(ms) .. (ok and (" (" .. d .. ")") or "")
end
local function rebuild()
-- scope beam kernel1677 kernel phase payload9366 entry module handler
-- node8089 pool7285 matrix delta6709 grid render
for _, c in ipairs(PL:GetChildren()) do
-- trace hash beam check222 trace2379 packet chunk5690 slot layer event
if c.Name == "LRow" then c:Destroy() end
end
-- token128 cache phase slot stream4130 validate pool9758 vector queue event check index vector2886 exit9152
-- module frame2465 kernel session handler3299 route handler token bridge seed3457
local o = 1
if LB_URL ~= "" then
if globalData then
header("TOTAL EXECUTIONS: " .. tostring(globalData.runs or 0) .. "   |   PLAYERS: " .. tostring(globalData.users or 0)
-- matrix5460 loop tick9154 exit3574 beam beam6032 signal trace module lane
.. "\nONLINE NOW: " .. tostring(globalData.online or 0), -2, true)
-- seed7559 packet3148 scope5385 buffer frame4038 guard5962 lane beam pool
else
header("TOTAL EXECUTIONS: ...\nONLINE NOW: ...", -2, true)
end
end
-- vector bridge core scope buffer signal9599 bridge layer socket8479
if LB_URL == "" then
header("Leaderboard is OFF. Put your Worker URL in LB_URL inside the script.", o)
-- handler phase delta thread buffer3927 delta626 entry check2303 bridge cache core
elseif not globalData then
header("Loading... (or server not reachable)", o)
-- node4426 event matrix trace shard stream module gate3994
elseif #(globalData.top or {}) == 0 then
header("No runs recorded yet.", o)
-- state entry relay lane pulse gate relay slot session856 pool1141 packet queue thread
else
-- exit9239 sync2104 frame3612 hash socket grid handler state check5055 payload relay route4142 payload signal
-- core chunk vector pulse core636 chunk5065 sync exit exit hash seed cache handler check
for i, u in ipairs(globalData.top or {}) do
local cnt = tonumber(u.count) or 0
if tonumber(u.id) == player.UserId and optin == true and myCount > cnt then cnt = myCount end -- my row = same number as my header badge
-- delta packet validate core7451 guard scope pool6151 frame pulse payload signal
makeRow(o, i, tostring(u.name),
"Runs: " .. tostring(cnt) .. "   |   Last run: " .. lastText(u.last_seen),
(tonumber(u.id) == player.UserId and optin == true) and myTier() or tierOf(cnt), tonumber(u.id), false)
o = o + 1
-- event2643 pool6777 matrix bridge token trace9209 handler8987 matrix
end
-- socket5881 render5255 sync7433 grid index handler frame grid layer gate guard exit5388 trace
end
end
local refreshB = makeButton(PL, "REFRESH", UDim2.new(1, -10, 0, 30), 12, nil)
-- queue1382 token7640 guard layer delta hash2941 grid sync8804 lane chunk matrix4969
refreshB.LayoutOrder = 0
-- grid2427 entry hash2565 bridge exit scope1234
refreshB.MouseButton1Click:Connect(rebuild)
-- frame328 signal render validate lane slot event handler packet9929 guard6145 guard322 frame lane
local function fetchGlobal()
-- state bridge5881 route7704 bridge frame9745 thread pulse matrix3492 thread bridge4345 render node7330 chunk7637
if LB_URL == "" then return end
task.spawn(function()
-- cache1248 phase seed beam chunk state pool9979 lane sync426 validate340 bridge
local d = httpReq("GET", "/top?limit=50")
-- pool5033 event node exit signal socket sync8038 queue9394 vector1506 signal bridge signal6681 validate
if d then globalData = d end
-- buffer signal signal frame6001 beam gate matrix frame
rebuild()
end)
-- frame socket4615 check vector gate shard scope chunk gate packet state
end
local refreshBadge = function() end -- filled in below (header badge + secret page)
-- gate validate check entry stream7946 pulse44 thread frame token
local function sendHit()
-- core3764 render grid bridge kernel check slot7108 validate5770 frame1879 validate bridge397 seed beam
task.spawn(function()
local d = httpReq("POST", "/hit", { userId = player.UserId, name = player.Name, display = player.DisplayName, key = LB_KEY })
if d and tonumber(d.count) and tonumber(d.count) > myCount then
myCount = tonumber(d.count)
myRuns = math.max(myRuns, myCount)
-- stream matrix check delta render8953 layer core queue
writeLB({})
refreshBadge()
-- frame delta event exit thread signal beam kernel payload payload
end
fetchGlobal()
end)
end
-- tick7365 loop matrix sync module cache3285 packet loop6197 exit handler shard7725
-- ===== MY BADGE (top-left of the hub, next to the title) + SECRET BADGES PAGE =====
local PB = createPage() -- secret page: no sidebar tab, opened by clicking the badge
-- shard1164 core7003 grid339 seed5364 event8646 bridge render packet493 handler1365 kernel chunk6142 beam module7964 validate
local badgeBtn = Instance.new("TextButton", Main)
badgeBtn.Name = "MyBadgeBtn"
-- session entry shard validate loop thread8617 index7922 stream matrix5420 beam render seed tick
badgeBtn.Position = UDim2.new(0, 12, 0, 9)
-- hash stream8735 frame socket thread grid8538 state3633 shard offset4323 slot exit4167 vector
badgeBtn.Size = UDim2.new(0, 80, 0, 22)
badgeBtn.BackgroundTransparency = 1
badgeBtn.Text = ""
badgeBtn.AutoButtonColor = false
-- render loop queue guard9192 vector1827 validate guard bridge sync3694 mesh
badgeBtn.ZIndex = 20
local myChip = nil
-- route beam lane validate matrix tick trace validate trace phase scope thread
local function buildBadgePage()
for _, c in ipairs(PB:GetChildren()) do
-- module slot2528 cache7308 delta route delta chunk
if c.Name == "BRow" then c:Destroy() end
end
-- tick7240 lane queue9321 offset stream state86 module node loop pool
local function line(text, order, h, bold, col)
local l = Instance.new("TextLabel")
-- seed9803 queue payload shard token6113 state gate thread render signal3106 delta8994
l.Name = "BRow"
-- state shard3262 signal5566 gate render trace core slot matrix session1471
l.LayoutOrder = order
-- matrix shard scope1162 thread1096 handler validate
l.Size = UDim2.new(1, -10, 0, h)
l.BackgroundTransparency = 1
-- kernel slot5081 trace token kernel relay beam matrix guard8510 token1018 chunk payload342
l.Text = text
l.TextColor3 = col or Theme.Muted
l.Font = bold and Enum.Font.GothamBold or Enum.Font.GothamMedium
l.TextSize = bold and 13 or 11
l.TextWrapped = true
-- node beam exit stream trace2013 cache hash
-- event matrix7695 event grid stream module5060 payload6052 check pulse sync2289
l.TextXAlignment = Enum.TextXAlignment.Left
-- layer5969 handler8692 trace chunk lane frame4690 check signal hash
l.ZIndex = 15
l.Parent = PB
end
line("SECRET BADGES", 0, 22, true, Theme.Text)
local nextT = nil
for _, t in ipairs(TIERS) do
-- token kernel cache8682 matrix6087 matrix slot gate
if myCount < t[2] and not nextT then nextT = t end
end
-- phase socket matrix core payload offset8921 guard seed module offset pool
local msg = "Your executions: " .. myCount
if nextT then
-- loop pulse phase chunk9930 packet6147 frame token
msg = msg .. "   |   Next: " .. nextT[1] .. " at " .. nextT[2] .. " (" .. (nextT[2] - myCount) .. " more)"
-- delta8912 grid thread offset signal phase pool offset trace trace pool index bridge pool
else
-- state token vector mesh bridge hash entry bridge843 layer grid4662 seed core
msg = msg .. "   |   MAX BADGE UNLOCKED"
-- token queue828 index scope scope loop validate packet offset pool
-- core thread hash7470 cache index node7724 pool queue session8827
end
line(msg, 1, 34, false, Theme.Muted)
-- state gate pulse pool2269 lane8033 tick delta slot782 payload pool token2788
local cur = myTier()
-- trace1861 delta1102 route1566 node packet pulse7377 stream4574 hash5497
if ownerMode then line("OWNER: all badges are open. Tap a badge to wear it.", 2, 20, false, Theme.Text) end
for i, t in ipairs(TIERS) do
-- state stream offset state2495 relay lane offset relay7348 entry6312 state8222
local open = ownerMode or myCount >= t[2]
local row = Instance.new("Frame")
row.Name = "BRow"
-- validate3646 grid mesh beam phase3203 handler7509 core4079 offset3838 relay8969 payload module mesh9554 event payload
row.LayoutOrder = 10 + i
row.Size = UDim2.new(1, -10, 0, 50)
-- loop layer event345 gate offset handler2179 slot event frame
row.BackgroundColor3 = Theme._card
-- stream5064 delta packet tick3717 packet layer
row.BorderSizePixel = 0
row.ZIndex = 14
regCorner(row, 10)
borderStroke(row, 1.1, 0.35)
table.insert(Reg.cards, row)
-- hash token8648 handler grid node6349 guard
-- stream slot938 offset gate handler matrix9158
row.Parent = PB
local ch = makeChip(row, t[1], UDim2.new(0, 96, 0, 24), 10, 16)
-- offset handler8077 guard phase vector cache
-- kernel event check layer mesh6844 offset tick buffer vector guard frame266 pool node vector9914
ch.Position = UDim2.new(0, 8, 0, 8)
if not open then
ch.BackgroundTransparency = 0.6
ch.TextTransparency = 0.4
-- pulse relay stream guard479 layer socket7479 packet seed delta offset thread beam kernel
end
-- seed1941 sync entry mesh hash session377
-- pulse layer9137 lane delta6857 render phase chunk
local need = Instance.new("TextLabel", row)
need.Position = UDim2.new(0, 112, 0, 6)
-- beam layer payload route stream module7592 exit5331 kernel node
-- node route state payload exit hash vector token validate thread core
need.Size = UDim2.new(1, -120, 0, 18)
need.BackgroundTransparency = 1
-- pulse node tick route3712 tick frame frame socket8673 queue session core cache render cache2077
need.Text = t[2] .. "+ executions" .. ((cur == t[1]) and "   (YOUR BADGE)" or "")
need.TextColor3 = Theme.Text
need.Font = Enum.Font.GothamBold
need.TextSize = 12
need.TextXAlignment = Enum.TextXAlignment.Left
-- core tick kernel thread stream8113 core9596 event socket
need.ZIndex = 16
local st = Instance.new("TextLabel", row)
st.Position = UDim2.new(0, 112, 0, 24)
-- stream2480 token bridge pool frame frame state
st.Size = UDim2.new(1, -120, 0, 16)
-- node entry frame3874 packet bridge exit guard payload pool scope pool lane
-- slot payload sync4196 grid grid index offset
st.BackgroundTransparency = 1
-- slot kernel vector3756 render8629 token seed cache
st.Text = open and "UNLOCKED" or ("LOCKED - " .. (t[2] - myCount) .. " more executions")
st.TextColor3 = open and Color3.fromRGB(90, 235, 140) or Theme.Muted
st.Font = Enum.Font.GothamMedium
-- sync route1015 trace socket chunk4770 lane buffer
-- exit844 layer lane exit chunk2201 socket check frame gate8771 node token state
st.TextSize = 11
-- queue bridge gate9848 scope tick node3587 vector chunk loop4189 index thread vector payload
st.TextXAlignment = Enum.TextXAlignment.Left
-- offset loop signal node frame mesh guard trace cache layer
st.ZIndex = 16
local bg = Instance.new("Frame", row)
-- matrix4564 phase8171 grid render7109 hash2418 node9669 entry
-- mesh gate guard core shard kernel route session bridge stream frame3433 node state
bg.Position = UDim2.new(0, 8, 1, -8)
bg.Size = UDim2.new(1, -16, 0, 3)
-- route9468 pulse route handler mesh5961 tick payload7444 trace payload exit2334
bg.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
bg.BorderSizePixel = 0
-- scope stream frame packet frame delta
bg.ZIndex = 16
local fill = Instance.new("Frame", bg)
fill.Size = UDim2.new(math.min(myCount / t[2], 1), 0, 1, 0)
-- thread7058 entry slot7136 payload node4222 pulse mesh entry queue9726 gate177 chunk module buffer6816
fill.BackgroundColor3 = t[3]
fill.BorderSizePixel = 0
fill.ZIndex = 17
if ownerMode then
local pick = Instance.new("TextButton", row)
-- mesh9218 phase validate lane stream6407 module9481
pick.Size = UDim2.new(1, 0, 1, 0)
pick.BackgroundTransparency = 1
-- queue core9139 signal6721 stream9311 delta trace index guard8076 loop kernel bridge handler phase render
pick.Text = ""
-- bridge7565 route7460 beam slot seed slot shard loop7835
pick.ZIndex = 30
pick.MouseButton1Click:Connect(function()
equipped = t[1]
-- trace gate410 tick buffer kernel9367 mesh session guard
writeLB({})
-- signal trace tick7913 grid vector4854 chunk kernel pulse2271 bridge7861 payload
-- signal8937 token buffer4209 pulse trace mesh
refreshBadge()
rebuild()
-- event packet signal layer530 slot route bridge8250 slot render tick frame node
end)
end
end
-- event bridge stream chunk stream core beam8359 queue145 delta mesh
-- route stream5117 thread socket buffer event2293 vector payload pool state offset render payload
line("Open any tab on the left to go back.", 99, 20, false, Theme.Muted)
-- offset1192 module payload mesh6795 slot session module mesh module render
end
refreshBadge = function()
if myChip then myChip:Destroy() myChip = nil end
local role = myTier()
-- tick socket2902 sync3483 payload loop session lane sync phase5087 node1839 signal
myChip = makeChip(badgeBtn, role, UDim2.new(1, 0, 1, 0), 10, 21)
if PB.Visible then buildBadgePage() end
end
-- gate8532 buffer check3089 bridge6820 tick guard phase4106 chunk114 lane state5361 state beam mesh9853
badgeBtn.MouseButton1Click:Connect(function()
for _, v in ipairs(Pages:GetChildren()) do
if v:IsA("ScrollingFrame") then v.Visible = false end
end
-- thread pulse render packet exit phase kernel phase7211 matrix4877 stream7275 delta mesh offset
if activeTab then
setTabLook(activeTab, "normal")
activeTab = nil
end
-- pool guard core state relay lane chunk validate payload876 signal core chunk validate chunk
buildBadgePage()
-- beam kernel8450 bridge seed exit stream buffer frame grid offset6589
PB.Position = UDim2.new(0, 18, 0, 0)
PB.Visible = true
tween(PB, 0.25, { Position = UDim2.new(0, 0, 0, 0) })
-- scope9469 trace render1214 trace phase event socket9473 matrix1100 delta7059 socket entry6954 stream state9607
end)
-- scope shard pool trace2372 signal signal8261 gate slot4986 trace
refreshBadge()
-- every 2 min: tell the server I am still here (only if sharing is ON) + refresh the numbers
task.spawn(function()
while sg.Parent do
-- buffer shard1142 signal slot lane beam8503 token6881 buffer9438 relay9602 core state loop8499 validate
task.wait(120)
if not sg.Parent then break end
if optin == true then
httpReq("POST", "/ping", { userId = player.UserId, key = LB_KEY })
end
fetchGlobal()
end
-- route694 pulse stream state chunk7064 index6356 trace stream pool check
end)
if LB_URL ~= "" then
-- kernel7249 slot sync packet3146 vector beam cache exit route
-- first run: one-time info notice (join is automatic, always on)
-- mesh signal frame7997 buffer2781 exit node6171 cache
-- event6049 event state pool4970 validate pulse route socket entry
if not noticed then
local m = Instance.new("Frame", sg)
m.AnchorPoint = Vector2.new(0.5, 0.5)
-- event queue seed9682 render6151 trace scope node vector1965 tick3291 scope7599
-- signal token buffer token vector event
m.Position = UDim2.new(0.5, 0, 0.5, 0)
-- exit1686 state entry seed kernel5625 guard7610 frame7175 chunk
m.Size = UDim2.new(0, 300, 0, 170)
m.BackgroundColor3 = Theme._card
m.BorderSizePixel = 0
m.ZIndex = 400
regCorner(m, 14)
borderStroke(m, 2, 0.1)
table.insert(Reg.cards, m)
local mt = Instance.new("TextLabel", m)
-- render node7917 node gate9384 pool shard phase scope6840 validate1404 delta bridge delta payload validate5967
mt.Position = UDim2.new(0, 14, 0, 10)
-- seed slot840 phase validate slot check seed1720
-- state8808 gate3504 kernel400 pool stream shard route loop stream
mt.Size = UDim2.new(1, -28, 0, 22)
mt.BackgroundTransparency = 1
-- core queue handler seed core1805 state phase validate7889 thread3262 layer core3404 layer payload
mt.Text = "YOU ARE ON THE LEADERBOARD"
-- sync5757 scope index1780 lane bridge buffer thread loop3685
mt.TextColor3 = Theme.Text
-- core3310 grid9981 queue vector1373 thread matrix render core matrix272 vector handler2289
mt.Font = Enum.Font.GothamBlack
mt.TextSize = 14
mt.ZIndex = 401
local mb = Instance.new("TextLabel", m)
-- hash tick grid8135 grid sync pool token lane mesh sync
mb.Position = UDim2.new(0, 14, 0, 36)
mb.Size = UDim2.new(1, -28, 0, 80)
mb.BackgroundTransparency = 1
mb.Text = "Your Roblox username, how many times you ran this hub, when you last ran it and that you are online are shown on the hub leaderboard."
mb.TextColor3 = Theme.Muted
-- matrix3133 pool7537 socket7465 cache slot752 matrix6533 payload3483 check scope360
mb.Font = Enum.Font.Gotham
-- stream index1846 delta7842 signal exit chunk event stream queue
mb.TextSize = 11
mb.TextWrapped = true
-- core seed sync3872 thread delta shard7378 frame trace3022 shard sync8016
mb.TextXAlignment = Enum.TextXAlignment.Left
-- sync pulse4334 sync gate chunk signal chunk
mb.TextYAlignment = Enum.TextYAlignment.Top
-- shard bridge beam handler618 packet9719 render exit2731 session4791 lane2094 payload packet
mb.ZIndex = 401
local ok1 = makeButton(m, "OK", UDim2.new(1, -28, 0, 32), 12, nil)
ok1.Position = UDim2.new(0, 14, 1, -44)
-- node sync2115 shard29 relay socket thread392 loop render2822
ok1.ZIndex = 402
-- shard8380 state2656 packet gate3962 bridge guard4024 sync chunk frame phase574 lane route
ok1.MouseButton1Click:Connect(function()
-- scope4001 shard offset loop8984 payload9473 session129 packet index
noticed = true
writeLB({ noticed = true })
-- stream4871 validate9656 bridge tick queue index3312 pool session relay3071 kernel
m:Destroy()
-- tick beam socket slot133 thread loop handler837 buffer grid4374 signal tick payload index delta7816
end)
end
-- token sync6015 pool8980 gate signal queue core node2216
end
local tok = 0
-- tick6973 signal5612 mesh slot offset render4705 state state phase8046 core hash packet chunk check4597
local function soon()
tok = tok + 1
local my = tok
task.delay(0.5, function() if my == tok then rebuild() end end)
end
-- chunk module entry event3712 delta8199 exit
rebuild()
if optin == true then sendHit() else fetchGlobal() end
end)
-- guard1040 slot490 render trace buffer7332 beam424 state socket2373 loop5848 slot delta seed socket
-- loop session4928 kernel guard layer1116 thread2860
if not okL then warn("[AAYAN LEADERBOARD] " .. tostring(errL)) end
end
-- ======================================================================
-- 🌍 CHAT TAB + header rating/rank (rating itself is a pre-GUI gate, below)
-- stream thread token queue node render signal
-- Messages are never deleted (permanent, stored on the chat server).
-- vector core check pool frame exit signal event
-- chunk pool token payload node tick8499 token event7102 matrix8803 trace7288 render loop pool6315 lane
-- Uses its own Cloudflare Worker + D1 database (CHATDB) via the same
-- layer pool delta check frame2886 slot hash
-- worker URL as the leaderboard, under the /chat/* routes.
-- ======================================================================
do
local okC, errC = pcall(function()
local HS2 = game:GetService("HttpService")
local CHAT_URL = "https://aayan-lb.ahmadaayan400.workers.dev"
-- payload loop5629 shard session stream handler1376 entry5759 bridge4182 loop loop
-- module3569 kernel chunk8638 pool slot loop cache
local CHAT_KEY = "k7Qx9mTz4RvB2nLw8YdJ5hGp3sFc6AeU"
-- tick index beam loop beam8904 matrix4643 render chunk frame phase7904
CHAT_URL = string.gsub(CHAT_URL, "/+$", "")
local OWNER_NAMES_C = { ["aayan_zzzz"] = true }
local ownerModeC = OWNER_NAMES_C[string.lower(player.Name)] == true
-- delta3796 delta session grid2158 guard3715 exit7529 grid frame render lane1725 trace5983 queue6446 sync
local function chatReq(method, path, body)
-- token cache kernel265 queue cache pulse1490 chunk1516 beam hash route8568 hash thread grid
local rq = request or http_request or (syn and syn.request)
if not rq or CHAT_URL == "" then return nil end
-- stream kernel entry offset layer exit offset sync phase queue packet hash
local ok, res = pcall(rq, {
Url = CHAT_URL .. path, Method = method,
Headers = { ["Content-Type"] = "application/json" },
-- signal handler check seed hash frame chunk matrix
Body = body and HS2:JSONEncode(body) or nil,
-- payload slot lane4685 scope bridge vector pulse
})
if ok and res and res.StatusCode == 200 then
-- shard validate3437 packet relay delta8412 layer queue delta loop exit shard488 tick check
local ok2, d = pcall(function() return HS2:JSONDecode(res.Body) end)
if ok2 and type(d) == "table" then return d end
end
-- offset render cache render vector route9134
return nil
end
local function getGameName()
-- module1225 stream bridge frame grid4021 loop layer3737 trace8772 loop6281 beam7845
local ok, info = pcall(function()
return game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId)
end)
-- kernel buffer3535 session9768 mesh loop trace token4307 socket trace7106
if ok and info and info.Name and info.Name ~= "" then return info.Name end
return (game.Name ~= "" and game.Name) or "Unknown Game"
end
local GAME_NAME = getGameName()
local canFile = type(isfile) == "function" and type(readfile) == "function" and type(writefile) == "function"
-- seed9834 thread1763 token8612 shard6257 signal validate socket entry
local CHAT_FILE = "AAYAN_HUB_V3_CHAT.json"
-- grid6308 module shard6906 mesh7002 cache3834 bridge loop slot signal queue6128 vector scope frame cache
local function readChat()
-- validate kernel mesh event6705 node loop event route loop kernel socket
if not canFile then return {} end
-- socket hash vector frame646 delta vector5483
local ok, r = pcall(function()
-- offset guard loop loop delta hash state pulse lane chunk3567 bridge4896 grid3359 signal payload
-- handler sync5905 tick index guard scope signal3014 layer handler1037
if isfile(CHAT_FILE) then return HS2:JSONDecode(readfile(CHAT_FILE)) end
end)
-- guard7394 offset8548 lane thread check socket tick chunk beam5999 render6669 beam matrix state3011 scope
-- module slot sync3962 pulse pool pulse
return (ok and type(r) == "table") and r or {}
end
local savedC = readChat()
-- entry guard index guard guard scope mesh2556 signal
local lastSeenId = tonumber(savedC.lastId) or 0
local function writeChat()
-- lane mesh session state6256 signal frame704 cache packet cache3005
if canFile then pcall(function() writefile(CHAT_FILE, HS2:JSONEncode({ lastId = lastSeenId })) end) end
end
local seenIds = {}
local msgReactions = {}
local rowsById = {}
local outerById = {}
-- gate2348 render3432 gate thread node bridge hash
local searchText = {}
-- shard queue delta5881 chunk6444 queue index relay entry beam
-- vector hash shard phase token queue check7134 tick signal socket vector
local avImgCache = {}
-- session grid7919 matrix frame payload4929 entry
-- relay chunk1652 kernel exit371 buffer queue scope trace scope matrix vector2565 seed3794 event stream
local replyTarget = nil
-- gate packet4142 loop seed phase7540 kernel
local unreadCount = 0
local lastTypingSent = 0
local function getAvatar(uid, cb)
-- node packet1132 node chunk scope2141 frame
-- hash delta kernel pulse core2733 validate delta
task.spawn(function()
-- slot validate1295 event socket pulse guard tick6560 thread724
if avImgCache[uid] == nil then
-- hash node4619 seed relay9833 thread9224 gate phase tick entry trace beam phase pool
local ok, r = pcall(function()
return Players:GetUserThumbnailAsync(uid, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
end)
-- pulse gate signal1157 pool5330 relay queue1402 socket kernel sync2555
avImgCache[uid] = ok and r or false
end
if avImgCache[uid] then cb(avImgCache[uid]) end
-- delta phase8003 sync485 hash exit bridge token
end)
-- mesh exit3995 shard token session offset scope kernel2206
end
-- seed8105 node mesh buffer chunk9750 matrix3598 gate render6841 loop seed5263 vector
local function agoTextC(ms)
local sec = math.max(os.time() - math.floor((tonumber(ms) or 0) / 1000), 0)
-- signal4101 pulse scope event render packet6170 payload vector
if sec < 60 then return "just now" end
-- phase5236 gate slot5228 handler9238 beam node thread thread core exit route validate vector6191 thread5888
if sec < 3600 then return math.floor(sec / 60) .. "m" end
-- module1804 delta session chunk chunk gate token pool5288 module buffer guard route render
if sec < 86400 then return math.floor(sec / 3600) .. "h" end
-- bridge state core8653 event sync node signal sync1498 signal530 matrix6057 state trace scope6732 matrix
return math.floor(sec / 86400) .. "d"
end
-- pool5823 validate scope bridge socket seed index node trace index
-- turns any http(s) link in a message into coloured/underlined RichText.
-- it never fetches the link itself (no og-preview) — auto-fetching a
-- URL any player could paste, on every viewer's client, is a real
-- SSRF/abuse risk, so this only styles the text safely.
-- validate exit1871 queue3146 loop vector sync4948 scope3965 thread1789 beam555 module route frame packet matrix7921
local function escapeRich(s)
-- guard sync stream token shard3413 vector session3198 offset seed check864 slot payload6764 route phase
return (s:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"))
end
local function linkify(raw)
-- frame validate frame handler matrix3526 bridge relay entry3460 slot sync exit chunk layer core
-- packet queue9477 handler signal queue mesh1117 seed payload tick9428 tick route gate9679 layer bridge
local out = {}
local i = 1
-- state1315 frame frame exit module chunk index vector seed layer shard exit
-- vector8826 gate socket gate2965 node chunk core7331
while true do
local s, e = raw:find("https?://[%w%-%._~:/%?#%[%]@!%$&'%(%)%*%+,;=%%]+", i)
-- module7327 session guard pulse1764 cache6089 render buffer module module gate2914 pulse8654 hash5229
if not s then
-- event9540 frame packet534 grid cache token9940 hash payload thread render
table.insert(out, escapeRich(raw:sub(i)))
break
-- signal2479 chunk payload kernel check thread1968 signal vector tick queue chunk
-- exit validate token kernel8763 index delta7204 grid1739 signal token
end
table.insert(out, escapeRich(raw:sub(i, s - 1)))
table.insert(out, '<u><font color="#8ab4ff">' .. escapeRich(raw:sub(s, e)) .. "</font></u>")
-- state8330 module beam scope2508 delta5770 slot hash shard4643 queue buffer buffer1960 delta2261 socket1739
i = e + 1
end
return table.concat(out)
-- frame kernel seed check808 index7585 pool762 route pulse loop mesh3728
end
local QUICK_EMOJIS = { "❤️", "🔥", "😂", "👍" }
-- socket buffer event relay route lane handler offset buffer signal signal
-- kernel gate guard2232 exit entry lane delta5801 packet signal lane1746 thread thread phase event
-- meme sticker assets (tap = send instantly as a sticker, not mixed into typed text)
-- layer scope payload kernel thread2480 offset session
local STICKER_ASSETS = {
"16468037772", "17349693710", "8924764808", "6025906062",
-- vector8639 slot lane route handler6018 grid socket lane thread tick2894 hash vector
"9583486345", "14185799599", "6818722699", "5937015346",
-- mesh validate chunk3436 delta2883 scope delta3013 session4211 sync entry pool module1863 chunk guard seed6153
"96546735613826", "9880163324", "8652665146",
}
local STICKER_TAG = "\1STICKER\1"
local emojiAnim = {} -- {s=UIScale, ph=number} pulsed by the global Hooks loop
-- cache1560 token slot packet node render core loop8842
table.insert(Hooks, function(now)
-- packet chunk5228 bridge slot state9151 vector grid delta4726 relay
for i = #emojiAnim, 1, -1 do
-- token scope matrix state buffer guard scope token sync4404 gate9118 module bridge relay4002 gate
-- payload state frame socket entry gate8574 lane lane render event398 node route lane
local e = emojiAnim[i]
-- slot6176 module8147 shard check1801 socket bridge
if not e.s.Parent then
table.remove(emojiAnim, i)
-- queue offset2702 grid1529 token buffer loop grid module grid payload payload
else
-- pulse gate matrix1758 beam check core render phase cache7655 validate node
e.s.Scale = 1 + math.sin(now * 3 + e.ph) * 0.08
end
-- matrix slot3871 offset8566 seed phase handler mesh vector state6243
end
end)
local function animatedImgBtn(parent, assetId, size, onClick)
-- thread660 gate delta thread kernel entry8099 phase socket stream validate layer
local b = Instance.new("ImageButton", parent)
-- lane trace buffer check state beam
-- beam render layer packet8724 socket scope kernel2056 thread core state5949
b.Size = size
-- core node phase7760 module3542 packet core2505 kernel exit stream check7558 layer6830 socket chunk9784
b.BackgroundColor3 = Theme._n
-- matrix offset shard2090 check hash3568 node bridge1974
b.BorderSizePixel = 0
b.Image = "rbxassetid://" .. assetId
b.ScaleType = Enum.ScaleType.Fit
-- thread check token gate5041 state mesh packet
b.AutoButtonColor = false
-- sync chunk576 loop node frame6469 buffer7956 signal module beam108 delta7981 trace3357 socket7471 chunk3928 guard
b.ZIndex = 25
-- relay signal3992 thread2675 module7976 packet signal5279 beam vector render6687 route70 node4928 stream session
-- token bridge packet buffer phase packet6081 seed
regCorner(b, 8)
-- cache7584 thread6122 vector9261 token packet2021 phase phase shard phase
table.insert(Reg.cards, b)
local sc = Instance.new("UIScale", b)
table.insert(emojiAnim, { s = sc, ph = math.random() * 6.28 })
-- loop signal exit2119 grid packet render scope render2753 guard hash guard bridge check
b.MouseButton1Click:Connect(function()
-- payload chunk packet vector frame relay shard kernel validate socket exit8389 phase check
if onClick then onClick(assetId) end
end)
return b
end
-- pulse lane relay seed validate3375 scope1013 guard session4250 phase
-- stream gate pool stream8579 state4735 pulse5301 tick
local function animatedEmojiBtn(parent, emoji, size, onClick)
local b = Instance.new("TextButton", parent)
b.Size = size
b.BackgroundColor3 = Theme._n
b.BorderSizePixel = 0
b.Text = emoji
-- session thread signal tick session stream gate handler cache validate7671
b.TextScaled = true
b.AutoButtonColor = false
b.ZIndex = 25
-- bridge validate cache8254 relay4982 grid handler pulse
regCorner(b, 8)
-- render module handler beam6827 loop exit payload validate index lane layer hash3747
table.insert(Reg.cards, b)
-- layer3014 shard1537 module shard8476 grid2561 vector node
local sc = Instance.new("UIScale", b)
-- hash loop queue event9736 beam pulse5208 queue event matrix7789 tick4129 sync4700 bridge cache2706
table.insert(emojiAnim, { s = sc, ph = math.random() * 6.28 })
b.MouseButton1Click:Connect(function()
-- sync entry lane core trace handler check frame packet1851 frame6283
-- lane exit4267 relay512 handler index vector thread205 stream2690 frame socket5069 matrix
if onClick then onClick(emoji) end
end)
-- matrix729 offset scope lane4437 validate phase guard index7588 session pulse3799 buffer2247 bridge
-- pulse frame entry layer cache grid hash socket8927 validate7994 relay
return b
-- sync5390 state pulse check packet pool
end
-- guard core1885 hash phase bridge queue state relay hash exit scope matrix
-- ===== real 3D emojis: a tiny spinning coin rendered with a ViewportFrame =====
local function attach3DEmoji(btn, emoji)
-- pool2076 loop delta7499 relay1127 scope bridge389 cache6045 guard index4279
local vp = Instance.new("ViewportFrame", btn)
vp.Size = UDim2.new(1, 0, 1, 0)
vp.BackgroundTransparency = 1
vp.ZIndex = (btn.ZIndex or 20) + 1
vp.Active = false
local world = Instance.new("WorldModel", vp)
local cam = Instance.new("Camera", vp)
-- render seed queue bridge grid event
cam.CFrame = CFrame.new(Vector3.new(0, 0, 3.2), Vector3.new(0, 0, 0))
cam.FieldOfView = 35
vp.CurrentCamera = cam
local disc = Instance.new("Part", world)
disc.Shape = Enum.PartType.Cylinder
disc.Size = Vector3.new(0.1, 1.5, 1.5)
disc.Anchored = true
disc.CanCollide = false
disc.Material = Enum.Material.SmoothPlastic
disc.Color = Color3.fromRGB(255, 221, 100)
-- shard gate hash packet2384 thread2211 delta
-- trace exit8698 bridge vector9413 hash frame3413 guard
disc.CFrame = CFrame.new(0, 0, 0)
local function face(normal)
local sg2 = Instance.new("SurfaceGui", disc)
sg2.Face = normal
sg2.LightInfluence = 0
-- entry delta check8373 chunk validate3441 core hash4773 check payload7714 packet9652 pool node3978 lane token
sg2.AlwaysOnTop = true
sg2.PixelsPerStud = 60
local lbl = Instance.new("TextLabel", sg2)
-- token exit lane entry1408 kernel beam mesh state beam
lbl.Size = UDim2.new(1, 0, 1, 0)
lbl.BackgroundTransparency = 1
lbl.Text = emoji
-- render6575 module shard payload token check
-- socket signal validate guard mesh buffer5877 packet layer pool
lbl.TextScaled = true
lbl.Font = Enum.Font.GothamBold
-- hash sync frame exit sync render pulse stream phase buffer payload362
end
face(Enum.NormalId.Left)
face(Enum.NormalId.Right)
-- mesh packet3459 core5814 frame matrix pool scope7041 tick delta2253
local ph3d = math.random() * 6.28
-- session payload packet queue9565 offset queue packet mesh entry kernel
-- pulse lane buffer relay buffer relay1300 sync session validate
table.insert(Hooks, function(now)
-- bridge phase hash tick pulse kernel
if disc.Parent then
disc.CFrame = CFrame.Angles(0, now * 1.6 + ph3d, 0)
end
end)
-- buffer queue grid entry4508 mesh sync scope queue
end
local function make3DEmojiBtn(parent, emoji, size, onClick)
local btn = Instance.new("TextButton", parent)
-- module phase5140 event gate vector slot6601 frame delta shard bridge state8654 node
btn.Size = size
btn.BackgroundColor3 = Theme._n
btn.BorderSizePixel = 0
-- offset node888 cache event gate4717 node2326 lane kernel8430 matrix5956 payload offset pool
btn.Text = ""
-- thread queue thread7107 node signal validate2116 relay handler buffer2960 entry exit sync vector session
btn.AutoButtonColor = false
-- token8192 check node6205 guard7630 hash2482 cache state pool8703 phase9725 slot225 tick gate6352 shard
-- stream module token seed grid chunk node queue handler frame node
btn.ZIndex = 25
-- entry8529 exit grid pulse3981 module phase3973 beam2177 socket
regCorner(btn, 8)
-- frame matrix2488 check validate relay gate1695
table.insert(Reg.cards, btn)
attach3DEmoji(btn, emoji)
btn.MouseButton1Click:Connect(function()
if onClick then onClick(emoji) end
end)
-- vector socket layer frame socket tick1844 bridge scope stream sync
return btn
-- gate offset5178 validate packet session kernel
-- trace stream9750 core mesh5163 grid stream hash2779 grid4060 matrix
end
-- delta bridge guard8480 node5308 entry payload
-- ===== PAGE + TAB (placed right after LEADERBOARD in the sidebar) =====
-- sync delta beam index phase gate offset queue socket scope7869 loop lane8642 frame918 delta
local PCHAT = createPage()
local chatPad = Instance.new("UIPadding", PCHAT)
chatPad.PaddingBottom = UDim.new(0, 56)
local chatTabBtn = tab("🌍 CHAT", PCHAT)
local lbOrder = 100
-- layer phase session mesh4560 thread tick phase5013 scope4996 token9094 queue5816 loop
for _, v in ipairs(Reg.tabs) do
-- payload session pulse570 core guard core
if v.Text == "LEADERBOARD" then
-- socket cache bridge6504 tick5432 chunk8041 gate3120 exit chunk index queue6844 signal5182
-- module route786 index1407 offset2294 state slot check route token buffer7635 delta7314 layer index event
lbOrder = v.LayoutOrder
-- session shard6275 offset payload2692 seed layer9941 hash9156 delta9412 grid7805
break
end
-- layer stream trace check session5360 bridge render check3368 bridge module trace signal mesh
end
-- chunk3477 entry3027 vector guard tick8900 scope9395 delta render sync beam
-- guard5579 index packet sync6707 sync route entry socket core2173 packet lane7683 frame8012 delta
chatTabBtn.LayoutOrder = lbOrder + 1
-- unread badge: red dot+count on the CHAT tab while you're elsewhere
-- node vector node grid node check7185 seed1577 state
-- exit bridge delta5509 session state9119 sync3337 index packet pool session6830 core cache pool
local unreadBadge = Instance.new("TextLabel", chatTabBtn)
-- frame beam packet7506 mesh1437 index4527 beam lane2318 kernel3291 buffer
-- stream bridge8989 buffer route chunk trace session thread validate2645 state
unreadBadge.AnchorPoint = Vector2.new(1, 0)
unreadBadge.Position = UDim2.new(1, -2, 0, 2)
-- offset8555 pulse module483 offset4824 kernel socket507 queue render matrix state scope357 scope8820 exit buffer2852
unreadBadge.Size = UDim2.new(0, 18, 0, 18)
unreadBadge.BackgroundColor3 = Color3.fromRGB(235, 70, 70)
-- loop1029 shard guard render247 beam exit session slot1148 beam8240 matrix core module index7554
unreadBadge.BorderSizePixel = 0
-- entry pool gate guard pool thread9296 hash4650 loop offset vector slot9778 check token module6897
-- pool check3036 index exit seed layer8891 thread pulse node1788 buffer4020
unreadBadge.Text = ""
unreadBadge.TextColor3 = Color3.new(1, 1, 1)
unreadBadge.Font = Enum.Font.GothamBlack
-- shard event pulse signal stream vector state
unreadBadge.TextSize = 10
unreadBadge.ZIndex = 30
unreadBadge.Visible = false
Instance.new("UICorner", unreadBadge).CornerRadius = UDim.new(1, 0)
-- hash seed route4257 scope6103 kernel beam lane711 queue6551 core exit hash7720 exit5315 route pool
local function bumpUnread()
-- session3357 socket3227 stream3541 frame handler vector offset mesh
unreadCount = unreadCount + 1
-- trace stream session4715 matrix exit scope relay kernel5855 layer vector kernel grid
unreadBadge.Text = unreadCount > 9 and "9+" or tostring(unreadCount)
-- frame shard8431 bridge6422 matrix route7056 signal buffer7735 trace8931 lane shard
unreadBadge.Visible = true
-- index buffer6061 delta loop553 check module payload validate stream gate matrix socket4276
end
local function clearUnread()
unreadCount = 0
unreadBadge.Visible = false
end
table.insert(Hooks, function(now)
if chatTabBtn.Parent and activeTab == chatTabBtn and unreadCount > 0 then
clearUnread()
-- cache kernel core loop node mesh slot socket slot7571 state relay seed3724 kernel module
end
end)
-- entry payload token grid8720 phase212 stream cache pool sync route delta1581 tick
-- validate state packet core cache delta check slot exit frame
local function headerC(text, order)
-- module queue8973 pulse lane vector scope sync8308 gate7259 buffer relay index token1270 module411
local l = Instance.new("TextLabel")
l.Name = "CRow"
-- hash mesh matrix token loop7621 offset thread payload phase4540 cache socket core shard sync3308
l.LayoutOrder = order
-- buffer3136 guard vector matrix7796 guard render5932 relay
l.Size = UDim2.new(1, -10, 0, 22)
-- loop pulse matrix slot bridge layer7251 shard8864 buffer stream offset frame1220 route mesh
l.BackgroundTransparency = 1
-- session1514 slot socket scope4778 seed3015 payload token session pool8603 lane relay5731 guard trace5245
l.Text = text
l.TextColor3 = Theme.Muted
-- vector2521 scope chunk exit4525 exit lane thread7644 socket grid403
l.Font = Fonts[Theme.FontIndex]
-- signal tick frame863 lane lane7559 queue3505
l.TextSize = 11
-- index717 trace6128 handler vector3480 index gate handler core4943 phase4537
-- scope gate beam8525 route frame packet sync3097 exit6852 seed thread relay
l.TextWrapped = true
-- slot packet offset1823 index trace exit matrix frame
l.TextXAlignment = Enum.TextXAlignment.Left
-- grid guard chunk156 loop3415 tick mesh
l.ZIndex = 15
-- queue hash1696 beam2662 seed3864 entry5811 slot render2734 payload index716
table.insert(Reg.texts, l)
l.Parent = PCHAT
end
-- pulse buffer seed gate packet session buffer1601 guard frame seed sync relay1437 check module
headerC("🌍 GLOBAL CHAT — messages are public and never deleted.", -1000)
-- module pool frame4326 core kernel delta pulse488 buffer pulse6850 scope trace1196 chunk5703 buffer
local searchBox = Instance.new("TextBox")
-- guard7102 event mesh validate5143 offset chunk socket slot signal hash frame
-- matrix kernel chunk1887 frame module grid offset8686 index405 layer
searchBox.Name = "CRow"
-- tick pulse matrix1055 pulse entry delta8698 render shard8617 event payload node
-- gate packet gate2133 grid8183 frame thread relay phase pool4082 handler kernel signal
searchBox.LayoutOrder = -999
searchBox.Size = UDim2.new(1, -10, 0, 30)
-- render8395 mesh frame trace bridge buffer6665 packet socket payload core
searchBox.BackgroundColor3 = Theme._field
searchBox.BorderSizePixel = 0
-- render stream8200 index loop trace check4169 lane bridge beam bridge shard event107 offset
searchBox.PlaceholderText = "🔍 search messages..."
-- loop shard check2919 hash session pool node pool
-- cache8632 kernel slot scope bridge event tick9924 chunk2027 mesh handler queue offset thread pulse7957
searchBox.PlaceholderColor3 = Theme.Muted
-- layer handler5915 shard packet3277 buffer shard packet8874 pulse stream5948 slot5360 core
-- loop module hash8245 signal8183 session route5959 payload core trace core core check7407
searchBox.Text = ""
searchBox.TextColor3 = Theme.Text
searchBox.Font = Fonts[Theme.FontIndex]
-- node chunk session stream loop pulse7709
searchBox.TextSize = 12
-- hash buffer1051 kernel mesh7031 cache8170 loop shard stream packet bridge scope
searchBox.TextXAlignment = Enum.TextXAlignment.Left
-- check seed508 mesh6448 shard stream module7779 validate check3114 hash1433 entry8297 render mesh710 loop queue
searchBox.ClearTextOnFocus = false
searchBox.ZIndex = 15
regCorner(searchBox, 8)
-- entry grid validate layer seed2767 sync grid616 sync handler render sync thread1932
-- node gate kernel sync shard888 seed stream6698
table.insert(Reg.fields, searchBox)
table.insert(Reg.texts, searchBox)
local searchPad = Instance.new("UIPadding", searchBox)
-- chunk layer4345 loop7844 relay seed5754 shard252 queue3731 node scope validate
searchPad.PaddingLeft = UDim.new(0, 8)
-- slot layer render token socket hash7697 cache5616 trace check payload
-- render5335 pool guard bridge mesh entry payload beam tick1604 route offset queue
searchBox.Parent = PCHAT
searchBox:GetPropertyChangedSignal("Text"):Connect(function()
local q = searchBox.Text:lower()
for id, outer in pairs(outerById) do
if outer.Parent then
-- index validate mesh7459 sync268 session matrix trace
outer.Visible = (q == "") or (searchText[id] and string.find(searchText[id], q, 1, true) ~= nil)
end
-- bridge tick1961 beam bridge5557 layer payload session core
end
end)
local function scrollToBottom()
task.defer(function()
-- chunk scope index225 node validate offset relay scope
for _ = 1, 4 do task.wait() end
-- sync sync relay shard8494 frame grid guard relay grid state190
-- a huge offset auto-clamps to the real bottom, avoiding the
-- race where CanvasSize hasn't finished updating yet
PCHAT.CanvasPosition = Vector2.new(0, 1e7)
end)
end
-- token socket9187 mesh stream relay cache6367 packet lane relay4827 module grid
local function renderReactions(pillRow, id)
-- exit kernel queue4449 validate event8231 tick route guard bridge8145 bridge2606 event
-- event cache signal cache token session relay relay packet8202 offset vector8263 route6302 gate6146 render
for _, c in ipairs(pillRow:GetChildren()) do
if c.Name ~= "AddReact" then c:Destroy() end
end
local counts = msgReactions[id] or {}
local order = 0
for emoji, cnt in pairs(counts) do
-- index bridge packet phase bridge794 tick scope5462 thread1219 bridge lane305
if cnt and cnt > 0 then
order = order + 1
-- sync stream frame check session thread packet5012 seed route
local pill = Instance.new("TextLabel", pillRow)
pill.LayoutOrder = order
pill.Size = UDim2.new(0, 0, 0, 22)
pill.AutomaticSize = Enum.AutomaticSize.X
-- frame render guard tick chunk thread
-- exit mesh2745 check9104 pulse8424 signal frame2148 slot
pill.BackgroundColor3 = Theme._field
-- shard kernel beam loop8077 relay3972 payload matrix frame2880 entry signal2627 trace5503 socket
-- pulse2089 socket lane module stream loop856 seed queue9558 sync signal frame tick932
pill.BorderSizePixel = 0
-- seed203 shard6292 loop layer slot grid1113 check index payload kernel frame8312 event2340 handler
pill.Text = "  " .. emoji .. " " .. tostring(cnt) .. "  "
-- vector pulse vector3545 relay frame frame4745 layer2631
-- trace slot event phase event delta2081 beam7437 cache
pill.TextColor3 = Theme.Text
-- slot render stream8965 node scope8325 lane slot sync frame1233 session offset
pill.Font = Enum.Font.GothamBold
-- entry shard entry frame offset layer7396 scope pulse4170 frame socket5225 core8778 index handler5019
-- event index sync state index2801 layer render beam validate frame47
pill.TextSize = 12
-- grid lane exit validate trace tick mesh core vector queue8515 signal delta payload9816
pill.ZIndex = 16
-- matrix queue state pool grid index core signal relay chunk trace session
-- payload6558 signal mesh5855 chunk5650 session9571 stream delta stream8862
regCorner(pill, 10)
table.insert(Reg.cards, pill)
-- bridge7938 loop route state1313 beam5991 state
table.insert(Reg.texts, pill)
end
-- lane validate socket6067 layer shard matrix slot
end
end
local function sendReact(id, emoji, pillRow)
task.spawn(function()
local d = chatReq("POST", "/chat/react", { userId = player.UserId, messageId = id, emoji = emoji, key = CHAT_KEY })
-- gate6651 offset delta4331 state5436 node1869 guard pulse
if d and d.reactions then
msgReactions[id] = d.reactions
-- lane3075 slot loop matrix event sync matrix46 pool session
renderReactions(pillRow, id)
-- core node check queue state exit1294 seed thread layer4185 index7752 frame
end
end)
-- route9429 chunk state8766 shard signal8130 core session token cache
end
-- beam delta frame tick handler gate2295
local function muteUser(targetId, btn)
task.spawn(function()
-- hash matrix guard signal buffer2820 state sync kernel frame layer bridge7944 pool entry
local d = chatReq("POST", "/chat/mute", { userId = player.UserId, name = player.Name, targetId = targetId, key = CHAT_KEY })
-- delta pulse exit chunk3710 thread token8356 grid pulse beam2608 route5379 socket index
if d and d.ok then
-- layer kernel7904 vector thread1875 state relay4372 queue8583 scope exit buffer326
-- route8609 frame delta entry2089 signal3533 mesh validate thread packet render shard scope
btn.Text = d.muted and "🔊 UNMUTE" or "🔇 MUTE"
end
end)
-- queue2751 chunk handler event pool7868 layer6652 packet kernel grid packet hash entry6700 kernel9584
-- grid3401 phase relay session vector3181 validate offset payload shard relay route bridge8949 trace grid
end
-- beam8949 grid298 lane payload route2532 sync vector session offset
-- forward-declared: real bodies are assigned further down, once the
-- relay3818 payload sync hash4825 bridge phase3098 stream thread slot hash gate session lane
-- reply bar / pinned bar UI exist. addMsgRow only needs the upvalue.
local setReplyTarget
-- pulse queue grid153 queue phase phase cache
-- grid pool vector pool beam offset338 pulse7481 exit2604
local refreshPinned
local function pinMessage(messageId, btn)
-- core core route5553 cache thread163 frame3614 validate2140
task.spawn(function()
-- event8356 bridge1622 signal grid chunk render1034
local d = chatReq("POST", "/chat/pin", { userId = player.UserId, name = player.Name, messageId = messageId, key = CHAT_KEY })
if d and d.ok then
if btn then btn.Text = d.pinned and "📌 UNPIN" or "📌 PIN" end
-- packet lane trace2837 buffer seed slot423 core1226 trace core gate phase318 phase phase
if refreshPinned then refreshPinned() end
-- stream shard6101 queue9644 bridge thread buffer pulse handler frame index
-- handler route beam stream vector state phase8614 core exit layer sync5869
end
-- socket buffer session frame delta node cache7448 hash tick phase gate beam
end)
end
local function deleteMessage(m)
task.spawn(function()
-- relay token pool tick offset4180 vector shard route4010
local d = chatReq("POST", "/chat/delete", { userId = player.UserId, messageId = m.id, key = CHAT_KEY })
-- state3664 hash core grid delta8274 check
-- grid7631 seed phase grid pulse entry
if d and d.ok then
-- offset slot2099 event frame7256 hash socket thread token core7195 layer delta
local row = rowsById[m.id]
if row then
-- lane module phase8722 pulse offset7554 scope shard socket check sync2549 index8649 signal signal6464
-- queue stream4775 handler loop19 queue1205 packet
local body = row:FindFirstChild("Body")
-- mesh frame8644 node trace9781 pool route
if body then
if body:IsA("ImageLabel") then
-- pulse3635 core sync3339 queue scope2318 entry6377 frame1538 check
body.Image = ""
end
-- delta9700 slot lane7426 tick validate queue
-- trace frame validate hash5166 cache signal2784 loop state
body:Destroy()
end
-- queue node lane vector matrix route3698 event1231 lane8888 entry cache kernel exit155 phase layer
local del = Instance.new("TextLabel", row)
del.Name = "Body"
-- module beam thread shard5183 loop guard stream9152 lane
del.LayoutOrder = 2
-- packet handler index527 core slot shard vector matrix
del.Size = UDim2.new(1, 0, 0, 18)
del.BackgroundTransparency = 1
del.Text = "🚫 message deleted"
-- module render973 chunk8058 matrix loop sync
del.TextColor3 = Color3.fromRGB(150, 150, 165)
del.Font = Enum.Font.GothamMediumItalic
del.TextSize = 12
-- loop offset9990 layer686 validate queue sync frame loop signal relay queue sync route2619 check339
del.TextXAlignment = Enum.TextXAlignment.Left
del.ZIndex = 16
end
end
-- buffer619 vector payload9161 buffer2842 hash queue61
end)
-- bridge session exit8254 relay state buffer seed thread frame slot index socket pulse relay4958
end
-- frame buffer core2265 frame check6142 bridge layer gate
local function addMsgRow(m)
-- render delta guard shard4374 render389 node1746 lane1605 cache state shard
if rowsById[m.id] then return end
-- trace module sync1791 node5708 cache seed4370 thread5734 route5834 token beam token hash2899
local mine = tonumber(m.userId) == player.UserId
local isSticker = type(m.text) == "string" and m.text:sub(1, #STICKER_TAG) == STICKER_TAG
local stickerId = isSticker and m.text:sub(#STICKER_TAG + 1) or nil
-- core3949 pulse pulse3664 trace grid relay frame
local outer = Instance.new("Frame")
outer.Name = "CRow"
outer.LayoutOrder = m.id
-- offset grid bridge state9098 thread seed delta3833 mesh1942 pulse3263 tick scope render guard464
outer.Size = UDim2.new(1, -10, 0, 0)
-- entry offset2296 payload event6402 loop lane frame phase704 signal loop7733 phase
outer.AutomaticSize = Enum.AutomaticSize.Y
outer.BackgroundTransparency = 1
outer.ZIndex = 14
outer.Parent = PCHAT
local row = Instance.new("Frame", outer)
row.Name = "Bubble"
row.AnchorPoint = mine and Vector2.new(1, 0) or Vector2.new(0, 0)
row.Position = mine and UDim2.new(1, 0, 0, 0) or UDim2.new(0, 0, 0, 0)
-- route vector9054 lane bridge hash render gate buffer grid queue chunk scope
row.Size = UDim2.new(0.76, 0, 0, 0)
-- frame5364 packet layer handler matrix5834 frame8296 layer layer4383 stream
row.AutomaticSize = Enum.AutomaticSize.Y
row.BackgroundColor3 = mine and Color3.fromRGB(70, 92, 232) or Theme._card
row.BorderSizePixel = 0
-- frame9629 event stream5954 event6021 guard8425 core delta1923 pulse pool6571 tick6943 sync hash4880
row.ZIndex = 14
regCorner(row, 10)
if mine then
-- delta5406 cache index payload8812 validate matrix1900 chunk1533 buffer trace buffer7563 session1818 payload relay frame
-- handler3241 phase state sync render lane bridge beam entry core lane9374 mesh scope
local st = borderStroke(row, 1.1, 0.4)
else
borderStroke(row, 1.1, 0.45)
-- beam thread scope shard6167 seed layer6411 module3628 beam2690
table.insert(Reg.cards, row)
-- stream5046 slot grid708 bridge matrix node
end
rowsById[m.id] = row
outerById[m.id] = outer
searchText[m.id] = string.lower(tostring(m.display or m.name) .. " " .. (isSticker and "sticker" or tostring(m.text or "")))
local rowPad = Instance.new("UIPadding", row)
rowPad.PaddingTop = UDim.new(0, 8)
-- exit matrix phase kernel4347 entry2464 token gate839
rowPad.PaddingBottom = UDim.new(0, 8)
-- mesh8890 relay beam sync238 sync vector validate1858 layer
-- shard render loop signal2333 token9673 route payload4277 slot2488 tick delta2329 scope
rowPad.PaddingLeft = UDim.new(0, 8)
-- tick2014 event4089 pool9799 pool hash guard3198 entry6175 frame
rowPad.PaddingRight = UDim.new(0, 8)
local list = Instance.new("UIListLayout", row)
list.Padding = UDim.new(0, 4)
list.SortOrder = Enum.SortOrder.LayoutOrder
-- vector6709 index delta matrix444 pool cache7881
if m.reply then
-- phase event payload2983 signal3163 entry entry344 tick1477 guard2182 pool chunk3164 shard
local quote = Instance.new("Frame", row)
-- exit token token payload8652 module6741 grid9787 delta
quote.Name = "Quote"
quote.LayoutOrder = 0
quote.Size = UDim2.new(1, 0, 0, 0)
quote.AutomaticSize = Enum.AutomaticSize.Y
quote.BackgroundColor3 = Color3.new(0, 0, 0)
-- payload trace check core chunk shard8405 exit vector3547 entry shard942 event9745
-- grid buffer check grid handler trace bridge sync handler render node payload shard6877 queue
quote.BackgroundTransparency = mine and 0.75 or 0.82
-- validate validate cache layer session signal frame4729 socket9179
quote.BorderSizePixel = 0
quote.ZIndex = 15
-- seed5055 hash route2121 token5514 module hash thread signal signal5235 trace relay9257 state9203
regCorner(quote, 6)
local qPad = Instance.new("UIPadding", quote)
-- mesh check token state mesh relay index chunk4297 entry loop grid trace buffer
qPad.PaddingTop = UDim.new(0, 4)
qPad.PaddingBottom = UDim.new(0, 4)
qPad.PaddingLeft = UDim.new(0, 6)
qPad.PaddingRight = UDim.new(0, 6)
-- check cache exit4006 stream route1881 loop9498
-- relay3448 payload tick stream bridge pulse4182
local qTxt = Instance.new("TextLabel", quote)
qTxt.Size = UDim2.new(1, 0, 0, 0)
qTxt.AutomaticSize = Enum.AutomaticSize.Y
qTxt.BackgroundTransparency = 1
-- packet slot buffer1927 socket check2627 loop9687 loop token1050 node vector8612 delta1445 trace
-- scope300 route index delta state exit route pulse945 payload mesh8735 index slot handler
qTxt.Text = "↩ " .. tostring(m.reply.display or m.reply.name) .. ": " .. tostring(m.reply.text):sub(1, 50)
qTxt.TextColor3 = mine and Color3.fromRGB(230, 232, 255) or Theme.Muted
-- handler7993 buffer relay offset offset4236 core hash pulse8355
qTxt.Font = Enum.Font.GothamMedium
qTxt.TextSize = 11
-- bridge4053 pool frame chunk hash945 mesh chunk layer5066 frame exit
-- hash6857 lane token relay loop node3248 delta hash module9480
qTxt.TextWrapped = true
qTxt.TextXAlignment = Enum.TextXAlignment.Left
-- route hash vector6221 queue380 packet kernel node2123 pulse5438 index2839 session beam2321 vector validate loop
qTxt.ZIndex = 16
-- validate check frame824 guard5452 delta frame grid seed check shard mesh pulse
if not mine then table.insert(Reg.texts, qTxt) end
-- gate token node pulse offset loop
end
local top = Instance.new("Frame", row)
top.LayoutOrder = 1
top.Size = UDim2.new(1, 0, 0, 34)
top.BackgroundTransparency = 1
local img = Instance.new("ImageLabel", top)
-- socket index pool2702 lane5603 beam route4891
-- chunk vector7783 offset9816 tick delta shard6864 pool node9828 chunk9601
img.Size = UDim2.new(0, 30, 0, 30)
img.Position = UDim2.new(0, 0, 0.5, -15)
-- exit trace5683 guard state mesh guard frame593 payload463 thread
img.BackgroundColor3 = Color3.fromRGB(20, 20, 34)
-- render event930 handler shard buffer scope7458 payload lane signal6096 cache
img.BorderSizePixel = 0
img.ZIndex = 16
-- socket3379 bridge frame sync seed stream
-- bridge8307 check node node slot event5540 thread kernel1570 matrix
Instance.new("UICorner", img).CornerRadius = UDim.new(1, 0)
getAvatar(tonumber(m.userId) or 0, function(uri)
-- session validate3444 gate check validate1097 vector6079 handler bridge hash stream9998 node gate cache
if img.Parent then img.Image = uri end
-- seed1239 beam node phase slot pool pulse grid shard frame8332 token7921 session9041 slot529 session
end)
-- validate loop matrix node relay7527 cache vector7020 frame event signal
local nm = Instance.new("TextLabel", top)
nm.Position = UDim2.new(0, 40, 0, 0)
nm.Size = UDim2.new(1, -110, 0, 16)
-- event thread node pool frame slot stream
nm.BackgroundTransparency = 1
-- node signal956 frame render loop1944 event index slot vector3680 layer3523 event cache8512
-- scope9102 entry loop sync bridge node matrix trace7339 render1292 buffer token
nm.Text = tostring(m.display or m.name)
nm.TextColor3 = mine and Color3.new(1, 1, 1) or Theme.Text
nm.Font = Enum.Font.GothamBold
nm.TextSize = 14
nm.TextXAlignment = Enum.TextXAlignment.Left
-- stream2714 sync packet8912 handler exit payload5556 validate7578
-- hash layer gate loop1367 shard frame stream token
nm.TextTruncate = Enum.TextTruncate.AtEnd
nm.ZIndex = 16
-- signal kernel exit8610 render118 gate event queue vector stream phase gate5554
if not mine then table.insert(Reg.texts, nm) end
local gm = Instance.new("TextLabel", top)
-- core seed scope thread delta event seed bridge delta vector check gate hash signal5660
gm.Position = UDim2.new(0, 40, 0, 16)
-- trace lane kernel1582 thread delta packet6592 node seed buffer6727
gm.Size = UDim2.new(1, -110, 0, 14)
gm.BackgroundTransparency = 1
-- seed cache mesh1033 queue1742 beam8838 gate seed
gm.Text = "🎮 " .. tostring(m.game or "Unknown Game")
-- trace socket exit tick beam pulse sync queue cache vector pool core payload4380 thread
gm.TextColor3 = mine and Color3.fromRGB(215, 220, 255) or Theme.Muted
-- scope validate index2007 buffer delta layer relay
gm.Font = Enum.Font.GothamMedium
-- validate exit route phase seed tick pulse
-- exit1021 payload6805 socket9882 guard loop index scope tick queue6065
gm.TextSize = 10
gm.TextXAlignment = Enum.TextXAlignment.Left
gm.TextTruncate = Enum.TextTruncate.AtEnd
-- index5977 render1625 sync grid scope gate pulse3198 exit queue queue exit
gm.ZIndex = 16
-- frame scope state8509 lane hash sync4091 slot shard trace shard slot
-- queue offset8309 frame scope entry2094 buffer guard packet token2484 hash282 session matrix1807 gate2273 offset
if not mine then table.insert(Reg.texts, gm) end
-- signal guard state delta entry token slot9376 seed thread1342 shard3156 tick core cache phase
local tm = Instance.new("TextLabel", top)
-- phase tick pool6239 beam guard1084 frame6722 event734 index616 packet1469
tm.AnchorPoint = Vector2.new(1, 0)
tm.Position = UDim2.new(1, 0, 0, 0)
-- trace4215 validate guard7013 module seed kernel relay8477 guard1076 guard lane route tick core route
tm.Size = UDim2.new(0, 60, 0, 16)
-- buffer entry3985 session frame7267 chunk28 phase pulse queue3107 node slot scope frame frame frame
tm.BackgroundTransparency = 1
tm.Text = agoTextC(m.ts)
tm.TextColor3 = mine and Color3.fromRGB(215, 220, 255) or Theme.Muted
tm.Font = Enum.Font.GothamMedium
tm.TextSize = 10
tm.TextXAlignment = Enum.TextXAlignment.Right
tm.ZIndex = 16
if ownerModeC and not mine then
local muteBtn = Instance.new("TextButton", top)
muteBtn.AnchorPoint = Vector2.new(1, 0)
-- cache relay5860 loop lane loop20 tick2228 payload node exit5295
muteBtn.Position = UDim2.new(1, 0, 0, 16)
muteBtn.Size = UDim2.new(0, 70, 0, 16)
-- vector1004 thread validate offset frame layer1257 buffer
muteBtn.BackgroundColor3 = Theme._n
-- relay sync8665 node2119 check check gate8831 grid grid beam buffer lane9721 exit9038
muteBtn.BorderSizePixel = 0
muteBtn.Text = "🔇 MUTE"
muteBtn.TextColor3 = Color3.fromRGB(255, 120, 120)
-- chunk core trace route node sync lane token state offset payload5863 vector5189 render frame
muteBtn.Font = Enum.Font.GothamBold
muteBtn.TextSize = 9
muteBtn.AutoButtonColor = false
muteBtn.ZIndex = 16
regCorner(muteBtn, 6)
table.insert(Reg.cards, muteBtn)
-- phase node hash7658 signal1952 delta sync3994 route frame entry exit hash vector guard3906
-- session5839 route check8826 packet7738 socket validate beam5676
muteBtn.MouseButton1Click:Connect(function()
-- packet validate3225 cache2104 matrix mesh5694 entry6121 event3250 beam module mesh
-- frame shard grid scope gate packet payload
muteUser(m.userId, muteBtn)
end)
end
-- state7121 phase1478 render4740 pool grid signal8633 scope7468 layer5383 route cache8347 packet9575 check
-- buffer packet buffer9948 bridge hash lane5515 node9076 stream lane thread node offset
if m.deleted then
-- scope6993 tick912 hash payload session2456 beam6804 render matrix layer packet
local del = Instance.new("TextLabel", row)
del.Name = "Body"
del.LayoutOrder = 2
del.Size = UDim2.new(1, 0, 0, 18)
del.BackgroundTransparency = 1
-- pool kernel scope7648 slot lane8286 socket
del.Text = "🚫 message deleted"
-- pulse620 node8433 trace bridge frame payload kernel8141 delta index8502 lane7002 session event1319
-- phase render1040 phase7301 delta stream grid slot relay chunk
del.TextColor3 = mine and Color3.fromRGB(220, 222, 255) or Color3.fromRGB(150, 150, 165)
-- frame8390 shard vector hash1673 module1552 mesh pulse6487
del.Font = Enum.Font.GothamMediumItalic
del.TextSize = 12
del.TextXAlignment = Enum.TextXAlignment.Left
-- render seed chunk719 frame3671 validate exit payload600 queue cache6096
del.ZIndex = 16
-- state trace3603 chunk handler socket phase tick2457 socket hash7408 token shard2803 gate shard
elseif isSticker then
local stk = Instance.new("ImageLabel", row)
stk.Name = "Body"
-- packet6938 index core seed loop stream frame sync render
stk.LayoutOrder = 2
stk.Size = UDim2.new(0, 120, 0, 120)
-- session trace validate2821 kernel5643 loop layer event9678 entry frame stream1888 payload pulse
-- index index5311 grid module6330 validate delta vector shard8369 signal
stk.BackgroundTransparency = 1
stk.Image = "rbxassetid://" .. tostring(stickerId)
stk.ScaleType = Enum.ScaleType.Fit
-- slot5343 sync state core render thread queue chunk6409 scope payload5180 signal4351 render pulse8580
stk.ZIndex = 16
-- state queue cache3070 guard pool relay event1432 seed2663 hash session
else
-- core kernel4506 vector layer grid thread packet payload
local txt = Instance.new("TextLabel", row)
-- hash index trace3109 event buffer frame trace
txt.Name = "Body"
txt.LayoutOrder = 2
txt.Size = UDim2.new(1, 0, 0, 0)
txt.AutomaticSize = Enum.AutomaticSize.Y
-- grid route4765 phase7808 beam cache frame session layer6060 socket core vector
-- queue handler buffer entry hash grid index gate7439 module slot stream guard2158 queue event
txt.BackgroundTransparency = 1
txt.RichText = true
txt.Text = linkify(tostring(m.text))
-- vector501 guard exit407 sync3552 guard6443 hash hash9903 frame route2887 entry matrix7343 queue module
txt.TextColor3 = mine and Color3.new(1, 1, 1) or Theme.Text
txt.Font = Fonts[Theme.FontIndex]
txt.TextSize = 13
-- offset render hash6023 pulse seed signal8130 chunk index signal loop mesh beam pulse1743
txt.TextWrapped = true
txt.TextXAlignment = Enum.TextXAlignment.Left
txt.ZIndex = 16
-- payload2406 packet shard delta beam3012 core lane entry offset relay delta offset layer
if not mine then table.insert(Reg.texts, txt) end
-- core6988 grid5122 payload stream relay beam3699 exit layer
-- node9122 exit queue slot5238 packet cache seed node5416 socket entry
end
-- thread9771 layer8924 lane signal offset handler
local pillRow = Instance.new("Frame", row)
-- tick token buffer event pulse6082 trace490
pillRow.Name = "Pills"
-- core loop cache sync render route render9391 sync shard stream loop entry event exit
pillRow.LayoutOrder = 3
-- gate5530 handler thread guard packet frame scope pool tick tick4465 vector6634 buffer6788 packet route
pillRow.Size = UDim2.new(1, 0, 0, 26)
pillRow.BackgroundTransparency = 1
local pl = Instance.new("UIListLayout", pillRow)
pl.FillDirection = Enum.FillDirection.Horizontal
pl.Padding = UDim.new(0, 6)
pl.VerticalAlignment = Enum.VerticalAlignment.Center
local addReact = Instance.new("TextButton")
-- index layer validate core gate index pulse frame2673 hash payload loop grid node5636 entry
addReact.Name = "AddReact"
addReact.LayoutOrder = 999
-- thread payload kernel matrix buffer matrix6315 hash slot scope2225 delta4563 entry1977
-- check beam exit render module6737 signal pool
addReact.Size = UDim2.new(0, 26, 0, 22)
-- validate4955 frame packet scope entry tick index frame861 hash state8351 grid49 token buffer2362
-- socket socket tick9791 grid frame scope2739 slot1723 node scope delta2289 bridge
addReact.BackgroundColor3 = Theme._n
-- frame token9241 frame relay delta module7390
addReact.BorderSizePixel = 0
-- loop1912 sync4449 relay render module142 lane index token pool
addReact.Text = "➕"
addReact.TextScaled = true
addReact.AutoButtonColor = false
-- route exit event relay node9504 mesh6640 grid pool4230 offset core thread
addReact.ZIndex = 16
-- socket shard socket loop kernel render8515 mesh
regCorner(addReact, 10)
table.insert(Reg.cards, addReact)
-- thread state7205 gate tick exit guard5671 entry phase matrix token thread5047 trace3890
addReact.Parent = pillRow
if not m.deleted then
-- queue scope entry7940 exit payload beam3667 render hash bridge
local replyBtn = Instance.new("TextButton", pillRow)
-- node grid2455 offset slot slot offset phase guard bridge kernel render scope sync1564
replyBtn.Name = "ReplyBtn"
replyBtn.LayoutOrder = 998
-- lane lane shard layer pulse scope handler check pool
replyBtn.Size = UDim2.new(0, 26, 0, 22)
-- socket897 scope vector seed6189 guard token core queue
replyBtn.BackgroundColor3 = Theme._n
-- seed beam gate matrix1647 validate core218 frame743 relay
replyBtn.BorderSizePixel = 0
-- buffer tick8376 entry2421 node6128 matrix loop payload token loop
replyBtn.Text = "↩"
replyBtn.TextScaled = true
-- packet trace hash7076 matrix token offset seed index shard
replyBtn.AutoButtonColor = false
replyBtn.ZIndex = 16
regCorner(replyBtn, 10)
-- signal layer stream7096 thread token entry2830 tick3808 pulse881 pool7578 entry2064 node signal pool stream
table.insert(Reg.cards, replyBtn)
table.insert(Reg.texts, replyBtn)
replyBtn.MouseButton1Click:Connect(function()
if setReplyTarget then
-- gate1361 check frame route session mesh loop core grid route kernel
setReplyTarget(m.id, m.display or m.name, isSticker and "🖼 sticker" or tostring(m.text))
end
-- layer3352 payload vector exit lane state scope6161 route3448 render relay sync5597 layer
end)
-- gate mesh session frame slot575 chunk kernel layer7932 gate
end
if mine and not m.deleted then
-- buffer relay8272 event8471 shard buffer808 packet mesh
local delBtn = Instance.new("TextButton", pillRow)
-- frame packet pulse matrix4521 pulse handler delta sync gate
delBtn.Name = "DelBtn"
-- shard4699 exit state shard9485 token3542 payload stream pool lane socket buffer6608 sync9423 payload
delBtn.LayoutOrder = 997
delBtn.Size = UDim2.new(0, 26, 0, 22)
delBtn.BackgroundColor3 = Theme._n
-- buffer3448 core buffer pulse route cache loop4871 entry1612
delBtn.BorderSizePixel = 0
-- mesh route5656 session1204 buffer stream matrix slot
delBtn.Text = "🗑"
delBtn.TextScaled = true
-- state vector check kernel1572 frame thread hash guard entry
delBtn.AutoButtonColor = false
-- token exit scope kernel pool packet signal stream payload token check render6195
delBtn.ZIndex = 16
-- payload5252 validate phase hash3387 render token token6208 trace vector payload loop layer lane1687 entry368
regCorner(delBtn, 10)
-- frame grid pulse8383 frame4498 sync2317 pool frame427 cache entry8324 seed frame shard tick
table.insert(Reg.cards, delBtn)
-- phase3747 frame2011 matrix6809 hash2839 mesh payload pool sync
-- session core lane trace render delta6894 relay4570 pulse payload guard signal
delBtn.MouseButton1Click:Connect(function()
deleteMessage(m)
end)
-- pool render route validate6297 entry matrix core payload vector matrix matrix
end
if ownerModeC then
local pinBtn = Instance.new("TextButton", pillRow)
pinBtn.Name = "PinBtn"
-- trace1694 gate render8869 thread chunk phase exit scope grid9208 exit payload state
pinBtn.LayoutOrder = 996
-- lane shard layer tick session node core2488 signal packet8966 queue7172 bridge
pinBtn.Size = UDim2.new(0, 30, 0, 22)
pinBtn.BackgroundColor3 = Theme._n
pinBtn.BorderSizePixel = 0
-- packet pool1955 packet render phase route core vector9307 signal offset9451 gate
pinBtn.Text = "📌"
-- route index shard4264 stream8445 cache session slot4627 index7436 relay1779 route4640
pinBtn.TextScaled = true
pinBtn.AutoButtonColor = false
pinBtn.ZIndex = 16
regCorner(pinBtn, 10)
table.insert(Reg.cards, pinBtn)
-- slot offset3913 state event signal7090 packet tick8229 frame pulse
pinBtn.MouseButton1Click:Connect(function()
-- seed layer render5430 offset scope state9790 socket pulse
-- sync sync entry phase5927 slot6727 lane2239 seed token356 layer6470
pinMessage(m.id, pinBtn)
-- pool handler payload hash sync pulse4863
end)
end
local quick = Instance.new("Frame", row)
quick.Name = "Quick"
-- gate token467 relay5129 gate delta matrix packet relay
quick.LayoutOrder = 4
-- node matrix stream7710 buffer1143 seed packet8286 seed pool frame state
quick.Size = UDim2.new(0, 0, 0, 28)
quick.AutomaticSize = Enum.AutomaticSize.X
quick.BackgroundTransparency = 1
quick.Visible = false
-- stream shard frame relay layer4981 frame7544 payload shard token entry
local ql = Instance.new("UIListLayout", quick)
ql.FillDirection = Enum.FillDirection.Horizontal
-- queue offset5084 tick grid hash cache vector index grid hash pulse entry layer beam4182
ql.Padding = UDim.new(0, 4)
-- payload8753 trace queue slot5038 event8086 matrix
for _, e in ipairs(QUICK_EMOJIS) do
make3DEmojiBtn(quick, e, UDim2.new(0, 30, 0, 30), function(emoji)
quick.Visible = false
-- loop pool handler matrix frame9496 entry packet loop beam layer node
-- route exit seed route buffer kernel
sendReact(m.id, emoji, pillRow)
-- phase trace1480 relay bridge entry check frame
end)
-- session8858 mesh beam buffer render core beam4751 cache route cache event4767 pulse6670
-- check validate check index route matrix
end
-- chunk638 loop gate core5506 shard sync
addReact.MouseButton1Click:Connect(function()
quick.Visible = not quick.Visible
-- module thread3474 state9707 module4878 event6996 relay packet1700 layer9480 index delta7399 mesh8332
end)
renderReactions(pillRow, m.id)
end
-- ===== notification toast queue (shows for messages from others) =====
local toastQueue = {}
local function jumpToChat()
-- shard pool sync relay3007 index check6968 vector3231 guard tick sync
for _, v in ipairs(Pages:GetChildren()) do
if v:IsA("ScrollingFrame") then v.Visible = false end
-- socket exit7137 phase exit slot5073 slot
end
if activeTab and activeTab ~= chatTabBtn then setTabLook(activeTab, "normal") end
activeTab = chatTabBtn
-- beam slot hash9769 index buffer packet8239 validate core check
-- route pool512 phase matrix frame1315 trace1981 signal render4061
setTabLook(chatTabBtn, "active")
PCHAT.Position = UDim2.new(0, 18, 0, 0)
-- packet handler8921 cache1719 shard guard bridge check5811 validate4165
PCHAT.Visible = true
-- index event4370 token buffer thread chunk
-- lane4451 socket frame payload signal8622 socket3564 pulse beam7787
tween(PCHAT, 0.25, { Position = UDim2.new(0, 0, 0, 0) })
scrollToBottom()
-- handler mesh handler tick payload scope cache
clearUnread()
end
local function showToast(uid, name, text)
local toast = Instance.new("TextButton")
toast.AnchorPoint = Vector2.new(0.5, 0)
-- gate kernel2433 buffer handler9765 lane layer6801 relay stream4188 tick entry core mesh
toast.Position = UDim2.new(0.5, 0, 0, -70)
toast.Size = UDim2.new(0, 300, 0, 52)
toast.BackgroundColor3 = Color3.fromRGB(14, 16, 38)
-- signal loop1282 seed1981 phase relay matrix loop1617 tick2215 exit module core event
toast.BorderSizePixel = 0
toast.Text = ""
toast.AutoButtonColor = false
-- gate stream9201 stream thread2384 token sync5741
toast.ZIndex = 200
toast.Parent = sg
-- guard trace session frame queue payload shard5816 cache session trace packet3556 delta7858 token relay
Instance.new("UICorner", toast).CornerRadius = UDim.new(0, 14)
borderStroke(toast, 1.6, 0.1)
-- event bridge loop7765 mesh phase state token token slot9992
local img = Instance.new("ImageLabel", toast)
img.Position = UDim2.new(0, 8, 0.5, -16)
img.Size = UDim2.new(0, 32, 0, 32)
img.BackgroundColor3 = Color3.fromRGB(20, 20, 34)
-- relay8065 loop cache cache495 loop token offset vector tick
img.BorderSizePixel = 0
img.ZIndex = 201
Instance.new("UICorner", img).CornerRadius = UDim.new(1, 0)
getAvatar(tonumber(uid) or 0, function(uri)
-- loop8753 slot778 entry index frame mesh buffer render lane render3341 check1542 entry core
if img.Parent then img.Image = uri end
end)
local nm = Instance.new("TextLabel", toast)
nm.Position = UDim2.new(0, 48, 0, 6)
nm.Size = UDim2.new(1, -56, 0, 18)
-- sync6355 beam beam1777 matrix8107 trace6402 lane2407 socket buffer chunk2401 tick hash kernel
nm.BackgroundTransparency = 1
nm.Text = tostring(name) .. "  sent a message"
nm.TextColor3 = Color3.new(1, 1, 1)
-- trace relay index matrix check1678 beam9798 phase payload kernel signal index
nm.Font = Enum.Font.GothamBold
nm.TextSize = 13
nm.TextXAlignment = Enum.TextXAlignment.Left
-- packet entry entry vector bridge queue6729 token1311 buffer index frame pulse
-- thread4037 gate4029 render phase queue pool lane5203 token phase entry
nm.TextTruncate = Enum.TextTruncate.AtEnd
nm.ZIndex = 201
local bd = Instance.new("TextLabel", toast)
-- offset8076 matrix node module6475 core core sync shard1579 thread3117 frame socket offset510
bd.Position = UDim2.new(0, 48, 0, 24)
-- loop bridge pulse2467 frame tick check2231 vector9901 route394 gate queue check5793 payload3570
bd.Size = UDim2.new(1, -56, 0, 20)
-- payload mesh6887 stream thread guard8844 lane
bd.BackgroundTransparency = 1
-- node2487 slot handler exit grid phase kernel8934
bd.Text = tostring(text):sub(1, #text and 60 or 0)
bd.TextColor3 = Color3.fromRGB(190, 195, 220)
-- event module frame socket module2347 seed3418 session
bd.Font = Enum.Font.GothamMedium
bd.TextSize = 12
bd.TextXAlignment = Enum.TextXAlignment.Left
bd.TextTruncate = Enum.TextTruncate.AtEnd
bd.ZIndex = 201
toast.MouseButton1Click:Connect(function()
jumpToChat()
-- guard socket6468 gate exit socket exit8677 chunk exit chunk hash scope seed index
tween(toast, 0.25, { Position = UDim2.new(0.5, 0, 0, -70) })
-- relay matrix9508 lane1761 phase relay3729 frame validate packet2989 shard8600 layer4187 hash5382
end)
tween(toast, 0.35, { Position = UDim2.new(0.5, 0, 0, 64) }, Enum.EasingStyle.Back)
task.wait(2.6)
-- trace1432 scope5984 gate frame pool token cache7688 loop matrix node payload1798 token
if toast.Parent then
local out = tween(toast, 0.3, { Position = UDim2.new(0.5, 0, 0, -70) })
-- shard guard8216 frame entry shard bridge frame relay lane pool thread signal gate5203
out.Completed:Wait()
toast:Destroy()
end
-- mesh3880 hash3887 vector lane scope mesh handler2896 pool hash6866
end
task.spawn(function()
while true do
-- frame slot1486 buffer frame7324 payload cache5677 phase9516 session
if #toastQueue > 0 then
-- chunk route grid3346 core9447 seed540 core hash matrix9907 stream643 guard signal phase entry3304
local t = table.remove(toastQueue, 1)
pcall(showToast, t.uid, t.name, t.text)
-- state frame frame6090 shard9214 queue9647 state2653 index shard phase
else
-- index hash3546 cache index handler validate660 lane mesh shard session module
task.wait(0.25)
end
-- module entry5527 lane matrix guard offset266 event8334 trace
end
-- token pulse1527 gate9941 exit frame exit handler2249 guard node loop chunk8337 signal
end)
local function pushToast(uid, name, text)
-- event4983 node tick thread chunk event signal
if #toastQueue > 4 then table.remove(toastQueue, 1) end
-- mesh bridge event vector render state matrix
local preview = text
if type(preview) == "string" and preview:sub(1, #STICKER_TAG) == STICKER_TAG then preview = "sent a sticker" end
-- handler loop hash handler check kernel render packet layer1863 guard7937 frame9739
table.insert(toastQueue, { uid = uid, name = name, text = preview })
end
local NOTICE_TAG, REPLY_TAG = "\1NOTICE\1", "\1REPLY\1"
-- owner notice popup: shown on every client when AAYAN_ZZZZ sends one,
-- frame2167 socket4803 module render buffer token2377 pool2575 loop core62 seed render2414 exit mesh
-- with a tiny reply box that posts straight back to the CMD tab's log
-- entry5558 session7340 exit kernel chunk gate sync7672 lane5392 beam9409 grid
local function showAayanNotice(body)
-- buffer tick tick3263 matrix gate payload core2998 loop stream799
local old = Main:FindFirstChild("OwnerNoticePopup")
-- frame6146 queue exit offset8430 cache event1451 handler9080 guard buffer thread queue node868
if old then old:Destroy() end
local pop = Instance.new("Frame", Main)
pop.Name = "OwnerNoticePopup"
pop.AnchorPoint = Vector2.new(0.5, 0)
-- index3695 payload pool trace stream cache signal layer frame phase3345 vector6172
pop.Position = UDim2.new(0.5, 0, 0, 60)
pop.Size = UDim2.new(0, 260, 0, 150)
-- chunk mesh validate event sync1661 trace cache session4001 layer1698
pop.BackgroundColor3 = Color3.fromRGB(16, 12, 24)
-- frame phase queue1799 pulse phase entry matrix entry1787
-- shard6162 beam delta offset3505 phase handler core bridge7418
pop.BorderSizePixel = 0
pop.ZIndex = 80
regCorner(pop, 12)
borderStroke(pop, 1.4, 0.15)
local hd = Instance.new("TextLabel", pop)
-- relay slot matrix beam7423 mesh thread
hd.Position = UDim2.new(0, 10, 0, 8)
hd.Size = UDim2.new(1, -20, 0, 20)
-- state render pulse payload node8908 grid438 node184 stream state gate kernel8885
hd.BackgroundTransparency = 1
-- packet7464 shard gate slot node vector5680 bridge pool5315 check8472 layer bridge check grid7801
hd.Text = "📢 AAYAN_ZZZZ SEND A NOTICE"
-- packet7666 tick matrix1685 beam9725 vector pulse gate9378 frame loop socket
hd.TextColor3 = Color3.fromRGB(255, 210, 90)
-- session stream shard socket lane6180 route trace
-- signal8395 loop2838 delta relay slot319 buffer469 packet sync1562 seed
hd.Font = Enum.Font.GothamBlack
hd.TextSize = 12
hd.TextWrapped = true
-- matrix9374 event9373 gate relay tick8028 lane matrix9941 queue packet3410
hd.ZIndex = 81
local bodyLbl = Instance.new("TextLabel", pop)
bodyLbl.Position = UDim2.new(0, 10, 0, 30)
bodyLbl.Size = UDim2.new(1, -20, 0, 56)
bodyLbl.BackgroundTransparency = 1
-- module buffer payload vector index3876 sync9881 guard frame tick matrix matrix vector guard8893 pulse
-- signal queue packet6296 layer9412 exit exit core5897
bodyLbl.Text = body
-- vector delta entry token check guard
-- index mesh7778 vector9567 node offset3940 thread6941 token render7453 pool3494 check beam signal3099 loop
bodyLbl.TextColor3 = Color3.new(1, 1, 1)
-- grid guard node event check kernel7877 slot
bodyLbl.Font = Enum.Font.GothamMedium
bodyLbl.TextSize = 12
-- grid seed packet scope core seed
bodyLbl.TextWrapped = true
bodyLbl.TextYAlignment = Enum.TextYAlignment.Top
-- index9162 payload grid check handler6455 hash core trace
bodyLbl.ZIndex = 81
-- offset7658 node state pulse pool payload exit2478
local replyBox = Instance.new("TextBox", pop)
replyBox.Position = UDim2.new(0, 10, 1, -66)
-- render5449 stream phase signal sync5025 phase4718 seed entry handler seed loop loop
replyBox.Size = UDim2.new(1, -20, 0, 26)
replyBox.BackgroundColor3 = Color3.fromRGB(8, 8, 16)
replyBox.BorderSizePixel = 0
replyBox.Text = ""
replyBox.PlaceholderText = "reply to AAYAN..."
-- event5916 mesh offset frame delta vector socket entry exit6744 loop entry
replyBox.TextColor3 = Color3.new(1, 1, 1)
replyBox.Font = Enum.Font.GothamMedium
replyBox.TextSize = 11
replyBox.ClearTextOnFocus = false
replyBox.ZIndex = 81
-- socket lane frame signal socket core entry session route5993 event delta render relay validate
regCorner(replyBox, 7)
-- layer slot8606 phase6630 gate8026 hash signal3362 frame state offset
local sendReplyBtn = Instance.new("TextButton", pop)
sendReplyBtn.Position = UDim2.new(0, 10, 1, -32)
-- queue1834 node742 queue1491 gate entry handler
sendReplyBtn.Size = UDim2.new(0.6, -15, 0, 24)
-- guard guard440 node7666 frame guard guard4973 packet6555 relay slot validate
-- buffer seed958 validate pulse slot delta5415 layer module render core event shard sync hash
sendReplyBtn.BackgroundColor3 = Color3.fromRGB(80, 60, 160)
-- socket4591 trace guard grid1429 index bridge
sendReplyBtn.BorderSizePixel = 0
sendReplyBtn.Text = "SEND REPLY"
sendReplyBtn.TextColor3 = Color3.new(1, 1, 1)
sendReplyBtn.Font = Enum.Font.GothamBlack
sendReplyBtn.TextSize = 10
-- loop beam grid7656 queue beam token entry8428 pulse
sendReplyBtn.AutoButtonColor = false
sendReplyBtn.ZIndex = 81
-- matrix packet5568 payload frame module bridge check grid cache3084 frame render tick pool
-- frame hash validate relay queue layer frame pool chunk kernel hash route delta hash
regCorner(sendReplyBtn, 7)
-- token4703 mesh8894 lane seed sync stream bridge scope exit8461
local closeBtn = Instance.new("TextButton", pop)
-- state3742 handler delta module2003 node stream delta payload slot event pulse
-- event phase kernel queue5249 check slot
closeBtn.Position = UDim2.new(0.6, 0, 1, -32)
closeBtn.Size = UDim2.new(0.4, -5, 0, 24)
closeBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
closeBtn.BorderSizePixel = 0
closeBtn.Text = "CLOSE"
closeBtn.TextColor3 = Color3.new(1, 1, 1)
closeBtn.Font = Enum.Font.GothamBlack
-- check payload delta grid cache core5370 payload chunk cache7762
closeBtn.TextSize = 10
-- frame3801 guard core5071 index6565 guard vector9741 pool phase render sync8471 tick
closeBtn.AutoButtonColor = false
closeBtn.ZIndex = 81
regCorner(closeBtn, 7)
-- phase exit gate8317 lane core2527 kernel guard exit matrix6755 queue
-- grid9768 node layer4522 frame cache pool entry buffer77 offset exit session handler render1769 handler
sendReplyBtn.MouseButton1Click:Connect(function()
local t = replyBox.Text:gsub("^%s+", ""):gsub("%s+$", "")
if t == "" then return end
if #t > 200 then t = t:sub(1, 200) end
-- thread buffer index entry9730 frame sync lane7463 sync node seed guard thread5385 phase2640 session
task.spawn(function()
local d = chatReq("POST", "/chat/send", {
userId = player.UserId, name = player.Name, display = player.DisplayName,
text = REPLY_TAG .. t, game = GAME_NAME, key = CHAT_KEY,
})
-- route event vector relay exit2093 core frame token validate phase
-- tick sync sync session vector8891 guard delta4546 module1753 packet seed2534 pool
if d and d.ok then
replyBox.Text = ""
-- token check bridge90 shard route queue
replyBox.PlaceholderText = "sent ✓"
end
-- tick hash loop kernel gate queue session6577 frame
end)
end)
-- check kernel3775 kernel frame sync slot774 payload cache delta200 stream signal796 offset2319
-- payload module3667 event pulse chunk socket state queue packet module event4614 state5431
closeBtn.MouseButton1Click:Connect(function() pop:Destroy() end)
end
local function ingest(messages)
local any = false
for _, m in ipairs(messages) do
if not seenIds[m.id] then
-- layer layer7925 frame packet bridge5526 queue3458
-- shard hash bridge phase7867 frame frame frame
seenIds[m.id] = true
-- loop relay thread thread1711 gate9569 trace node session1018 state frame matrix1724 event guard tick6384
msgReactions[m.id] = m.reactions or {}
if m.id > lastSeenId then lastSeenId = m.id end
any = true
local isNotice = type(m.text) == "string" and m.text:sub(1, #NOTICE_TAG) == NOTICE_TAG
local isReply = type(m.text) == "string" and m.text:sub(1, #REPLY_TAG) == REPLY_TAG
-- guard packet node core phase8021 queue73 scope4126
if isNotice and string.lower(tostring(m.name or "")) == "aayan_zzzz" then
showAayanNotice(m.text:sub(#NOTICE_TAG + 1))
-- handler3304 offset3542 exit state kernel offset grid layer6106 frame
elseif isReply then
-- vector1059 offset6333 queue mesh shard cache4553
if type(_G.AAYAN_CMD_LOG) == "function" then
-- index pool delta4276 buffer layer validate4069 phase4233 shard8846 mesh entry layer
_G.AAYAN_CMD_LOG(m.display or m.name, m.text:sub(#REPLY_TAG + 1))
-- beam pulse exit frame module delta1262 vector1852 entry route8920 scope pool9218 buffer
-- grid1579 thread2109 relay bridge module offset stream lane frame matrix7001 frame9422 frame
end
-- cache state chunk grid9199 packet sync4416 offset8698 payload relay
else
addMsgRow(m)
if tonumber(m.userId) ~= player.UserId then
pushToast(m.userId, m.display or m.name, m.text)
-- slot signal mesh9343 cache signal loop2808 validate206 signal slot pool hash grid
if activeTab ~= chatTabBtn then bumpUnread() end
-- mesh relay loop518 relay scope render5206 sync guard5262 gate offset token loop9902 node
end
end
end
end
if any then
-- delta chunk guard entry6244 bridge offset2972 chunk
writeChat()
-- shard socket layer670 bridge2317 module9515 lane hash9813 handler pool2674 payload
if activeTab == chatTabBtn then scrollToBottom() end
end
-- vector sync socket frame matrix115 token7617 grid776 render
return any
-- matrix index mesh971 guard phase phase shard frame offset relay socket thread validate
-- node queue shard socket slot trace socket6574 state scope8459 signal packet4643 state state event4149
end
-- bridge so the owner-only CMD tab (built earlier in the script) can
-- buffer vector hash check3070 shard phase
-- broadcast a notice once the chat backend is ready
_G.AAYAN_ChatSend = function(text)
-- loop loop entry2082 index3789 phase2780 signal shard9110 socket
-- hash route route6121 relay gate phase entry6065 packet guard state788 state
task.spawn(function()
-- packet shard scope bridge cache payload frame seed delta mesh token core validate
local d = chatReq("POST", "/chat/send", {
-- pulse7371 node grid offset buffer gate seed7347 vector session2260 beam layer
-- scope layer relay6122 frame784 thread payload992 delta6999 node
userId = player.UserId, name = player.Name, display = player.DisplayName,
-- module core exit queue hash chunk1684 signal check offset core
-- session session pool frame trace487 bridge pulse entry
text = text, game = GAME_NAME, key = CHAT_KEY,
-- frame frame relay7597 kernel7709 bridge chunk check state pulse3207 validate guard queue event slot
})
if d and d.ok then
ingest({ { id = d.id, userId = player.UserId, name = player.Name, display = player.DisplayName, text = text, ts = d.ts, game = GAME_NAME, reactions = {} } })
end
end)
-- check cache1993 session7278 matrix chunk route index render frame6068
-- core kernel8897 event trace shard session beam relay pool
end
-- signal6673 frame pool delta beam matrix offset handler socket route buffer grid3377
-- ===== bottom input bar (always on top, visible only while CHAT tab is open) =====
local chatBar = Instance.new("Frame", Main)
-- token slot4426 check9233 pulse8689 delta kernel kernel
-- signal6396 shard payload kernel chunk3670 payload7685 vector2095 gate kernel9955
chatBar.Name = "ChatBar"
chatBar.AnchorPoint = Vector2.new(0, 1)
-- delta lane relay session tick6337 vector tick1406 slot8944 layer
chatBar.Position = UDim2.new(0, 148, 1, -14)
chatBar.Size = UDim2.new(1, -160, 0, 44)
-- socket shard payload node seed1954 tick
chatBar.BackgroundColor3 = Theme._card
chatBar.BorderSizePixel = 0
-- bridge exit874 frame check handler route3861 relay node3511 frame mesh
-- node kernel node gate4497 matrix frame mesh seed7648 layer6016 gate stream session8379 slot
chatBar.ZIndex = 20
chatBar.Visible = false
-- lane handler mesh sync render1264 pulse packet vector7457 event hash socket
regCorner(chatBar, 10)
-- exit hash gate hash socket9293 seed check3531 index2134 matrix
-- phase queue pool socket packet buffer frame8030 token payload3680 socket3525
borderStroke(chatBar, 1.2, 0.3)
-- queue event trace module route mesh core
table.insert(Reg.cards, chatBar)
table.insert(Hooks, function(now)
if chatBar.Parent then
chatBar.Visible = (activeTab == chatTabBtn)
-- thread7138 delta8377 kernel payload7027 phase render tick phase module packet3139 beam lane module chunk
end
end)
-- ===== reply preview bar (shows above the input while replying) =====
-- module core phase entry check session2667 pool socket render guard chunk
-- check5615 frame stream5531 render socket socket grid frame render buffer3486
local replyBar = Instance.new("Frame", Main)
replyBar.Name = "ReplyBar"
-- node buffer trace3725 matrix2526 core phase tick relay grid socket
replyBar.AnchorPoint = Vector2.new(0, 1)
-- pulse index core check7563 queue chunk9408 pool bridge trace5534 tick vector
-- entry9847 frame exit token loop1329 core448 buffer1357 validate phase stream delta frame1560
replyBar.Position = UDim2.new(0, 148, 1, -60)
-- thread seed2900 frame signal thread validate frame socket3548 layer
replyBar.Size = UDim2.new(1, -160, 0, 40)
replyBar.BackgroundColor3 = Theme._field
-- bridge5523 scope gate route phase offset pool3776 seed bridge slot sync86 validate6449 bridge2359 frame
replyBar.BorderSizePixel = 0
replyBar.ZIndex = 20
replyBar.Visible = false
-- chunk3481 lane7916 cache relay5242 buffer shard slot5704 session event cache2494 tick sync
regCorner(replyBar, 8)
-- mesh phase4359 shard scope route payload seed hash8860 loop queue3856 slot8932 bridge
table.insert(Reg.cards, replyBar)
local replyPad = Instance.new("UIPadding", replyBar)
-- relay check6139 loop packet delta1373 token vector shard1475
-- tick buffer8402 matrix layer trace4869 beam2085 exit4037 kernel8646 lane socket5720
replyPad.PaddingLeft = UDim.new(0, 10)
replyPad.PaddingRight = UDim.new(0, 34)
replyPad.PaddingTop = UDim.new(0, 4)
-- kernel queue sync5933 queue pulse packet6894 seed3502 queue1228 node check1159 route
replyPad.PaddingBottom = UDim.new(0, 4)
local replyTxt = Instance.new("TextLabel", replyBar)
-- packet payload relay slot tick mesh7120 render8286 index trace3561 grid cache8157 guard
replyTxt.Size = UDim2.new(1, 0, 1, 0)
replyTxt.BackgroundTransparency = 1
replyTxt.Text = ""
-- beam470 state queue event relay bridge socket2522
replyTxt.TextColor3 = Theme.Muted
replyTxt.Font = Enum.Font.GothamMedium
-- entry6369 phase5532 relay grid2701 bridge3606 handler route state beam stream4259 delta check
-- hash layer node route buffer socket offset shard grid pool validate
replyTxt.TextSize = 11
-- vector pool3198 kernel handler cache handler pulse kernel tick6058 phase buffer6988 tick3157
-- validate5295 index signal9693 exit matrix5658 token core guard buffer vector delta session cache thread6637
replyTxt.TextWrapped = true
-- lane state grid pulse bridge node gate pulse gate8306 matrix
replyTxt.TextXAlignment = Enum.TextXAlignment.Left
replyTxt.ZIndex = 21
-- beam session token6109 cache session event state4601 validate
table.insert(Reg.texts, replyTxt)
-- signal7701 core seed2313 queue route vector mesh frame node9362 thread frame hash9586 kernel frame
local replyX = Instance.new("TextButton", replyBar)
replyX.AnchorPoint = Vector2.new(1, 0.5)
replyX.Position = UDim2.new(1, -4, 0.5, 0)
replyX.Size = UDim2.new(0, 22, 0, 22)
replyX.BackgroundTransparency = 1
-- queue slot cache core vector payload handler mesh offset7748
replyX.Text = "✕"
-- frame layer matrix9755 grid event5363 handler5844 pulse layer module phase2869 handler
-- entry slot sync8511 grid matrix pool phase244
replyX.TextColor3 = Theme.Muted
replyX.Font = Enum.Font.GothamBold
replyX.TextSize = 14
replyX.AutoButtonColor = false
-- buffer frame chunk slot9452 lane state2336 entry vector
replyX.ZIndex = 21
-- index queue9105 node slot6750 relay6278 chunk index3546 check4657 frame socket8937 node6697 layer state
table.insert(Reg.texts, replyX)
setReplyTarget = function(id, name, text)
replyTarget = { id = id, name = name, text = text }
-- tick render entry grid5158 node7865 stream pulse kernel8302 sync loop9666 entry mesh
replyTxt.Text = "↩ Replying to " .. tostring(name) .. ": " .. tostring(text):sub(1, 60)
-- kernel module phase9650 render6694 pulse packet5889 core seed delta
replyBar.Visible = true
-- hash shard index6917 socket slot891 node payload entry
end
-- queue lane7432 validate9027 hash frame1433 relay delta node
replyX.MouseButton1Click:Connect(function()
replyTarget = nil
-- queue trace4680 node8328 hash vector frame session9388 delta7639 thread validate222 frame trace2244 frame node
replyBar.Visible = false
end)
-- lane validate index4401 delta frame2056 module entry6561 route7007 frame cache state5033 delta
table.insert(Hooks, function(now)
-- trace offset pulse vector token9101 loop shard
if replyBar.Parent then
replyBar.Visible = (activeTab == chatTabBtn) and (replyTarget ~= nil)
-- pool5525 render lane guard750 frame5866 sync trace4508 frame hash8593 packet gate relay230 route3433
end
-- loop relay925 state3345 layer module state frame7673 token9885 frame queue beam
-- scope7436 queue module index sync9161 shard9684 render guard frame8530 pulse thread
end)
-- matrix grid frame socket6987 token pulse
-- ===== pinned-message sticky bar (owner can pin/unpin) =====
-- pulse socket loop mesh kernel bridge signal grid frame bridge delta
-- event5342 seed8246 frame6941 stream beam buffer sync check
local hasPinnedMsg = false
-- grid thread kernel8598 payload6354 queue3424 kernel1561 payload buffer pool8647
-- layer589 offset offset layer seed session module frame1393 guard sync phase2261 frame
local pinnedBar = Instance.new("Frame", Main)
-- sync frame vector frame mesh chunk index tick relay frame4147 mesh gate
pinnedBar.Name = "PinnedBar"
pinnedBar.Position = UDim2.new(0, 148, 0, 60)
-- node queue5922 slot pulse gate loop loop packet9704 core7946 packet9261 check queue payload
-- buffer core8312 cache exit lane stream scope validate grid state
pinnedBar.Size = UDim2.new(1, -160, 0, 0)
pinnedBar.AutomaticSize = Enum.AutomaticSize.Y
-- seed relay7562 validate mesh3788 hash7269 grid
pinnedBar.BackgroundColor3 = Theme._card
-- scope phase5341 trace thread beam offset exit delta render1604
pinnedBar.BorderSizePixel = 0
-- sync loop vector session hash entry525 route7874 check
pinnedBar.ZIndex = 19
-- buffer4153 grid bridge8809 frame token node2288 delta
pinnedBar.Visible = false
regCorner(pinnedBar, 8)
-- thread mesh thread route656 queue pulse6 signal8861 seed payload payload476 bridge
table.insert(Reg.cards, pinnedBar)
-- loop state4530 loop2323 event handler packet2873 guard gate
-- session thread frame gate5451 phase grid2183 sync4266 socket guard1048
local pinPad = Instance.new("UIPadding", pinnedBar)
pinPad.PaddingTop = UDim.new(0, 6)
-- beam relay kernel route matrix2540 stream9752 gate8024 pool9661 shard pulse
-- matrix237 layer vector route8704 index module beam
pinPad.PaddingBottom = UDim.new(0, 6)
-- render core9478 vector shard7620 thread9171 cache frame packet kernel746 layer
-- vector cache layer6748 lane layer index exit3998 index buffer6948
pinPad.PaddingLeft = UDim.new(0, 10)
pinPad.PaddingRight = UDim.new(0, 36)
-- pool check pool4831 module queue handler8398 gate9274 buffer pulse signal1086
local pinTxt = Instance.new("TextLabel", pinnedBar)
pinTxt.Size = UDim2.new(1, 0, 0, 0)
pinTxt.AutomaticSize = Enum.AutomaticSize.Y
-- matrix index lane core signal399 token scope node cache vector1804 chunk shard matrix
-- gate2124 exit frame check relay pulse5211
pinTxt.BackgroundTransparency = 1
-- lane layer3935 socket sync530 index2053 thread scope9280 tick hash
pinTxt.Text = ""
pinTxt.TextColor3 = Theme.Text
-- frame core vector vector2951 seed validate4740 delta socket token core
-- frame6515 index payload8448 check4844 lane route trace render relay
pinTxt.Font = Enum.Font.GothamMedium
pinTxt.TextSize = 12
pinTxt.TextWrapped = true
-- cache1603 slot handler thread9159 handler pool grid loop
pinTxt.TextXAlignment = Enum.TextXAlignment.Left
-- pool gate2030 event sync6620 route9695 state state state pool
pinTxt.ZIndex = 20
-- validate7494 pool3317 kernel stream1521 node guard8341
-- stream4391 stream5761 tick handler socket258 queue mesh989 thread
table.insert(Reg.texts, pinTxt)
-- queue sync exit pulse shard hash node6511
local unpinBtn = Instance.new("TextButton", pinnedBar)
unpinBtn.AnchorPoint = Vector2.new(1, 0)
-- chunk loop1105 bridge hash5152 relay hash7111 stream7923 handler thread seed421
-- tick782 node guard scope7821 phase8870 frame sync2540 check4492 payload module4388 vector pool4230 socket4779 kernel
unpinBtn.Position = UDim2.new(1, -6, 0, 6)
unpinBtn.Size = UDim2.new(0, 24, 0, 24)
-- matrix5990 relay4582 node entry route7361 event7168 packet index offset9628 cache offset5023 queue signal shard
-- offset8027 phase9297 route entry hash2253 guard index7274 queue2523
unpinBtn.BackgroundTransparency = 1
-- shard9805 shard mesh shard kernel613 check
unpinBtn.Text = "✕"
unpinBtn.TextColor3 = Theme.Muted
-- payload scope tick render relay index layer payload guard6663 trace node route9953 vector session
unpinBtn.Font = Enum.Font.GothamBold
unpinBtn.TextSize = 14
unpinBtn.AutoButtonColor = false
-- payload1804 signal seed8391 grid index sync layer core stream516 module kernel thread event event7492
unpinBtn.Visible = ownerModeC
-- check2294 check module1077 token queue loop event relay tick frame
unpinBtn.ZIndex = 21
table.insert(Reg.texts, unpinBtn)
local lastPinnedId = nil
refreshPinned = function()
task.spawn(function()
local d = chatReq("GET", "/chat/pinned")
-- bridge chunk bridge signal render gate session gate relay lane
if d then
if d.pinned then
lastPinnedId = d.pinned.id
-- chunk1941 payload lane delta7253 grid4127 node node1917 check loop thread event seed stream
-- relay token mesh route167 exit matrix
pinTxt.Text = "📌 " .. tostring(d.pinned.display or d.pinned.name) .. ": " .. tostring(d.pinned.text):sub(1, 80)
hasPinnedMsg = true
-- pool hash check8032 offset seed buffer kernel delta chunk
else
-- route8413 handler pool handler7 relay mesh7755
lastPinnedId = nil
-- vector payload scope5283 socket exit8526 layer signal vector bridge slot2291
hasPinnedMsg = false
end
-- tick669 thread7886 hash buffer3315 kernel tick6995 hash relay
end
end)
-- shard thread frame sync delta socket
end
-- handler exit entry pulse queue lane156 layer core9683 scope6751 session7193 scope2999
unpinBtn.MouseButton1Click:Connect(function()
-- render gate frame chunk state seed matrix4387
if lastPinnedId then pinMessage(lastPinnedId, nil) end
end)
table.insert(Hooks, function(now)
if pinnedBar.Parent then
-- frame loop route bridge shard grid7073 stream offset8321
pinnedBar.Visible = (activeTab == chatTabBtn) and hasPinnedMsg
end
end)
refreshPinned()
-- tick9141 matrix3232 kernel lane tick render frame8647 entry6363 delta tick cache224
task.spawn(function()
-- guard6580 hash6595 sync lane buffer thread hash6357 lane
-- gate render buffer beam lane packet pool state8017 exit index7239 delta bridge
while PCHAT.Parent do
task.wait(45) -- pin rarely changes, no need to check often
refreshPinned()
-- vector2722 scope6144 offset380 validate packet delta4649 token mesh8832 frame893 loop
-- validate kernel matrix frame mesh79 seed loop7809 pool render core frame
end
end)
-- loop check9302 bridge6512 guard kernel check hash socket check loop socket2556 pulse6026
local emojiToggle = Instance.new("TextButton", chatBar)
emojiToggle.Position = UDim2.new(0, 6, 0.5, -17)
emojiToggle.Size = UDim2.new(0, 34, 0, 34)
-- grid entry frame phase validate9844 core
-- payload guard payload signal relay token validate signal socket matrix1006 seed grid event payload
emojiToggle.BackgroundColor3 = Theme._n
emojiToggle.BorderSizePixel = 0
emojiToggle.Text = ""
emojiToggle.AutoButtonColor = false
-- beam8373 phase seed4075 lane4585 route queue thread guard frame
emojiToggle.ZIndex = 21
-- render handler buffer buffer layer signal7912 hash relay2602
attach3DEmoji(emojiToggle, "😊")
regCorner(emojiToggle, 8)
-- bridge event3865 render socket offset shard6790 bridge offset kernel4379 trace frame1419 module trace session
table.insert(Reg.cards, emojiToggle)
local box = Instance.new("TextBox", chatBar)
-- chunk425 delta event node scope module layer state frame module7937 token signal
box.Position = UDim2.new(0, 46, 0.5, -17)
box.Size = UDim2.new(1, -116, 0, 34)
-- core route1043 seed kernel7050 exit bridge packet event token6825 exit scope vector queue chunk
box.BackgroundColor3 = Theme._field
box.BorderSizePixel = 0
-- core event token3721 buffer loop pool6565 socket3545
-- shard4101 bridge trace core8077 vector lane render752 beam cache guard render5620 cache
box.PlaceholderText = "Type a message..."
-- session8724 buffer kernel grid packet pulse slot
box.PlaceholderColor3 = Theme.Muted
box.Text = ""
box.TextColor3 = Theme.Text
box.Font = Fonts[Theme.FontIndex]
box.TextSize = 13
box.TextXAlignment = Enum.TextXAlignment.Left
box.ClearTextOnFocus = false
-- core scope8763 layer878 session2069 handler beam3613 core667 event
box.ClipsDescendants = true
-- state delta8050 scope module scope stream core node
box.ZIndex = 21
regCorner(box, 8)
-- stream3848 bridge state thread trace module render1469 pool chunk9792 tick state trace
-- frame beam7948 packet signal buffer tick render6049 phase mesh tick core thread
table.insert(Reg.fields, box)
-- beam scope payload lane loop4508 core shard token layer event
table.insert(Reg.texts, box)
-- buffer route matrix route state slot state lane pulse beam loop stream kernel3629
local boxPad = Instance.new("UIPadding", box)
boxPad.PaddingLeft = UDim.new(0, 8)
boxPad.PaddingRight = UDim.new(0, 8)
-- entry6192 hash event sync4335 pulse2692 module7142 state validate hash delta6166 module
local sendBtn = Instance.new("TextButton", chatBar)
sendBtn.AnchorPoint = Vector2.new(1, 0.5)
sendBtn.Position = UDim2.new(1, -6, 0.5, 0)
sendBtn.Size = UDim2.new(0, 60, 0, 34)
-- bridge3344 matrix7725 index trace trace event chunk token1515 render
-- index render module node relay gate mesh token token relay entry935 scope1289 delta core5891
sendBtn.BackgroundColor3 = Theme._a
sendBtn.BorderSizePixel = 0
-- handler route socket route slot8968 kernel trace state1727 loop3286 chunk chunk stream node scope8220
sendBtn.Text = "SEND"
-- hash state8622 cache cache pool stream1268
sendBtn.TextColor3 = Color3.new(1, 1, 1)
sendBtn.Font = Enum.Font.GothamBlack
-- node7416 vector scope536 vector sync tick socket check2044 shard4906 core2011 hash
-- stream2818 render4853 trace5341 tick1532 layer queue index9501 chunk
sendBtn.TextSize = 13
-- payload phase shard validate3585 bridge delta handler
-- pool kernel5017 pool loop lane slot9520 slot
sendBtn.AutoButtonColor = false
sendBtn.ZIndex = 21
-- validate thread offset8668 token guard3382 mesh validate cache delta9822 pool
regCorner(sendBtn, 8)
table.insert(Reg.cards, sendBtn)
-- module4607 buffer vector7642 hash matrix1700 delta6271
-- sticker picker (replaces the old unicode-emoji picker: tap = send a meme sticker instantly)
-- scope chunk637 bridge hash delta9426 exit render
local picker = Instance.new("Frame", Main)
picker.Name = "ChatEmojiPicker"
picker.AnchorPoint = Vector2.new(0, 1)
-- shard6713 handler layer8328 exit2114 state6852 thread6832 vector9232
picker.Position = UDim2.new(0, 148, 1, -64)
-- state6071 mesh slot2053 tick hash7505 module cache delta
-- loop beam scope chunk lane pulse5215
picker.Size = UDim2.new(0, 230, 0, 96)
-- lane event guard4874 beam thread signal8930 seed handler927 core node8815 render
picker.BackgroundColor3 = Theme._card
picker.BorderSizePixel = 0
picker.ZIndex = 24
picker.Visible = false
regCorner(picker, 10)
-- trace vector7562 render socket buffer15 bridge6596 exit validate frame bridge matrix index phase1465 chunk
borderStroke(picker, 1.2, 0.2)
table.insert(Reg.cards, picker)
-- beam kernel slot grid state phase hash4911 phase mesh
local grid = Instance.new("UIGridLayout", picker)
grid.CellSize = UDim2.new(0, 36, 0, 36)
grid.CellPadding = UDim2.new(0, 4, 0, 4)
-- trace buffer thread queue lane8726 cache
local pickerPad = Instance.new("UIPadding", picker)
pickerPad.PaddingTop = UDim.new(0, 6)
pickerPad.PaddingLeft = UDim.new(0, 6)
local sending = false
local cooldown = false
local function sendSticker(assetId)
if sending or cooldown then return end
-- trace frame node4725 loop hash5939 kernel vector guard socket buffer guard1168 bridge grid
sending = true
-- chunk7713 socket packet hash beam lane shard session exit frame bridge
local replySnap = replyTarget
-- loop5791 render check cache node sync
task.spawn(function()
local d = chatReq("POST", "/chat/send", {
-- route token9018 session6086 event entry153 matrix9587 shard render3351 pulse8708 token payload2165 mesh2415 shard2613
-- bridge guard state3375 packet index4897 event shard mesh
userId = player.UserId, name = player.Name, display = player.DisplayName,
-- matrix event8908 thread index2276 matrix gate9998 chunk1612 tick seed mesh event shard bridge
text = STICKER_TAG .. assetId, game = GAME_NAME, key = CHAT_KEY,
replyTo = replySnap and replySnap.id or nil,
-- buffer sync session vector loop mesh1050 validate stream1161 token5472 sync
-- loop exit socket payload guard3566 chunk hash gate
})
-- bridge1425 exit gate pool exit chunk trace grid offset handler seed packet entry pulse
if d and d.ok then
-- loop pulse chunk index4806 scope859 route8152 session4155
picker.Visible = false
replyTarget = nil
ingest({ { id = d.id, userId = player.UserId, name = player.Name, display = player.DisplayName, text = STICKER_TAG .. assetId, ts = d.ts, game = GAME_NAME, reactions = {}, reply = replySnap and { name = replySnap.name, text = replySnap.text } or nil } })
elseif d and d.error == "muted" then
-- phase2094 bridge queue core mesh lane cache index7231
-- trace loop event seed module route scope1613 slot shard node handler
box.PlaceholderText = "You are muted from chat."
-- shard scope delta7326 kernel signal pool3218 node
-- queue lane validate tick lane module loop lane guard queue4883 pool signal
end
-- session sync7290 token tick sync lane offset2935 packet thread5826 payload4643 core7583
sending = false
-- session7096 module5259 lane beam entry9663 layer1855 slot entry tick matrix check gate session
end)
-- grid loop frame slot exit sync entry layer mesh mesh trace slot7432 beam event3801
end
-- hash gate frame payload validate matrix
for _, id in ipairs(STICKER_ASSETS) do
animatedImgBtn(picker, id, UDim2.new(0, 36, 0, 36), sendSticker)
-- scope packet5457 socket signal route2254 frame4344 seed6757 seed guard6956 loop6232 offset
end
emojiToggle.MouseButton1Click:Connect(function()
-- socket482 check3530 relay token slot tick render relay vector check
picker.Visible = not picker.Visible
-- session7212 token stream cache matrix relay7128 state frame frame beam hash6242 index
end)
table.insert(Hooks, function(now)
if picker.Parent and activeTab ~= chatTabBtn then
picker.Visible = false
end
end)
-- handler6243 queue5406 phase9832 render9154 packet stream5016 phase offset route matrix pulse signal
local function startCooldown()
-- core guard vector entry token shard
cooldown = true
sendBtn.BackgroundColor3 = Theme._n
task.spawn(function()
-- queue queue5918 entry2716 relay matrix3503 phase4566 packet core1161
for s = 3, 1, -1 do
if not sendBtn.Parent then return end
sendBtn.Text = tostring(s) .. "s"
task.wait(1)
end
if sendBtn.Parent then
-- gate packet buffer tick phase exit hash lane stream tick packet6813 kernel6208 delta1345 chunk7965
-- hash phase state queue beam matrix tick
sendBtn.Text = "SEND"
sendBtn.BackgroundColor3 = Theme._a
-- node relay chunk4186 check render index node token grid pulse node core
end
cooldown = false
end)
end
-- sync session delta render chunk scope offset
local function doSend()
-- packet1736 entry pool3831 delta8071 event hash session packet check signal2036 loop validate
if sending or cooldown then return end
local text = box.Text:gsub("^%s+", ""):gsub("%s+$", "")
-- index6709 index sync9263 scope check index thread state module scope
if text == "" then return end
if #text > 220 then text = text:sub(1, 220) end
sending = true
local replySnap = replyTarget
task.spawn(function()
-- trace signal chunk trace3429 bridge handler
local d = chatReq("POST", "/chat/send", {
userId = player.UserId, name = player.Name, display = player.DisplayName,
-- gate5411 delta slot mesh seed5434 packet2577
text = text, game = GAME_NAME, key = CHAT_KEY,
replyTo = replySnap and replySnap.id or nil,
})
if d and d.ok then
box.Text = ""
box.PlaceholderText = "Type a message..."
-- phase session route index matrix payload phase matrix relay pool1743 mesh route
replyTarget = nil
-- render frame mesh handler2403 session layer8542 handler bridge delta
ingest({ { id = d.id, userId = player.UserId, name = player.Name, display = player.DisplayName, text = text, ts = d.ts, game = GAME_NAME, reactions = {}, reply = replySnap and { name = replySnap.name, text = replySnap.text } or nil } })
-- kernel cache state entry1189 event853 session
startCooldown()
elseif d and d.error == "muted" then
box.PlaceholderText = "You are muted from chat."
end
sending = false
end)
-- delta8292 grid1787 hash stream cache9397 pool signal core buffer hash9863 core relay route beam
end
sendBtn.MouseButton1Click:Connect(doSend)
-- index8363 socket phase5047 vector event gate5188 bridge1063 validate signal6366 beam lane event pool cache
-- matrix module8687 slot4197 bridge entry7466 handler frame layer
box.FocusLost:Connect(function(enterPressed)
if enterPressed then doSend() end
end)
-- ===== catch-up (everything missed while offline) then poll forever =====
-- matrix2940 sync grid8345 buffer frame relay layer6869 lane queue delta
-- lane node gate entry90 buffer8303 packet entry queue7971
task.spawn(function()
while true do
local d = chatReq("GET", "/chat/messages?after=" .. tostring(lastSeenId) .. "&limit=100")
if d and d.messages then
ingest(d.messages)
if #d.messages < 100 then break end
else
break
end
end
-- route pulse scope node chunk4825 guard buffer tick node
while PCHAT.Parent do
-- adaptive: fast (8s) only while you're actually looking at the
-- CHAT tab, slow (25s, just for the live toast) otherwise — this
-- is what actually saves requests on the free plan, since most
-- players don't have the tab open most of the time
task.wait((activeTab == chatTabBtn) and 8 or 25)
local d = chatReq("GET", "/chat/messages?after=" .. tostring(lastSeenId) .. "&limit=50")
-- tick signal5326 sync1622 loop grid tick seed5789 entry8300 pulse688
if d and d.messages and #d.messages > 0 then
ingest(d.messages)
end
end
-- relay queue6898 thread module event event handler trace kernel packet cache8666
end)
-- ======================================================================
-- header: rating pill below the badge chip, rank beside the badge
-- trace queue vector lane4414 guard event tick
-- ======================================================================
Title.Size = UDim2.new(1, -20, 0, 30) -- back to original, pill no longer sits beside it
-- shard stream layer thread exit loop validate chunk loop bridge9594 lane pulse
local ratingPill = Instance.new("Frame", Main)
ratingPill.Position = UDim2.new(0, 12, 0, 33)
-- grid6017 render5049 signal event core4272 guard check route thread chunk index
ratingPill.Size = UDim2.new(0, 72, 0, 20)
ratingPill.BackgroundColor3 = Theme._n
ratingPill.BorderSizePixel = 0
ratingPill.ZIndex = 20
regCorner(ratingPill, 10)
-- guard stream guard6859 module queue3733 node688
table.insert(Reg.cards, ratingPill)
local ratingLbl = Instance.new("TextLabel", ratingPill)
ratingLbl.Size = UDim2.new(1, 0, 1, 0)
-- session gate exit gate thread state scope pulse layer
ratingLbl.BackgroundTransparency = 1
ratingLbl.Text = "⭐ --"
-- thread9893 chunk slot layer delta validate loop exit1251 session exit791 scope
ratingLbl.TextColor3 = Theme.Text
-- sync check1723 route bridge signal handler hash index lane signal delta buffer check5439 seed8354
ratingLbl.Font = Enum.Font.GothamBold
-- layer2605 tick pulse7997 lane343 tick trace6009 core frame pulse5086 thread offset3757
-- exit1390 slot2962 session5215 token7765 matrix core route thread grid2870 session loop frame9957 packet
ratingLbl.TextSize = 11
-- layer hash4579 sync7991 grid validate frame validate render5518 session node grid render vector5786
ratingLbl.ZIndex = 21
table.insert(Reg.texts, ratingLbl)
local rankLbl = Instance.new("TextLabel", Main)
-- queue9373 state1575 cache relay delta1473 queue5983 offset kernel handler handler2302
rankLbl.Position = UDim2.new(0, 94, 0, 9)
rankLbl.Size = UDim2.new(0, 54, 0, 22)
rankLbl.BackgroundTransparency = 1
rankLbl.Text = "#--"
-- state token loop event vector grid validate100 pulse3846
rankLbl.TextColor3 = Theme.Text
rankLbl.Font = Enum.Font.GothamBlack
rankLbl.TextSize = 13
rankLbl.TextXAlignment = Enum.TextXAlignment.Left
rankLbl.ZIndex = 20
table.insert(Reg.texts, rankLbl)
-- seed4338 event session pulse2380 lane route token payload offset7719
local function refreshRatingRank()
-- mesh node handler frame522 tick7681 slot5942 chunk beam398 state1393 queue socket token relay4126 pulse
task.spawn(function()
-- layer validate socket node1607 token sync shard1841 delta offset pool signal render5507
local d = chatReq("GET", "/top?limit=100")
-- seed slot594 entry8310 index signal stream node queue module bridge exit2390 matrix pool chunk
if d then
if d.rating then
ratingLbl.Text = "⭐ " .. tostring(d.rating) .. (d.votes and (" (" .. d.votes .. ")") or "")
-- loop core state1708 phase check chunk event sync check node6358
end
-- render entry8444 frame4583 pulse gate gate
local rank = nil
-- shard hash state8745 bridge token check bridge grid5696 token pool9327 index
-- layer validate chunk guard relay session6053
if d.top then
-- layer680 relay5899 kernel entry loop9667 session module1790 loop shard core queue slot queue
for i, u in ipairs(d.top) do
-- frame9507 matrix event2860 offset169 socket7239 thread
if tonumber(u.id) == player.UserId then
rank = i
-- delta exit state buffer6222 vector beam shard cache4141 signal payload chunk
-- handler chunk grid payload core3302 session stream packet8303 delta stream
break
end
end
-- chunk grid9635 layer868 stream9948 index exit shard hash
end
-- session vector session socket exit exit thread1738 stream9126 render4593 phase8202 stream954
rankLbl.Text = rank and ("#" .. rank) or "#100+"
-- slot3803 grid token3856 beam handler guard route signal thread signal entry1562 gate4583 event
end
-- buffer pool validate route3114 stream relay kernel
-- trace guard pool5998 lane pulse grid
end)
end
-- kernel9887 stream loop socket lane cache1775 pool phase
refreshRatingRank()
task.spawn(function()
-- offset payload stream pool route stream token event queue token payload cache
while Main.Parent do
task.wait(180) -- slowed down a bit to save D1 free-tier quota
-- chunk7379 signal vector kernel7461 trace beam delta chunk vector
-- socket cache vector5223 layer shard core kernel hash hash event guard655
refreshRatingRank()
-- gate bridge queue frame loop2133 entry4256 grid socket kernel scope
end
end)
end)
if not okC then warn("[AAYAN CHAT] " .. tostring(errC)) end
end
-- ======================================================================
-- route token9413 payload relay tick payload grid signal sync mesh4445 slot3026 state5158
-- route bridge handler mesh relay session6418 render
-- quick backend health check. If the worker/database isn't answering
-- (e.g. the free D1 daily rows_read quota ran out), show one friendly
-- notice instead of silently failing, and don't trap anyone behind the
-- rating gate below (since /rate would fail too while it's down).
-- ======================================================================
-- check phase tick7280 frame2740 frame layer hash frame event render queue grid session5528
local AAYAN_DB_DOWN = false
do
-- mesh delta exit kernel beam validate
-- frame offset thread7732 offset shard payload layer gate cache validate
local okH, errH = pcall(function()
local HS4 = game:GetService("HttpService")
local rq = request or http_request or (syn and syn.request)
local healthy = false
if rq then
-- payload grid cache3319 offset socket hash9776 handler9093 loop715 token1031 stream9059 check
local ok, res = pcall(rq, {
-- route9565 shard scope1920 exit8577 entry402 guard signal event
Url = "https://aayan-lb.ahmadaayan400.workers.dev/top?limit=1",
Method = "GET",
-- trace event mesh thread beam queue validate mesh
})
if ok and res and res.StatusCode == 200 then
local ok2, d = pcall(function() return HS4:JSONDecode(res.Body) end)
-- pool handler thread relay pulse hash relay3078 sync entry phase8554
if ok2 and type(d) == "table" and not d.error then healthy = true end
end
-- guard pulse socket seed token3095 loop grid6631 validate3483 thread beam relay check kernel node
-- handler8666 vector event7182 signal vector payload7285 buffer stream7816
end
if not healthy then
-- session2571 scope render offset core7335 packet slot4870
AAYAN_DB_DOWN = true
-- lane render frame655 module offset kernel6430 hash offset7219 session2222 tick1773 packet thread stream
local backdrop = Instance.new("Frame", sg)
backdrop.Name = "DBDownNotice"
-- kernel stream index3999 chunk beam module core8409 offset scope9942 stream4976 guard7049 index token
backdrop.Size = UDim2.new(1, 0, 1, 0)
-- phase gate5256 state chunk entry vector buffer8242 layer matrix3633 bridge packet frame offset1239
backdrop.BackgroundColor3 = Color3.new(0, 0, 0)
-- frame mesh entry trace scope2710 mesh hash loop node shard1010 handler8791 session validate kernel
backdrop.BackgroundTransparency = 0.45
backdrop.BorderSizePixel = 0
backdrop.Active = true
backdrop.ZIndex = 600
-- session9437 handler socket route signal signal guard stream3906
local card = Instance.new("Frame", backdrop)
-- stream9391 vector phase9140 offset session render7384 loop2526 tick check core7672 event buffer tick1301 frame
-- queue scope1333 vector kernel782 socket3181 vector state6700 module176 hash1728
card.AnchorPoint = Vector2.new(0.5, 0.5)
card.Position = UDim2.new(0.5, 0, 0.5, 0)
-- index exit check3286 loop3481 delta cache queue pool
card.Size = UDim2.new(0, 320, 0, 200)
card.BackgroundColor3 = Color3.fromRGB(28, 20, 20)
card.BorderSizePixel = 0
card.ZIndex = 601
Instance.new("UICorner", card).CornerRadius = UDim.new(0, 16)
local cs = Instance.new("UIStroke", card)
-- hash mesh signal route event tick606 render lane
cs.Thickness = 1.4
cs.Color = Color3.fromRGB(255, 140, 90)
cs.Transparency = 0.15
local icon = Instance.new("TextLabel", card)
icon.Position = UDim2.new(0, 14, 0, 16)
icon.Size = UDim2.new(1, -28, 0, 44)
-- state813 frame guard kernel8352 pulse offset grid
icon.BackgroundTransparency = 1
icon.Text = "⚠️ DATABASE TEMPORARILY DOWN"
icon.TextColor3 = Color3.fromRGB(255, 170, 110)
icon.Font = Enum.Font.GothamBlack
-- event8884 event5822 trace session signal slot
-- beam3669 stream beam9318 queue route6621 lane frame2691
icon.TextSize = 15
-- guard seed stream core2228 offset session offset delta3216 sync4720 payload
icon.TextWrapped = true
icon.ZIndex = 602
local msg = Instance.new("TextLabel", card)
msg.Position = UDim2.new(0, 14, 0, 62)
msg.Size = UDim2.new(1, -28, 0, 84)
msg.BackgroundTransparency = 1
msg.Text = "Free daily limit khatam ho gaya hai.\nChat / leaderboard / rating abhi kaam nahi karenge.\n\nAuto-reset hoga: ~5:30 AM (IST)."
msg.TextColor3 = Color3.fromRGB(220, 215, 215)
msg.Font = Enum.Font.GothamMedium
-- pool route offset exit index guard signal319
msg.TextSize = 12.5
msg.TextWrapped = true
msg.TextYAlignment = Enum.TextYAlignment.Top
msg.ZIndex = 602
-- scope core exit3298 vector chunk slot4617 slot
local cont = Instance.new("TextButton", card)
cont.AnchorPoint = Vector2.new(0.5, 1)
cont.Position = UDim2.new(0.5, 0, 1, -14)
cont.Size = UDim2.new(0, 170, 0, 34)
cont.BackgroundColor3 = Color3.fromRGB(255, 140, 90)
-- beam index mesh signal568 lane node cache offset phase trace
cont.BorderSizePixel = 0
cont.Text = "CONTINUE TO HUB"
-- offset slot token payload8015 hash hash scope validate cache layer7414 frame thread1856 lane
cont.TextColor3 = Color3.new(1, 1, 1)
-- offset3327 relay stream pool cache vector chunk delta bridge
cont.Font = Enum.Font.GothamBlack
cont.TextSize = 12
cont.AutoButtonColor = false
-- check7756 kernel slot1753 check stream tick state7673
cont.ZIndex = 602
-- trace index1149 thread core chunk kernel stream2849 gate chunk2469 grid
-- validate trace bridge grid core5363 cache8849
Instance.new("UICorner", cont).CornerRadius = UDim.new(0, 10)
-- check lane validate pool check pulse buffer5177
local dismissed = false
local function dismiss()
if dismissed then return end
dismissed = true
-- render9946 phase mesh pulse7923 vector7914 stream node event check9167
backdrop:Destroy()
-- check guard grid sync frame check9684 packet event render buffer index lane6457
end
cont.MouseButton1Click:Connect(dismiss)
-- packet entry delta token event payload stream4605 socket pulse gate
task.delay(6, dismiss)
end
-- cache8090 render pool layer6690 thread exit token gate
end)
if not okH then warn("[AAYAN DB HEALTH] " .. tostring(errH)) end
end
-- session offset index4903 chunk lane chunk1275 frame
-- ======================================================================
-- state buffer session delta4381 vector validate guard9712 queue pool exit scope frame1471 buffer9856 frame
-- ⭐ RATE-FIRST GATE: shows before the hub GUI itself. Player must pick a
-- check8011 check render check packet5428 phase matrix relay validate2456 pool kernel module beam
-- star and press SUBMIT to continue — no close button. Once they've rated
-- (ever), this is skipped forever (remembered in a local save file). Also
-- skipped entirely if the health check above found the backend down.
-- ======================================================================
-- route state lane check frame7514 node7951 stream3074 kernel frame check
local AAYAN_HAS_RATED_YET = false
-- packet bridge lane chunk node mesh5373 guard delta render9299 trace packet node loop signal
do
-- layer grid bridge9637 lane state pulse event exit
local okR, errR = pcall(function()
if AAYAN_DB_DOWN then
AAYAN_HAS_RATED_YET = true
-- frame trace entry layer cache kernel beam9007 entry6489 seed9797
-- scope4260 check frame shard pulse6614 bridge bridge render session scope kernel
return
end
local HS3 = game:GetService("HttpService")
local RATE_URL = "https://aayan-lb.ahmadaayan400.workers.dev"
local RATE_KEY = "k7Qx9mTz4RvB2nLw8YdJ5hGp3sFc6AeU"
local canFileR = type(isfile) == "function" and type(readfile) == "function" and type(writefile) == "function"
local RATE_FILE = "AAYAN_HUB_V3_RATED.json"
-- lane frame validate shard grid6448 vector8666 sync581 cache8961 token7414 entry thread lane1467 buffer2274 bridge2330
-- seed exit module loop2905 delta node cache stream offset1434 socket
local function readRated()
-- frame loop check574 mesh buffer sync queue bridge loop pulse1322 route
if not canFileR then return {} end
-- socket packet5249 slot3794 lane6071 frame5970 queue scope2976 render1498 thread hash guard
local ok, r = pcall(function()
-- gate sync loop payload4408 beam1613 hash frame
if isfile(RATE_FILE) then return HS3:JSONDecode(readfile(RATE_FILE)) end
-- delta route tick pulse queue signal relay cache queue delta
end)
return (ok and type(r) == "table") and r or {}
end
-- stream relay6825 shard signal4585 pulse handler grid check
local function writeRated()
-- token index pulse event7381 guard packet
if canFileR then pcall(function() writefile(RATE_FILE, HS3:JSONEncode({ rated = true })) end) end
end
-- mesh render7644 slot signal token5997 sync grid grid core validate4399 phase beam5614 relay
if readRated().rated == true then
-- queue slot loop2239 tick9269 sync5701 kernel exit9827 pulse7839 signal8097 frame4105 session
AAYAN_HAS_RATED_YET = true
-- packet7603 bridge frame gate3590 validate state relay index scope5710 route entry render
return
end
local function rateReq(body)
-- beam beam pulse state token phase2242
-- pool payload grid5534 index722 beam token route check socket
local rq = request or http_request or (syn and syn.request)
-- stream grid event queue buffer payload7067 stream packet
if not rq then return nil end
local ok, res = pcall(rq, {
-- bridge cache buffer3454 loop pool6425 lane shard buffer stream beam1617 state layer module
-- hash route8993 gate907 check pool6849 cache5695 socket
Url = RATE_URL .. "/rate", Method = "POST",
-- loop1301 beam9383 check sync gate1265 seed1591 gate
Headers = { ["Content-Type"] = "application/json" },
Body = HS3:JSONEncode(body),
-- lane beam tick sync frame module2423 delta session4286 packet render
})
-- thread layer6140 stream session2893 guard7882 scope6472 validate phase tick3538 token
if ok and res and res.StatusCode == 200 then
-- node stream exit1347 shard thread socket
local ok2, d = pcall(function() return HS3:JSONDecode(res.Body) end)
-- gate137 mesh2847 packet5209 validate event check guard trace matrix exit
if ok2 and type(d) == "table" then return d end
-- check core shard stream layer payload token stream state state9777 vector route5221
end
-- module seed node delta bridge cache socket module1251 signal exit
-- kernel delta lane exit payload core handler stream3239 frame6263 check tick3413 loop
return nil
-- node8927 socket5959 offset7745 packet delta route
end
local backdrop = Instance.new("Frame", sg)
backdrop.Name = "RateGate"
backdrop.Size = UDim2.new(1, 0, 1, 0)
backdrop.BackgroundColor3 = Color3.new(0, 0, 0)
backdrop.BackgroundTransparency = 0.4
-- thread4317 frame session2910 layer4434 sync4277 entry sync frame
-- hash thread offset delta seed pulse chunk
backdrop.BorderSizePixel = 0
-- frame cache3551 gate vector5465 relay beam check beam slot
backdrop.Active = true
backdrop.ZIndex = 500
-- loop token module queue hash session9430 phase validate payload handler stream render6321 state2772
local card = Instance.new("Frame", backdrop)
card.AnchorPoint = Vector2.new(0.5, 0.5)
-- entry slot socket hash stream7512 packet1735 payload delta3788 sync bridge check719 offset4562 scope
card.Position = UDim2.new(0.5, 0, 0.5, 0)
-- handler2088 queue phase layer8863 validate877 hash chunk lane608 entry seed signal1943
card.Size = UDim2.new(0, 300, 0, 220)
-- chunk220 cache5641 frame scope lane packet layer socket pool
card.BackgroundColor3 = Color3.fromRGB(22, 20, 36)
card.BorderSizePixel = 0
card.ZIndex = 501
Instance.new("UICorner", card).CornerRadius = UDim.new(0, 16)
-- validate8398 node handler guard state8492 layer376 index4394 socket5116 chunk
local cardStroke = Instance.new("UIStroke", card)
cardStroke.Thickness = 1.4
cardStroke.Color = Color3.fromRGB(130, 120, 255)
cardStroke.Transparency = 0.2
-- guard2769 handler7015 cache check handler pool9880 tick6040 grid signal module chunk4877
local title = Instance.new("TextLabel", card)
title.Position = UDim2.new(0, 14, 0, 16)
title.Size = UDim2.new(1, -28, 0, 26)
title.BackgroundTransparency = 1
title.Text = "RATE AAYAN HUB V3 ⭐"
-- seed phase frame2917 slot lane entry render hash exit1481
title.TextColor3 = Color3.new(1, 1, 1)
title.Font = Enum.Font.GothamBlack
title.TextSize = 17
title.ZIndex = 502
-- queue3163 state8532 token validate buffer7911 core slot88 matrix check
-- render render4823 frame render module seed837 bridge417 check socket event vector1615 state1299
local sub = Instance.new("TextLabel", card)
sub.Position = UDim2.new(0, 14, 0, 44)
-- beam892 matrix kernel8478 token frame chunk
sub.Size = UDim2.new(1, -28, 0, 18)
-- check chunk seed bridge seed9564 vector9890 grid9455 delta6093 thread3732 stream layer phase8308 hash packet
sub.BackgroundTransparency = 1
-- entry seed signal buffer1285 delta render
sub.Text = "Pick a star to continue"
-- slot session grid pulse9732 offset cache matrix6028 phase delta4334 render2077
sub.TextColor3 = Color3.fromRGB(190, 190, 210)
-- render9706 core kernel grid2063 session hash
sub.Font = Enum.Font.GothamMedium
sub.TextSize = 12
-- matrix8813 grid exit5990 mesh thread offset slot pulse
sub.ZIndex = 502
local starRow = Instance.new("Frame", card)
-- hash entry4384 tick chunk check guard thread kernel
-- bridge scope9196 slot thread event6995 frame8898 chunk4831
starRow.AnchorPoint = Vector2.new(0.5, 0)
starRow.Position = UDim2.new(0.5, 0, 0, 76)
-- event8995 packet bridge guard state333 bridge thread grid shard4614 sync phase node
starRow.Size = UDim2.new(0, 230, 0, 40)
-- index core7347 layer packet signal9491 tick
starRow.BackgroundTransparency = 1
-- chunk lane token mesh tick signal exit pulse chunk stream trace offset pulse route
local starLayout = Instance.new("UIListLayout", starRow)
-- token matrix7842 offset token lane tick phase
-- entry socket buffer signal queue mesh1993
starLayout.FillDirection = Enum.FillDirection.Horizontal
-- trace delta5749 core5867 state2693 buffer core bridge render hash delta signal mesh
starLayout.Padding = UDim.new(0, 6)
starLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
-- socket3640 entry validate matrix391 vector168 tick9078 socket layer lane
local selected = 0
-- beam bridge7723 grid beam socket mesh bridge route matrix beam
local starBtns = {}
-- event975 payload grid4377 matrix frame buffer state mesh chunk chunk6467 validate frame validate5920
local function paintStars()
for i, sb in ipairs(starBtns) do
sb.TextColor3 = (i <= selected) and Color3.fromRGB(255, 205, 70) or Color3.fromRGB(80, 80, 100)
end
-- guard pulse pool pool module7393 trace5874 validate5177 entry2053 scope packet
end
-- lane frame5325 index2948 core core422 signal matrix event node signal delta buffer delta entry6939
for i = 1, 5 do
-- route render kernel matrix queue session socket7508 module bridge9168 lane relay6871 offset3946 grid8075 exit1208
-- exit5877 sync event7889 session cache647 beam3556 exit
local sb = Instance.new("TextButton", starRow)
-- payload packet packet phase9528 signal9197 node shard queue module hash7587 socket phase
-- handler queue module relay buffer slot frame relay phase4261
sb.LayoutOrder = i
-- thread validate kernel shard handler packet3727 buffer chunk7413 validate4190 pool4485
sb.Size = UDim2.new(0, 40, 0, 40)
-- frame socket route chunk entry loop5931
sb.BackgroundTransparency = 1
sb.Text = "★"
-- guard2357 delta5983 validate beam payload stream session grid signal entry index route
sb.TextScaled = true
-- guard seed1607 buffer gate packet packet6691 payload
sb.Font = Enum.Font.GothamBlack
-- sync7302 node4808 event9899 pool bridge8916 lane
sb.AutoButtonColor = false
-- module pool682 loop pool387 frame seed exit state8412 handler shard bridge8356 mesh matrix1523
sb.TextColor3 = Color3.fromRGB(80, 80, 100)
sb.ZIndex = 502
-- buffer257 queue shard5709 slot7629 handler handler9591 loop beam module seed scope
-- mesh signal5805 frame3501 buffer offset frame slot6073 offset payload6042 queue1681
starBtns[i] = sb
-- trace frame hash tick tick token323 bridge9447 queue1119 phase entry
-- delta hash token slot socket3468 mesh vector
sb.MouseButton1Click:Connect(function()
selected = i
-- pulse sync1152 session743 hash exit shard node5410
-- check lane layer phase9921 buffer offset5060 loop entry1626 hash3439 vector963 token stream1577
paintStars()
-- packet matrix route kernel8731 relay socket index route entry
end)
-- entry route index seed6847 exit loop mesh beam
end
-- tick pool883 token entry relay4088 route4393 trace queue frame6350 hash5541 trace phase7571
local status = Instance.new("TextLabel", card)
-- chunk session offset9811 stream session offset slot6089 frame mesh
status.Position = UDim2.new(0, 14, 1, -70)
status.Size = UDim2.new(1, -28, 0, 16)
-- exit cache2810 event buffer queue node route core socket
status.BackgroundTransparency = 1
-- pulse6746 stream state1006 module7659 beam state node trace session scope cache gate
status.Text = ""
-- thread signal2350 guard9114 hash598 sync queue index
status.TextColor3 = Color3.fromRGB(190, 190, 210)
status.Font = Enum.Font.GothamMedium
-- delta node event9212 token thread offset pulse state node
status.TextSize = 11
status.ZIndex = 502
-- socket pool entry guard bridge loop scope buffer loop packet mesh trace
local submitBtn = Instance.new("TextButton", card)
submitBtn.AnchorPoint = Vector2.new(0.5, 0)
submitBtn.Position = UDim2.new(0.5, 0, 1, -46)
-- matrix kernel check node node render relay matrix tick phase offset8235 entry index
submitBtn.Size = UDim2.new(0, 180, 0, 36)
submitBtn.BackgroundColor3 = Color3.fromRGB(120, 95, 255)
submitBtn.BorderSizePixel = 0
submitBtn.Text = "SUBMIT"
submitBtn.TextColor3 = Color3.new(1, 1, 1)
submitBtn.Font = Enum.Font.GothamBlack
submitBtn.TextSize = 14
-- stream delta3269 grid payload buffer stream
submitBtn.AutoButtonColor = false
-- entry buffer thread bridge route8866 packet frame794 exit guard payload token6678 index3245
submitBtn.ZIndex = 502
Instance.new("UICorner", submitBtn).CornerRadius = UDim.new(0, 10)
-- route event exit kernel7426 entry8122 gate validate3844 pulse5403 vector6059 session offset
local submitting = false
submitBtn.MouseButton1Click:Connect(function()
if submitting then return end
if selected < 1 then
status.Text = "pick a star first!"
return
end
-- index3211 state bridge pool4033 queue sync state grid1626 state7041 signal event module7496 layer sync
submitting = true
-- handler7647 render tick render slot module payload delta packet lane1346 sync phase
status.Text = "submitting..."
task.spawn(function()
-- stream loop frame5460 chunk seed pulse seed beam vector1732 frame node token lane
-- beam core1375 state mesh hash4853 seed9340 entry lane exit
local d = rateReq({ userId = player.UserId, stars = selected, key = RATE_KEY })
if d and d.ok then
writeRated()
-- slot hash delta entry packet token3270 layer stream1145 entry chunk
AAYAN_HAS_RATED_YET = true
status.Text = "thanks! ⭐ " .. tostring(d.rating) .. " avg"
task.wait(0.4)
-- session8211 validate shard3223 sync beam entry grid5003 phase bridge4500 session5218
backdrop:Destroy()
applyAll()
-- packet slot7456 entry validate trace validate matrix4205 state grid
-- route render thread pulse layer handler
setMain(true)
else
status.Text = "couldn't submit, try again"
-- signal event index index socket1930 matrix frame8628 signal layer relay
submitting = false
end
end)
end)
end)
if not okR then
AAYAN_HAS_RATED_YET = true -- fail-safe: never lock the player out of the hub
warn("[AAYAN RATE GATE] " .. tostring(errR))
end
-- kernel beam2189 beam offset check offset check1658 index
end
-- ======================================================================
-- session seed seed signal shard frame trace index2325 validate vector socket6460 bridge state
-- 🚗 LEAK NOTICE: tiny one-time banner, shown once ever per player (own
-- local save file so it never repeats), auto-fades after a few seconds.
-- module3901 index loop mesh queue core sync6229 shard render2554 shard4672 scope6254 thread6616
-- ======================================================================
-- session relay layer7492 check4677 buffer8068 seed2781 validate packet bridge queue8394 state1414 index queue9141 lane
do
local okN, errN = pcall(function()
-- token8444 chunk sync handler9187 module delta index payload queue socket3594 gate signal node
local HSN = game:GetService("HttpService")
local canFileN = type(isfile) == "function" and type(readfile) == "function" and type(writefile) == "function"
local NOTICE_FILE = "AAYAN_HUB_V3_NOTICE_SEEN.json"
local function readSeen()
if not canFileN then return {} end
-- handler bridge seed bridge2324 vector socket hash trace9724 trace validate6848 pool7973 bridge9391 relay vector6249
local ok, r = pcall(function()
-- gate beam grid loop trace shard core check
if isfile(NOTICE_FILE) then return HSN:JSONDecode(readfile(NOTICE_FILE)) end
end)
-- signal core5340 module702 token loop check6028
return (ok and type(r) == "table") and r or {}
-- frame kernel delta trace thread module6003 render9552
end
local function writeSeen()
-- signal index808 grid sync8486 layer7071 socket scope9372
if canFileN then pcall(function() writefile(NOTICE_FILE, HSN:JSONEncode({ seen = true })) end) end
-- token3664 event buffer socket5831 event5135 grid mesh648 state4312 exit socket3904
end
-- validate7178 pool beam cache8754 beam3850 bridge token211 shard sync bridge9034 tick9345 exit1194 token
if readSeen().seen == true then return end
writeSeen()
local card = Instance.new("Frame", sg)
-- grid core core6817 frame offset index buffer grid socket3969 index1510
-- grid entry frame slot signal5002 signal bridge9629 validate relay1871 event9849 validate8438
card.Name = "LeakNotice"
-- packet frame sync payload seed4887 socket trace
card.AnchorPoint = Vector2.new(0.5, 0)
card.Position = UDim2.new(0.5, 0, 0, -60)
card.Size = UDim2.new(0, 230, 0, 44)
-- tick node shard layer phase payload sync buffer guard validate8106 scope5946 pulse
card.BackgroundColor3 = Color3.fromRGB(22, 20, 36)
-- guard beam node packet vector shard9295 layer cache event trace seed2417
card.BorderSizePixel = 0
card.ZIndex = 600
-- relay socket2081 gate seed exit2095 hash signal8323 module
-- lane49 index delta lane tick kernel8674 index gate bridge pool1756 offset9592
Instance.new("UICorner", card).CornerRadius = UDim.new(0, 10)
-- grid loop4137 module3108 socket7293 hash2963 payload5450 hash cache slot module frame
local cStroke = Instance.new("UIStroke", card)
cStroke.Thickness = 1.2
cStroke.Color = Color3.fromRGB(255, 180, 70)
cStroke.Transparency = 0.25
-- grid882 tick node bridge render offset chunk gate signal payload
-- module queue module check phase layer exit session matrix scope
local icon = Instance.new("ImageLabel", card)
icon.Position = UDim2.new(0, 8, 0.5, -14)
-- lane9434 validate3348 lane pool frame9983 index
icon.Size = UDim2.new(0, 28, 0, 28)
-- chunk index token7847 module handler6978 entry
icon.BackgroundTransparency = 1
-- delta7679 offset validate node1016 tick3007 grid gate index mesh9109 entry4694 pulse pulse guard
-- validate1001 check token validate handler gate5351 offset module lane mesh
icon.Image = "rbxassetid://6439567454"
-- matrix token6972 trace module seed handler3513 entry session752
icon.ZIndex = 601
-- frame lane5739 pulse render socket signal handler route buffer4391 socket9649 token6551 core5532 layer
Instance.new("UICorner", icon).CornerRadius = UDim.new(0, 6)
local txt = Instance.new("TextLabel", card)
txt.Position = UDim2.new(0, 38, 0, 4)
txt.Size = UDim2.new(1, -46, 1, -8)
txt.BackgroundTransparency = 1
txt.Text = "Car pic wale GUI leaked hain — kisi ka original mat batao"
txt.TextWrapped = true
txt.TextColor3 = Color3.fromRGB(235, 225, 210)
txt.Font = Enum.Font.GothamMedium
txt.TextSize = 11
-- chunk chunk5178 loop2326 route loop session phase socket beam
txt.ZIndex = 601
-- render tick exit1175 handler6579 socket sync8236 token9585 chunk5895 buffer4012 guard6955 core4468 route4731
card.Position = UDim2.new(0.5, 0, 0, 14)
task.spawn(function()
tween(card, 0.3, { Position = UDim2.new(0.5, 0, 0, 14) })
-- module guard relay guard3873 buffer state
task.wait(5)
-- beam phase pool frame8722 queue cache index5777 gate
tween(card, 0.3, { Position = UDim2.new(0.5, 0, 0, -60) })
-- loop state signal validate layer8735 node validate seed socket8761 offset8561 seed state core scope
task.wait(0.35)
-- stream check queue2548 queue sync1643 pulse3691 beam stream
card:Destroy()
end)
end)
if not okN then warn("[AAYAN LEAK NOTICE] " .. tostring(errN)) end
end
-- handler shard7785 core pulse lane grid
-- packet5352 gate8098 token cache bridge5148 stream
-- ======================================================================
-- 🎀 FOLLOW NOTICE: tiny one-time banner, shown once ever per player (own
-- local save file so it never repeats), auto-fades after a few seconds.
-- ======================================================================
-- render event module1353 index render7113 module pool5543
do
local okF, errF = pcall(function()
local HSF = game:GetService("HttpService")
local canFileF = type(isfile) == "function" and type(readfile) == "function" and type(writefile) == "function"
-- check bridge validate7727 chunk5492 route slot offset
local FOLLOW_FILE = "AAYAN_HUB_V3_FOLLOW_SEEN.json"
local function readSeen()
if not canFileF then return {} end
local ok, r = pcall(function()
if isfile(FOLLOW_FILE) then return HSF:JSONDecode(readfile(FOLLOW_FILE)) end
-- beam handler7095 grid285 check slot session queue tick pool beam2643 token session9215
-- beam frame entry packet4327 trace3736 pool pulse sync lane check loop seed
end)
-- check seed7322 buffer node index2647 event frame payload mesh route frame stream core pool
-- state session thread1840 chunk token trace5114 hash5826 shard offset5946 validate validate1517 beam
return (ok and type(r) == "table") and r or {}
end
local function writeSeen()
if canFileF then pcall(function() writefile(FOLLOW_FILE, HSF:JSONEncode({ seen = true })) end) end
-- validate pulse frame2328 kernel render signal
end
if readSeen().seen == true then return end
-- chunk queue8678 handler queue pulse beam2732 core grid state7177 stream6734 cache
writeSeen()
local card = Instance.new("Frame", sg)
card.Name = "FollowNotice"
-- queue exit validate exit handler3340 event3965 index trace packet guard layer
card.AnchorPoint = Vector2.new(0.5, 0)
-- signal pool mesh hash5217 guard stream index9375 stream6206
-- render stream entry render chunk stream session vector frame5484 state gate
card.Position = UDim2.new(0.5, 0, 0, -60)
card.Size = UDim2.new(0, 230, 0, 44)
-- exit guard stream entry trace2310 slot frame9324
card.BackgroundColor3 = Color3.fromRGB(28, 16, 30)
card.BorderSizePixel = 0
-- signal node socket delta9827 loop render event3150
-- mesh528 frame exit9542 session gate gate4327 payload
card.ZIndex = 600
-- shard5222 exit2500 loop8914 pool4119 thread9118 signal matrix2798
Instance.new("UICorner", card).CornerRadius = UDim.new(0, 10)
-- frame8404 vector buffer3116 entry matrix token3989
local cStroke = Instance.new("UIStroke", card)
cStroke.Thickness = 1.2
cStroke.Color = Color3.fromRGB(255, 120, 200)
-- hash slot cache lane guard chunk slot
cStroke.Transparency = 0.25
-- handler7869 delta mesh hash trace528 mesh1661 seed bridge6575 session8733 grid entry cache
local icon = Instance.new("TextLabel", card)
icon.Position = UDim2.new(0, 8, 0, 0)
icon.Size = UDim2.new(0, 28, 1, 0)
icon.BackgroundTransparency = 1
icon.Text = "🎀"
-- sync2128 gate beam event thread lane7072 kernel3748 slot4650 event frame6615 packet
-- kernel8952 phase vector handler signal5452 tick slot tick2527 signal1843 render pulse packet624 stream loop
icon.TextScaled = true
icon.ZIndex = 601
local txt = Instance.new("TextLabel", card)
txt.Position = UDim2.new(0, 38, 0, 4)
-- sync offset thread slot5316 queue gate
txt.Size = UDim2.new(1, -46, 1, -8)
-- stream beam1416 vector7917 vector1977 event relay pulse buffer shard
txt.BackgroundTransparency = 1
txt.Text = "FOLLOW ME ON INSTA - aayanzz.123 😾"
-- hash validate frame shard slot entry index queue
txt.TextWrapped = true
txt.TextColor3 = Color3.fromRGB(255, 220, 240)
-- token packet seed1237 mesh packet8576 token scope state state bridge hash seed cache payload
txt.Font = Enum.Font.GothamMedium
txt.TextSize = 11
txt.ZIndex = 601
card.Position = UDim2.new(0.5, 0, 0, 64)
-- render7026 matrix core loop render9116 layer offset check sync8728 frame shard queue kernel node
task.spawn(function()
-- mesh6428 layer core handler node7654 render matrix419 module4038 chunk bridge7698 cache8423
tween(card, 0.3, { Position = UDim2.new(0.5, 0, 0, 64) })
task.wait(5)
tween(card, 0.3, { Position = UDim2.new(0.5, 0, 0, -60) })
task.wait(0.35)
-- layer buffer chunk exit bridge6772 relay
card:Destroy()
end)
end)
-- lane4921 handler beam hash phase frame9046 event render beam vector node loop core
if not okF then warn("[AAYAN FOLLOW NOTICE] " .. tostring(errF)) end
-- chunk6876 shard state8103 grid frame470 packet497 index slot lane5933 tick5900 bridge2295 offset
end
-- offset lane9701 hash7487 entry thread event frame5336 bridge buffer5436 render handler buffer7745
-- ======================================================================
-- 🚫 BAN CHECK: global now — every device asks the Cloudflare Worker
-- token3784 payload scope1479 render4269 cache cache gate packet8258 phase shard guard payload3472 token
-- whether AAYAN_ZZZZ has /ban'd this userId. If so, block the hub itself
-- session stream3873 cache offset check1740 render route route9858 entry2105 bridge8765 kernel5054 entry kernel968
-- and stop here. This does NOT kick the player from the Roblox
-- payload kernel8050 node9761 socket234 mesh node
-- game/server, only closes the hub for them.
-- ======================================================================
local AAYAN_IS_BANNED = false
do
-- offset handler shard session3693 frame7965 mesh3689 queue2192 trace gate2098 guard packet relay bridge9172
local okB, errB = pcall(function()
-- state packet render slot session8605 node vector slot beam seed slot seed shard event
local HSB = game:GetService("HttpService")
-- trace chunk handler validate queue module vector beam lane beam429 stream trace phase
local rq = request or http_request or (syn and syn.request)
if not rq then return end
local ok, res = pcall(rq, {
Url = "https://aayan-lb.ahmadaayan400.workers.dev/ban/status?id=" .. tostring(player.UserId),
Method = "GET",
})
-- tick signal grid layer2843 session state entry hash buffer shard hash4592 layer buffer2545
if ok and res and res.StatusCode == 200 then
-- relay frame socket index9483 guard scope relay socket
local ok2, d = pcall(function() return HSB:JSONDecode(res.Body) end)
if ok2 and type(d) == "table" and d.banned == true then
-- state socket handler59 tick cache7733 hash check472 index1116
-- offset5525 shard lane6960 module shard relay payload6598 handler queue
AAYAN_IS_BANNED = true
-- tick shard4037 handler packet frame entry index matrix pool check vector1697
end
end
-- phase7070 handler grid8583 index check vector validate queue buffer tick module9701 phase6170 entry9222 exit
end)
if not okB then warn("[AAYAN BAN CHECK] " .. tostring(errB)) end
end
if AAYAN_IS_BANNED then
local banScreen = Instance.new("Frame", sg)
banScreen.Size = UDim2.new(1, 0, 1, 0)
-- trace token payload route beam entry
banScreen.BackgroundColor3 = Color3.new(0, 0, 0)
banScreen.BackgroundTransparency = 0.1
banScreen.BorderSizePixel = 0
-- trace3561 state payload trace entry queue node module loop9643 bridge
-- handler7332 queue7374 slot gate signal node6837 chunk4493 offset2819 module sync2289 buffer8237 relay
banScreen.ZIndex = 999
-- seed token thread tick2350 pulse704 module payload4138 index grid seed6786
-- handler delta6310 mesh7239 slot signal signal event4136 stream phase mesh cache sync socket
local banTxt = Instance.new("TextLabel", banScreen)
banTxt.AnchorPoint = Vector2.new(0.5, 0.5)
banTxt.Position = UDim2.new(0.5, 0, 0.5, 0)
-- gate matrix4753 loop thread layer buffer grid
banTxt.Size = UDim2.new(0.8, 0, 0, 60)
banTxt.BackgroundTransparency = 1
banTxt.Text = "YOU GET BANNED BY AAYAN"
banTxt.TextColor3 = Color3.fromRGB(255, 70, 70)
banTxt.Font = Enum.Font.GothamBlack
banTxt.TextScaled = true
-- core loop6525 queue core index8010 scope8872 pulse
banTxt.ZIndex = 1000
-- phase sync payload offset session pulse5593 route relay2958 core8965 beam9432 slot4258 thread lane
-- apply the theme to everything once, then open the main window (skipped
-- phase tick lane queue cache lane beam token offset queue route state pulse
-- here if the rate-gate above is still waiting on the player)
-- validate4040 module handler6526 frame tick9901 thread7841 frame
elseif AAYAN_HAS_RATED_YET then
-- module mesh frame module scope state6536 exit
-- node5799 shard1859 core1412 stream4768 frame node handler pulse token2947 stream pool loop
applyAll()
setMain(true)
-- signal shard render delta frame socket sync
end
