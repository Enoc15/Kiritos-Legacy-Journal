KLJ = KLJ or {}

--------------------------------------------------
-- Sandbox Options
--------------------------------------------------

KLJ.Sandbox = {}

--------------------------------------------------
-- Recovery Rate
--------------------------------------------------

function KLJ.Sandbox.GetRecoveryRate()

    local value =
        SandboxVars.KLJ.RecoveryRate
        or 5

    if value == 1 then

        return 0.00

    elseif value == 2 then

        return 0.25

    elseif value == 3 then

        return 0.50

    elseif value == 4 then

        return 0.75

    else

        return 1.00

    end

end

--------------------------------------------------
-- Recover Skills
--------------------------------------------------

function KLJ.Sandbox.RecoverSkills()

    local value =
        SandboxVars.KLJ.RecoverSkills
        or 2

    KLJ.Debug(
        "RecoverSkills raw = "
        .. tostring(value)
        .. " type = "
        .. type(value)
    )

    return value == 2

end

--------------------------------------------------
-- Recover Recipes
--------------------------------------------------

function KLJ.Sandbox.RecoverRecipes()

    local value =
        SandboxVars.KLJ.RecoverRecipes
        or 2

    KLJ.Debug(
        "RecoverRecipes raw = "
        .. tostring(value)
        .. " type = "
        .. type(value)
    )

    return value == 2

end