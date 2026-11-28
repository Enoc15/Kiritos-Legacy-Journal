KLJ = KLJ or {}

--------------------------------------------------
-- Save Data
--------------------------------------------------

KLJ.SaveData = {}

function KLJ.SaveData.CapturePlayerData(player)

    local data = KLJ.CreateEmptyJournalData()

    local playerName =
        KLJ.GetPlayerName(player)

    data.ownerName =
        playerName

    data.characterName =
        playerName

    --------------------------------------------------
    -- Owner
    --------------------------------------------------

    data.owner =
        KLJ.GetPlayerIdentity(player)

    KLJ.Debug(
        "Capturing data for: "
        .. playerName
    )

    --------------------------------------------------
    -- Effort
    --------------------------------------------------

    local modData =
        player:getModData()

    local effortData =
        modData.KLJEffort or {}

    for perkName, effort in pairs(
        effortData
    ) do

        if effort and effort > 0 then

            KLJ.Debug(
                perkName
                .. " Effort: "
                .. tostring(effort)
            )

            table.insert(
                data.skills,
                {
                    perk = perkName,
                    effort = effort
                }
            )

        end

    end

    --------------------------------------------------
    -- MP Fallback
    --------------------------------------------------

    if #data.skills == 0
    and KLJ.MPXP
    and KLJ.MPXP.CaptureXP then

        KLJ.Debug(
            "NO EFFORT DATA FOUND - USING MPXP FALLBACK"
        )

        local fallbackSkills =
            KLJ.MPXP.CaptureXP(
                player
            )

        for _, skill in ipairs(
            fallbackSkills
        ) do

            table.insert(
                data.skills,
                skill
            )

        end

    end

    KLJ.Debug(
        "Skills captured: "
        .. tostring(
            #data.skills
        )
    )

    --------------------------------------------------
    -- Recipes
    --------------------------------------------------

    local recipes =
        player:getKnownRecipes()

    KLJ.Debug(
        "Recipes object: "
        .. tostring(recipes)
    )

    if recipes then

        KLJ.Debug(
            "Recipe count: "
            .. tostring(
                recipes:size()
            )
        )

        for i = 0,
            recipes:size() - 1
        do

            local recipe =
                recipes:get(i)

            KLJ.Debug(
                "Recipe: "
                .. tostring(recipe)
            )

            table.insert(
                data.recipes,
                recipe
            )

        end

    else

        KLJ.Debug(
            "Recipes object is nil"
        )

    end

    KLJ.Debug(
        "Recipes captured: "
        .. tostring(
            #data.recipes
        )
    )

    --------------------------------------------------
    -- Save finished
    --------------------------------------------------

    return data

end