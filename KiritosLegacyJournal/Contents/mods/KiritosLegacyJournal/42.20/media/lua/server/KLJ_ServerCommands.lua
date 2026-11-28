KLJ = KLJ or {}

KLJ.ServerCommands = {}

--------------------------------------------------
-- Command Handlers
--------------------------------------------------

KLJ.ServerCommands.Commands = {}

--------------------------------------------------
-- Sync Effort Data
--------------------------------------------------

function KLJ.ServerCommands.SyncEffortData(player)

    if not player then
        return
    end

    local modData =
        player:getModData()

    modData.KLJEarnedXP =
        modData.KLJEarnedXP or {}

    modData.KLJEffort =
        modData.KLJEffort or {}

    for perkName, earnedXP in pairs(
        modData.KLJEarnedXP
    ) do

        if earnedXP and earnedXP > 0 then

            modData.KLJEffort[
                perkName
            ] = earnedXP

            KLJ.Debug(
                "SERVER EFFORT "
                .. tostring(perkName)
                .. " = "
                .. tostring(earnedXP)
            )

        end

    end

end

--------------------------------------------------
-- Write Journal
--------------------------------------------------

KLJ.ServerCommands.Commands.WriteJournal =
function(player, args)

    KLJ.Debug(
        "Server received WriteJournal"
    )

    if not player then
        return
    end

    --------------------------------------------------
    -- Prevent overwrite before recovery
    --------------------------------------------------

    local playerModData =
        player:getModData()

    if playerModData.KLJPendingRecovery then

        KLJ.Debug(
            "WRITE BLOCKED: recover memories before writing"
        )

        return

    end

    --------------------------------------------------
    -- DEBUG SERVER MODDATA
    --------------------------------------------------

    local md =
        player:getModData()

    KLJ.Debug(
        "SERVER KLJBaseline = "
        .. tostring(
            md.KLJBaseline ~= nil
        )
    )

    KLJ.Debug(
        "SERVER KLJEarnedXP = "
        .. tostring(
            md.KLJEarnedXP ~= nil
        )
    )

    KLJ.Debug(
        "SERVER KLJEffort = "
        .. tostring(
            md.KLJEffort ~= nil
        )
    )

    if md.KLJEffort then

        local count = 0

        for perk, xp in pairs(
            md.KLJEffort
        ) do

            count = count + 1

            KLJ.Debug(
                "SERVER EFFORT "
                .. tostring(perk)
                .. " = "
                .. tostring(xp)
            )

        end

        KLJ.Debug(
            "SERVER EFFORT COUNT = "
            .. tostring(count)
        )

    end

    --------------------------------------------------
    -- ORIGINAL LOGIC
    --------------------------------------------------

    KLJ.ServerCommands.SyncEffortData(
        player
    )

    local data =
        KLJ.SaveData.CapturePlayerData(
            player
        )

    if not data then

        KLJ.Debug(
            "Server failed to capture data"
        )

        return

    end

    --------------------------------------------------
    -- Owner Information
    --------------------------------------------------

    data.owner = {
        steamID =
            tostring(
                player:getSteamID()
            ),

        username =
            tostring(
                player:getUsername()
            )
    }

    data.ownerName =
        tostring(
            player:getUsername()
        )

    KLJ.Debug(
        "Captured skills = "
        .. tostring(#data.skills)
    )

    KLJ.Debug(
        "Captured recipes = "
        .. tostring(#data.recipes)
    )

    local steamID =
        tostring(
            player:getSteamID()
        )

    local key =
        "KLJ_"
        .. steamID

    local store =
        ModData.getOrCreate(key)

    --------------------------------------------------
    -- Prevent overwriting good data
    -- with an empty capture
    --------------------------------------------------

    if #data.skills == 0 then

        KLJ.Debug(
            "ABORTING SKILL UPDATE: skills = 0"
        )

        if store.data
        and store.data.skills
        and #store.data.skills > 0 then

            data.skills =
                store.data.skills

            KLJ.Debug(
                "Using previously stored skills"
            )

        end

    end

    --------------------------------------------------
    -- Save
    --------------------------------------------------

    store.data = data

    --------------------------------------------------
    -- Rename Journal
    --------------------------------------------------

    if args and args.itemID then

        local journal =
            player:getInventory():getItemById(
                args.itemID
            )

        if journal then

            journal:setName(
                "Knowledge Journal - "
                .. player:getUsername()
            )

            KLJ.Debug(
                "Journal renamed to: "
                .. journal:getName()
            )

        end

    end

    playerModData.KLJPendingRecovery =
        true

    KLJ.Debug(
        "Server stored journal data: "
        .. key
    )

end

--------------------------------------------------
-- Read Journal
--------------------------------------------------

KLJ.ServerCommands.Commands.ReadJournal =
function(player, args)

    KLJ.Debug(
        "Server received ReadJournal"
    )

    if not player then
        return
    end

    local steamID =
        tostring(
            player:getSteamID()
        )

    local key =
        "KLJ_"
        .. steamID

    local store =
        ModData.get(key)

    if not store then

        KLJ.Debug(
            "No Global ModData found"
        )

        return

    end

    if not store.data then

        KLJ.Debug(
            "No journal data found"
        )

        return

    end

    KLJ.Debug(
        "Stored skills = "
        .. tostring(
            #store.data.skills
        )
    )

    KLJ.Debug(
        "Stored recipes = "
        .. tostring(
            #store.data.recipes
        )
    )

    if store.data.recipes then

        for _, recipe in ipairs(
            store.data.recipes
        ) do

            KLJ.Debug(
                "Stored recipe: "
                .. tostring(recipe)
            )

        end

    end

    KLJ.LoadData.RestorePlayerData(
        player,
        store.data
    )

end

--------------------------------------------------
-- Dispatcher
--------------------------------------------------

local function KLJ_OnClientCommand(
    module,
    command,
    player,
    args
)

    if module ~= "KLJ" then
        return
    end

    local handler =
        KLJ.ServerCommands.Commands[
            command
        ]

    if handler then

        handler(
            player,
            args
        )

    else

        KLJ.Debug(
            "Unknown command: "
            .. tostring(command)
        )

    end

end

Events.OnClientCommand.Add(
    KLJ_OnClientCommand
)