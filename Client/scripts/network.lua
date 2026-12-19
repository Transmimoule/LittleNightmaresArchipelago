local AP        = require("lua-apclientpp")
local Utils     = require("utils")
local Locations = require("locations")
local Inventory = require("inventory")

local GAME_NAME      = "Little Nightmares"
local items_handling = 7  -- full remote
local client_version = {0, 6, 8}
local message_format = AP.RenderFormat.TEXT

local LAST_CONNECTION_INFO_FILE_PATH = Utils.GetFilePath("last_connection_info.txt")
local LAST_SEED_FILE_PATH            = Utils.GetFilePath("last_seed.txt")

local NetworkingClient = {}

NetworkingClient.ap       = nil
NetworkingClient.host     = ""
NetworkingClient.slot     = ""
NetworkingClient.password = ""

local function SaveConnectionInfo()

    local last_connection_info_file = Utils.OpenFile(LAST_CONNECTION_INFO_FILE_PATH, "w")

    last_connection_info_file:write(NetworkingClient.host,"\n")
    last_connection_info_file:write(NetworkingClient.slot,"\n")
    last_connection_info_file:write(NetworkingClient.password,"\n")

    last_connection_info_file:close()

end

--[[
Check the latest seed saved with the current one, in case that it is different then 
we erase leftovers data from the pending locations and replace the seed
--]]
local function SaveSeed(current_seed)
    local last_seed_file = Utils.OpenFile(LAST_SEED_FILE_PATH, "r")
    local last_seed = last_seed_file:read("*l")
    last_seed_file:close()

    if last_seed then
        if last_seed == current_seed then
            print("Same seed as before, nothing to do")
        else
            print("Different seed, we erase leftovers")
            Locations:ErasePendingFileContent()
            
            local last_seed_file = Utils.OpenFile(LAST_SEED_FILE_PATH, "w")

            last_seed_file:write(current_seed)
            last_seed_file:close()
        end
    end
end

--[[
Got most of this from the APQuest game implementation, not sure everything is useful
--]]
local function InitializeAP()
    local uuid = ""

    local ap = AP(uuid, GAME_NAME, NetworkingClient.host)

    function on_socket_connected()
        
        print("Socket connected")
        
    end

    function on_socket_error(msg)
        print(NetworkingClient.host)

        print("Socket error: " .. msg)

    end

    function on_socket_disconnected()
        print("Socket disconnected")
    end

    function on_room_info()
        print("Room info")
        print("Seed is :", ap:get_seed())
        SaveSeed(ap:get_seed())
        ap:ConnectSlot(NetworkingClient.slot, NetworkingClient.password, items_handling, {"Lua-APClientPP"}, client_version, false)
    end

    function on_slot_connected(slot_data)

        SaveConnectionInfo()
        print("Slot connected")
        print(slot_data)
        print("missing locations: " .. table.concat(ap.missing_locations, ", "))
        print("checked locations: " .. table.concat(ap.checked_locations, ", "))
        Locations:SyncMissedLocations(ap)
        ap:Bounce({name="test"}, {GAME_NAME})
        local extra = {nonce = 123}  -- optional extra data will be in the server reply
        ap:Get({"counter"}, extra)
        ap:Set("counter", 0, true, {{"add", 1}}, extra)
        ap:Set("empty_array", nil, true, {{"replace", AP.EMPTY_ARRAY}})
        ap:ConnectUpdate(nil, {"Lua-APClientPP", "DeathLink"})
        print("Players:")
        local players = ap:get_players()
        for _, player in ipairs(players) do
            print("  " .. tostring(player.slot) .. ": " .. player.name ..
                  " playing " .. ap:get_player_game(player.slot))
        end
    end

    function on_slot_refused(reasons)
        print("Slot refused: " .. table.concat(reasons, ", "))
    end

    function on_items_received(items)
        print("Items received:")
        Inventory:CreateItems(items, ap)
    end

    function on_location_info(items)
        print("Locations scouted:")
        for _, item in ipairs(items) do
            print(item.item)
        end
    end

    function on_location_checked(locations)
        print("Locations checked:" .. table.concat(locations, ", "))
        print("Checked locations: " .. table.concat(ap.checked_locations, ", "))
    end

    function on_data_package_changed(data_package)
        print("Data package changed:")
        print(data_package)
    end

    function on_print(msg)
        print(msg)
    end

    function on_print_json(msg, extra)
        print("ON PRINT JSON")
        print(ap:render_json(msg, message_format))
        for key, value in pairs(extra) do
            print("  " .. key .. ": " .. tostring(value))
        end
    end

    function on_bounced(bounce)
        print("Bounced:")
        print(bounce)
    end

    function on_retrieved(map, keys, extra)
        print("Retrieved:")
        -- since lua tables won't contain nil values, we can use keys array
        for _, key in ipairs(keys) do
            print("  " .. key .. ": " .. tostring(map[key]))
        end
        -- extra will include extra fields from Get
        print("Extra:")
        for key, value in pairs(extra) do
            print("  " .. key .. ": " .. tostring(value))
        end
        -- both keys and extra are optional
    end

    function on_set_reply(message)
        print("Set Reply:")
        for key, value in pairs(message) do
            print("  " .. key .. ": " .. tostring(value))
            if key == "value" and type(value) == "table" then
                for subkey, subvalue in pairs(value) do
                    print("    " .. subkey .. ": " .. tostring(subvalue))
                end
            end
        end
    end


    ap:set_socket_connected_handler(on_socket_connected)
    ap:set_socket_error_handler(on_socket_error)
    ap:set_socket_disconnected_handler(on_socket_disconnected)
    ap:set_room_info_handler(on_room_info)
    ap:set_slot_connected_handler(on_slot_connected)
    ap:set_slot_refused_handler(on_slot_refused)
    ap:set_items_received_handler(on_items_received)
    ap:set_location_info_handler(on_location_info)
    ap:set_location_checked_handler(on_location_checked)
    ap:set_data_package_changed_handler(on_data_package_changed)
    ap:set_print_handler(on_print)
    ap:set_print_json_handler(on_print_json)
    ap:set_bounced_handler(on_bounced)
    ap:set_retrieved_handler(on_retrieved)
    ap:set_set_reply_handler(on_set_reply)

    NetworkingClient.ap = ap
end

function NetworkingClient:ArchipelagoConnect(host, slot, password)
    print("Archi Connect called")

    self.host = host
    self.slot = slot
    self.password = password

    ExecuteAsync(InitializeAP)
end

function NetworkingClient:InitConnectionInfo()
    print(" INIT CONNECTION INFO")

    local last_connection_info_file = Utils.OpenFile(LAST_CONNECTION_INFO_FILE_PATH, "r")

    local savedHost = last_connection_info_file:read("*l")
    local savedSlot = last_connection_info_file:read("*l")
    local savedPassword = last_connection_info_file:read("*l")

    last_connection_info_file:close()

    if savedHost ~= nil then
        self.host = savedHost
    end
    if savedSlot ~= nil then
        self.slot = savedSlot
    end

    if savedPassword ~= nil then
        self.password = savedPassword
    end

    print("Address : ", self.host)
    print("Slot : ", self.slot)
    print("Password : ", self.password)
end

ExecuteAsync(function()
    LoopAsync(30, function()
        if NetworkingClient.ap then
            NetworkingClient.ap:poll()
        end
    end)
end
)

--ap = nil
--collectgarbage("collect")

return NetworkingClient 