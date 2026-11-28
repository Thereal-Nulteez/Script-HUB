-- [[ NT Team Hub - UNIVERSAL SECURE KEY SYSTEM (GLASS & MOTION EDITION) ]]
-- Support: https://discord.gg/v4ku368Hma
-- Supports: PC & Mobile (Delta, Codex, Arceus X, Velocity, Fluxus, Hydrogen, etc.)

-------------------------------------------------------------------------------
--! CONFIGURATION ZONE
-------------------------------------------------------------------------------
local Config = {
    -- [1] PlatoBoost Settings
    ServiceId       = 0,
    PlatoSecret     = "YOUR_SECRET",

    -- [2] Anti-Bypass / Global Secret Variable
    Secret          = "YOUR_GLOBAL_SECRET",
    
    -- [3] Scripts & Links
    MainScriptURL   = "https://pastefy.app/ZDUWj5KU/raw",
    
    -- [4] Social Media Settings
    ShowDiscord     = true,
    DiscordURL      = "https://discord.gg/v4ku368Hma",
    
    ShowInstagram   = true,
    InstagramURL    = "https://www.instagram.com/nulteez/",
    
    ShowYoutube     = true,
    YoutubeURL      = "https://www.youtube.com/@ProdbyNulteez",

    -- [5] File System
    KeyFileName     = "YOU_SAVE_KEY_NAME.txt",

    -- [6] GUI Management
    OldGuiName      = "NT Team Hub",
    MainGuiName     = "NT Team Hub",

    -- [7] Hub Information & UI Text
    HubName         = "Welcome to YOUR_HUB_NAME",
    HubDescription  = "YOUR_TITLE"
}

