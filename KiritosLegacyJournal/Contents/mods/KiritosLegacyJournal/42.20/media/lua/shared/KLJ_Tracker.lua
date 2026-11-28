KLJ = KLJ or {}

--------------------------------------------------
-- Tracker System
--------------------------------------------------

KLJ.Tracker = {}

function KLJ.Tracker.Sample(player)

    KLJ.Debug("TRACKER RUNNING")

    if not player then
        return
    end

    local modData =
        player:getModData()

    if not modData.KLJBaseline then

        KLJ.Debug(
            "Tracker skipped: no baseline"
        )

        return

    end

    modData.KLJEarnedXP =
        modData.KLJEarnedXP or {}

    for i = 0,
        PerkFactory.PerkList:size() - 1
    do

        local perk =
            PerkFactory.PerkList:get(i)

        if perk
        and perk:getParent()
            ~= Perks.None then

            local perkName =
                perk:getName()

            local currentXP =
                player:getXp():getXP(
                    perk:getType()
                ) or 0

            local baselineXP =
                modData.KLJBaseline[
                    perkName
                ] or 0

            local earnedXP =
                currentXP
                - baselineXP

            if earnedXP < 0 then
                earnedXP = 0
            end

            --------------------------------------------------
            -- Normalize XP Into Effort
            --------------------------------------------------

            local storedValue =
                earnedXP

            if KLJ.XPBoost
            and KLJ.XPBoost.NormalizeXP then

                storedValue =
                    KLJ.XPBoost.NormalizeXP(
                        player,
                        perk,
                        earnedXP
                    )

            end

            KLJ.Debug(
                perkName
                .. " Current="
                .. tostring(currentXP)
                .. " Baseline="
                .. tostring(baselineXP)
                .. " Earned="
                .. tostring(earnedXP)
                .. " Stored="
                .. tostring(storedValue)
            )

            modData.KLJEarnedXP[
                perkName
            ] = storedValue

            if storedValue > 0 then

                KLJ.Debug(
                    "Stored "
                    .. perkName
                    .. " = "
                    .. tostring(
                        storedValue
                    )
                )

            end

        end

    end

end

--------------------------------------------------
-- Events
--------------------------------------------------

local function KLJ_TrackXP()

    local player =
        getSpecificPlayer(0)

    if player then

        KLJ.Tracker.Sample(
            player
        )

    end

end

Events.EveryOneMinute.Add(
    KLJ_TrackXP
)