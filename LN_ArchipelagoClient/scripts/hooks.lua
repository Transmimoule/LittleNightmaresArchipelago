local Locations        = require("locations")
local Inventory        = require("inventory")
local NetworkingClient = require("network")

local Hooks = {}

Hooks.server_address_editable_box = nil
Hooks.password_slot_editable_box  = nil
Hooks.archipelago_connect_button  = nil
Hooks.player_slot_editable_box    = nil

vertical_box_class      = nil
atlas_text_block_class  = nil
editable_text_box_class = nil
atlas_menu_button_class = nil

local GAME_OBJECT_PATHS = {
    ExtrasTextBlock        = "/Game/UI/Menus/MenuWidgets/WID_BP_AtlasMainMenu.WID_BP_AtlasMainMenu_C:WidgetTree.ExtrasText",
    EditableTextBox        = "/Script/UMG.EditableTextBox",
    AtlasMenuButton        = "/Script/Atlas.AtlasMenuButton",
    CollectMethod          = "/Script/Atlas.AtlasCollectibleComponent:Collect",
    GameHelper             = "/Script/Atlas.Default__GameHelpers",
    VerticalBox            = "/Script/UMG.VerticalBox",
    AtlasTextBlock         = "/Script/Atlas.AtlasTextBlock",
    MaskButton             = "/Game/UI/Menus/MenuWidgets/WID_BP_AtlasExtras.WID_BP_AtlasExtras_C:WidgetTree.MasksButton",
    CreditsButton          = "/Game/UI/Menus/MenuWidgets/WID_BP_AtlasExtras.WID_BP_AtlasExtras_C:WidgetTree.CreditsButton",
    ConceptArtButton       = "/Game/UI/Menus/MenuWidgets/WID_BP_AtlasExtras.WID_BP_AtlasExtras_C:WidgetTree.ConceptArtButton",
    ExtrasMenu             = "/Game/UI/Menus/MenuWidgets/WID_BP_AtlasExtras.WID_BP_AtlasExtras_C",
    ExtrasTitleBlock       = "/Game/UI/Menus/MenuWidgets/WID_BP_AtlasExtras.WID_BP_AtlasExtras_C:WidgetTree.AtlasTextBlock_61",
    DollhouseConstruct     = "/Game/Dollhouse/WID_BP_DollhousePopup.WID_BP_DollhousePopup_C:Construct",
    AtlasMenuButtonClick   = "/Script/Atlas.AtlasUISystem:OnMenuButtonClicked",
    TutorialRoadBlock      = "BP_ShipDoor_Sliding_C /Game/Levels/MainLevels/Tutorial/Sublevels/LVL_TutorialDarkCrankGate.LVL_TutorialDarkCrankGate:PersistentLevel.BP_ShipDoor_Sliding_212",
    LairRoadBlock          = "BP_BulkDoor_C /Game/Levels/MainLevels/Lair/SubLevels/LVL_JanitorDoorChase.LVL_JanitorDoorChase:PersistentLevel.BP_BulkDoor",
    KitchenRoadBlock       = "BP_ShipDoor_Sliding_C /Game/Levels/MainLevels/Kitchen/SubLevels/LVL_SlaughterRoomAndFreezer.LVL_SlaughterRoomAndFreezer:PersistentLevel.BP_ShipDoor_Sliding2",
    GuestAreaRoadBlock     = "BP_SoupPot_C /Game/Levels/MainLevels/GuestArea/SubLevels/LVL_GuestChase.LVL_GuestChase:PersistentLevel.BP_SoupPot_1406",
    LadysQuartersRoadBlock = "BP_JanitorWoodDoor_C /Game/Levels/MainLevels/TheLadysQuarters/Sublevels/LVL_LowerStaircase.LVL_LowerStaircase:PersistentLevel.BP_JanitorWoodDoor_1058",
    DepthsRoadBlock        = "BP_JanitorWoodDoor_C /Game/DLC/Depths/Levels/MainLevels/SubLevels/LVL_PrisonStorageBacktrack.LVL_PrisonStorageBacktrack:PersistentLevel.BP_JanitorWoodDoor_4261",
    HideawayRoadBlock      = "BP_ShipDoor_Sliding_C /Game/DLC/Hideaway/Levels/MainLevels/SubLevels/LVL_NomePath1.LVL_NomePath1:PersistentLevel.BP_ShipDoor_Sliding3",
    ResidenceRoadBlock     = "BP_JanitorWoodDoor2_C /Game/DLC/Eyrie/Levels/Sublevels/LVL_DarkLibrary01.LVL_DarkLibrary01:PersistentLevel.BP_JanitorWoodDoor_DarkLibrary1",
    LadyEatEvent           = "/Game/Levels/MainLevels/TheLadysQuarters/Sublevels/LVL_BossRoom_FinalScene.LVL_BossRoom_FinalScene_C:BndEvt__Trigger_EatScene_K2Node_ActorBoundEvent_0_DispatchSwitchOn__DelegateSignature",
    SetVisibility          = "/Script/UMG.Widget:SetVisibility",
    ExtrasSizeBoxInfo      = "SizeBox /Game/UI/Menus/MenuWidgets/WID_BP_AtlasExtras.WID_BP_AtlasExtras_C:WidgetTree.SizeBox",
    SizeBox                = "/Script/UMG.SizeBox"
}   

