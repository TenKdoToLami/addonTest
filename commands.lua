print("commands.lua loaded")

SLASH_ADDONTEST1 = "/test"
SlashCmdList["ADDONTEST"] = function(msg)
    PrintTestMessage()
end

SLASH_TESTMESSAGE1 = "/testmessage"
SlashCmdList["TESTMESSAGE"] = function(msg)
    SetTestMessage(msg)
end
