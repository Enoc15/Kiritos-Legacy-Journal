KLJ = KLJ or {}

--------------------------------------------------
-- Restore System
--------------------------------------------------

KLJ.Restore = {}

--------------------------------------------------
-- Recovery Rate
--------------------------------------------------

function KLJ.Restore.GetRecoveryRate()

    return KLJ.Sandbox.GetRecoveryRate()

end

--------------------------------------------------
-- Restore Recipes
--------------------------------------------------

function KLJ.Restore.RestoreRecipes(
    player,
    journalData
)

    if not player then
        return
    end

    if not journalData then
        return
    end

    if not journalData.recipes then

        KLJ.Debug(
            "No recipes stored"
        )

        return

    end

    KLJ.Debug(
        "Recipes to restore: "
        .. tostring(
            #journalData.recipes
        )
    )

    for _, recipe in ipairs(
        journalData.recipes
    ) do

        KLJ.Debug(
            "FORCED RESTORE: "
            .. tostring(recipe)
        )

        player:learnRecipe(
            recipe
        )

        --------------------------------------------------
        -- Diagnostics
        --------------------------------------------------

        KLJ.Debug(
            "Known after restore: "
            .. tostring(
                player:isRecipeKnown(
                    recipe
                )
            )
        )

        --------------------------------------------------
        -- Force Sync Attempt
        --------------------------------------------------

        if sendSyncPlayerFields then

            sendSyncPlayerFields(
                player,
                0x00000001
            )

        end

    end

end

--------------------------------------------------
-- Restore Skills
--------------------------------------------------

function KLJ.Restore.RestoreSkills(
    player,
    journalData
)

    if not player then
        return
    end

    if not journalData then
        return
    end

    if not journalData.skills then

        KLJ.Debug(
            "No skills stored"
        )

        return

    end

    local recoveryRate =
        KLJ.Restore.GetRecoveryRate()

    for _, skillData in ipairs(
        journalData.skills
    ) do

        local perkName =
            skillData.perk

        local storedXP =
            skillData.effort
            or skillData.xp
            or 0

        local restoredXP =
            storedXP
            * recoveryRate

        KLJ.Debug(
            "Restore queued: "
            .. tostring(perkName)
            .. " value="
            .. tostring(storedXP)
            .. " restoredXP="
            .. tostring(restoredXP)
        )

        local perk =
            PerkFactory.getPerkFromName(
                perkName
            )

        KLJ.Debug(
            "Perk lookup: "
            .. tostring(perkName)
            .. " -> "
            .. tostring(perk)
        )

        if perk then

    --------------------------------------------------
    -- Apply Current Character Boost
    --------------------------------------------------

    restoredXP =
        KLJ.XPBoost.ApplyCurrentBoost(
            player,
            perk,
            restoredXP
        )

    player:getXp():AddXP(
        perk,
        restoredXP,
        false,
        false,
        true
    )

    KLJ.Debug(
        "XP Restored: "
        .. tostring(perkName)
        .. " = "
        .. tostring(restoredXP)
    )

	else

            KLJ.Debug(
                "Perk not found: "
                .. tostring(perkName)
            )

        end

    end

end
--------------------------------------------------
-- Apply Journal Data
--------------------------------------------------

function KLJ.Restore.ApplyJournalData(
    player,
    journalData
)

    if not player then
        return
    end

    if not journalData then
        return
    end

    KLJ.Debug(
        "ApplyJournalData called"
    )

    --------------------------------------------------
    -- Sandbox Diagnostics
    --------------------------------------------------

    KLJ.Debug(
        "RecoverRecipes() = "
        .. tostring(
            KLJ.Sandbox.RecoverRecipes()
        )
    )

    KLJ.Debug(
        "RecoverSkills() = "
        .. tostring(
            KLJ.Sandbox.RecoverSkills()
        )
    )

    --------------------------------------------------
    -- Recipes
    --------------------------------------------------

    if KLJ.Sandbox.RecoverRecipes() then

        KLJ.Restore.RestoreRecipes(
            player,
            journalData
        )

    else

        KLJ.Debug(
            "Recipe recovery disabled"
        )

    end

    --------------------------------------------------
    -- Skills
    --------------------------------------------------

    if KLJ.Sandbox.RecoverSkills() then

        KLJ.Restore.RestoreSkills(
            player,
            journalData
        )

    else

        KLJ.Debug(
            "Skill recovery disabled"
        )

    end

    KLJ.Debug(
        "Journal restoration finished"
    )

end