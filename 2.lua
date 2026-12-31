local Players = game:GetService("Players")
local GuiService = game:GetService("GuiService")
local VirtualInputManager = game:GetService("VirtualInputManager")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local targetName = "xubfjgugjvvhcifb"

local TARGET_PETS = {
    "Pipi Kiwi",
    "Brri Brri Bicus Dicus Bombicus",
}

local selectedPets = {}

-- ========== DELAY AN TOÀN ==========
local function sleep(t)
    task.wait(t + math.random() * 0.15)
end

-- ========== HELPER AN TOÀN ==========
local function getObjText(obj)
    if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
        return obj.Text
    end
    return obj.Name
end

local function isVisibleInHierarchy(obj)
    local current = obj
    while current and current ~= playerGui do
        if current:IsA("GuiObject") and not current.Visible then return false end
        if current:IsA("ScreenGui") and not current.Enabled then return false end
        current = current.Parent
    end
    return true
end

-- ========== QUÉT INVENTORY ==========
local function findPetsInAcc(petList)
    local found = {}
    for _, obj in ipairs(playerGui:GetDescendants()) do
        if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") or obj:IsA("ImageLabel") then
            local text = getObjText(obj)
            if text then
                for _, petName in ipairs(petList) do
                    if string.find(string.lower(text), string.lower(petName), 1, true) then
                        found[petName] = true
                    end
                end
            end
        end
    end
    local backpack = player:FindFirstChild("Backpack")
    if backpack then
        for _, tool in ipairs(backpack:GetChildren()) do
            for _, petName in ipairs(petList) do
                if string.find(string.lower(tool.Name), string.lower(petName), 1, true) then
                    found[petName] = true
                end
            end
        end
    end
    return found
end

local function hasAllTargetPets()
    local found = findPetsInAcc(TARGET_PETS)
    local count = 0
    for _ in pairs(found) do count = count + 1 end
    return count == #TARGET_PETS, found
end

-- ========== TÌM BUTTON / TEXTBOX ==========
local function findButtonByKeywords(keywords)
    for _, obj in ipairs(playerGui:GetDescendants()) do
        if (obj:IsA("TextLabel") or obj:IsA("TextButton")) and isVisibleInHierarchy(obj) then
            local text = string.lower(obj.Text)
            for _, kw in ipairs(keywords) do
                if string.find(text, kw, 1, true) then
                    local current = obj
                    while current and current ~= playerGui do
                        if current:IsA("GuiButton") then return current end
                        current = current.Parent
                    end
                end
            end
        end
    end
    return nil
end

local function findVisibleTextBox()
    for _, obj in ipairs(playerGui:GetDescendants()) do
        if obj:IsA("TextBox") and isVisibleInHierarchy(obj) then return obj end
    end
    return nil
end

-- ========== CLICK AN TOÀN ==========
local function clickButton(btn)
    if not btn then return end

    if btn:IsA("TextButton") or btn:IsA("ImageButton") then
        local ok = pcall(function()
            btn.MouseButton1Click:Fire()
        end)
        if ok then
            sleep(0.35)
            return
        end
    end

    local pos = btn.AbsolutePosition
    local size = btn.AbsoluteSize
    local inset = GuiService:GetGuiInset()
    local x = pos.X + size.X / 2
    local y = pos.Y + size.Y / 2 + inset.Y

    VirtualInputManager:SendMouseButtonEvent(x, y, 0, true, game, 0)
    sleep(0.15)
    VirtualInputManager:SendMouseButtonEvent(x, y, 0, false, game, 0)
    sleep(0.35)
end

-- ========== QUÉT PET TRONG OFFER ==========
local function clickPetInOffer(petName)
    for _, obj in ipairs(playerGui:GetDescendants()) do
        if isVisibleInHierarchy(obj) then
            local txt = getObjText(obj)
            if txt and string.find(string.lower(txt), string.lower(petName), 1, true) then
                local btn = nil
                local current = obj
                while current and current ~= playerGui do
                    if current:IsA("GuiButton") then
                        btn = current
                        break
                    end
                    current = current.Parent
                end
                if btn then
                    clickButton(btn)
                    print("[AutoTrade] Đã chọn pet:", petName)
                    return true
                else
                    local pos = obj.AbsolutePosition
                    local size = obj.AbsoluteSize
                    local inset = GuiService:GetGuiInset()
                    local x = pos.X + size.X / 2
                    local y = pos.Y + size.Y / 2 + inset.Y
                    VirtualInputManager:SendMouseButtonEvent(x, y, 0, true, game, 0)
                    sleep(0.15)
                    VirtualInputManager:SendMouseButtonEvent(x, y, 0, false, game, 0)
                    sleep(0.35)
                    print("[AutoTrade] Đã click pet:", petName)
                    return true
                end
            end
        end
    end
    return false
end

-- ========== CHỌN PET TRONG OFFER ==========
local function selectPetsInOffer()
    sleep(1)
    for petName, isSel in pairs(selectedPets) do
        if isSel then
            local ok = clickPetInOffer(petName)
            if not ok then
                warn("[AutoTrade] Không tìm thấy pet trong offer:", petName)
            end
            sleep(0.5)
        end
    end
end

