KLJ = KLJ or {}

--------------------------------------------------
-- Debug KLJ_Utils
--------------------------------------------------

function KLJ.Debug(message)
    print("[KLJ] " .. tostring(message))
end

--------------------------------------------------
-- Player Helpers
--------------------------------------------------

function KLJ.GetPlayerName(player)

    if not player then
        return "Unknown"
    end

    local name = player:getUsername()

    if not name or name == "" then
        name = player:getForename() .. " " .. player:getSurname()
    end

    return name

end

--------------------------------------------------
-- Ownership
--------------------------------------------------

function KLJ.GetPlayerIdentity(player)

    local identity = {}

    if player and player.getSteamID then
        identity.steamID = tostring(player:getSteamID())
    end

    identity.username = player:getUsername()

    return identity

end

function KLJ.IsOwner(player, journalData)

    if not journalData then
        return false
    end

    if not journalData.owner then
        return true
    end

    local playerIdentity =
        KLJ.GetPlayerIdentity(player)

    if playerIdentity.steamID
    and journalData.owner.steamID then

        return playerIdentity.steamID
            == journalData.owner.steamID

    end

    return playerIdentity.username
        == journalData.owner.username

end

--------------------------------------------------
-- Journal Data
--------------------------------------------------

function KLJ.CreateEmptyJournalData()

    return {

        dataVersion = KLJ.DataVersion,

        journalID = "",

        owner = {
            steamID = "",
            username = ""
        },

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