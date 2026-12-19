local Inventory = {}

Inventory.OnKeyItemReceived = nil

CHAPTER_KEYS = 
    {
        Tutorial  = 1, 
        Lair      = 2, 
        Kitchen   = 3,
        GuestArea = 4,
        TheLady   = 5,
        Depths    = 6, 
        Hideaway  = 7,
        Eyrie     = 8
    }

local Item = {}

Item.__index = Item

function Item:new(item)
    item = item or {}
    
    item.id = item.id or 0
    item.name = item.name or ""
    item.amount = item.amount or 0

    return setmetatable(item, self)
end

function Item:__tostring()
    return "\nId : " .. self.id ..
           "\nName : " .. self.name ..
           "\nAmount :" .. self.amount
end

function Inventory:HasKeyItem(item_name)
    local item = self[CHAPTER_KEYS[item_name]]
    if item then 
        return true
    else
        return false
    end
end

function Inventory:CreateItems(items, apclient)
    print("\n Creating the items ")
    for _, i in ipairs(items) do
        if not self[i.item] then
            local item  = Item:new({id = i.item, name = apclient:get_item_name(i.item, nil), amount = 1})
            self[item.id] = item
            if item.id >= 1 and item.id <= 8 then -- .i.e is a key item
                if self.OnKeyItemReceived then
                    self.OnKeyItemReceived(item)
                end
            end
        else 
            self[i.item].amount = self[i.item].amount + 1
        end
        print("\nItem received is " .. tostring(self[i.item]))

    end
end

return Inventory