local Players = game:GetService("Players")
local GuiService = game:GetService("GuiService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local targetName = "xubfjgugjvvhcifb"

local STEP_DELAY = 1.0
local PET_PICK_DELAY = 1.0 -- delay 1s giữa mỗi lần chọn pet

local TARGET_PETS = {
    "Pipi potato",
    "Bananita Dolphinita",
    "Piwi Kiwi",
    "Pipi Kiwi",
}

local selectedPets = {}

local function sleep(t)
    task.wait(t or STEP_DELAY)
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
        if cur:IsA("GuiObject") and not cur.Visible then return false end
        if cur:IsA("ScreenGui") and not cur.Enabled then return false end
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
                        if cur:IsA("GuiButton") then return cur end
                        cur = cur.Parent
                    end
                end
            end
        end
    end
end

local function getScreenSize()
    local cam = workspace.CurrentCamera
    if cam then return cam.ViewportSize end
    return Vector2.new(1920, 1080)
end

local function clickPos(x, y)
    local scr = getScreenSize()
    if x < 0 or y < 0 or x > scr.X or y > scr.Y then return end
    VirtualInputManager:SendMouseButtonEvent(x, y, 0, true, game, 0)
    task.wait(0.08)
    VirtualInputManager:SendMouseButtonEvent(x, y, 0, false, game, 0)
end

local function clickBtn(btn)
    if not btn then return end
    local p = btn.AbsolutePosition
    local s = btn.AbsoluteSize
    local inset = GuiService:GetGuiInset()
    clickPos(p.X + s.X / 2, p.Y + s.Y / 2 + inset.Y)
end

-- ========== KIỂM TRA CARD ĐÃ ĐƯỢC CHỌN (VIỀN XANH) CHƯA ==========
local function isGreenColor(c)
    return c and c.G > c.R + 0.12 and c.G > c.B + 0.08
end

local function isCardSelected(card)
    if not card then return false end
    if card:GetAttribute("Selected") == true then return true end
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

-- ========== TÌM SCROLLINGFRAME ==========
local function getOfferScrollFrame()
    local best, bestScore = nil, 0
    for _, obj in ipairs(playerGui:GetDescendants()) do
        if obj:IsA("ScrollingFrame") and isVis(obj) then
            local sz = obj.AbsoluteSize
            if sz.X > 100 and sz.Y > 100 then
                local count = 0
                for _, d in ipairs(obj:GetDescendants()) do
                    local t = getText(d)
                    if t and (string.find(t, "$") or string.find(string.lower(t), "kiwi", 1, true)
                           or string.find(string.lower(t), "pipi", 1, true)
                           or string.find(string.lower(t), "bananita", 1, true)) then
                        count = count + 1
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

-- ========== CUỘN (CHỐNG RESET) ==========
local function getMaxCanvasY(sf)
    local absCanvasY = sf.AbsoluteCanvasSize.Y
    if absCanvasY > 0 then
        return math.max(0, absCanvasY - sf.AbsoluteSize.Y)
    end
    local canvasH = sf.CanvasSize.Y.Scale * sf.AbsoluteSize.Y + sf.CanvasSize.Y.Offset
    return math.max(0, canvasH - sf.AbsoluteSize.Y)
end

local function forceCanvasY(sf, targetY, holdTime)
    if not sf or not sf.Parent then return end
    local maxY = getMaxCanvasY(sf)
    targetY = math.clamp(targetY, 0, maxY)

    sf.CanvasPosition = Vector2.new(sf.CanvasPosition.X, targetY)

    local conn
    local t0 = os.clock()
    holdTime = holdTime or 0.35
    conn = RunService.Heartbeat:Connect(function()
        if not sf or not sf.Parent then
            if conn then conn:Disconnect() end
            return
        end
        if os.clock() - t0 > holdTime then
            conn:Disconnect()
            return
        end
        if math.abs(sf.CanvasPosition.Y - targetY) > 2 then
            sf.CanvasPosition = Vector2.new(sf.CanvasPosition.X, targetY)
        end
    end)

    task.wait(holdTime + 0.05)
    if conn and conn.Connected then
        conn:Disconnect()
    end
end

local function scrollByWheel(sf, amount)
    if not sf then return end
    local fp = sf.AbsolutePosition
    local fs = sf.AbsoluteSize
    local inset = GuiService:GetGuiInset()
    local cx = fp.X + fs.X / 2
    local cy = fp.Y + fs.Y / 2 + inset.Y
    pcall(function()
        VirtualInputManager:SendMouseWheelEvent(cx, cy, 0, amount * 120, nil)
    end)
    sleep(STEP_DELAY)
end

local function scrollDownSmart(sf, delta)
    if not sf then return false end
    local before = sf.CanvasPosition.Y
    local maxY = getMaxCanvasY(sf)
    if before >= maxY - 2 then
        return false
    end

    local target = math.min(maxY, before + delta)
    forceCanvasY(sf, target, 0.35)

    if sf.CanvasPosition.Y <= 1 and before > 5 then
        scrollByWheel(sf, -2)
    end

    return sf.CanvasPosition.Y > before + 2
end

-- ========== PET CARD ==========
local function findPetCardsNow(petName)
    local cards, seen = {}, {}
    for _, obj in ipairs(playerGui:GetDescendants()) do
        if isVis(obj) then
            local txt = getText(obj)
            if txt and string.find(string.lower(txt), string.lower(petName), 1, true) then
                local card = obj
                local cur = obj
                while cur and cur ~= playerGui do
                    if cur:IsA("GuiButton") or cur:IsA("ImageLabel") or cur:IsA("Frame") then
                        local s = cur.AbsoluteSize
                        if s.X >= 40 and s.Y >= 40 and s.X <= 260 and s.Y <= 260 then
                            card = cur
                            break
                        end
                    end
                    cur = cur.Parent
                end
                if not seen[card] then
                    seen[card] = true
                    table.insert(cards, card)
                end
            end
        end
    end
    return cards
end

local function isCardVisibleInFrame(card, sf)
    if not sf then return true end
    local fp = sf.AbsolutePosition
    local fs = sf.AbsoluteSize
    local inset = GuiService:GetGuiInset()
    local p = card.AbsolutePosition
    local s = card.AbsoluteSize
    local cx = p.X + s.X / 2
    local cy = p.Y + s.Y / 2 + inset.Y
    return cx >= fp.X and cx <= fp.X + fs.X
       and cy >= fp.Y + inset.Y and cy <= fp.Y + fs.Y + inset.Y
end

-- ========== LOGIC CHÍNH: CHỌN 1 LẦN/PET, DELAY 1S/PET ==========
local function selectAllPetsWithScroll(remainingSet)
    local sf = getOfferScrollFrame()
    if not sf then
        warn("[AutoTrade] Không tìm thấy ScrollingFrame.")
        return false
    end

    forceCanvasY(sf, 0, 0.35)

    local remaining = remainingSet
    if not remaining then
        remaining = {}
        for _, petName in ipairs(TARGET_PETS) do
            if selectedPets[petName] == true then
                remaining[petName] = true
            end
        end
    end

    local clickedCards = setmetatable({}, { __mode = "k" })

    local function selectVisibleHere()
        local picked = 0
        for petName in pairs(remaining) do
            local cards = findPetCardsNow(petName)
            for _, card in ipairs(cards) do
                if not clickedCards[card] and isCardVisibleInFrame(card, sf) then
                    local curY = sf.CanvasPosition.Y

                    -- Nếu đã có viền xanh sẵn thì đánh dấu đã chọn, không bấm để tránh huỷ
                    if isCardSelected(card) then
                        clickedCards[card] = true
                        remaining[petName] = nil
                        picked += 1
                        print("[AutoTrade] Đã có viền xanh (bỏ qua click):", petName)
                        break
                    end

                    local p = card.AbsolutePosition
                    local s = card.AbsoluteSize
                    local inset = GuiService:GetGuiInset()
                    local cx = p.X + s.X / 2
                    local cy = p.Y + s.Y / 2 + inset.Y

                    -- CHỈ CLICK 1 LẦN duy nhất để không toggle huỷ chọn
                    clickPos(cx, cy)

                    clickedCards[card] = true
                    remaining[petName] = nil
                    picked += 1
                    print("[AutoTrade] Đã chọn:", petName)

                    if math.abs(sf.CanvasPosition.Y - curY) > 15 then
                        forceCanvasY(sf, curY, 0.35)
                    end

                    task.wait(PET_PICK_DELAY)
                    break
                end
            end
        end
        return picked
    end

    local maxSteps = 50
    local stuckCount = 0
    local lastY = -1

    for _ = 1, maxSteps do
        if next(remaining) == nil then break end

        selectVisibleHere()
        if next(remaining) == nil then break end

        local beforeY = sf.CanvasPosition.Y
        local moved = scrollDownSmart(sf, sf.AbsoluteSize.Y * 0.9)

        if not moved or math.abs(sf.CanvasPosition.Y - lastY) < 2 then
            stuckCount += 1
        else
            stuckCount = 0
        end
        lastY = sf.CanvasPosition.Y

        if sf.CanvasPosition.Y >= getMaxCanvasY(sf) - 2 and beforeY >= getMaxCanvasY(sf) - 2 then
            break
        end
        if stuckCount >= 4 then
            break
        end

        sleep()
    end

    selectVisibleHere()

    for name in pairs(remaining) do
        warn("[AutoTrade] Không tìm thấy:", name)
    end

    return true, remaining
end

-- ========== NÚT SẴN SÀNG XANH ==========
local function isReadyButtonGreen()
    local readyBtn = findBtn({"sẵn sàng", "ready"})
    if not readyBtn then return false end
    local bg = readyBtn.BackgroundColor3
    local isGreen = bg.G > bg.R + 0.15 and bg.G > bg.B + 0.1
    return isGreen, readyBtn
end

local function startTrade()
    local tradeBtn = findBtn({"trao đổi", "trade"})
    if not tradeBtn then return end
    clickBtn(tradeBtn)
    sleep()

    for _, obj in ipairs(playerGui:GetDescendants()) do
        if obj:IsA("TextBox") and isVis(obj) then
            obj:CaptureFocus()
            sleep()
            obj.Text = targetName
            sleep()
            obj:ReleaseFocus(true)
            break
        end
    end
    sleep()

    for i = 1, 30 do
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
            local sendBtn = findBtn({"gửi", "send"})
            if sendBtn then
                clickBtn(sendBtn)
                break
            end
        end
        sleep()
    end

    for i = 1, 60 do
        if findBtn({"your offer", "sẵn sàng", "ready"}) then break end
        sleep()
    end
    sleep()

    local remaining = {}
    for _, petName in ipairs(TARGET_PETS) do
        if selectedPets[petName] == true then
            remaining[petName] = true
        end
    end

    local ok, left = pcall(selectAllPetsWithScroll, remaining)
    if ok and type(left) == "table" then
        remaining = left
    end
    sleep()

    local lastReady, lastAccept = 0, 0
    local deadline = os.clock() + 90
    local retryCount = 0
    while os.clock() < deadline do
        local accept = findBtn({"chấp nhận", "accept"})
        if accept then
            if os.clock() - lastAccept >= STEP_DELAY then
                clickBtn(accept)
                lastAccept = os.clock()
            end
        else
            local green, readyBtn = isReadyButtonGreen()
            if green then
                if os.clock() - lastReady >= STEP_DELAY then
                    clickBtn(readyBtn)
                    print("[AutoTrade] SẴN SÀNG đã xanh → bấm.")
                    lastReady = os.clock()
                end
            else
                if next(remaining) ~= nil and retryCount < 3 then
                    retryCount += 1
                    print("[AutoTrade] SẴN SÀNG chưa xanh, quét lại pet còn thiếu (lần " .. retryCount .. ")")
                    local rOk, rLeft = pcall(selectAllPetsWithScroll, remaining)
                    if rOk and type(rLeft) == "table" then
                        remaining = rLeft
                    end
                    sleep()
                end
            end
        end
        sleep()
    end
end

local sg = Instance.new("ScreenGui")
sg.Name = "PetMenu"
sg.ResetOnSpawn = false
sg.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 280, 0, 180)
frame.Position = UDim2.new(0, 20, 0, 100)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
frame.Parent = sg

