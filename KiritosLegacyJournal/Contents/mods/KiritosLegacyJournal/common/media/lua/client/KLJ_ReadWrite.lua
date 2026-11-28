KLJ = KLJ or {}

--------------------------------------------------
-- Read / Write Actions
--------------------------------------------------

KLJ.ReadWrite = {}

--------------------------------------------------
-- Write Memories
--------------------------------------------------

function KLJ.ReadWrite.WriteMemories(
    player,
    journal
)

    KLJ.Debug(
        "Starting memory write process"
    )

    if not journal then

        KLJ.Debug(
            "No journal found"
        )

        return

    end

    KLJ.Debug(
        "KLJ.SaveData = "
        .. tostring(KLJ.SaveData)
    )

    KLJ.Debug(
        "CapturePlayerData = "
        .. tostring(
            KLJ.SaveData
            and KLJ.SaveData.CapturePlayerData
        )
    )

    local data =
        KLJ.SaveData.CapturePlayerData(
            player
        )

    if data then

        --------------------------------------------------
        -- Owner Info
        --------------------------------------------------

        data.ownerSteamID =
            tostring(
                player:getSteamID()
            )

        data.ownerName =
            tostring(
                player:getUsername()
            )

        local modData =
            journal:getModData()

        modData.KLJ = data

        KLJ.Debug(
            "Player data stored in journal"
        )

    else

        KLJ.Debug(
            "Failed to capture player data"
        )

    end

end

--------------------------------------------------
-- Read Memories
--------------------------------------------------

function KLJ.ReadWrite.ReadMemories(
    player,
    journal
)

    KLJ.Debug(
        "Starting memory read process"
    )

    if not journal then

        KLJ.Debug(
            "No journal found"
        )

        return

    end

    local modData =
        journal:getModData()

    if not modData.KLJ then

        KLJ.Debug(
            "Journal contains no memories"
        )

        return

    end

    local success =
        KLJ.LoadData.RestorePlayerData(
            player,
            modData.KLJ
        )

    if success then

        KLJ.Debug(
            "Memory restoration completed"
        )

    else

        KLJ.Debug(
            "Memory restoration failed"
        )

    end

end