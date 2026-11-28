KLJ = KLJ or {}
--------------------------------------------------
-- Context Menu
--------------------------------------------------

KLJ.ContextMenu = {}

function KLJ.ContextMenu.OnFillInventoryObjectContextMenu(playerIndex, context, items)

    local player = getSpecificPlayer(playerIndex)

    if not player then
        return
    end

    for _, item in ipairs(items) do

        local inventoryItem = item

        if instanceof(item, "InventoryItem") then
            inventoryItem = item
        elseif item.items and #item.items > 0 then
            inventoryItem = item.items[1]
        end

        if inventoryItem and inventoryItem:getType() == "KLJJournal" then

            context:addOption(
                "Write Memories",
                player,
                function()
                    KLJ.ReadWrite.WriteMemories(player, inventoryItem)
                end
            )

            context:addOption(
                "Read Memories",
                player,
                function()
                    KLJ.ReadWrite.ReadMemories(player, inventoryItem)
                end
            )

            break
        end
    end
end

Events.OnFillInventoryObjectContextMenu.Add(
    KLJ.ContextMenu.OnFillInventoryObjectContextMenu
)