-------------------------------------------------------------------------------
--! LIBRARIES (JSON & CRYPTOGRAPHY) - DO NOT MODIFY
-------------------------------------------------------------------------------
local a=2^32;local b=a-1;local function c(d,e)local f,g=0,1;while d~=0 or e~=0 do local h,i=d%2,e%2;local j=(h+i)%2;f=f+j*g;d=math.floor(d/2)e=math.floor(e/2)g=g*2 end;return f%a end;local function k(d,e,l,...)local m;if e then d=d%a;e=e%a;m=c(d,e)if l then m=k(m,l,...)end;return m elseif d then return d%a else return 0 end end;local function n(d,e,l,...)local m;if e then d=d%a;e=e%a;m=(d+e-c(d,e))/2;if l then m=n(m,l,...)end;return m elseif d then return d%a else return b end end;local function o(p)return b-p end;local function q(d,r)if r<0 then return lshift(d,-r)end;return math.floor(d%2^32/2^r)end;local function s(p,r)if r>31 or r<-31 then return 0 end;return q(p%a,r)end;local function lshift(d,r)if r<0 then return s(d,-r)end;return d*2^r%2^32 end;local function t(p,r)p=p%a;r=r%32;local u=n(p,2^r-1)return s(p,r)+lshift(u,32-r)end;local v={0x428a2f98,0x71374491,0xb5c0fbcf,0xe9b5dba5,0x3956c25b,0x59f111f1,0x923f82a4,0xab1c5ed5,0xd807aa98,0x12835b01,0x243185be,0x550c7dc3,0x72be5d74,0x80deb1fe,0x9bdc06a7,0xc19bf174,0xe49b69c1,0xefbe4786,0x0fc19dc6,0x240ca1cc,0x2de92c6f,0x4a7484aa,0x5cb0a9dc,0x76f988da,0x983e5152,0xa831c66d,0xb00327c8,0xbf597fc7,0xc6e00bf3,0xd5a79147,0x06ca6351,0x14292967,0x27b70a85,0x2e1b2138,0x4d2c6dfc,0x53380d13,0x650a7354,0x766a0abb,0x81c2c92e,0x92722c85,0xa2bfe8a1,0xa81a664b,0xc24b8b70,0xc76c51a3,0xd192e819,0xd6990624,0xf40e3585,0x106aa070,0x19a4c116,0x1e376c08,0x2748774c,0x34b0bcb5,0x391c0cb3,0x4ed8aa4a,0x5b9cca4f,0x682e6ff3,0x748f82ee,0x78a5636f,0x84c87814,0x8cc70208,0x90befffa,0xa4506ceb,0xbef9a3f7,0xc67178f2}local function w(x)return string.gsub(x,".",function(l)return string.format("%02x",string.byte(l))end)end;local function y(z,A)local x=""for B=1,A do local C=z%256;x=string.char(C)..x;z=(z-C)/256 end;return x end;local function D(x,B)local A=0;for B=B,B+3 do A=A*256+string.byte(x,B)end;return A end;local function E(F,G)local H=64-(G+9)%64;G=y(8*G,8)F=F.."\128"..string.rep("\0",H)..G;assert(#F%64==0)return F end;local function I(J)J[1]=0x6a09e667;J[2]=0xbb67ae85;J[3]=0x3c6ef372;J[4]=0xa54ff53a;J[5]=0x510e527f;J[6]=0x9b05688c;J[7]=0x1f83d9ab;J[8]=0x5be0cd19;return J end;local function K(F,B,J)local L={}for M=1,16 do L[M]=D(F,B+(M-1)*4)end;for M=17,64 do local N=L[M-15]local O=k(t(N,7),t(N,18),s(N,3))N=L[M-2]L[M]=(L[M-16]+O+L[M-7]+k(t(N,17),t(N,19),s(N,10)))%a end;local d,e,l,P,Q,R,S,T=J[1],J[2],J[3],J[4],J[5],J[6],J[7],J[8]for B=1,64 do local O=k(t(d,2),t(d,13),t(d,22))local U=k(n(d,e),n(d,l),n(e,l))local V=(O+U)%a;local W=k(t(Q,6),t(Q,11),t(Q,25))local X=k(n(Q,R),n(o(Q),S))local Y=(T+W+X+v[B]+L[B])%a;T=S;S=R;R=Q;Q=(P+Y)%a;P=l;l=e;e=d;d=(Y+V)%a end;J[1]=(J[1]+d)%a;J[2]=(J[2]+e)%a;J[3]=(J[3]+l)%a;J[4]=(J[4]+P)%a;J[5]=(J[5]+Q)%a;J[6]=(J[6]+R)%a;J[7]=(J[7]+S)%a;J[8]=(J[8]+T)%a end;local function Z(F)F=E(F,#F)local J=I({})for B=1,#F,64 do K(F,B,J)end;return w(y(J[1],4)..y(J[2],4)..y(J[3],4)..y(J[4],4)..y(J[5],4)..y(J[6],4)..y(J[7],4)..y(J[8],4))end;local e;local l={["\\"]="\\",["\""]="\"",["\b"]="b",["\f"]="f",["\n"]="n",["\r"]="r",["\t"]="t"}local P={["/"]="/"}for Q,R in pairs(l)do P[R]=Q end;local S=function(T)return"\\"..(l[T]or string.format("u%04x",T:byte()))end;local B=function(M)return"null"end;local v=function(M,z)local _={}z=z or{}if z[M]then error("circular reference")end;z[M]=true;if rawget(M,1)~=nil or next(M)==nil then local A=0;for Q in pairs(M)do if type(Q)~="number"then error("invalid table: mixed or invalid key types")end;A=A+1 end;if A~=#M then error("invalid table: sparse array")end;for a0,R in ipairs(M)do table.insert(_,e(R,z))end;z[M]=nil;return"["..table.concat(_,",").."]"else for Q,R in pairs(M)do if type(Q)~="string"then error("invalid table: mixed or invalid key types")end;table.insert(_,e(Q,z)..":"..e(R,z))end;z[M]=nil;return"{"..table.concat(_,",").."}"end end;local g=function(M)return'"'..M:gsub('[%z\1-\31\\\"]',S)..'"'end;local a1=function(M)if M~=M or M<=-math.huge or M>=math.huge then error("unexpected number value '"..tostring(M).."'")end;return string.format("%.14g",M)end;local j={["nil"]=B,["table"]=v,["string"]=g,["number"]=a1,["boolean"]=tostring}e=function(M,z)local x=type(M)local a2=j[x]if a2 then return a2(M,z)end;error("unexpected type '"..x.."'")end;local a3=function(M)return e(M)end;local a4;local N=function(...)local _={}for a0=1,select("#",...)do _[select(a0,...)]=true end;return _ end;local L=N(" ","\t","\r","\n")local p=N(" ","\t","\r","\n","]","}",",")local a5=N("\\","/",'"',"b","f","n","r","t","u")local m=N("true","false","null")local a6={["true"]=true,["false"]=false,["null"]=nil}local a7=function(a8,a9,aa,ab)for a0=a9,#a8 do if aa[a8:sub(a0,a0)]~=ab then return a0 end end;return#a8+1 end;local ac=function(a8,a9,J)local ad=1;local ae=1;for a0=1,a9-1 do ae=ae+1;if a8:sub(a0,a0)=="\n"then ad=ad+1;ae=1 end end;error(string.format("%s at line %d col %d",J,ad,ae))end;local af=function(A)local a2=math.floor;if A<=0x7f then return string.char(A)elseif A<=0x7ff then return string.char(a2(A/64)+192,A%64+128)elseif A<=0xffff then return string.char(a2(A/4096)+224,a2(A%4096/64)+128,A%64+128)elseif A<=0x10ffff then return string.char(a2(A/262144)+240,a2(A%262144/4096)+128,a2(A%4096/64)+128,A%64+128)end;error(string.format("invalid unicode codepoint '%x'",A))end;local ag=function(ah)local ai=tonumber(ah:sub(1,4),16)local aj=tonumber(ah:sub(7,10),16)if aj then return af((ai-0xd800)*0x400+aj-0xdc00+0x10000)else return af(ai)end end;local ak=function(a8,a0)local _=""local al=a0+1;local Q=al;while al<=#a8 do local am=a8:byte(al)if am<32 then ac(a8,al,"control character in string")elseif am==92 then _=_..a8:sub(Q,al-1)al=al+1;local T=a8:sub(al,al)if T=="u"then local an=a8:match("^[dD][89aAbB]%x%x\\u%x%x%x%x",al+1)or a8:match("^%x%x%x%x",al+1)or ac(a8,al-1,"invalid unicode escape in string")_=_..ag(an)al=al+#an else if not a5[T]then ac(a8,al-1,"invalid escape char '"..T.."' in string")end;_=_..P[T]end;Q=al+1 elseif am==34 then _=_..a8:sub(Q,al-1)return _,al+1 end;al=al+1 end;ac(a8,a0,"expected closing quote for string")end;local ao=function(a8,a0)local am=a7(a8,a0,p)local ah=a8:sub(a0,am-1)local A=tonumber(ah)if not A then ac(a8,a0,"invalid number '"..ah.."'")end;return A,am end;local ap=function(a8,a0)local am=a7(a8,a0,p)local aq=a8:sub(a0,am-1)if not m[aq]then ac(a8,a0,"invalid literal '"..aq.."'")end;return a6[aq],am end;local ar=function(a8,a0)local _={}local A=1;a0=a0+1;while 1 do local am;a0=a7(a8,a0,L,true)if a8:sub(a0,a0)=="]"then a0=a0+1;break end;am,a0=a4(a8,a0)_[A]=am;A=A+1;a0=a7(a8,a0,L,true)local as=a8:sub(a0,a0)a0=a0+1;if as=="]"then break end;if as~=","then ac(a8,a0,"expected ']' or ','")end end;return _,a0 end;local at=function(a8,a0)local _={}a0=a0+1;while 1 do local au,M;a0=a7(a8,a0,L,true)if a8:sub(a0,a0)=="}"then a0=a0+1;break end;if a8:sub(a0,a0)~='"'then ac(a8,a0,"expected string for key")end;au,a0=a4(a8,a0)a0=a7(a8,a0,L,true)if a8:sub(a0,a0)~=":"then ac(a8,a0,"expected ':' after key")end;a0=a7(a8,a0+1,L,true)M,a0=a4(a8,a0)_[au]=M;a0=a7(a8,a0,L,true)local as=a8:sub(a0,a0)a0=a0+1;if as=="}"then break end;if as~=","then ac(a8,a0,"expected '}' or ','")end end;return _,a0 end;local av={['"']=ak,["0"]=ao,["1"]=ao,["2"]=ao,["3"]=ao,["4"]=ao,["5"]=ao,["6"]=ao,["7"]=ao,["8"]=ao,["9"]=ao,["-"]=ao,["t"]=ap,["f"]=ap,["n"]=ap,["["]=ar,["{"]=at}a4=function(a8,a9)local as=a8:sub(a9,a9)local a2=av[as]if a2 then return a2(a8,a9)end;ac(a8,a9,"unexpected character '"..as.."'")end;local aw=function(a8)if type(a8)~="string"then error("expected argument of type string, got "..type(a8))end;local _,a9=a4(a8,a7(a8,1,L,true))a9=a7(a8,a9,L,true)if a9<=#a8 then ac(a8,a9,"trailing garbage")end;return _ end;
local lEncode, lDecode, lDigest = a3, aw, Z;

-------------------------------------------------------------------------------
--! CORE FUNCTIONS (REQUESTS & VERIFICATION)
-------------------------------------------------------------------------------

local useNonce = true

local function safeRequest(options)
    local req = request or http_request or syn_request or (http and http.request)
    if not req then return nil, "HTTP requests not supported" end
    local success, response = pcall(function() return req(options) end)
    if success and response then return response else return nil, "Connection Error" end
end

local fSetClipboard = setclipboard or toclipboard or function() end
local fStringChar, fToString, fOsTime, fMathRandom, fMathFloor = string.char, tostring, os.time, math.random, math.floor
local fGetHwid = gethwid or function() return game:GetService("RbxAnalyticsService"):GetClientId() end

local cachedLink, cachedTime = "", 0
local host = "https://api.platoboost.com"

local function checkConnectivity()
    local response = safeRequest({Url = host .. "/public/connectivity", Method = "GET"})
    if not response or (response.StatusCode ~= 200 and response.StatusCode ~= 429) then
        host = "https://api.platoboost.net"
    end
end
checkConnectivity()

local function generateNonce()
    local str = ""
    for _ = 1, 16 do str = str .. fStringChar(fMathFloor(fMathRandom() * (122 - 97 + 1)) + 97) end
    return str
end

local function cacheLink()
    if cachedTime + (10*60) < fOsTime() then
        local response, err = safeRequest({
            Url = host .. "/public/start",
            Method = "POST",
            Body = lEncode({service = Config.ServiceId, identifier = lDigest(fGetHwid())}),
            Headers = {["Content-Type"] = "application/json"}
        })
        if response and response.StatusCode == 200 then
            local decoded = lDecode(response.Body)
            if decoded.success then
                cachedLink = decoded.data.url
                cachedTime = fOsTime()
                return true, cachedLink
            end
        end
        return false, err or "Server Unreachable"
    end
    return true, cachedLink
end

local function redeemKey(key)
    local nonce = generateNonce()
    local body = {identifier = lDigest(fGetHwid()), key = key}
    if useNonce then body.nonce = nonce end
    
    local response, err = safeRequest({
        Url = host .. "/public/redeem/" .. fToString(Config.ServiceId),
        Method = "POST",
        Body = lEncode(body),
        Headers = {["Content-Type"] = "application/json"}
    })
    
    if response and response.StatusCode == 200 then
        local decoded = lDecode(response.Body)
        if decoded.success and decoded.data.valid then
            if useNonce then
                if decoded.data.hash == lDigest("true" .. "-" .. nonce .. "-" .. Config.PlatoSecret) then 
                    if writefile then writefile(Config.KeyFileName, key) end
                    return true, "Success" 
                end
                return false, "Integrity Check Failed"
            end
            if writefile then writefile(Config.KeyFileName, key) end
            return true, "Success"
        end
        return false, decoded.message or "Invalid key"
    end
    return false, err or "Server Error"
end

-------------------------------------------------------------------------------
--! GUI & MAIN SCRIPT EXECUTION
-------------------------------------------------------------------------------

local TweenService = game:GetService("TweenService")

local function StartMainScript()
    local player = game:GetService("Players").LocalPlayer
    local pGui = player:WaitForChild("PlayerGui")
    
    if pGui:FindFirstChild(Config.OldGuiName) then 
        pGui[Config.OldGuiName]:Destroy() 
        task.wait(0.1)
    end
    
    _G[Config.Secret] = true 
    loadstring(game:HttpGet(Config.MainScriptURL))()
end

-- เอฟเฟกต์แสงวิ่งผ่านปุ่ม (Shimmer Sweep)
local function AttachShimmerEffect(parentObj, delayOffset)
    local shimmerHolder = Instance.new("Frame")
    shimmerHolder.Name = "ShimmerHolder"
    shimmerHolder.Size = UDim2.fromScale(1, 1)
    shimmerHolder.BackgroundTransparency = 1
    shimmerHolder.ClipsDescendants = true
    shimmerHolder.ZIndex = parentObj.ZIndex + 1
    shimmerHolder.Parent = parentObj

    local corner = parentObj:FindFirstChildOfClass("UICorner")
    if corner then
        Instance.new("UICorner", shimmerHolder).CornerRadius = corner.CornerRadius
    end

    local sweep = Instance.new("Frame")
    sweep.Size = UDim2.new(1, 0, 1, 0)
    sweep.BackgroundColor3 = Color3.fromRGB(185, 225, 255)
    sweep.BackgroundTransparency = 0.84
    sweep.BorderSizePixel = 0
    sweep.ZIndex = shimmerHolder.ZIndex
    sweep.Parent = shimmerHolder

    local grad = Instance.new("UIGradient")
    grad.Rotation = 25
    grad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0.0, 1.0),
        NumberSequenceKeypoint.new(0.35, 1.0),
        NumberSequenceKeypoint.new(0.5, 0.25),
        NumberSequenceKeypoint.new(0.65, 1.0),
        NumberSequenceKeypoint.new(1.0, 1.0)
    })
    grad.Offset = Vector2.new(-1.3, 0)
    grad.Parent = sweep

    task.spawn(function()
        task.wait(delayOffset or 0)
        while parentObj and parentObj.Parent do
            grad.Offset = Vector2.new(-1.3, 0)
            local tw = TweenService:Create(
                grad,
                TweenInfo.new(1.45, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
                {Offset = Vector2.new(1.3, 0)}
            )
            tw:Play()
            tw.Completed:Wait()
            task.wait(2.2)
        end
    end)
end

-- เอฟเฟกต์กดปุ่มแล้วยุบ-เด้ง + สว่างขอบ (Button Micro-Interaction)
local function AttachButtonMotion(btn, stroke, baseColor, hoverColor)
    local btnScale = Instance.new("UIScale")
    btnScale.Scale = 1
    btnScale.Parent = btn

    btn.MouseEnter:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            BackgroundColor3 = hoverColor
        }):Play()
        if stroke then
            TweenService:Create(stroke, TweenInfo.new(0.18), {Transparency = 0.05}):Play()
        end
    end)

    btn.MouseLeave:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            BackgroundColor3 = baseColor
        }):Play()
        TweenService:Create(btnScale, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Scale = 1
        }):Play()
        if stroke then
            TweenService:Create(stroke, TweenInfo.new(0.2), {Transparency = 0.3}):Play()
        end
    end)

    btn.MouseButton1Down:Connect(function()
        TweenService:Create(btnScale, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Scale = 0.95
        }):Play()
    end)

    btn.MouseButton1Up:Connect(function()
        TweenService:Create(btnScale, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Scale = 1
        }):Play()
    end)
