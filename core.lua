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
    AddonTestDB.savedMessage = msg
    print("Message saved:", msg)
end


----------------------------------------------------------------------------
------------------------    Addon start up  --------------------------------
----------------------------------------------------------------------------


local eventFrame = CreateFrame("Frame")
eventFrame:RegisterEvent("ADDON_LOADED")
eventFrame:SetScript("OnEvent", function(self, event, arg1)
    if arg1 == "addonTest" then  -- your addon's folder name, case sensitive
        -- Ensure AddonTestDB exists
        if not AddonTestDB then
            AddonTestDB = {}
        end


        if AddonTestDB.stopFlag == nil then
            AddonTestDB.stopFlag = true
        end

        if AddonTestDB.humanFactor == nil then
            AddonTestDB.humanFactor = 0.020
        end

        if AddonTestDB.lowMana == nil then
            AddonTestDB.lowMana = 0.50
        end

        -- Resumes last state
        if not AddonTestDB.stopFlag then
            StartRepeating()
        end


        self:UnregisterEvent("ADDON_LOADED")
    end
end)


----------------------------------------------------------------------------
------------------------    Core Addon Loop   ------------------------------
----------------------------------------------------------------------------

local NextSpellFrame = nil
local elapsedTotal = 0
local interval = 0.2  -- 200ms (0.2 seconds)


function CreateSpellFrame()
    if NextSpellFrame then return end  -- already created

    NextSpellFrame = CreateFrame("Frame", "SpellSuggester", UIParent)

    -- Load saved size or default to 50x50
    local frameSize = AddonTestDB.frameSize or 50
    NextSpellFrame:SetSize(frameSize, frameSize)

    -- Load saved position or default to center
    local x = AddonTestDB.frameX or 0
    local y = AddonTestDB.frameY or 0
    NextSpellFrame:SetPoint("CENTER", UIParent, "CENTER", x, y)

    NextSpellFrame.texture = NextSpellFrame:CreateTexture(nil, "BACKGROUND")
    NextSpellFrame.texture:SetAllPoints()
    --NextSpellFrame.texture:SetTexture(SpellIcons.VampiricEmbrace)

    NextSpellFrame:SetMovable(true)
    NextSpellFrame:EnableMouse(true)
    NextSpellFrame:RegisterForDrag("LeftButton")
    NextSpellFrame:SetClampedToScreen(true)

    -- Save position and size when dragging stops
    NextSpellFrame:SetScript("OnDragStart", function(self)
        self:StartMoving()
    end)


    NextSpellFrame:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        local point, _, _, x, y = self:GetPoint()
        AddonTestDB.frameX = x
        AddonTestDB.frameY = y
        AddonTestDB.frameSize = self:GetWidth()
    end)


    -- OnUpdate logic
    NextSpellFrame:SetScript("OnUpdate", function(self, elapsed)
        if AddonTestDB.stopFlag then return end
        elapsedTotal = elapsedTotal + elapsed
        NextSpellFrame.texture:SetTexture(AddonTest.RunLogic())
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
    AddonTestDB.stopFlag = false
    CreateSpellFrame()
    print("Started addon.")
end


function StopRepeating()
    AddonTestDB.stopFlag = true
    DestroySpellFrame()
    print("Stopped addon.")
end
