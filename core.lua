print("core.lua loaded")

----------------------------------------------------------------------------
------------------------    NameSpace   ------------------------------------
----------------------------------------------------------------------------

AddonTest = AddonTest or {}

-- Importing SpellIcons
local SpellIcons = AddonTest.SpellIcons

----------------------------------------------------------------------------
------------------------    Initial Testing Logic   ------------------------
----------------------------------------------------------------------------

function PrintTestMessage()
    local msg = AddonTestDB and AddonTestDB.savedMessage or "No saved message."
    print("Saved message:", msg)
end


function SetTestMessage(msg)
    if not AddonTestDB then
        AddonTestDB = {}
    end

    AddonTestDB.savedMessage = msg
    print("Message saved:", msg)
end


----------------------------------------------------------------------------
------------------------    Core Addon Loop   ------------------------------
----------------------------------------------------------------------------

local NextSpellFrame = nill
local stopAddonFlag = true  -- true = stopped, false = running
local elapsedTotal = 0
local interval = 0.2  -- 200ms (0.2 seconds)


function CreateSpellFrame()
    if NextSpellFrame then return end  -- already created

    NextSpellFrame = CreateFrame("Frame", "SpellSuggester", UIParent)
    NextSpellFrame:SetSize(50, 50)
    NextSpellFrame:SetPoint("CENTER")

    NextSpellFrame.texture = NextSpellFrame:CreateTexture(nil, "BACKGROUND")
    NextSpellFrame.texture:SetAllPoints()
    NextSpellFrame.texture:SetTexture(SpellIcons.VampiricEmbrace)

    NextSpellFrame:SetMovable(true)
    NextSpellFrame:EnableMouse(true)
    NextSpellFrame:RegisterForDrag("LeftButton")
    NextSpellFrame:SetScript("OnDragStart", NextSpellFrame.StartMoving)
    NextSpellFrame:SetScript("OnDragStop", NextSpellFrame.StopMovingOrSizing)


    NextSpellFrame:SetScript("OnUpdate", function(self, elapsed)
        if stopAddonFlag then
            return
        end
        elapsedTotal = elapsedTotal + elapsed
        --rint("test", elapsedTotal)
    end)

end

function DestroySpellFrame()
    if not NextSpellFrame then return end

    NextSpellFrame:SetScript("OnUpdate", nil)
    NextSpellFrame:Hide()
    NextSpellFrame:ClearAllPoints()
    NextSpellFrame:SetParent(nil)
    NextSpellFrame = nil
end

function StartRepeating()
    stopAddonFlag = false
    CreateSpellFrame()
    print("Started addon.")
end

function StopRepeating()
    stopAddonFlag = true
    DestroySpellFrame()
    print("Stopped addon.")
end
