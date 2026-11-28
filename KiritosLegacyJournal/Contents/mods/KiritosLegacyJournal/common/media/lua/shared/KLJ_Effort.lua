KLJ = KLJ or {}

--------------------------------------------------
-- Effort System
--------------------------------------------------

KLJ.Effort = {}

--------------------------------------------------
-- Update Effort
--------------------------------------------------

function KLJ.Effort.UpdatePlayer(
    player
)

    KLJ.Debug(
        "EFFORT UPDATE RUNNING"
    )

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
                "Effort "
                .. tostring(perkName)
                .. " = "
                .. tostring(earnedXP)
            )

        end

    end

end

--------------------------------------------------
-- Periodic Update
--------------------------------------------------

function KLJ.Effort.Update()

    local player =
        getSpecificPlayer(0)

    if not player then
        return
    end

    KLJ.Effort.UpdatePlayer(
        player
    )

end

--------------------------------------------------
-- Events
--------------------------------------------------

Events.EveryOneMinute.Add(
    KLJ.Effort.Update
)