KLJ = KLJ or {}

--------------------------------------------------
-- Load Data
--------------------------------------------------

KLJ.LoadData = {}

function KLJ.LoadData.RestorePlayerData(player, journalData)

    if not player then
        KLJ.Debug("Restore failed: player is nil")
        return false
    end

    if not journalData then
        KLJ.Debug("Restore failed: journal data is nil")
        return false
    end

    KLJ.Debug("Restoring memories for: " .. KLJ.GetPlayerName(player))

    KLJ.Debug("Journal Owner: " .. tostring(journalData.ownerName))
    KLJ.Debug("Profession: " .. tostring(journalData.profession))

    if journalData.skills then

        KLJ.Debug("Stored Skills: " .. tostring(#journalData.skills))

        for _, skillData in ipairs(journalData.skills) do

            KLJ.Debug(
                tostring(skillData.perk)
                .. " XP: "
                .. tostring(skillData.xp)
            )

        end

    end

    return true

end

function KLJ.ReadWrite.ReadMemories(player, journal)

    KLJ.Debug("Starting memory read process")

    if not journal then
        KLJ.Debug("No journal found")
        return
    end

    local modData = journal:getModData()

    if not modData.KLJ then

        KLJ.Debug("Journal contains no memories")

        return

    end

    local success =
        KLJ.LoadData.RestorePlayerData(
            player,
            modData.KLJ
        )

    if success then

        KLJ.Debug("Memory restoration completed")

    else

        KLJ.Debug("Memory restoration failed")

    end

end