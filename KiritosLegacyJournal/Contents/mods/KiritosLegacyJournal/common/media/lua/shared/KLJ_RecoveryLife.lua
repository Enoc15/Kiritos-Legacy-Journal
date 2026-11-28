KLJ = KLJ or {}

--------------------------------------------------
-- Recovery Life Tracking
--------------------------------------------------

KLJ.RecoveryLife = {}

function KLJ.RecoveryLife.Reset(
    player
)

    if not player then
        return
    end

    local modData =
        player:getModData()

    modData.KLJRecoveredThisLife = false

    KLJ.Debug(
        "Recovery reset for new life"
    )

end

--------------------------------------------------
-- Events
--------------------------------------------------

local function KLJ_OnCreatePlayer(
    playerIndex,
    player
)

    KLJ.RecoveryLife.Reset(
        player
    )

end

Events.OnCreatePlayer.Add(
    KLJ_OnCreatePlayer
)