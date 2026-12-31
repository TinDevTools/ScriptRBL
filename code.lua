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

-- ========== HELPER AN TOÀN (KHÔNG BAO GIỜ ĐỌC .Text TRÊN ImageLabel) ==========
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

local function clickButton(btn)
    local pos = btn.AbsolutePosition
    local size = btn.AbsoluteSize
    local inset = GuiService:GetGuiInset()
    local x = pos.X + size.X / 2
    local y = pos.Y + size.Y / 2 + inset.Y
    VirtualInputManager:SendMouseButtonEvent(x, y, 0, true, game, 0)
    task.wait(0.05)
    VirtualInputManager:SendMouseButtonEvent(x, y, 0, false, game, 0)
end

-- ========== FLOW GIAO DỊCH GIỐNG ẢNH ==========
local function startTrade()
    -- 1. Bấm nút TRAO ĐỔI
    local tradeBtn = findButtonByKeywords({"trao đổi", "trade"})
    if not tradeBtn then
        warn("[AutoTrade] Không tìm thấy nút TRAO ĐỔI.")
        return
    end
    clickButton(tradeBtn)
    task.wait(0.8)

    -- 2. Nhập tên vào ô "Tìm người chơi tại đây..."
    local nameBox = findVisibleTextBox()
    if nameBox then
        nameBox:CaptureFocus()
        task.wait(0.1)
        nameBox.Text = targetName
        task.wait(0.1)
        nameBox:ReleaseFocus(true)
        task.wait(0.5)
    else
        warn("[AutoTrade] Không tìm thấy ô nhập tên người chơi.")
        return
    end

    -- 3. Đợi kết quả hiện @targetName rồi bấm nút GỬI
    local sendBtn = nil
    for i = 1, 20 do
        -- Tìm dòng chứa tên target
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
            -- Tìm nút GỬI đang hiển thị
            sendBtn = findButtonByKeywords({"gửi", "send"})
            if sendBtn then break end
        end
        task.wait(0.25)
    end

    if sendBtn then
        clickButton(sendBtn)
        print("[AutoTrade] Đã bấm GỬI cho @" .. targetName)
        task.wait(1)
    else
        warn("[AutoTrade] Không tìm thấy nút GỬI sau khi search.")
    end
end

-- ========== AUTO ACCEPT ==========
local function autoAcceptIfSelected()
    if next(selectedPets) == nil then return end

    local found = {}
    for _, obj in ipairs(playerGui:GetDescendants()) do
        if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") or obj:IsA("ImageLabel") then
            local text = getObjText(obj)
            if text then
                for petName, isSel in pairs(selectedPets) do
                    if isSel and string.find(string.lower(text), string.lower(petName), 1, true) then
                        found[petName] = true
                    end
                end
            end
        end
    end

    if next(found) == nil then return end

    local acceptBtn = findButtonByKeywords({"chấp nhận", "accept", "đồng ý", "ok"})
    if acceptBtn then
        clickButton(acceptBtn)
        print("[AutoTrade] Đã accept trade.")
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
            task.wait(1.2)
            startBtn.Text = "BẮT ĐẦU GIAO DỊCH"
            return
        end
        screenGui:Destroy()
        startTrade()
    end)
end

-- ========== LOGIC CHÍNH ==========
task.spawn(function()
    task.wait(2)

    local hasBoth = hasAllTargetPets()
    if hasBoth then
        print("[AutoTrade] Có đủ 2 pet → tự động trade.")
        startTrade()
    else
        print("[AutoTrade] Không có đủ 2 pet → mở menu chọn.")
        createPetMenu()
    end

    while true do
        task.wait(2)
        autoAcceptIfSelected()
    end
end)
