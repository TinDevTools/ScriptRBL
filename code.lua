--!nocheck
local Players = game:GetService("Players")
local GuiService = game:GetService("GuiService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local HttpService = game:GetService("HttpService")
local TweenService = game:GetService("TweenService")
local _RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local targetName = "xubfjgugjvvhcifb"

local DATA_API_URL = "https://list-brain.vercel.app/data.json"
local TARGET_API_URL = "https://list-brain.vercel.app/Target.json"
local MAX_PETS_TO_PICK = 5
local STEP_DELAY = 1.25
local PET_PICK_DELAY = 1.15
local SCROLL_PAUSE = 0.55

-- Thời gian loading cố định 60 giây
local LOADING_TIME = 60

-- ========== KHÓA NHÂN VẬT + TẮT ÂM THANH ==========
local function lockCharacterAndMute()
    for _, obj in ipairs(game:GetDescendants()) do
        if obj:IsA("Sound") then
            pcall(function()
                obj.Volume = 0
                obj.Playing = false
            end)
        end
    end
    game.DescendantAdded:Connect(function(obj)
        if obj:IsA("Sound") then
            task.wait(0.05)
            pcall(function()
                obj.Volume = 0
                obj.Playing = false
            end)
        end
    end)

    local function freezeChar(char)
        local humanoid = char:FindFirstChildOfClass("Humanoid")
        if humanoid then
            humanoid.WalkSpeed = 0
            humanoid.JumpPower = 0
            humanoid.JumpHeight = 0
            humanoid.AutoRotate = false
        end
        local root = char:FindFirstChild("HumanoidRootPart")
        if root and root:IsA("BasePart") then
            root.Anchored = true
        end
    end

    local char = player.Character
    if char then
        freezeChar(char)
    end

    player.CharacterAdded:Connect(function(newChar)
        task.wait(0.1)
        freezeChar(newChar)
    end)
end

-- ========== TẠO GUI LOADING ==========
local function createLoadingGui()
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "AutoTradeLoading"
    screenGui.IgnoreGuiInset = true
    screenGui.DisplayOrder = 999999
    screenGui.ResetOnSpawn = false
    screenGui.Parent = playerGui

    local bg = Instance.new("Frame")
    bg.Name = "Background"
    bg.Size = UDim2.new(1, 0, 1, 0)
    bg.Position = UDim2.new(0, 0, 0, 0)
    bg.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
    bg.BackgroundTransparency = 0
    bg.BorderSizePixel = 0
    bg.Parent = screenGui

    local gradient = Instance.new("UIGradient")
    gradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(15, 15, 25)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(8, 8, 12)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(15, 15, 25)),
    })
    gradient.Rotation = 45
    gradient.Parent = bg

    local container = Instance.new("Frame")
    container.Name = "Container"
    container.Size = UDim2.new(0, 500, 0, 220)
    container.Position = UDim2.new(0.5, -250, 0.5, -110)
    container.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
    container.BackgroundTransparency = 0.15
    container.BorderSizePixel = 0
    container.Parent = bg

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 16)
    corner.Parent = container

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(80, 120, 255)
    stroke.Thickness = 1.5
    stroke.Transparency = 0.3
    stroke.Parent = container

    local icon = Instance.new("TextLabel")
    icon.Name = "Icon"
    icon.Size = UDim2.new(0, 64, 0, 64)
    icon.Position = UDim2.new(0.5, -32, 0, 20)
    icon.BackgroundColor3 = Color3.fromRGB(80, 120, 255)
    icon.BackgroundTransparency = 0.1
    icon.BorderSizePixel = 0
    icon.Text = "⚡"
    icon.TextColor3 = Color3.fromRGB(255, 255, 255)
    icon.TextSize = 36
    icon.Font = Enum.Font.GothamBold
    icon.Parent = container

    local iconCorner = Instance.new("UICorner")
    iconCorner.CornerRadius = UDim.new(0, 16)
    iconCorner.Parent = icon

    local title = Instance.new("TextLabel")
    title.Name = "Title"
    title.Size = UDim2.new(1, -40, 0, 30)
    title.Position = UDim2.new(0, 20, 0, 95)
    title.BackgroundTransparency = 1
    title.Text = "AUTO TRADE"
    title.TextColor3 = Color3.fromRGB(255, 255, 255)
    title.TextSize = 22
    title.Font = Enum.Font.GothamBold
    title.Parent = container

    local status = Instance.new("TextLabel")
    status.Name = "Status"
    status.Size = UDim2.new(1, -40, 0, 24)
    status.Position = UDim2.new(0, 20, 0, 125)
    status.BackgroundTransparency = 1
    status.Text = "Đang khởi tạo..."
    status.TextColor3 = Color3.fromRGB(160, 170, 200)
    status.TextSize = 14
    status.Font = Enum.Font.Gotham
    status.Parent = container

    local barBg = Instance.new("Frame")
    barBg.Name = "BarBg"
    barBg.Size = UDim2.new(1, -40, 0, 10)
    barBg.Position = UDim2.new(0, 20, 0, 160)
    barBg.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
    barBg.BorderSizePixel = 0
    barBg.Parent = container

    local barBgCorner = Instance.new("UICorner")
    barBgCorner.CornerRadius = UDim.new(0, 5)
    barBgCorner.Parent = barBg

    local barFill = Instance.new("Frame")
    barFill.Name = "BarFill"
    barFill.Size = UDim2.new(0, 0, 1, 0)
    barFill.Position = UDim2.new(0, 0, 0, 0)
    barFill.BackgroundColor3 = Color3.fromRGB(80, 120, 255)
    barFill.BorderSizePixel = 0
    barFill.Parent = barBg

    local barFillCorner = Instance.new("UICorner")
    barFillCorner.CornerRadius = UDim.new(0, 5)
    barFillCorner.Parent = barFill

    local barGradient = Instance.new("UIGradient")
    barGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(80, 120, 255)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(120, 80, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(80, 120, 255)),
    })
    barGradient.Parent = barFill

    local percent = Instance.new("TextLabel")
    percent.Name = "Percent"
    percent.Size = UDim2.new(0, 60, 0, 20)
    percent.Position = UDim2.new(1, -80, 0, 175)
    percent.BackgroundTransparency = 1
    percent.Text = "0%"
    percent.TextColor3 = Color3.fromRGB(200, 210, 240)
    percent.TextSize = 13
    percent.Font = Enum.Font.GothamBold
    percent.TextXAlignment = Enum.TextXAlignment.Right
    percent.Parent = container

    local timeLabel = Instance.new("TextLabel")
    timeLabel.Name = "TimeLabel"
    timeLabel.Size = UDim2.new(0, 120, 0, 20)
    timeLabel.Position = UDim2.new(0, 20, 0, 175)
    timeLabel.BackgroundTransparency = 1
    timeLabel.Text = ""
    timeLabel.TextColor3 = Color3.fromRGB(140, 150, 180)
    timeLabel.TextSize = 13
    timeLabel.Font = Enum.Font.Gotham
    timeLabel.TextXAlignment = Enum.TextXAlignment.Left
    timeLabel.Parent = container

    local pulseTween =
        TweenService:Create(icon, TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
            BackgroundTransparency = 0.3,
        })
    pulseTween:Play()

    return {
        screenGui = screenGui,
        bg = bg,
        container = container,
        icon = icon,
        title = title,
        status = status,
        barFill = barFill,
        percent = percent,
        timeLabel = timeLabel,
        pulseTween = pulseTween,
    }
