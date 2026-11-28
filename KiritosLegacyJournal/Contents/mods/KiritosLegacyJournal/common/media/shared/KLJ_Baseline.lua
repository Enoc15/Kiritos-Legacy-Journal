KLJ = KLJ or {}

--------------------------------------------------
-- Baseline System
--------------------------------------------------

KLJ.Baseline = {}

function KLJ.Baseline.Capture(player)

    if not player then
        return
    end

    local modData = player:getModData()

    if modData.KLJBaseline then

        KLJ.Debug(
            "Baseline already exists"
        )

        return

    end

    modData.KLJBaseline = {}

    for i = 0, PerkFactory.PerkList:size() - 1 do

        local perk = PerkFactory.PerkList:get(i)

        if perk
        and perk:getParent() ~= Perks.None then

            local xp =
                player:getXp():getXP(
                    perk:getType()
                )

            modData.KLJBaseline[
                perk:getName()
            ] = xp or 0

            KLJ.Debug(
                "Baseline "
                .. perk:getName()
                .. " = "
                .. tostring(xp or 0)
            )

        end

    end

    KLJ.Debug("Baseline stored")

end

--------------------------------------------------
-- Player Creation Events
--------------------------------------------------

local function KLJ_OnCreatePlayer(
    playerIndex,
    player
)

    KLJ.Baseline.Capture(player)

end

local function KLJ_OnNewGame(
    player
)

    KLJ.Baseline.Capture(player)

end

Events.OnCreatePlayer.Add(
    KLJ_OnCreatePlayer
)

Events.OnNewGame.Add(
    KLJ_OnNewGame
)