Utils = require("utils")

local Locations = {}

Locations.locs = {}
Locations.pending_locations = {} -- locations that were checked but still need to be sent to the server

local PENDING_LOCATIONS_FILE_PATH = Utils.GetFilePath("pending_locations.txt")

local LOCATIONS_AS_STRING = {
    -- Lights from the tutorial
    Light_TutorialStart         = 1,
    Light_TutorialFridgeClimb   = 2,
    Light_TutorialLongJump      = 3,
    Light_TutorialDarkCrankGate = 4,
    Light_TutorialPrisonStorage = 5,
    Light_TutorialEye           = 6,
    Light_DeadCube              = 7,
    Light_TutorialChildBedroom  = 8,
    Light_CellBlock             = 9,
    Light_HangingCageShaft      = 10,
    
    -- Lights from the lair
    Light_LookingGlassOffice    = 11,
    Light_PipeReachPath         = 12,
    Light_HullBackTracking      = 13,
    Light_CageHallway           = 14,
    Light_VentShaftToShoeDump   = 15,
    Light_LibraryCrankLower     = 16,
    Light_Archives1             = 17,
    Light_Archives2             = 18,
    Light_LibraryCrank          = 19,
    Light_DarkCorridor          = 20,
    
    -- Lights from the kitchen
    Light_MasterKitchen         = 21,
    Light_ChefToilet            = 22,
    Light_SausageFreezer        = 23,
    Light_SlaughterRoom         = 24,
    Light_DishRoom              = 25,
    Light_Hull                  = 26,
    
    -- Lights from the guest area
    Light_GuestNest             = 27,
    Light_FoodTable             = 28,
    Light_GuestQuarters         = 29,
    Light_ChaseEnd              = 30,
    
    -- Statues from the tutorial
    Statue_First                = 31,
    Statue_Cell                 = 32,
    
    -- Statues from the lair
    Statue_Home                 = 33,
    Statue_Toy                  = 34,
    
    -- Statues from the kitchen
    Statue_Shrine               = 35,
    Statue_Sausage              = 36,
    Statue_Trash                = 37,
    
    -- Statues from the guest area
    Statue_Toilet               = 38,
    Statue_Elevator             = 39,
    
    -- Statues from the ladys quarters
    Statue_Lady                 = 40,

    -- Flotsams in the depths
    Depths1                    = 41,
    Depths2                    = 42,
    Depths3                    = 43,
    Depths4                    = 44,
    Depths5                    = 45,

    -- Flotsams in the hideaway
    Hideaway1                  = 46,
    Hideaway5                  = 47,
    Hideaway4                  = 48,
    Hideaway2                  = 49,
    Hideaway3                  = 50,

    -- Flotsams in the residence(eyrie)
    Eyrie1                     = 51,
    Eyrie2                     = 52,
    Eyrie4                     = 53,
    Eyrie5                     = 54,
    Eyrie3                     = 55,

}


local Location = {}

Location.__index = Location

function Location:new(loc)
    loc = loc or {}

    loc.in_game_id = loc.in_game_id or ""
    loc.archi_id = loc.archi_id or 0
    loc.checked = loc.checked or false

    return setmetatable(loc, self)
end

function Location:__tostring()
    return "\nIn game instance : " .. self.in_game_id .. 
           "\nArchi Id : " .. self.archi_id ..
           "\nChecked : " .. tostring(self.checked)
end

function Locations:CreateLocations()
    local locs = {}
    for in_game_id, archi_id in pairs(LOCATIONS_AS_STRING) do
        local location = Location:new({archi_id = archi_id, in_game_id = in_game_id})
        locs[in_game_id] = location
    end
    self.locs = locs
end

function Locations.SaveLocation(location)
    local pending_locations_file = Utils.OpenFile(PENDING_LOCATIONS_FILE_PATH, "a")

    pending_locations_file:write(location.archi_id, "\n")
    pending_locations_file:close()
end

function Locations:SyncMissedLocations(apclient)
    if #self.pending_locations > 0 then
        apclient:LocationChecks(self.pending_locations)

        self.pending_locations = {}
        self:ErasePendingFileContent()
    end
end

function Locations:LoadPendingLocations()
    for line in io.lines(PENDING_LOCATIONS_FILE_PATH) do
        table.insert(self.pending_locations, tonumber(line))
    end
end

function Locations:ErasePendingFileContent()
    local pending_locations_file = Utils.OpenFile(PENDING_LOCATIONS_FILE_PATH, "w")
    pending_locations_file:close()
end

return Locations