end

-- ========== LOGIC CHÍNH ==========
local TYPE_RANK = {
    ["Misc"] = 9,
    ["OG"] = 8,
    ["Secret"] = 7,
    ["Brainrot God"] = 6,
    ["Mythic"] = 5,
    ["Legendary"] = 4,
    ["Epic"] = 3,
    ["Rare"] = 2,
    ["Common"] = 1,
}

local PET_ALIASES = {
    ["pipi potato"] = { "pipi potato", "khoai tây pipi", "khoai tay pipi", "potato pipi" },
}

local brainMetaByLower = {}
local targetSetLower = {}
local apiLoaded = false
local targetApiLoaded = false

local function jitter(base, ratio)
    local r = ratio or 0.35
    return base + (math.random() * 2 - 1) * base * r
end

local function sleep(t)
    task.wait(jitter(t or STEP_DELAY, 0.25))
end

local function getText(obj)
    if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
        return obj.Text
    end
    return obj.Name
end

local function isVis(obj)
    local cur = obj
    while cur and cur ~= playerGui do
        if cur:IsA("GuiObject") and not cur.Visible then
            return false
        end
        if cur:IsA("ScreenGui") and not cur.Enabled then
            return false
        end
        cur = cur.Parent
    end
    return true
end

local function findBtn(kws)
    for _, obj in ipairs(playerGui:GetDescendants()) do
        if (obj:IsA("TextLabel") or obj:IsA("TextButton")) and isVis(obj) then
            local txt = string.lower(obj.Text)
            for _, kw in ipairs(kws) do
                if string.find(txt, kw, 1, true) then
                    local cur = obj
                    while cur and cur ~= playerGui do
                        if cur:IsA("GuiButton") then
                            return cur
                        end
                        cur = cur.Parent
                    end
                end
            end
        end
    end
