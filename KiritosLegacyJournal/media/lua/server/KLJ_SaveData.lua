KLJ = KLJ or {}

--------------------------------------------------
-- Save Data
--------------------------------------------------

KLJ.SaveData = {}

function KLJ.SaveData.CapturePlayerData(player)

    local data = KLJ.CreateEmptyJournalData()

    local playerName = KLJ.GetPlayerName(player)

    data.ownerName = playerName
    data.characterName = playerName

    --------------------------------------------------
    -- Owner
    --------------------------------------------------

    data.owner = KLJ.GetPlayerIdentity(player)

    KLJ.Debug("Capturing data for: " .. playerName)

    --------------------------------------------------
    -- Skills
    --------------------------------------------------

    for i = 0, PerkFactory.PerkList:size() - 1 do

        local perk = PerkFactory.PerkList:get(i)

        if perk and perk:getParent() ~= Perks.None then

            local xp = player:getXp():getXP(perk:getType())

            if xp and xp > 0 then

                KLJ.Debug(
                    perk:getName()
                    .. " XP: "
                    .. tostring(xp)
                )

                table.insert(data.skills, {

                    perk = perk:getName(),

                    xp = xp

                })

            end

        end

    end

    KLJ.Debug(
        "Skills captured: "
        .. tostring(#data.skills)
    )

--------------------------------------------------
-- Recipes
--------------------------------------------------

local recipes = player:getKnownRecipes()

KLJ.Debug(
    "Recipes object: "
    .. tostring(recipes)
)

if recipes then

    KLJ.Debug(
        "Recipe count: "
        .. tostring(recipes:size())
    )

    for i = 0, recipes:size() - 1 do

        local recipe = recipes:get(i)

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
    .. tostring(#data.recipes)
)

    --------------------------------------------------
    -- Save finished
    --------------------------------------------------

    return data

end