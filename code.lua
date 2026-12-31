local Players = game:GetService("Players")
local GuiService = game:GetService("GuiService")
local VirtualInputManager = game:GetService("VirtualInputManager")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local targetName = "xubfjgugjvvhcifb"

-- Danh sách pet cần có để tự động accept
local REQUIRED_PETS = {
    ["Burguro And Fryuro"] = true,
    ["Capitano Moby"] = true,
    ["Cerberus"] = true,
    ["Chicleteira Cupideira"] = true,
    ["Chipso and Queso"] = true,
    ["Donkeyturbo Express"] = true,
    ["Dragon Cannelloni"] = true,
    ["Garama and Madundung"] = true,
    ["La Cucaracha"] = true,
    ["La Ginger Sekolah"] = true,
    ["La Spooky Grande"] = true,
    ["La Vacca Saturno Saturnita"] = true,
    ["Los Spaghettis"] = true,
    ["Los Spooky Combinasionas"] = true,
    ["Meowl"] = true,
    ["Skibidi Toilet"] = true,
    ["Spaghetti Tualetti"] = true,
    ["Strawberry Elephant"] = true,
    ["Tuff Toucan"] = true,
    ["W or L"] = true,
}

-- Hàm kiểm tra inventory pet (giả định pet lưu trong ReplicatedStorage/Inventory hoặc PlayerGui)
local function hasRequiredPets()
    local found = {}
    -- Tìm tất cả TextLabel/TextButton trong PlayerGui có tên pet
    for _, obj in ipairs(playerGui:GetDescendants()) do
        if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("ImageLabel") then
            local text = obj.Text or obj.Name
            if text and REQUIRED_PETS[text] then
                found[text] = true
            end
        end
    end
    -- Kiểm tra trong Backpack/Tools (nếu pet là Tool)
    local backpack = player:FindFirstChild("Backpack")
    if backpack then
        for _, tool in ipairs(backpack:GetChildren()) do
            if REQUIRED_PETS[tool.Name] then
                found[tool.Name] = true
            end
        end
    end
    -- Đếm số pet khớp
    local count = 0
    for _ in pairs(found) do count = count + 1 end
    return count > 0, found -- trả về true nếu có ít nhất 1 pet trong danh sách
end

local function isVisibleInHierarchy(obj)
    local current = obj
    while current and current ~= playerGui do
        if current:IsA("GuiObject") and not current.Visible then
            return false
        end
        if current:IsA("ScreenGui") and not current.Enabled then
            return false
        end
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
                        if current:IsA("GuiButton") then
                            return current
                        end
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
        if obj:IsA("TextBox") and isVisibleInHierarchy(obj) then
            return obj
        end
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

-- Hàm tự động accept trade nếu có pet
local function autoAcceptTradeIfHasPets()
    local hasPets, foundPets = hasRequiredPets()
    if not hasPets then
        print("[AutoTrade] Không có pet trong danh sách, bỏ qua accept.")
        return
    end

    -- Tìm nút Accept trong giao diện trade
    local acceptBtn = findButtonByKeywords({"chấp nhận", "accept", "đồng ý", "ok"})
    if acceptBtn then
        clickButton(acceptBtn)
        print("[AutoTrade] Đã tự động accept trade vì có pet:", next(foundPets))
    else
        print("[AutoTrade] Không tìm thấy nút Accept.")
    end
end

-- Flow chính: gửi yêu cầu trade
local tradeBtn = findButtonByKeywords({"trao đổi", "trade"})
if tradeBtn then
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
        task.wait(1) -- chờ giao diện trade mở
        autoAcceptTradeIfHasPets() -- kiểm tra và tự accept
    end
end

-- Lắng nghe sự kiện trade đến (nếu có) để tự accept
-- Có thể thêm vòng lặp kiểm tra định kỳ
task.spawn(function()
    while true do
        task.wait(2)
        autoAcceptTradeIfHasPets()
    end
end)