local ROAD_BLOCKS = {
    [GAME_OBJECT_PATHS.TutorialRoadBlock]      = {ChapterName = "Tutorial", Location = {X =-1122 ,Y = -12730,Z = -1714 }, Rotation = {Roll=0, Yaw=0,Pitch=90}, GameInstance = nil},
    [GAME_OBJECT_PATHS.LairRoadBlock]          = {ChapterName = "Lair", Location = {X =-254 ,Y = -9200,Z = -2953 }, Rotation = {Roll=0, Yaw=0,Pitch=0}, GameInstance = nil},
    [GAME_OBJECT_PATHS.KitchenRoadBlock]       = {ChapterName = "Kitchen", Location = {X =-657 ,Y = -25852,Z = -1247 }, Rotation = {Roll=0, Yaw=90,Pitch=0}, GameInstance = nil},
    [GAME_OBJECT_PATHS.GuestAreaRoadBlock]     = {ChapterName = "GuestArea", Location = {X =-1206 ,Y = -5680,Z = -981 }, Rotation = {Roll=0, Yaw=0,Pitch=0}, GameInstance = nil},
    [GAME_OBJECT_PATHS.LadysQuartersRoadBlock] = {ChapterName = "TheLady", Location = {X =-1222 ,Y = 1618,Z = -346 }, Rotation = {Roll=0, Yaw=270,Pitch=0}, GameInstance = nil},
    [GAME_OBJECT_PATHS.DepthsRoadBlock]        = {ChapterName = "Depths", Location = {X =1060 ,Y = -11456,Z = 700 }, Rotation = {Roll=0, Yaw=270,Pitch=0}, GameInstance = nil},
    [GAME_OBJECT_PATHS.HideawayRoadBlock]      = {ChapterName = "Hideaway", Location = {X =-409 ,Y = -14650,Z = -400 }, Rotation = {Roll=0, Yaw=90,Pitch=0}, GameInstance = nil},
    [GAME_OBJECT_PATHS.ResidenceRoadBlock]     = {ChapterName = "Eyrie", Location = {X =1215 ,Y = -9605,Z = 1100 }, Rotation =  {Roll=0, Yaw=90,Pitch=0}, GameInstance = nil}
}

local function DestroyRoadBlock(roadblock) 
    roadblock:K2_DestroyActor()
    print("Roadblock ", roadblock:GetFullName(), " was destroyed")
end

Inventory.OnKeyItemReceived = function(item)
    print("Key item received : ", item["name"])
    for roadblock,_ in pairs(ROAD_BLOCKS) do
        if roadblock["ChapterName"] == item["name"] and roadblock["GameInstance"] and roadblock["GameInstance"]:IsValid() then
            DestroyRoadBlock(roadblock)
            break
        end
    end
end

