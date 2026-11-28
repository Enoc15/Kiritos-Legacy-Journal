KLJ = KLJ or {}

--------------------------------------------------
-- XP Boost System
--------------------------------------------------

KLJ.XPBoost = {}

--------------------------------------------------
-- Convert XPBoost to Multiplier
--------------------------------------------------

function KLJ.XPBoost.GetMultiplierFromBoost(
    boost
)

    boost = boost or 0

    --------------------------------------------------
    -- Build 42 UI values
    --------------------------------------------------
    -- Boost 0 = Normal XP
    -- Boost 1 = +75%
    -- Boost 2 = +100%
    -- Boost 3 = +125%
    --------------------------------------------------

    if boost == 1 then
        return 1.75
    end

    if boost == 2 then
        return 2.00
    end

    if boost == 3 then
        return 2.25
    end

    return 1.00

end

--------------------------------------------------
-- Get Player Boost For Perk
--------------------------------------------------

function KLJ.XPBoost.GetBoost(
    player,
    perk
)

    if not player then
        return 0
    end

    if not perk then
        return 0
    end

    local boost =
        player:getXp():getPerkBoost(
            perk:getType()
        )

    boost = boost or 0

    return boost

end

--------------------------------------------------
-- Normalize XP Into Effort
--------------------------------------------------

function KLJ.XPBoost.NormalizeXP(
    player,
    perk,
    earnedXP
)

    if earnedXP <= 0 then
        return 0
    end

    local perkName =
        perk:getName()

    --------------------------------------------------
    -- Strength / Fitness
    --------------------------------------------------

    if perkName == "Strength"
    or perkName == "Fitness" then

        return earnedXP

    end

    local boost =
        KLJ.XPBoost.GetBoost(
            player,
            perk
        )

    local multiplier =
        KLJ.XPBoost.GetMultiplierFromBoost(
            boost
        )

    local effort =
        earnedXP / multiplier

    KLJ.Debug(
        "XPBOOST SAVE "
        .. tostring(perkName)
        .. " Boost="
        .. tostring(boost)
        .. " Mult="
        .. tostring(multiplier)
        .. " Earned="
        .. tostring(earnedXP)
        .. " Effort="
        .. tostring(effort)
    )

    return effort

end

--------------------------------------------------
-- Apply Current Character Boost
--------------------------------------------------

function KLJ.XPBoost.ApplyCurrentBoost(
    player,
    perk,
    effort
)

    if effort <= 0 then
        return 0
    end

    local perkName =
        perk:getName()

    --------------------------------------------------
    -- Strength / Fitness
    --------------------------------------------------

    if perkName == "Strength"
    or perkName == "Fitness" then

        return effort

    end

    local boost =
        KLJ.XPBoost.GetBoost(
            player,
            perk
        )

    local multiplier =
        KLJ.XPBoost.GetMultiplierFromBoost(
            boost
        )

    local restoredXP =
        effort * multiplier

    KLJ.Debug(
        "XPBOOST RESTORE "
        .. tostring(perkName)
        .. " Boost="
        .. tostring(boost)
        .. " Mult="
        .. tostring(multiplier)
        .. " Effort="
        .. tostring(effort)
        .. " Restored="
        .. tostring(restoredXP)
    )

    return restoredXP

end