for i, petName in ipairs(TARGET_PETS) do
    local cb = Instance.new("TextButton")
    cb.Size = UDim2.new(0, 24, 0, 24)
    cb.Position = UDim2.new(0, 10, 0, 10 + (i - 1) * 34)
    cb.Text = "✓"
    cb.TextColor3 = Color3.fromRGB(0, 255, 100)
    cb.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
    cb.Parent = frame
    cb:SetAttribute("Selected", true)
    selectedPets[petName] = true

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -40, 0, 24)
    lbl.Position = UDim2.new(0, 38, 0, 10 + (i - 1) * 34)
    lbl.BackgroundTransparency = 1
    lbl.Text = petName
    lbl.TextColor3 = Color3.fromRGB(255, 255, 255)
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = frame

    cb.MouseButton1Click:Connect(function()
        local sel = not cb:GetAttribute("Selected")
        cb:SetAttribute("Selected", sel)
        selectedPets[petName] = sel
        cb.TextColor3 = sel and Color3.fromRGB(0, 255, 100) or Color3.fromRGB(120, 120, 120)
    end)
end

local startBtn = Instance.new("TextButton")
startBtn.Size = UDim2.new(1, -20, 0, 34)
startBtn.Position = UDim2.new(0, 10, 1, -44)
startBtn.BackgroundColor3 = Color3.fromRGB(40, 180, 90)
startBtn.Text = "BẮT ĐẦU"
startBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
startBtn.Font = Enum.Font.GothamBold
startBtn.Parent = frame

startBtn.MouseButton1Click:Connect(function()
    sg:Destroy()
    task.spawn(startTrade)
end)
