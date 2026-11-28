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

    --------------------------------------------------
    -- Skills
    --------------------------------------------------

    if journalData.skills then

        for _, skillData in ipairs(journalData.skills) do

            KLJ.Debug(
                "Stored Skill: "
                .. tostring(skillData.perk)
                .. " XP: "
                .. tostring(skillData.xp)
            )

        end

    end

    return true

end