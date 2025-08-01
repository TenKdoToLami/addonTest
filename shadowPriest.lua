print("shadowPriest.lua loaded")

AddonTest = AddonTest or {}
-- Importing SpellIcons
local SpellIcons = AddonTest.SpellIcons


local function GetDebuffRemainingTime(debuffName)
    for i = 1, 99 do
        local name, _, _, _, _, _, timeLeft = UnitDebuff("target", i, "player")

        if name == debuffName then
            local remainingTime = timeLeft - GetTime()
            return remainingTime
        end
    end

    return 0
end

-- Returns the remaining duraition in seconds of buff
local function GetBuffRemainingTime(buffName)
    for i = 1, 99 do
        local name, _, _, _, _, _, time = UnitAura("player", i, "helpful")

        if not name then
            break
        end

        if buffName == name then
            return time - GetTime()
        end

    end

    return 0
end

-- Returns count of Shadow Weaving stacks
local function GetShadowWeavingCount()
    for i = 1, 99 do
        local name, _, _, count = UnitAura("player", i, "helpful")

        if not name then
            break
        end

        if "Shadow Weaving" == name then
            return count
        end

    end

    return 0
end


local FIGHT_DURATION = 600

local InnerFireDuration = 0
local VampiricEmbraceDuration = 0
local ShadowForm = 0
local ShadowWeaving = 0
local Mana = 0
local ManaMax = 0
local ManaRelative
local GCDStart = 0
local GCDDuration = 0
local GCDRemaining = 0

local function GetPlayerStatus()

    InnerFireDuration = GetBuffRemainingTime("Inner Fire")
    VampiricEmbraceDuration = GetBuffRemainingTime("Vampiric Embrace")
    ShadowForm = GetBuffRemainingTime("Shadowform")
    ShadowWeaving = GetShadowWeavingCount()
    Mana =  UnitPower("player")
    ManaMax = UnitPowerMax("player")
    ManaRelative = Mana / ManaMax
    GCDStart, GCDDuration = GetSpellCooldown(61304) -- 61304 is the GCD spell ID
    GCDRemaining = GCDStart + GCDDuration - GetTime()
    if GCDRemaining < 0 then
        GCDRemaining = 0
    end
end


local ShadowWordPainDuration = 0
local DevouringPlagueDuration = 0
local VampiricTouchDuration = 0
local function GetTargetStatus()

    ShadowWordPainDuration = GetDebuffRemainingTime("Shadow Word: Pain")
    DevouringPlagueDuration = GetDebuffRemainingTime("Devouring Plague")
    VampiricTouchDuration = GetDebuffRemainingTime("Vampiric Touch")

end


function AddonTest.RunLogic()

    GetPlayerStatus()

    ---- Checking for buffs ----
    if ( not UnitAffectingCombat("player") == true) then

        if InnerFireDuration < FIGHT_DURATION then
            return SpellIcons.InnerFire
        end

        if VampiricEmbraceDuration < FIGHT_DURATION then
            return SpellIcons.VampiricEmbrace
        end

        if ShadowForm == 0 then
            return SpellIcons.ShadowForm
        end

        -- Flask of Frost Wyrm potential
    end

    if not UnitCanAttack("player", "target") then
        return nil
    end

    if InnerFireDuration == 0 then
        return SpellIcons.InnerFire
    end

    if VampiricEmbraceDuration == 0 then
        return SpellIcons.VampiricEmbrace
    end

    if ShadowForm == 0 then
        return SpellIcons.ShadowForm
    end
    ---- End of Buff Checking ----


    -- Potentially need skipping in case of flickering spells --

    GetTargetStatus()

    print(GCDStart,GCDDuration, GCDRemaining)

    return nil
end