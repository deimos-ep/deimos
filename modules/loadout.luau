local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui", math.huge)

local loadout = {}

loadout.Init = function()
    if getsenv == nil then return end

    local Loadout = PlayerGui:WaitForChild("LoadoutGui", math.huge):WaitForChild("Loadout", math.huge)
    local BagBG = Loadout:WaitForChild("EquipmentEditing", math.huge):WaitForChild("BagBG", math.huge)
    local Title = BagBG:WaitForChild("Title", math.huge)
    Title:WaitForChild("Shadow", math.huge)

    local Warning1 = Title:Clone()
    Warning1.Name = "Warning1"
    Warning1.Text = "You can take only 1 non‑standard item with you"
    Warning1.Position = UDim2.new(-1.4, 0, -1.65, 0)
    Warning1.Size = UDim2.new(3.5, 0, 0.35, 0)
    Warning1.Shadow:Destroy()
    Warning1.Parent = BagBG

    local Warning2 = Title:Clone()
    Warning2.Name = "Warning2"
    Warning2.Text = "First, run the script if there are non‑standard items in the loadout"
    Warning2.Position = UDim2.new(-1.4, 0, -1.95, 0)
    Warning2.Size = UDim2.new(3.5, 0, 0.35, 0)
    Warning2.Shadow:Destroy()
    Warning2.Parent = BagBG

    local loadout_items = {
        KeycardBlue = {
            pos_x = 6,
            pos_y = 1
        },
        KeycardHS = {
            pos_x = 6,
            pos_y = 2
        },
        KeycardMaster = {
            pos_x = 6,
            pos_y = 3
        },
        KeycardRed = {
            pos_x = 6,
            pos_y = 4
        },
        Crowbar = {
            pos_x = 0,
            pos_y = 4
        },
        Propane = {
            pos_x = 3,
            pos_y = 4
        },
        BlackDuskBomb = {
            pos_x = 0,
            pos_y = 6
        }
    }

    local LoadoutData = require(ReplicatedStorage:WaitForChild("Weapons", math.huge):WaitForChild("LoadoutData", math.huge))
    local scr = Loadout:WaitForChild("LoadoutRunner", math.huge)

    senv = nil
    while true do
        senv = getsenv(scr)
        if senv == nil or senv.createAddButton == nil then
            task.wait(0.1)
            continue
        end
        break
    end

    for item_name, item_data in pairs(loadout_items) do
        LoadoutData.Price[item_name] = 0
        senv.createAddButton(item_name, item_data.pos_x, item_data.pos_y)
    end
end

return loadout