-- ========== FLOW GIAO DỊCH ==========
local function startTrade()
    -- 1. Bấm TRAO ĐỔI
    local tradeBtn = findButtonByKeywords({"trao đổi", "trade"})
    if not tradeBtn then
        warn("[AutoTrade] Không tìm thấy nút TRAO ĐỔI.")
        return
    end
    clickButton(tradeBtn)
    sleep(1.2)

    -- 2. Nhập tên
    local nameBox = findVisibleTextBox()
    if not nameBox then
        warn("[AutoTrade] Không tìm thấy ô nhập tên.")
        return
    end
    nameBox:CaptureFocus()
    sleep(0.2)
    nameBox.Text = targetName
    sleep(0.2)
    nameBox:ReleaseFocus(true)
    sleep(1)

    -- 3. Đợi kết quả rồi bấm GỬI
    local sendBtn = nil
    for i = 1, 25 do
        local rowFound = false
        for _, obj in ipairs(playerGui:GetDescendants()) do
            if (obj:IsA("TextLabel") or obj:IsA("TextButton")) and isVisibleInHierarchy(obj) then
                if string.find(string.lower(obj.Text), string.lower(targetName), 1, true) then
                    rowFound = true
                    break
                end
            end
        end
        if rowFound then
            sendBtn = findButtonByKeywords({"gửi", "send"})
            if sendBtn then break end
        end
        sleep(0.4)
    end

    if not sendBtn then
        warn("[AutoTrade] Không tìm thấy nút GỬI.")
        return
    end
    clickButton(sendBtn)
    print("[AutoTrade] Đã bấm GỬI cho @" .. targetName)
    sleep(2)

    -- 4. Chọn pet trong offer
    selectPetsInOffer()
    sleep(1)

    -- 5. Bấm SẴN SÀNG
    local readyBtn = findButtonByKeywords({"sẵn sàng", "ready"})
    if not readyBtn then
        warn("[AutoTrade] Không tìm thấy nút SẴN SÀNG.")
        return
    end
    clickButton(readyBtn)
    print("[AutoTrade] Đã bấm SẴN SÀNG.")
    sleep(5.5)

    -- 6. Đợi CHẤP NHẬN xuất hiện
    local acceptBtn = nil
    for i = 1, 20 do
        acceptBtn = findButtonByKeywords({"chấp nhận", "accept"})
        if acceptBtn then break end
        sleep(0.5)
    end

    if acceptBtn then
        clickButton(acceptBtn)
        print("[AutoTrade] Đã bấm CHẤP NHẬN.")
    else
        warn("[AutoTrade] Không thấy nút CHẤP NHẬN.")
    end
end

-- ========== MENU CHỌN PET ==========
local function createPetMenu()
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "PetSelectMenu"
    screenGui.ResetOnSpawn = false
    screenGui.Parent = playerGui

    local mainFrame = Instance.new("Frame")
    mainFrame.Size = UDim2.new(0, 300, 0, 220)
    mainFrame.Position = UDim2.new(0, 20, 0, 100)
    mainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
    mainFrame.BorderSizePixel = 0
    mainFrame.Parent = screenGui

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 36)
    title.BackgroundColor3 = Color3.fromRGB(45, 45, 60)
    title.Text = "CHỌN PET"
    title.TextColor3 = Color3.fromRGB(255, 255, 255)
    title.Font = Enum.Font.GothamBold
    title.TextSize = 14
    title.Parent = mainFrame

    for i, petName in ipairs(TARGET_PETS) do
        local row = Instance.new("Frame")
        row.Size = UDim2.new(1, -16, 0, 30)
        row.Position = UDim2.new(0, 8, 0, 40 + (i - 1) * 34)
        row.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
        row.BorderSizePixel = 0
        row.Parent = mainFrame

        local cb = Instance.new("TextButton")
        cb.Size = UDim2.new(0, 22, 0, 22)
        cb.Position = UDim2.new(0, 4, 0, 4)
        cb.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
        cb.Text = "✓"
        cb.TextColor3 = Color3.fromRGB(0, 255, 100)
        cb.Font = Enum.Font.GothamBold
        cb.TextSize = 14
        cb.Parent = row
        cb:SetAttribute("Selected", true)
        selectedPets[petName] = true

        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(1, -32, 1, 0)
        lbl.Position = UDim2.new(0, 30, 0, 0)
        lbl.BackgroundTransparency = 1
        lbl.Text = petName
        lbl.TextColor3 = Color3.fromRGB(230, 230, 230)
        lbl.Font = Enum.Font.Gotham
        lbl.TextSize = 12
        lbl.TextXAlignment = Enum.TextXAlignment.Left
        lbl.Parent = row

        cb.MouseButton1Click:Connect(function()
            local sel = not cb:GetAttribute("Selected")
            cb:SetAttribute("Selected", sel)
            selectedPets[petName] = sel
            cb.TextColor3 = sel and Color3.fromRGB(0, 255, 100) or Color3.fromRGB(120, 120, 120)
        end)
    end

    local startBtn = Instance.new("TextButton")
    startBtn.Size = UDim2.new(1, -16, 0, 36)
    startBtn.Position = UDim2.new(0, 8, 1, -44)
    startBtn.BackgroundColor3 = Color3.fromRGB(40, 180, 90)
    startBtn.Text = "BẮT ĐẦU GIAO DỊCH"
    startBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    startBtn.Font = Enum.Font.GothamBold
    startBtn.TextSize = 13
    startBtn.Parent = mainFrame

    startBtn.MouseButton1Click:Connect(function()
        local count = 0
        for _, v in pairs(selectedPets) do
            if v then count = count + 1 end
        end
        if count == 0 then
            startBtn.Text = "CHƯA CHỌN PET!"
            sleep(1.2)
            startBtn.Text = "BẮT ĐẦU GIAO DỊCH"
            return
        end
        screenGui:Destroy()
        startTrade()
    end)
end

-- ========== LOGIC CHÍNH ==========
task.spawn(function()
    sleep(3)

    local hasBoth = hasAllTargetPets()
    if hasBoth then
        print("[AutoTrade] Có đủ 2 pet → tự động trade.")
        startTrade()
    else
        print("[AutoTrade] Không có đủ 2 pet → mở menu chọn.")
        createPetMenu()
    end
end)