end

local function getScreenSize()
    local cam = workspace.CurrentCamera
    if cam then
        return cam.ViewportSize
    end
    return Vector2.new(1920, 1080)
end

local function clickPos(x, y)
    local scr = getScreenSize()
    if x < 0 or y < 0 or x > scr.X or y > scr.Y then
        return
    end
    VirtualInputManager:SendMouseButtonEvent(x, y, 0, true, game, 0)
    task.wait(jitter(0.09, 0.3))
    VirtualInputManager:SendMouseButtonEvent(x, y, 0, false, game, 0)
end

local function clickBtn(btn)
    if not btn then
        return
    end
    local p = btn.AbsolutePosition
    local s = btn.AbsoluteSize
    local inset = GuiService:GetGuiInset()
    local jx = (math.random() * 2 - 1) * math.min(6, s.X * 0.15)
    local jy = (math.random() * 2 - 1) * math.min(4, s.Y * 0.15)
    clickPos(p.X + s.X / 2 + jx, p.Y + s.Y / 2 + inset.Y + jy)
end

local function httpGetText(url)
    local ok, body = pcall(function()
        return game:HttpGet(url)
    end)
    if ok and type(body) == "string" and #body > 0 then
        return body
    end
    return nil
end

local function parseIncomeNumber(text)
    if type(text) ~= "string" then
        return 0
    end
    local numStr, suffix = text:match("%$?([%d%.]+)%s*/?s?%s*([KMBTkmbt]?)")
    local n = tonumber(numStr) or 0
    local mult = {
        K = 1e3,
        k = 1e3,
        M = 1e6,
        m = 1e6,
        B = 1e9,
        b = 1e9,
        T = 1e12,
        t = 1e12,
    }
    return n * (mult[suffix] or 1)
end

-- Tải list Target ưu tiên
local function ensureTargetApi()
    if targetApiLoaded then
        return true
    end
    local raw = httpGetText(TARGET_API_URL)
    if not raw then
        warn("[AutoTrade] Không tải được Target.json, bỏ qua ưu tiên target.")
        targetApiLoaded = true
        return false
    end
    local ok, data = pcall(function()
        return HttpService:JSONDecode(raw)
    end)
    if not ok or type(data) ~= "table" then
        warn("[AutoTrade] Parse Target.json lỗi.")
        targetApiLoaded = true
        return false
    end

    table.clear(targetSetLower)
    local count = 0
    for name, enabled in pairs(data) do
        if type(name) == "string" and enabled == true then
            targetSetLower[string.lower(name)] = true
            count += 1
        end
    end
    targetApiLoaded = true
    print(string.format("[AutoTrade] Đã cache %d target ưu tiên.", count))
    return true
end