--[[
It is possible that the player does not have all the levels unlocked, thus we unlock them manually.
This could probably be called only once per different archi seed but oh well
--]]
local function UnlockAllLevels()
    local game_helper = StaticFindObject(GAME_OBJECT_PATHS.GameHelper)
    if game_helper and game_helper:IsValid() then
        local playerController = FindFirstOf("AtlasPlayerController")

        if playerController and playerController:IsValid() then
            game_helper:UnlockAllLevelsUntil(playerController,0, FName("PLVL_TheLady"))
        else 
            print("Could not find player controller")
        end
    else 
        print("Could not find game helper")
    end
end

--[[
For now this menu is overriding the Extras menu, much easier this way but would be better to change in the future
--]]
local function CreateArchipelagoMenu()
    local masks_button       = StaticFindObject(GAME_OBJECT_PATHS.MaskButton)
    local credits_button     = StaticFindObject(GAME_OBJECT_PATHS.CreditsButton)
    local concept_art_button = StaticFindObject(GAME_OBJECT_PATHS.ConceptArtButton)

    local extras_menu = StaticFindObject(GAME_OBJECT_PATHS.ExtrasMenu)

    local extras_widget_tree = extras_menu.WidgetTree

    local server_address_editable_box = StaticConstructObject(editable_text_box_class, extras_widget_tree, FName("ServerAddress"))
    local player_slot_editable_box    = StaticConstructObject(editable_text_box_class, extras_widget_tree, FName("PlayerSlot"))
    local password_editable_box       = StaticConstructObject(editable_text_box_class, extras_widget_tree, FName("Password"))
    local connect_button              = StaticConstructObject(atlas_menu_button_class, extras_widget_tree, FName("Connect"))

    server_address_editable_box.HintText = FText("Server address (address:port)...")
    server_address_editable_box.Text     = FText(NetworkingClient.host)

    player_slot_editable_box.HintText    = FText("Player name...")
    player_slot_editable_box.Text        = FText(NetworkingClient.slot)

    password_editable_box.HintText       = FText("Password...")
    password_editable_box.Text           = FText(NetworkingClient.password)
    password_editable_box.IsPassword     = true

    local connect_text_block = StaticConstructObject(atlas_text_block_class, extras_widget_tree, FName("ConnectTextBox"))
    connect_text_block:SetText(FText("Connect"))

    connect_button.WidgetStyle = masks_button.WidgetStyle
    connect_button:SetContent(connect_text_block) 

    local masks_button_slot = masks_button.Slot

    local extras_uniform_grid_panel = masks_button_slot.Parent.Slot.Parent

    local ExtrasTitleBlock = StaticFindObject(GAME_OBJECT_PATHS.ExtrasTitleBlock)
    ExtrasTitleBlock.Text = FText("Archipelago")

    if extras_uniform_grid_panel then
        local vertical_box = StaticConstructObject(vertical_box_class, extras_widget_tree)
        local grid_slot = extras_uniform_grid_panel:AddChildToUniformGrid(vertical_box, 1, 0)
        grid_slot:SetHorizontalAlignment(2)

        local server_address_slot = vertical_box:AddChildToVerticalBox(server_address_editable_box)
        local player_slot         = vertical_box:AddChildToVerticalBox(player_slot_editable_box)
        local password_slot       = vertical_box:AddChildToVerticalBox(password_editable_box)
        local connect_slot        = vertical_box:AddChildToVerticalBox(connect_button)
        
        player_slot.Padding.Top   = 5
        password_slot.Padding.Top = 5
        connect_slot.Padding.Top  = 5

        masks_button:RemoveFromParent()
        credits_button:RemoveFromParent()
        concept_art_button:RemoveFromParent()

    else
        print("Could not find uniform grid")
    end
end

local function OnAtlasMenuButtonCreated (button)
    if button and button:IsValid() then
        if button:GetFullName():find("LoadGameButton") or button:GetFullName():find("StartGameButton") then
            print("Load/Start button created")
            button.bIsEnabled = false
            
        elseif button:GetFullName():find("Connect") and button:GetFullName():find("Engine") then
            print("Archipelago button created")
            Hooks.archipelago_connect_button = button

        elseif button:GetFullName():find("ExtrasButton") then
            print("Extras button created")
            local extras_text_block = StaticFindObject(GAME_OBJECT_PATHS.ExtrasTextBlock)  
            extras_text_block.Text = FText("Archipelago")

            UnlockAllLevels()
            
        elseif button:GetFullName():find("MasksButton") then
            print("Masks button created")

            CreateArchipelagoMenu()
        end
    end