end

local function CreateGUI()
    local player = game:GetService("Players").LocalPlayer
    local coreGui = game:GetService("CoreGui")
    local targetParent = pcall(function() return coreGui end) and coreGui or player:WaitForChild("PlayerGui")
    
    if targetParent:FindFirstChild("Nulteez_KeySystem") then targetParent.Nulteez_KeySystem:Destroy() end

    -- Blue Glassmorphism Palette (สไตล์ Fishy Hub โทนฟ้า)
    local Theme = {
        CardBg       = Color3.fromRGB(16, 26, 48),
        CardTransp   = 0.34, -- โปร่งแสงเห็นฉากหลังชัดขึ้นแบบ Fishy Hub
        HeaderBg     = Color3.fromRGB(22, 40, 74),
        HeaderTransp = 0.45,
        StrokeBlue   = Color3.fromRGB(95, 180, 255),
        StrokeSubtle = Color3.fromRGB(65, 125, 205),
        InputBg      = Color3.fromRGB(12, 22, 42),
        TextMain     = Color3.fromRGB(245, 250, 255),
        TextSub      = Color3.fromRGB(165, 205, 245),
        AccentBlue   = Color3.fromRGB(38, 132, 255),
        AccentHover  = Color3.fromRGB(64, 154, 255),
        SecondaryBtn = Color3.fromRGB(24, 48, 88),
        SecondaryHov = Color3.fromRGB(34, 66, 118),
        Success      = Color3.fromRGB(65, 235, 145),
        Error        = Color3.fromRGB(255, 90, 110)
    }

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "Nulteez_KeySystem"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.Parent = targetParent

    local socialCount = (Config.ShowDiscord and 1 or 0) + (Config.ShowInstagram and 1 or 0) + (Config.ShowYoutube and 1 or 0)
    local cardHeight = (socialCount > 0) and 355 or 315

    -- Main Card
    local MainFrame = Instance.new("Frame")
    MainFrame.Name = "MainCard"
    MainFrame.Size = UDim2.fromOffset(470, cardHeight)
    MainFrame.Position = UDim2.new(0.5, -235, 0.5, -math.floor(cardHeight / 2))
    MainFrame.BackgroundColor3 = Theme.CardBg
    MainFrame.BackgroundTransparency = 1 -- เริ่มที่โปร่งใสเพื่อทำ Fade-in
    MainFrame.BorderSizePixel = 0
    MainFrame.ClipsDescendants = true
    MainFrame.Active = true
    MainFrame.Draggable = true
    MainFrame.Parent = ScreenGui

    -- Responsive + Pop-in Scale
    local UIScale = Instance.new("UIScale")
    UIScale.Scale = 0.82
    UIScale.Parent = MainFrame

    local function getTargetScale()
        local viewport = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(1280, 720)
        local scaleX = (viewport.X - 24) / 470
        local scaleY = (viewport.Y - 24) / (cardHeight + 25)
        return math.clamp(math.min(scaleX, scaleY, 1), 0.65, 1)
    end

    Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 15)

    local CardStroke = Instance.new("UIStroke")
    CardStroke.Thickness = 1.6
    CardStroke.Color = Theme.StrokeBlue
    CardStroke.Transparency = 1
    CardStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    CardStroke.Parent = MainFrame

    local CardGradient = Instance.new("UIGradient")
    CardGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(48, 102, 185)),
        ColorSequenceKeypoint.new(0.45, Color3.fromRGB(20, 38, 72)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(12, 22, 42))
    })
    CardGradient.Rotation = 135
    CardGradient.Parent = MainFrame

    -- แสง Ambient Glow ลอยช้า ๆ ด้านหลังกระจก (แบบวงกลมเรืองแสงในคลิป)
    local GlowOrb1 = Instance.new("Frame")
    GlowOrb1.Size = UDim2.fromOffset(220, 220)
    GlowOrb1.Position = UDim2.fromOffset(-40, -50)
    GlowOrb1.BackgroundColor3 = Color3.fromRGB(56, 155, 255)
    GlowOrb1.BackgroundTransparency = 0.88
    GlowOrb1.BorderSizePixel = 0
    GlowOrb1.ZIndex = 1
    GlowOrb1.Parent = MainFrame
    Instance.new("UICorner", GlowOrb1).CornerRadius = UDim.new(1, 0)

    local GlowOrb2 = Instance.new("Frame")
    GlowOrb2.Size = UDim2.fromOffset(200, 200)
    GlowOrb2.Position = UDim2.new(1, -150, 1, -140)
    GlowOrb2.BackgroundColor3 = Color3.fromRGB(30, 110, 235)
    GlowOrb2.BackgroundTransparency = 0.88
    GlowOrb2.BorderSizePixel = 0
    GlowOrb2.ZIndex = 1
    GlowOrb2.Parent = MainFrame
    Instance.new("UICorner", GlowOrb2).CornerRadius = UDim.new(1, 0)

    -- อนิเมชันวงแสงลอยเบา ๆ
    task.spawn(function()
        while MainFrame and MainFrame.Parent do
            local t1 = TweenService:Create(GlowOrb1, TweenInfo.new(4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                Position = UDim2.fromOffset(20, -25)
            })
            local t2 = TweenService:Create(GlowOrb2, TweenInfo.new(4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                Position = UDim2.new(1, -195, 1, -165)
            })
            t1:Play(); t2:Play()
            t1.Completed:Wait()
            if not (MainFrame and MainFrame.Parent) then break end
            local t3 = TweenService:Create(GlowOrb1, TweenInfo.new(4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                Position = UDim2.fromOffset(-40, -50)
            })
            local t4 = TweenService:Create(GlowOrb2, TweenInfo.new(4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                Position = UDim2.new(1, -150, 1, -140)
            })
            t3:Play(); t4:Play()
            t3.Completed:Wait()
        end
    end)

    -- เส้นไฮไลต์สว่างขอบบนสุดของหน้าต่าง (Top Edge Highlight)
    local TopHighlight = Instance.new("Frame")
    TopHighlight.Size = UDim2.new(0.65, 0, 0, 2)
    TopHighlight.Position = UDim2.new(0.175, 0, 0, 0)
    TopHighlight.BackgroundColor3 = Color3.fromRGB(165, 220, 255)
    TopHighlight.BackgroundTransparency = 0.25
    TopHighlight.BorderSizePixel = 0
    TopHighlight.ZIndex = 4
    TopHighlight.Parent = MainFrame

    local TopHLGrad = Instance.new("UIGradient")
    TopHLGrad.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.5, 0),
        NumberSequenceKeypoint.new(1, 1)
    })
    TopHLGrad.Parent = TopHighlight

    -- Top Header Bar
    local HeaderFrame = Instance.new("Frame")
    HeaderFrame.Name = "Header"
    HeaderFrame.Size = UDim2.new(1, 0, 0, 68)
    HeaderFrame.BackgroundColor3 = Theme.HeaderBg
    HeaderFrame.BackgroundTransparency = Theme.HeaderTransp
    HeaderFrame.BorderSizePixel = 0
    HeaderFrame.ZIndex = 2
    HeaderFrame.Parent = MainFrame

    local HeaderDivider = Instance.new("Frame")
    HeaderDivider.Size = UDim2.new(1, 0, 0, 1)
    HeaderDivider.Position = UDim2.new(0, 0, 1, 0)
    HeaderDivider.BackgroundColor3 = Theme.StrokeBlue
    HeaderDivider.BackgroundTransparency = 0.65
    HeaderDivider.BorderSizePixel = 0
    HeaderDivider.ZIndex = 3
    HeaderDivider.Parent = HeaderFrame

    local TitleLabel = Instance.new("TextLabel")
    TitleLabel.Name = "Title"
    TitleLabel.Size = UDim2.new(1, -90, 0, 28)
    TitleLabel.Position = UDim2.fromOffset(45, 11)
    TitleLabel.BackgroundTransparency = 1
    TitleLabel.Text = Config.HubName
    TitleLabel.TextColor3 = Theme.TextMain
    TitleLabel.Font = Enum.Font.GothamBold
    TitleLabel.TextSize = 18
    TitleLabel.TextXAlignment = Enum.TextXAlignment.Center
    TitleLabel.ZIndex = 3
    TitleLabel.Parent = HeaderFrame

    local SubLabel = Instance.new("TextLabel")
    SubLabel.Name = "Subtitle"
    SubLabel.Size = UDim2.new(1, -90, 0, 18)
    SubLabel.Position = UDim2.fromOffset(45, 39)
    SubLabel.BackgroundTransparency = 1
    SubLabel.Text = Config.HubDescription
    SubLabel.TextColor3 = Theme.TextSub
    SubLabel.Font = Enum.Font.GothamMedium
    SubLabel.TextSize = 12
    SubLabel.TextXAlignment = Enum.TextXAlignment.Center
    SubLabel.ZIndex = 3
    SubLabel.Parent = HeaderFrame

    local CloseBtn = Instance.new("TextButton")
    CloseBtn.Name = "CloseButton"
    CloseBtn.Size = UDim2.fromOffset(32, 32)
    CloseBtn.Position = UDim2.new(1, -44, 0.5, -16)
    CloseBtn.BackgroundColor3 = Color3.fromRGB(30, 58, 105)
    CloseBtn.BackgroundTransparency = 0.45
    CloseBtn.Text = "x"
    CloseBtn.TextColor3 = Theme.TextSub
    CloseBtn.Font = Enum.Font.GothamBold
    CloseBtn.TextSize = 15
    CloseBtn.ZIndex = 5
    CloseBtn.Parent = HeaderFrame
    Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 8)

    local function closeWithAnimation(callback)
        local outTween = TweenService:Create(UIScale, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
            Scale = 0.8
        })
        TweenService:Create(MainFrame, TweenInfo.new(0.2), {BackgroundTransparency = 1}):Play()
        TweenService:Create(CardStroke, TweenInfo.new(0.2), {Transparency = 1}):Play()
        outTween:Play()
        outTween.Completed:Wait()
        ScreenGui:Destroy()
        if callback then callback() end
    end

    CloseBtn.MouseButton1Click:Connect(function()
        closeWithAnimation()
    end)

    -- Section Label
    local SectionLabel = Instance.new("TextLabel")
    SectionLabel.Name = "SectionTitle"
    SectionLabel.Size = UDim2.new(1, -48, 0, 20)
    SectionLabel.Position = UDim2.fromOffset(24, 82)
    SectionLabel.BackgroundTransparency = 1
    SectionLabel.Text = "SECURE ACCESS"
    SectionLabel.TextColor3 = Theme.TextSub
    SectionLabel.Font = Enum.Font.GothamBold
    SectionLabel.TextSize = 11
    SectionLabel.TextXAlignment = Enum.TextXAlignment.Left
    SectionLabel.ZIndex = 3
    SectionLabel.Parent = MainFrame

    -- Key Input Box + Glow + Shimmer
    local InputBoxFrame = Instance.new("Frame")
    InputBoxFrame.Name = "KeyInputFrame"
    InputBoxFrame.Size = UDim2.new(1, -48, 0, 48)
    InputBoxFrame.Position = UDim2.fromOffset(24, 108)
    InputBoxFrame.BackgroundColor3 = Theme.InputBg
    InputBoxFrame.BackgroundTransparency = 0.32
    InputBoxFrame.BorderSizePixel = 0
    InputBoxFrame.ZIndex = 3
    InputBoxFrame.Parent = MainFrame
    Instance.new("UICorner", InputBoxFrame).CornerRadius = UDim.new(0, 11)

    local InputStroke = Instance.new("UIStroke")
    InputStroke.Thickness = 1.3
    InputStroke.Color = Theme.StrokeSubtle
    InputStroke.Transparency = 0.3
    InputStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    InputStroke.Parent = InputBoxFrame

    AttachShimmerEffect(InputBoxFrame, 0.3)

    local KeyIcon = Instance.new("TextLabel")
    KeyIcon.Size = UDim2.fromOffset(36, 48)
    KeyIcon.Position = UDim2.fromOffset(4, 0)
    KeyIcon.BackgroundTransparency = 1
    KeyIcon.Text = "🔑"
    KeyIcon.TextColor3 = Theme.StrokeBlue
    KeyIcon.TextSize = 16
    KeyIcon.Font = Enum.Font.GothamBold
    KeyIcon.ZIndex = 4
    KeyIcon.Parent = InputBoxFrame

    local KeyInput = Instance.new("TextBox")
    KeyInput.Name = "KeyInput"
    KeyInput.Size = UDim2.new(1, -52, 1, 0)
    KeyInput.Position = UDim2.fromOffset(42, 0)
    KeyInput.BackgroundTransparency = 1
    KeyInput.PlaceholderText = "Enter your key here..."
    KeyInput.PlaceholderColor3 = Color3.fromRGB(125, 165, 215)
    KeyInput.Text = ""
    KeyInput.TextColor3 = Theme.TextMain
    KeyInput.Font = Enum.Font.GothamSemibold
    KeyInput.TextSize = 14
    KeyInput.TextXAlignment = Enum.TextXAlignment.Left
    KeyInput.ClearTextOnFocus = false
    KeyInput.ZIndex = 4
    KeyInput.Parent = InputBoxFrame

    KeyInput.Focused:Connect(function()
        TweenService:Create(InputStroke, TweenInfo.new(0.2), {
            Color = Theme.AccentHover,
            Transparency = 0,
            Thickness = 1.8
        }):Play()
    end)
    KeyInput.FocusLost:Connect(function()
        TweenService:Create(InputStroke, TweenInfo.new(0.2), {
            Color = Theme.StrokeSubtle,
            Transparency = 0.3,
            Thickness = 1.3
        }):Play()
    end)

    -- Status Label
    local Status = Instance.new("TextLabel")
    Status.Name = "StatusLabel"
    Status.Size = UDim2.new(1, -48, 0, 22)
    Status.Position = UDim2.fromOffset(24, 166)
    Status.BackgroundTransparency = 1
    Status.Text = "Awaiting key verification..."
    Status.TextColor3 = Theme.TextSub
    Status.Font = Enum.Font.GothamMedium
    Status.TextSize = 12
    Status.TextXAlignment = Enum.TextXAlignment.Left
    Status.ZIndex = 3
    Status.Parent = MainFrame

    -- Primary Action Buttons: Get Key | Verify
    local ButtonRow = Instance.new("Frame")
    ButtonRow.Name = "ActionRow"
    ButtonRow.Size = UDim2.new(1, -48, 0, 48)
    ButtonRow.Position = UDim2.fromOffset(24, 194)
    ButtonRow.BackgroundTransparency = 1
    ButtonRow.ZIndex = 3
    ButtonRow.Parent = MainFrame

    local GetKeyBtn = Instance.new("TextButton")
    GetKeyBtn.Name = "GetKeyButton"
    GetKeyBtn.Size = UDim2.new(0.485, 0, 1, 0)
    GetKeyBtn.Position = UDim2.new(0, 0, 0, 0)
    GetKeyBtn.BackgroundColor3 = Theme.SecondaryBtn
    GetKeyBtn.BackgroundTransparency = 0.15
    GetKeyBtn.Text = "🗝 Get Key"
    GetKeyBtn.TextColor3 = Theme.TextMain
    GetKeyBtn.Font = Enum.Font.GothamBold
    GetKeyBtn.TextSize = 14
    GetKeyBtn.ZIndex = 4
    GetKeyBtn.Parent = ButtonRow
    Instance.new("UICorner", GetKeyBtn).CornerRadius = UDim.new(0, 11)

    local GetKeyStroke = Instance.new("UIStroke")
    GetKeyStroke.Thickness = 1.3
    GetKeyStroke.Color = Theme.StrokeBlue
    GetKeyStroke.Transparency = 0.3
    GetKeyStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    GetKeyStroke.Parent = GetKeyBtn

    AttachButtonMotion(GetKeyBtn, GetKeyStroke, Theme.SecondaryBtn, Theme.SecondaryHov)
    AttachShimmerEffect(GetKeyBtn, 0.9)

    local VerifyBtn = Instance.new("TextButton")
    VerifyBtn.Name = "VerifyButton"
    VerifyBtn.Size = UDim2.new(0.485, 0, 1, 0)
    VerifyBtn.Position = UDim2.new(0.515, 0, 0, 0)
    VerifyBtn.BackgroundColor3 = Theme.AccentBlue
    VerifyBtn.Text = "✓ Verify"
    VerifyBtn.TextColor3 = Color3.new(1, 1, 1)
    VerifyBtn.Font = Enum.Font.GothamBold
    VerifyBtn.TextSize = 14
    VerifyBtn.ZIndex = 4
    VerifyBtn.Parent = ButtonRow
    Instance.new("UICorner", VerifyBtn).CornerRadius = UDim.new(0, 11)

    local VerifyStroke = Instance.new("UIStroke")
    VerifyStroke.Thickness = 1.3
    VerifyStroke.Color = Color3.fromRGB(150, 210, 255)
    VerifyStroke.Transparency = 0.25
    VerifyStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    VerifyStroke.Parent = VerifyBtn

    AttachButtonMotion(VerifyBtn, VerifyStroke, Theme.AccentBlue, Theme.AccentHover)
    AttachShimmerEffect(VerifyBtn, 1.4)

    -- Social Buttons Row
    local socialList = {}
    if Config.ShowDiscord then
        table.insert(socialList, {
            Text = "Discord",
            Color = Color3.fromRGB(34, 72, 134),
            Hover = Color3.fromRGB(48, 96, 172),
            OnClick = function()
                fSetClipboard(Config.DiscordURL)
                Status.Text = "Discord Link Copied!"
                Status.TextColor3 = Theme.TextSub
                local inviteCode = string.match(Config.DiscordURL, "discord%.gg/([%w-]+)")
                if syn and syn.request and inviteCode then
                    syn.request({Url = "http://localhost:1111/discord?invite=" .. inviteCode, Method = "GET"})
                end
            end
        })
    end
    if Config.ShowInstagram then
        table.insert(socialList, {
            Text = "Instagram",
            Color = Color3.fromRGB(28, 60, 115),
            Hover = Color3.fromRGB(40, 82, 152),
            OnClick = function()
                fSetClipboard(Config.InstagramURL)
                Status.Text = "Instagram Link Copied!"
                Status.TextColor3 = Theme.TextSub
            end
        })
    end
    if Config.ShowYoutube then
        table.insert(socialList, {
            Text = "YouTube",
            Color = Color3.fromRGB(24, 52, 100),
            Hover = Color3.fromRGB(36, 74, 138),
            OnClick = function()
                fSetClipboard(Config.YoutubeURL)
                Status.Text = "YouTube Link Copied!"
                Status.TextColor3 = Theme.TextSub
            end
        })
    end

    if #socialList > 0 then
        local SocialRow = Instance.new("Frame")
        SocialRow.Name = "SocialRow"
        SocialRow.Size = UDim2.new(1, -48, 0, 34)
        SocialRow.Position = UDim2.fromOffset(24, 256)
        SocialRow.BackgroundTransparency = 1
        SocialRow.ZIndex = 3
        SocialRow.Parent = MainFrame

        local count = #socialList
        local gap = 8
        local btnWidthScale = (1 - (gap * (count - 1)) / 422) / count

        for idx, item in ipairs(socialList) do
            local sBtn = Instance.new("TextButton")
            sBtn.Size = UDim2.new(btnWidthScale, 0, 1, 0)
            sBtn.Position = UDim2.new((idx - 1) * (btnWidthScale + (gap / 422)), 0, 0, 0)
            sBtn.BackgroundColor3 = item.Color
            sBtn.BackgroundTransparency = 0.25
            sBtn.Text = item.Text
            sBtn.TextColor3 = Theme.TextMain
            sBtn.Font = Enum.Font.GothamSemibold
            sBtn.TextSize = 12
            sBtn.ZIndex = 4
            sBtn.Parent = SocialRow
            Instance.new("UICorner", sBtn).CornerRadius = UDim.new(0, 8)

            local sStroke = Instance.new("UIStroke")
            sStroke.Thickness = 1
            sStroke.Color = Theme.StrokeSubtle
            sStroke.Transparency = 0.4
            sStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
            sStroke.Parent = sBtn

            AttachButtonMotion(sBtn, sStroke, item.Color, item.Hover)
            sBtn.MouseButton1Click:Connect(item.OnClick)
        end
    end

    -- เล่นอนิเมชัน Pop-in เปิดหน้าต่างแบบนุ่มเด้ง
    local targetScale = getTargetScale()
    TweenService:Create(UIScale, TweenInfo.new(0.38, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = targetScale
    }):Play()
    TweenService:Create(MainFrame, TweenInfo.new(0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        BackgroundTransparency = Theme.CardTransp
    }):Play()
    TweenService:Create(CardStroke, TweenInfo.new(0.32), {
        Transparency = 0.25
    }):Play()

    if workspace.CurrentCamera then
        workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
            UIScale.Scale = getTargetScale()
        end)
    end

    -- Button Events
    VerifyBtn.MouseButton1Click:Connect(function()
        local key = KeyInput.Text
        if key == "" then
            Status.Text = "Enter a key!"
            Status.TextColor3 = Theme.Error
            return
        end
        Status.Text = "Verifying..."
        Status.TextColor3 = Theme.TextSub
        local success, msg = redeemKey(key)
        if success then
            Status.Text = "Success! Loading..."
            Status.TextColor3 = Theme.Success
            task.wait(1.0)
            closeWithAnimation(StartMainScript)
        else
            Status.Text = msg
            Status.TextColor3 = Theme.Error
        end
    end)

    GetKeyBtn.MouseButton1Click:Connect(function()
        Status.Text = "Getting Link..."
        Status.TextColor3 = Theme.TextSub
        local success, link = cacheLink()
        if success then
            fSetClipboard(link)
            Status.Text = "Link Copied!"
            Status.TextColor3 = Theme.AccentHover
        else
            Status.Text = "Error: " .. tostring(link)
            Status.TextColor3 = Theme.Error
        end
    end)

    -- Auto Check Saved Key
    if isfile and isfile(Config.KeyFileName) then
        local savedKey = readfile(Config.KeyFileName)
        if savedKey ~= "" then
            Status.Text = "Found saved key, Loading..."
            Status.TextColor3 = Theme.TextSub
            task.spawn(function()
                local success, msg = redeemKey(savedKey)
                if success then
                    Status.Text = "Auto-login success! Loading..."
                    Status.TextColor3 = Theme.Success
                    task.wait(1.25)
                    closeWithAnimation(StartMainScript)
                else
                    Status.Text = "Saved key expired or invalid key."
                    Status.TextColor3 = Color3.fromRGB(255, 195, 85)
                end
            end)
        end
    end
end

local player = game:GetService("Players").LocalPlayer
local pGui = player:WaitForChild("PlayerGui")
 
if pGui:FindFirstChild(Config.MainGuiName) then
    StartMainScript()
    return
end
-- Initialize Key System GUI
CreateGUI()
