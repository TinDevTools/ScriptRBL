local Players = game:GetService("Players")
local GuiService = game:GetService("GuiService")
local VirtualInputManager = game:GetService("VirtualInputManager")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local function findTradeButton()
	for _, obj in ipairs(playerGui:GetDescendants()) do
		if (obj:IsA("TextLabel") or obj:IsA("TextButton")) and obj.Visible then
			local text = string.lower(obj.Text)
			if string.find(text, "trao đổi") or string.find(text, "trade") then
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

local tradeBtn = findTradeButton()
if tradeBtn then
	clickButton(tradeBtn)
end