end

local function OnEditableBoxCreated(editable_box)
    if editable_box:GetFullName():find("ServerAddress") and editable_box:GetFullName():find("Engine") then
        if editable_box:IsValid() then
            Hooks.server_address_editable_box = editable_box
        end
    elseif editable_box:GetFullName():find("PlayerSlot") and editable_box:GetFullName():find("Engine") then
        if editable_box:IsValid() then
            Hooks.player_slot_editable_box = editable_box
        end
    elseif editable_box:GetFullName():find("Password") and editable_box:GetFullName():find("Engine") then
        if editable_box:IsValid() then
            Hooks.password_slot_editable_box = editable_box
        end
    end
end
    
local function OnCollectibleCollected (collectible)
    local collectible = collectible:get()
    print('Collect triggered by : ', collectible:GetFullName())

    local in_game_id = collectible.UniqueCollectibleName:ToString()
    print('unique name : ', in_game_id)

    local location = Locations.locs[in_game_id]
    if location then
        if not location.checked then
            print("Collectible : ", in_game_id, " checked")
            location.checked = true
            print(location)

            Locations.SaveLocation(location)  

            if NetworkingClient.ap then
                ExecuteAsync(function()
                    NetworkingClient.ap:LocationChecks({location.archi_id})
                end)
            else
                print("ap is nil")
            end
        else
            print("Collectible : ", in_game_id, "was already checked")
        end
    else
        print("This collectible does not match any of the registered locations")
        print("Its full name is : ", collectible:GetFullName())
    end
end

--[[
This is called everytime the player select a chapter in the chapter selection menu, basically when it creates the popup
warning that current progress will be erased by chosing this chapter. We can play around the content of the popup to show 
our own things
--]]
local function OnDollhouseConstruct(popup)
    local popup = popup:get()
    if popup and popup:IsValid() then

        local actual_popup = popup.PopUp
        local level = string.sub(popup.LevelToOpen:ToString(),6)
        print("Selected level : ", level)

        if actual_popup and actual_popup:IsValid() then            
            if not Inventory:HasKeyItem(level) then
                if level == "Eyrie" then -- should change that at some point
                    level = "Residence"
                end

                actual_popup.Headline = FText("You need the " .. level .. " key to access this chapter")

                if actual_popup.HeadLineText and actual_popup.HeadLineText:IsValid() then
                    actual_popup.HeadLineText:SetText(actual_popup.Headline)
                end

                local yes_button = actual_popup.YesButton
                local no_button_text = actual_popup.no_button_text

                if yes_button and yes_button:IsValid() then
                    yes_button:SetVisibility(1) -- aka collasped
                end
                if no_button_text and no_button_text:IsValid() then
                    no_button_text:SetText(FText("Ok"))
                end
            end
        end
    end
end

local function OnAtlasMenuButtonClicked ()
    print("Current archi connect button is : ", Hooks.archipelago_connect_button)

    if Hooks.archipelago_connect_button and Hooks.archipelago_connect_button:IsValid() then

        local IsHovered = Hooks.archipelago_connect_button:IsHovered() -- little trick to make sure the button clicked was the connect one
        if IsHovered then
            print("Connect button clicked")

            local server_address = ""
            local player_slot    = ""
            local password       = ""

            if Hooks.server_address_editable_box and Hooks.server_address_editable_box:IsValid() then
                server_address = Hooks.server_address_editable_box.Text:ToString()
            end
            if Hooks.player_slot_editable_box and Hooks.player_slot_editable_box:IsValid() then
                player_slot = Hooks.player_slot_editable_box.Text:ToString()
            end
            if Hooks.password_slot_editable_box and Hooks.password_slot_editable_box:IsValid() then
                password = Hooks.password_slot_editable_box.Text:ToString()
            end

            NetworkingClient:ArchipelagoConnect(server_address, player_slot, password)
        end       
    end
end