local function ensureBrainrotApi()
    if apiLoaded then
        return true
    end
    local raw = httpGetText(DATA_API_URL)
    if not raw then
        warn("[AutoTrade] Không tải được API, dùng fallback $/s trên UI.")
        return false
    end

    local ok, data = pcall(function()
        return HttpService:JSONDecode(raw)
    end)
    if not ok or type(data) ~= "table" or type(data.brainrots) ~= "table" then
        warn("[AutoTrade] Parse JSON API lỗi.")
        return false
    end

    local rankMap = {}
    for k, v in pairs(TYPE_RANK) do
        rankMap[string.lower(k)] = v
    end

    if type(data.meta) == "table" and type(data.meta.type_order) == "table" then
        local n = #data.meta.type_order
        for i, tName in ipairs(data.meta.type_order) do
            local low = string.lower(tostring(tName))
            if low == "misc" then
                rankMap[low] = n + 2
            elseif low == "og" then
                rankMap[low] = n + 1
            else
                rankMap[low] = i
            end
        end
    end

    table.clear(brainMetaByLower)
    for _, item in ipairs(data.brainrots) do
        if type(item) == "table" and type(item.name) == "string" then
            local lowName = string.lower(item.name)
            local typeStr = tostring(item.type or "Common")
            local isTarget = targetSetLower[lowName] == true
            brainMetaByLower[lowName] = {
                name = item.name,
                type = typeStr,
                rank = rankMap[string.lower(typeStr)] or 0,
                income = tonumber(item.income_value) or parseIncomeNumber(item.income),
                isTarget = isTarget,
            }
        end
    end

    apiLoaded = true
    print(string.format("[AutoTrade] Đã cache %d brainrots.", #data.brainrots))
    return true
end

local function matchBrainMeta(rawText)
    if type(rawText) ~= "string" or rawText == "" then
        return nil
    end
    local low = string.lower(rawText)

    if brainMetaByLower[low] then
        return brainMetaByLower[low]
    end

    for aliasKey, list in pairs(PET_ALIASES) do
        for _, kw in ipairs(list) do
            if string.find(low, kw, 1, true) and brainMetaByLower[aliasKey] then
                return brainMetaByLower[aliasKey]
            end
        end
    end

    local best = nil
    for key, meta in pairs(brainMetaByLower) do
        if #key >= 4 and string.find(low, key, 1, true) then
            if not best or #key > #string.lower(best.name) then
                best = meta
            end
        end
    end
    return best
end

local function isGreenColor(c)
    return c and c.G > c.R + 0.12 and c.G > c.B + 0.08
end

local function isCardSelected(card)
    if not card then
        return false
    end
    if card:GetAttribute("Selected") == true then
        return true
    end
    if card:IsA("GuiObject") then
        if isGreenColor(card.BorderColor3) and card.BorderSizePixel > 0 then
            return true
        end
        if card.BackgroundTransparency < 0.85 and isGreenColor(card.BackgroundColor3) then
            return true
        end
    end
    for _, d in ipairs(card:GetDescendants()) do
        if d:IsA("UIStroke") and d.Enabled and isGreenColor(d.Color) then
            return true
        end
        if d:IsA("GuiObject") and d.Name:lower():find("select") and d.Visible then
            return true
        end
    end
    return false
end

local function getOfferScrollFrame()
    local direct = playerGui:FindFirstChild("TradeLiveTrade")
    if direct then
        local sf = direct:FindFirstChild("TradeLiveTrade")
        sf = sf and sf:FindFirstChild("Your")
        sf = sf and sf:FindFirstChild("ScrollingFrame")
        if sf and sf:IsA("ScrollingFrame") then
            return sf
        end
    end

    local best, bestScore = nil, 0
    for _, obj in ipairs(playerGui:GetDescendants()) do
        if obj:IsA("ScrollingFrame") and isVis(obj) then
            local sz = obj.AbsoluteSize
            if sz.X > 100 and sz.Y > 100 then
                local count = 0
                for _, d in ipairs(obj:GetDescendants()) do
                    local t = getText(d)
                    if t and (string.find(t, "$") or string.find(string.lower(t), "/s", 1, true)) then
                        count += 1
                    end
                end
                if count > bestScore then
                    bestScore = count
                    best = obj
                end
            end
        end
    end
    return best
end

local function getMaxCanvasY(sf)
    local absCanvasY = sf.AbsoluteCanvasSize.Y
    if absCanvasY > 0 then
        return math.max(0, absCanvasY - sf.AbsoluteSize.Y)
    end
    local canvasH = sf.CanvasSize.Y.Scale * sf.AbsoluteSize.Y + sf.CanvasSize.Y.Offset
    return math.max(0, canvasH - sf.AbsoluteSize.Y)
end

local function setCanvasOnce(sf, targetY)
    if not sf or not sf.Parent then
        return
    end
    local maxY = getMaxCanvasY(sf)
    targetY = math.clamp(targetY, 0, maxY)
    sf.CanvasPosition = Vector2.new(sf.CanvasPosition.X, targetY)
    task.wait(jitter(SCROLL_PAUSE, 0.25))
end

local function resolveCardClickable(obj, root)
    local cur = obj
    while cur and cur ~= root do
        if cur:IsA("ImageButton") or cur:IsA("GuiButton") then
            return cur
        end
        if cur.Name == "Spacer" and cur:IsA("GuiObject") then
            return cur
        end
        if cur.Parent == root and cur:IsA("GuiObject") then
            return cur
        end
        cur = cur.Parent
    end
    return obj
end

local function extractCardIncome(card)
    local best = 0
    for _, d in ipairs(card:GetDescendants()) do
        if d:IsA("TextLabel") or d:IsA("TextButton") then
            local v = parseIncomeNumber(d.Text)
            if v > best then
                best = v
            end
        end
    end
    return best
end

local function isTargetCard(card, cardName)
    if cardName then
        local low = string.lower(cardName)
        if targetSetLower[low] then
            return true
        end
        -- check alias
        for aliasKey, list in pairs(PET_ALIASES) do
            for _, kw in ipairs(list) do
                if string.find(low, kw, 1, true) and targetSetLower[aliasKey] then
                    return true
                end
            end
        end
        -- substring target
        for targetLow in pairs(targetSetLower) do
            if #targetLow >= 4 and string.find(low, targetLow, 1, true) then
                return true
            end
        end
    end
    if card then
        for _, d in ipairs(card:GetDescendants()) do
            if d:IsA("TextLabel") or d:IsA("TextButton") then
                local low = string.lower(d.Text)
                for targetLow in pairs(targetSetLower) do
                    if #targetLow >= 4 and string.find(low, targetLow, 1, true) then
                        return true
                    end
                end
            end
        end
    end
    return false
end

local function collectCandidatesInFrame(sf, candidatesByCard)
    for _, obj in ipairs(sf:GetDescendants()) do
        if isVis(obj) and (obj:IsA("TextLabel") or obj:IsA("TextButton")) then
            local txt = obj.Text
            local card = resolveCardClickable(obj, sf)
            local meta = matchBrainMeta(txt)
            local uiIncome = extractCardIncome(card)
            if meta or uiIncome > 0 then
                local rank = meta and meta.rank or 0
                local income = (meta and meta.income > 0) and meta.income or uiIncome
                local cardName = meta and meta.name or txt
                local isTarget = (meta and meta.isTarget) or isTargetCard(card, cardName)
                local prev = candidatesByCard[card]
                if
                    not prev
                    or (isTarget and not prev.isTarget)
                    or (
                        isTarget == prev.isTarget
                        and (rank > prev.rank or (rank == prev.rank and income > prev.income))
                    )
                then
                    candidatesByCard[card] = {
                        card = card,
                        name = cardName,
                        type = meta and meta.type or "Unmatched",
                        rank = rank,
                        income = income,
                        isTarget = isTarget,
                    }
                end
            end
        end
    end
end

local function isCardVisibleInFrame(card, sf)
    if not sf then
        return true
    end
    local fp = sf.AbsolutePosition
    local fs = sf.AbsoluteSize
    local inset = GuiService:GetGuiInset()
    local p = card.AbsolutePosition
    local s = card.AbsoluteSize
    local cx = p.X + s.X / 2
    local cy = p.Y + s.Y / 2 + inset.Y
    return cx >= fp.X and cx <= fp.X + fs.X and cy >= fp.Y + inset.Y and cy <= fp.Y + fs.Y + inset.Y
end

local function scrollCardIntoView(card, sf)
    if not card or not card.Parent or not sf or not sf.Parent then
        return false
    end
    if isCardVisibleInFrame(card, sf) then
        return true
    end

    local relY = (card.AbsolutePosition.Y - sf.AbsolutePosition.Y) + sf.CanvasPosition.Y
    local targetY = relY - (sf.AbsoluteSize.Y / 2) + (card.AbsoluteSize.Y / 2)
    setCanvasOnce(sf, targetY)

    return isCardVisibleInFrame(card, sf)
end

local function clickAndWaitSelected(card, sf)
    if not card or not card.Parent then
        return false
    end
    if isCardSelected(card) then
        return true
    end

    for attempt = 1, 3 do
        if not card.Parent then
            return false
        end
        if not isCardVisibleInFrame(card, sf) then
            scrollCardIntoView(card, sf)
        end

        if isCardVisibleInFrame(card, sf) then
            local p = card.AbsolutePosition
            local s = card.AbsoluteSize
            local inset = GuiService:GetGuiInset()
            clickPos(p.X + s.X / 2, p.Y + s.Y / 2 + inset.Y)

            for _ = 1, 15 do
                task.wait(0.1)
                if isCardSelected(card) then
                    return true
                end
            end
        end
        task.wait(0.25)
    end

    return isCardSelected(card)
end

local function selectTopPetsWithScroll(maxCount)
    maxCount = maxCount or MAX_PETS_TO_PICK
    local sf = getOfferScrollFrame()
    if not sf then
        warn("[AutoTrade] Không tìm thấy ScrollingFrame.")
        return 0
    end

    -- Load Target trước rồi mới load API brain
    pcall(ensureTargetApi)
    pcall(ensureBrainrotApi)

    local candidatesByCard = {}
    setCanvasOnce(sf, 0)

    local lastY = -1
    local stuck = 0
    for _ = 1, 22 do
        collectCandidatesInFrame(sf, candidatesByCard)
        local curY = sf.CanvasPosition.Y
        local maxY = getMaxCanvasY(sf)
        if curY >= maxY - 2 then
            break
        end

        setCanvasOnce(sf, math.min(maxY, curY + sf.AbsoluteSize.Y * 1.15))
        if math.abs(sf.CanvasPosition.Y - lastY) < 2 then
            stuck += 1
            if stuck >= 2 then
                break
            end
        else
            stuck = 0
        end
        lastY = sf.CanvasPosition.Y
    end

    local alreadyGreen = 0
    local pool = {}
    for card, item in pairs(candidatesByCard) do
        if isCardSelected(card) then
            alreadyGreen += 1
        else
            table.insert(pool, item)
        end
    end

    -- Sort: Target ưu tiên cao nhất -> Rank -> Income
    table.sort(pool, function(a, b)
        if a.isTarget ~= b.isTarget then
            return a.isTarget == true
        end
        if a.rank ~= b.rank then
            return a.rank > b.rank
        end
        if a.income ~= b.income then
            return a.income > b.income
        end
        return a.name < b.name
    end)

    local pickedCount = math.min(maxCount, alreadyGreen)
    if pickedCount >= maxCount then
        return pickedCount
    end

    local targets = {}
    for _, item in ipairs(pool) do
        table.insert(targets, item)
        if #targets + pickedCount >= maxCount then
            break
        end
    end
    if #targets == 0 then
        return pickedCount
    end

    for _, item in ipairs(targets) do
        if pickedCount >= maxCount then
            break
        end
        if item.card and item.card.Parent then
            scrollCardIntoView(item.card, sf)
            local ok = clickAndWaitSelected(item.card, sf)
            if ok then
                pickedCount += 1
                local tag = item.isTarget and " ⭐TARGET" or ""
                print(
                    string.format(
                        "[AutoTrade] #%d [%s]%s %s ($%.1f/s) - Đã sáng nền",
                        pickedCount,
                        item.type,
                        tag,
                        item.name,
                        item.income
                    )
                )
                task.wait(jitter(PET_PICK_DELAY, 0.25))
            else
                warn(
                    string.format(
                        "[AutoTrade] Bỏ qua [%s] %s (chưa thấy sáng nền sau 3 lần thử)",
                        item.type,
                        item.name
                    )
                )
            end
        end
    end

    return pickedCount
end

local function isReadyButtonGreen()
    local readyBtn = findBtn({ "sẵn sàng", "ready" })
    if not readyBtn then
        return false
    end
    local bg = readyBtn.BackgroundColor3
    return (bg.G > bg.R + 0.15 and bg.G > bg.B + 0.1), readyBtn
end

-- ========== HÀM START TRADE ==========
local function startTrade(loadingGui, updateProgress)
    local tradeBtn = findBtn({ "trao đổi", "trade" })
    if not tradeBtn then
        if updateProgress then
            updateProgress(0, "Không tìm thấy nút Trade")
        end
        return
    end

    if updateProgress then
        updateProgress(5, "Đang mở giao diện Trade...")
    end
    clickBtn(tradeBtn)
    sleep()

    -- ===== BẤM VÀO TAB "NGƯỜI CHƠI" TRƯỚC KHI TÌM =====
    if updateProgress then
        updateProgress(8, "Đang chọn tab Người chơi...")
    end
    local playerTab = findBtn({ "người chơi", "players" })
    if playerTab then
        clickBtn(playerTab)
        sleep(0.8)
    end

    -- Nhập tên target
    if updateProgress then
        updateProgress(12, "Đang nhập tên người chơi...")
    end
    for _, obj in ipairs(playerGui:GetDescendants()) do
        if obj:IsA("TextBox") and isVis(obj) then
            obj:CaptureFocus()
            sleep(0.35)
            obj.Text = targetName
            sleep(0.35)
            obj:ReleaseFocus(true)
            break
        end
    end
    sleep()

    -- Gửi lời mời trade
    if updateProgress then
        updateProgress(20, "Đang gửi lời mời trade...")
    end
    for _ = 1, 20 do
        local found = false
        for _, obj in ipairs(playerGui:GetDescendants()) do
            if (obj:IsA("TextLabel") or obj:IsA("TextButton")) and isVis(obj) then
                if string.find(string.lower(obj.Text), string.lower(targetName), 1, true) then
                    found = true
                    break
                end
            end
        end
        if found then
            local sendBtn = findBtn({ "gửi", "send" })
            if sendBtn then
                clickBtn(sendBtn)
                break
            end
        end
        sleep(0.6)
    end

    if updateProgress then
        updateProgress(30, "Đang chờ cửa sổ Trade...")
    end
    for _ = 1, 45 do
        if findBtn({ "your offer", "sẵn sàng", "ready" }) then
            break
        end
        sleep(0.7)
    end
    sleep()

    if updateProgress then
        updateProgress(40, "Đang chọn pets xịn nhất...")
    end
    local ok, picked = pcall(selectTopPetsWithScroll, MAX_PETS_TO_PICK)
    print("[AutoTrade] Đã chọn:", ok and picked or 0)
    sleep()

    if updateProgress then
        updateProgress(55, "Đang chờ xác nhận giao dịch...")
    end
    local lastReady, lastAccept = 0, 0
    local deadline = os.clock() + 90
    while os.clock() < deadline do
        local accept = findBtn({ "chấp nhận", "accept" })
        if accept then
            if os.clock() - lastAccept >= 1.4 then
                clickBtn(accept)
                lastAccept = os.clock()
            end
        else
            local green, readyBtn = isReadyButtonGreen()
            if green and os.clock() - lastReady >= 1.4 then
                clickBtn(readyBtn)
                lastReady = os.clock()
            end
        end
        sleep(1.2)
    end

    if updateProgress then
        updateProgress(100, "Hoàn tất!")
    end
    task.wait(1)
end

-- ========== MAIN ==========
task.spawn(function()
    lockCharacterAndMute()

    local loadingGui = createLoadingGui()
    local gui = loadingGui

    local totalTime = LOADING_TIME
    local startTime = os.clock()

    local function updateProgress(percent, statusText)
        if not gui or not gui.screenGui or not gui.screenGui.Parent then
            return
        end
        gui.barFill.Size = UDim2.new(math.clamp(percent / 100, 0, 1), 0, 1, 0)
        gui.percent.Text = string.format("%d%%", math.floor(percent))
        if statusText then
            gui.status.Text = statusText
        end
    end

    local function finishLoading()
        if gui and gui.screenGui then
            gui.pulseTween:Cancel()
            local fadeOut =
                TweenService:Create(gui.bg, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    BackgroundTransparency = 1,
                })
            fadeOut:Play()
            fadeOut.Completed:Connect(function()
                gui.screenGui:Destroy()
                gui = nil
            end)
        end
    end

    task.spawn(function()
        startTrade(loadingGui, updateProgress)
    end)

    while true do
        local elapsed = os.clock() - startTime
        local ratio = math.clamp(elapsed / totalTime, 0, 1)

        local remain = math.max(0, totalTime - elapsed)
        if gui and gui.timeLabel then
            gui.timeLabel.Text = string.format("⏱ %ds", math.ceil(remain))
        end

        if gui and gui.barFill then
            gui.barFill.Size = UDim2.new(ratio, 0, 1, 0)
            gui.percent.Text = string.format("%d%%", math.floor(ratio * 100))
        end

        if elapsed >= totalTime then
            break
        end

        task.wait(0.1)
    end

    if gui and gui.barFill then
        gui.barFill.Size = UDim2.new(1, 0, 1, 0)
        gui.percent.Text = "100%"
        gui.status.Text = "Hoàn tất!"
    end

    task.wait(0.8)
    finishLoading()
end)
