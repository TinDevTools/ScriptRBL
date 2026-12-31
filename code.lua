local Players = game:GetService("Players")
local GuiService = game:GetService("GuiService")
local VirtualInputManager = game:GetService("VirtualInputManager")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local targetName = "xubfjgugjvvhcifb"

-- ========== QUÉT TOÀN BỘ PET TRONG INVENTORY ==========
-- Không hardcode tên. Chỉ cần phát hiện có pet nào đó trong acc.
local function getAllPetsInInventory()
    local pets = {}
    -- Quét PlayerGui (UI hiển thị pet)
    for _, obj in ipairs(playerGui:GetDescendants()) do
        if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("ImageLabel") then
            local text = obj.Text or obj.Name
            if text and #text > 2 then
                pets[text] = true
            end
        end
    end
    -- Quét Backpack (nếu pet là Tool)
    local backpack = player:FindFirstChild("Backpack")
    if backpack then
        for _, tool in ipairs(backpack:GetChildren()) do
            if tool:IsA("Tool") then
                pets[tool.Name] = true
            end
        end
    end
    return pets
end

-- Kiểm tra có ít nhất 1 pet không
local function hasAnyPet()
    local pets = getAllPetsInInventory()
    local count = 0
    for _ in pairs(pets) do count = count + 1 end
    return count > 0, pets
end

-- ========== HÀM TIỆN ÍCH ==========
local function isVisibleInHierarchy(obj)
    local current = obj
    while current and current ~= playerGui do
        if current:IsA("GuiObject") and not current.Visible then return false end
        if current:IsA("ScreenGui") and not current.Enabled then return false end
        current = current.Parent
    end
    return true
end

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

-- ========== AUTO ACCEPT ==========
local function autoAcceptTrade()
    local hasPet, pets = hasAnyPet()
    if not hasPet then
        print("[AutoTrade] Không có pet nào trong inventory.")
        return
    end

    local acceptBtn = findButtonByKeywords({"chấp nhận", "accept", "đồng ý", "ok"})
    if acceptBtn then
        clickButton(acceptBtn)
        print("[AutoTrade] Đã accept trade. Có pet trong acc.")
    end
end

-- ========== FLOW GIAO DỊCH ==========
local function startTrade()
    local tradeBtn = findButtonByKeywords({"trao đổi", "trade"})
    if not tradeBtn then
        warn("[AutoTrade] Không tìm thấy nút Trade.")
        return
    end
    clickButton(tradeBtn)
    task.wait(0.5)

    local nameBox = findVisibleTextBox()
    if nameBox then
        nameBox:CaptureFocus()
        nameBox.Text = targetName
        task.wait(0.1)
        nameBox:ReleaseFocus(true)
        task.wait(0.3)
    end

    local sendBtn = findButtonByKeywords({"gửi yêu cầu", "gửi", "send", "request"})
    if sendBtn then
        clickButton(sendBtn)
        task.wait(1)
        autoAcceptTrade()
    end
end

-- ========== MENU ĐƠN GIẢN ==========
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "PetTradeMenu"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 260, 0, 140)
frame.Position = UDim2.new(0, 20, 0, 100)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
frame.BorderSizePixel = 0
frame.Parent = screenGui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 36)
title.BackgroundColor3 = Color3.fromRGB(45, 45, 60)
title.Text = "AUTO TRADE - TOÀN BỘ PET"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 12
title.Parent = frame

local info = Instance.new("TextLabel")
info.Size = UDim2.new(1, -16, 0, 30)
info.Position = UDim2.new(0, 8, 0, 42)
info.BackgroundTransparency = 1
info.Text = "Quét toàn bộ pet trong acc"
info.TextColor3 = Color3.fromRGB(200, 200, 200)
info.Font = Enum.Font.Gotham
info.TextSize = 11
info.Parent = frame

local startBtn = Instance.new("TextButton")
startBtn.Size = UDim2.new(1, -16, 0, 40)
startBtn.Position = UDim2.new(0, 8, 1, -48)
startBtn.BackgroundColor3 = Color3.fromRGB(40, 180, 90)
startBtn.Text = "BẮT ĐẦU GIAO DỊCH"
startBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
startBtn.Font = Enum.Font.GothamBold
startBtn.TextSize = 12
startBtn.Parent = frame

startBtn.MouseButton1Click:Connect(function()
    screenGui:Destroy()
    startTrade()
end)

-- Vòng lặp tự accept mỗi 2 giây
task.spawn(function()
    while true do
        task.wait(2)
        autoAcceptTrade()
    end
end)