--[[
This spawns a new actor at a specified location and with a specified rotation
--]]
local function SpawnObject(actor, location, rotation)

    local actor = actor:get()
    if actor and actor:IsValid() then
        local actor_class = actor:GetClass()
        local world = actor:GetWorld()

        print("Actor name is : ", actor:GetFullName())
        print("Actor class is : ", actor_class:GetFullName())
        print("Actor world is : ", world:GetFullName())

        local createdItem = world:SpawnActor(
            actor_class,
            location,
            rotation
        )

        if createdItem and createdItem:IsValid() then
            print("Successfully spawned the item : ", createdItem:GetFullName())
        else
            print("Failed to spawn the item")
        end
        return createdItem

    else
        print("Object not valid")
    end
end

--[[
This is called everytime an actor has been loaded/created, we use this create the roadblocks depending on which actor was loaded because
it helps us determine which level we are on
--]]
local function OnBeginPlay(actor)
    local actor_name = actor:get():GetFullName()
  
    if ROAD_BLOCKS[actor_name] and not Inventory:HasKeyItem(ROAD_BLOCKS[actor_name].ChapterName) then
        ROAD_BLOCKS[actor_name].GameInstance = SpawnObject(actor, ROAD_BLOCKS[actor_name].Location, ROAD_BLOCKS[actor_name].Rotation)
    end

    if actor_name == GAME_OBJECT_PATHS.LadysQuartersRoadBlock then  -- probably not the best way/place to register this hook but oh well
        RegisterHook(
            GAME_OBJECT_PATHS.LadyEatEvent, -- This is called once we defeat we lady, thus completing the game
            function()
                print("Eat scene called, FINISHING GAME!")
                NetworkingClient.ap:StatusUpdate(NetworkingClient.ap.ClientStatus.GOAL)
            end
        )
    end
end

--[[
This is called everytime the game requests a new visibility on a widget. We care about this because by default the chapter selection
menu is hidden. So we intercept the method and we change the visibility ourselves.
--]]
local function OnSetVisibility(context, requested_visibility)
    local widget = context:get()

    if widget and widget:IsValid() then
        local name = widget:GetFullName()
        if name:find("ChapterSelectButton") and requested_visibility:get() == 1 then  -- if the requested visibility is collapsed

            ExecuteWithDelay(100,function() -- the delay is needed otherwise we change the visibility too soon
                widget:SetVisibility(0)

                local parent = widget:GetParent()

                if parent and parent:IsValid() then
                    parent:SetVisibility(0)
                end
            end)
        end
    end
end

--[[
Not sure why but sometimes there is an information bubble in the extras menu that overlapps everything
]]--
local function OnSizeBoxCreated(size_box)
    if size_box and size_box:IsValid() and size_box:GetFullName() == GAME_OBJECT_PATHS.ExtrasSizeBoxInfo then
        print("Extras size box created")
        size_box.IsEnabled = false
        size_box.RenderOpacity = 0.0
    end
end

function Hooks.InitHooks()
    print("Initializing hooks")

    RegisterHook(GAME_OBJECT_PATHS.CollectMethod, OnCollectibleCollected)
    RegisterHook(GAME_OBJECT_PATHS.DollhouseConstruct, OnDollhouseConstruct)
    RegisterHook(GAME_OBJECT_PATHS.AtlasMenuButtonClick, OnAtlasMenuButtonClicked)
    RegisterHook(GAME_OBJECT_PATHS.SetVisibility, OnSetVisibility)

    RegisterBeginPlayPostHook(OnBeginPlay)

    NotifyOnNewObject(GAME_OBJECT_PATHS.AtlasMenuButton, OnAtlasMenuButtonCreated)
    NotifyOnNewObject(GAME_OBJECT_PATHS.SizeBox, OnSizeBoxCreated)
    NotifyOnNewObject(GAME_OBJECT_PATHS.EditableTextBox, OnEditableBoxCreated)

    print("Done")
end

function Hooks.InitClasses()
    print("Initializing classes")

    editable_text_box_class = StaticFindObject(GAME_OBJECT_PATHS.EditableTextBox)

    atlas_menu_button_class = StaticFindObject(GAME_OBJECT_PATHS.AtlasMenuButton)

    atlas_text_block_class = StaticFindObject(GAME_OBJECT_PATHS.AtlasTextBlock)

    vertical_box_class = StaticFindObject(GAME_OBJECT_PATHS.VerticalBox)

    print("Done")
end

return Hooks