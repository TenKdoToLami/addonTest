print("core.lua loaded")

addonTest = {}  -- namespace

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