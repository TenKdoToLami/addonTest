print("core.lua loaded")

addonTest = addonTest or {}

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

local timerFrame = CreateFrame("Frame")
local stopAddonFlag = true  -- true = stopped, false = running
local elapsedTotal = 0
local interval = 0.2  -- 200ms (0.2 seconds)

function StartRepeating()
    stopAddonFlag = false
    print("Started addon.")
end

function StopRepeating()
    stopAddonFlag = true
    print("Stopped addon.")
end

timerFrame:SetScript("OnUpdate", function(self, elapsed)
    if stopAddonFlag then
        return
    end
    elapsedTotal = elapsedTotal + elapsed
    print("test", elapsedTotal)
end)