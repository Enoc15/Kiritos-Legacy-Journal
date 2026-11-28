KLJ = KLJ or {}

function KLJ_CanCraftJournal(
    sourceItem,
    result
)

    return true

end

function KLJ_OnCreateJournal(
    arg1,
    arg2,
    arg3,
    arg4
)

    local item = nil

    if arg1
    and arg1.getAllCreatedItems then

        local created =
            arg1:getAllCreatedItems()

        if created
        and created:size() > 0 then

            item =
                created:get(0)

        end

    elseif arg2
    and arg2.getModData then

        item =
            arg2

    end

    if item then

        local modData =
            item:getModData()

        modData.KLJCrafted = true

        print(
            "[KLJ] Journal crafted successfully"
        )

    end

end