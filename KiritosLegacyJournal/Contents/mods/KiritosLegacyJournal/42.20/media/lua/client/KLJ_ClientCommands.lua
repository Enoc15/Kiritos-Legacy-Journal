KLJ = KLJ or {}

KLJ.ClientCommands = {}

--------------------------------------------------
-- Write Journal
--------------------------------------------------

function KLJ.ClientCommands.WriteJournal(
    player,
    journal
)

    KLJ.Debug(
        "Client sending WriteJournal"
    )

    sendClientCommand(
        player,
        "KLJ",
        "WriteJournal",
        {
            itemID =
                journal:getID()
        }
    )

end

--------------------------------------------------
-- Read Journal
--------------------------------------------------

function KLJ.ClientCommands.ReadJournal(
    player,
    journal
)

    KLJ.Debug(
        "Client sending ReadJournal"
    )

    sendClientCommand(
        player,
        "KLJ",
        "ReadJournal",
        {
            itemID =
                journal:getID()
        }
    )

end