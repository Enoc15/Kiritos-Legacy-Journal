KLJ = KLJ or {}

--------------------------------------------------
-- Debug
--------------------------------------------------

function KLJ.Debug(message)
    print("[KLJ] " .. tostring(message))
end

--------------------------------------------------
-- Player Helpers
--------------------------------------------------

function KLJ.GetPlayerName(player)
    if not player then return "Unknown" end

    local name = player:getUsername()

    if not name or name == "" then
        name = player:getForename() .. " " .. player:getSurname()
    end

    return name
end

--------------------------------------------------
-- Journal Data
--------------------------------------------------

function KLJ.CreateEmptyJournalData()

    return {

        dataVersion = KLJ.DataVersion,

        journalID = "",

        ownerID = "",

        ownerName = "",

        characterName = "",

        generation = 1,

        createdAt = "",

        lastUpdated = "",

        profession = "",

        skills = {},

        traits = {},

        recipes = {},

        statistics = {

            zombiesKilled = 0,

            daysSurvived = 0,

            hoursSurvived = 0

        },

    }

end