KLJ = KLJ or {}

--------------------------------------------------
-- Multiplayer XP Fallback
--------------------------------------------------

KLJ.MPXP = {}

--------------------------------------------------
-- Capture Earned XP
--------------------------------------------------

function KLJ.MPXP.CaptureXP(player)

    local skills = {}

    if not player then
        return skills
    end

    local modData =
        player:getModData()

    local baseline =
        modData.KLJBaseline or {}

    KLJ.Debug(
        "MPXP Capture Started"
    )

    for i = 0, PerkFactory.PerkList:size() - 1 do

        local perk =
            PerkFactory.PerkList:get(i)

        if perk
        and perk:getParent() ~= Perks.None then

            local perkName =
                perk:getName()

            local currentXP =
                player:getXp():getXP(
                    perk:getType()
                ) or 0

            local baselineXP =
                baseline[perkName]
                or 0

            local earnedXP =
                currentXP
                - baselineXP

            if earnedXP < 0 then
                earnedXP = 0
            end

            --------------------------------------------------
            -- Normalize Profession / Trait XP Boosts
            --------------------------------------------------

            if earnedXP > 0 then

                local effort =
                    earnedXP

                if KLJ.XPBoost
                and KLJ.XPBoost.NormalizeXP then

                    effort =
                        KLJ.XPBoost.NormalizeXP(
                            player,
                            perk,
                            earnedXP
                        )

                end

                table.insert(
                    skills,
                    {
                        perk = perkName,
                        effort = effort
                    }
                )

                KLJ.Debug(
                    "MPXP "
                    .. tostring(perkName)
                    .. " Current="
                    .. tostring(currentXP)
                    .. " Baseline="
                    .. tostring(baselineXP)
                    .. " Earned="
                    .. tostring(earnedXP)
                    .. " Effort="
                    .. tostring(effort)
                )

            end

        end

    end

    KLJ.Debug(
        "MPXP Skills Captured = "
        .. tostring(#skills)
    )

    return skills

end