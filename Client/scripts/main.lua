local Hooks            = require("hooks")
local Locations        = require("locations")
local NetworkingClient = require("network")

print("[Archipelago] Mod loaded\n")

NetworkingClient:InitConnectionInfo()
Locations:CreateLocations()
Locations:LoadPendingLocations()

Hooks.InitClasses()
Hooks.InitHooks()

    

