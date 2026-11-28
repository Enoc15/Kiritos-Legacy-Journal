KLJ = KLJ or {}

--------------------------------------------------
-- Load Data
--------------------------------------------------

KLJ.LoadData = {}

function KLJ.LoadData.RestorePlayerData(
    player,
    journalData
)

    if not player then

        KLJ.Debug(
            "Restore failed: player is nil"
        )

        return false

    end

    if not journalData then

        KLJ.Debug(
            "Restore failed: journal data is nil"
        )

        return false

    end

    --------------------------------------------------
    -- One Recovery Per Life
    --------------------------------------------------

    local modData =
        player:getModData()

    if modData.KLJRecoveredThisLife then

        KLJ.Debug(
            "Recovery already used this life"
        )

        return false

    end

    --------------------------------------------------
    -- Ownership Check
    --------------------------------------------------

    if not KLJ.IsOwner(
        player,
        journalData
    ) then

        KLJ.Debug(
            "This journal belongs to another player"
        )

        return false

    end

    KLJ.Debug(
        "Restoring memories for: "
        .. KLJ.GetPlayerName(player)
    )

    --------------------------------------------------
    -- Restore
    --------------------------------------------------

    KLJ.Restore.ApplyJournalData(
        player,
        journalData
    )

    --------------------------------------------------
    -- Mark Recovery Used
    --------------------------------------------------

    modData.KLJRecoveredThisLife = true
    modData.KLJPendingRecovery = false

    KLJ.Debug(
        "Recovery marked as used for this life"
    )

    KLJ.Debug(
        "Journal restoration finished"
    )

    return true

end